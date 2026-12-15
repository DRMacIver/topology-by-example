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
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedIntegerContinuum
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.Earring
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.MysiorPlane
public import TopologyByExample.Spaces.MysiorPlaneCovering
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.NovakTightness
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.TightNovakSeparation
public import TopologyByExample.Spaces.TwoLimitLattice
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.ArcScattered
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.AuxiliaryStudyTheorems
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BridgeClassicalProfiles
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.CdhOrbits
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
public import TopologyByExample.Theorems.CompactGroupCcc
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffTransfers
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
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDimensionObstructions
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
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
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FamilyMainClosures
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomotopyMore
public import TopologyByExample.Theorems.HomotopyMoreCross
public import TopologyByExample.Theorems.HomotopyMoreLong
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedMore
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalMoreMetric
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricSigmaBasis
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleOriginArcs
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NormalArcObstruction
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderMore
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaDirected
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathClasses
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PathlessDegreeZero
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerDimensions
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
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TriageBatch9Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrafilterCardinalities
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

private theorem «construction_induced.subsingleton-characterisation.abelian-homeomorphism-group.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AbelianHomeomorphismGroup X := by
  have s1 : TopologyByExample.AbelianHomeomorphismGroup Empty := by
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_1 : (TopologyByExample.RigidSpace Empty) → TopologyByExample.AbelianHomeomorphismGroup Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.rigid_abelianHomeomorphismGroup : TopologyByExample.AbelianHomeomorphismGroup Empty)
    have v_abelian_homeomorphism_group : TopologyByExample.AbelianHomeomorphismGroup Empty := (i_1 v_rigid)
    exact v_abelian_homeomorphism_group
  have s2 : TopologyByExample.AbelianHomeomorphismGroup Unit := by
    have v_rigid : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
    have i_1 : (TopologyByExample.RigidSpace Unit) → TopologyByExample.AbelianHomeomorphismGroup Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.rigid_abelianHomeomorphismGroup : TopologyByExample.AbelianHomeomorphismGroup Unit)
    have v_abelian_homeomorphism_group : TopologyByExample.AbelianHomeomorphismGroup Unit := (i_1 v_rigid)
    exact v_abelian_homeomorphism_group
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.embeddable-in-real-line.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.EmbeddableInRealLine X := by
  have s1 : TopologyByExample.EmbeddableInRealLine Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    exact v_embeddable_in_real_line
  have s2 : TopologyByExample.EmbeddableInRealLine Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    exact v_embeddable_in_real_line
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.embeddableInRealLine_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.embeddableInRealLine_iff h.some).2 s2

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
private abbrev «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.FixedPointProperty X] ↦ (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_fixedPointProperty_subsingleton : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] ↦ (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous : TopologyByExample.BihomogeneousSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.alexandrov-implies-locally-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] ↦ (inferInstance : LocallyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.alexandrov-t1-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] ↦ (inferInstance : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↦ (TopologyByExample.AlmostDiscreteSpace.countable h2 : Countable X)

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
private abbrev «conditional_rule.anticompact-compact-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [CompactSpace X] ↦ (TopologyByExample.AnticompactSpace.finite : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.arc-connected-implies-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] ↦ (inferInstance : TopologyByExample.PathPreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.arc-connected-t2-implies-embedded-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] [T2Space X] ↦ (TopologyByExample.EmbeddedArcs.of_arc : TopologyByExample.ArcConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] ↦ (TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2 : Cardinal.mk X ≤ Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.artinian-t0-implies-scattered» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [T0Space X] ↦ (TopologyByExample.ArtinianSpace.scattered : TopologyByExample.ScatteredSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.at-least-four-points-implies-at-least-three-points» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : 4 ≤ Cardinal.mk X) ↦ (TopologyByExample.SmallCardinalities.three_of_four h1 : 3 ≤ Cardinal.mk X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.b-space-implies-c-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.BSpace X] ↦ (TopologyByExample.cSpace_of_bSpace : TopologyByExample.CSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.b-space-implies-compact-open-basis» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.BSpace X] ↦ (TopologyByExample.prespectralSpace_of_bSpace : PrespectralSpace X)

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
private abbrev «conditional_rule.cardinality-at-most-2-to-c-implies-below-measurable» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ↦ (TopologyByExample.BelowMeasurable.two_continuum h1 : TopologyByExample.BelowMeasurable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) ↦ (TopologyByExample.CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2 : Cardinal.mk X = Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-c-implies-cardinality-at-most-2-to-c» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) ↦ (TopologyByExample.cardinalityContinuum_atMost h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cech-complete-implies-tychonoff-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] ↦ (TopologyByExample.tychonoff_of_cech : CompletelyRegularSpace X ∧ T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ↦ (TopologyByExample.not_countableExtent_of_exists_closed_discrete_continuum_le h1 : ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.collectionwise-hausdorff-countable-chain-condition-implies-countable-extent» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CollectionwiseHausdorffSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↦ (TopologyByExample.countableExtent_of_collectionwiseHausdorff h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.collectionwise-normal-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] ↦ (inferInstance : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-admits-group-implies-ccc» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] ↦ (TopologyByExample.compact_admitsGroup_implies_ccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-hausdorff-implies-realcompact» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] ↦ (TopologyByExample.RealcompactSpace.of_compactSpace : TopologyByExample.RealcompactSpace X)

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
private abbrev «conditional_rule.compact-kc-space-implies-closed-retracts» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.KCSpace X] ↦ (TopologyByExample.compact_kc_closedRetracts : TopologyByExample.ClosedRetracts X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [Nonempty X] ↦ (TopologyByExample.exists_completeLinearOrder_of_compactSpace h2 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-metrizable-implies-dyadic» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (TopologyByExample.CompactHausdorff.compact_metrizable_dyadic : TopologyByExample.DyadicSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-metrizable-implies-eberlein-compact» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (TopologyByExample.CompactHausdorff.compact_metrizable_eberleinCompact : TopologyByExample.EberleinCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-open-basis-regular-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [PrespectralSpace X] [RegularSpace X] ↦ (TopologyByExample.SampleTrivialResolutions.zeroDimensional_of_prespectral_regular : ZeroDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-t2-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] ↦ (inferInstance : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologicalSpace.MetrizableSpace X] [ZeroDimensionalSpace X] ↦ (TopologyByExample.CompactHausdorff.compact_t2_metrizable_zeroDimensional_linearlyOrderable : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] ↦ (TopologyByExample.SpecializationContractions.compact_ultraconnected_contractible : ContractibleSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.completely-metrizable-implies-dieudonne-complete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] ↦ (TopologyByExample.dieudonneComplete_of_completelyMetrizable : TopologyByExample.DieudonneCompleteSpace X)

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
private abbrev «conditional_rule.conditions-imply-continuum-space» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [PreconnectedSpace X] ↦ (TopologyByExample.PropertyCombinations.ContinuumSpace.intro : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.conditions-imply-normal-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] [T2Space X] ↦ (TopologyByExample.PropertyCombinations.NormalHausdorff.intro : NormalSpace X ∧ T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.conditions-imply-perfectly-normal-t1» :=
  fun (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] [T1Space X] ↦ (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro : PerfectlyNormalSpace X ∧ T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.conditions-imply-polish» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] ↦ (TopologyByExample.PropertyCombinations.Polish.intro : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.conditions-imply-regular-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] [T2Space X] ↦ (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace X ∧ T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.conditions-imply-stone-space» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] ↦ (TopologyByExample.PropertyCombinations.StoneSpace.intro : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.conditions-imply-stonean» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [ExtremallyDisconnected X] ↦ (TopologyByExample.PropertyCombinations.Stonean.intro : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.conditions-imply-tychonoff» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [T2Space X] ↦ (TopologyByExample.PropertyCombinations.Tychonoff.intro : CompletelyRegularSpace X ∧ T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.connected-implies-open-components» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] ↦ (TopologyByExample.LocalHomotopy.components_of_connected : TopologyByExample.LocalHomotopy.OpenComponents (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.connected-rothberger-implies-strongly-connected» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .sequence X) ↦ (TopologyByExample.CoverGames.strongly_connected h2 : TopologyByExample.StronglyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.abelian-homeomorphism-group.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.abelian-homeomorphism-group.True» : TopologyByExample.AbelianHomeomorphismGroup X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.embeddable-in-real-line.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.embeddable-in-real-line.True» : TopologyByExample.EmbeddableInRealLine X)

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
private abbrev «conditional_rule.countable-chain-condition-implies-weakly-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↦ (TopologyByExample.WeaklyLindelofSpace.of_ccc h1 : TopologyByExample.WeaklyLindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [TopologyByExample.FinitelyManyOrbitsSpace X] ↦ (TopologyByExample.HomeoGroups.countableHomeo_finitelyManyOrbits_countable : Countable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-cardinality-less-than-c» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.countable_cardinalityLessThanContinuum : Cardinal.mk X < Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-locally-countable» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.LocallyCountableSpace.of_countable : TopologyByExample.LocallyCountableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-k-network-implies-countable-network» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] ↦ (TopologyByExample.CountableKNetwork.network : TopologyByExample.CountableNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-network-implies-hereditarily-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] ↦ (TopologyByExample.CountableNetwork.hereditarilyLindelof : HereditarilyLindelofSpace X)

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
private abbrev «conditional_rule.countable-power-closed-arc-dimension» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (⟨fun _ h ↦ Classical.byContradiction fun hn ↦ (TopologyByExample.countablePower_dimensions_of_not_totallyPathDisconnected hn).1 h, fun _ h ↦ Classical.byContradiction fun hn ↦ (TopologyByExample.countablePower_dimensions_of_not_totallyPathDisconnected hn).2.1 h, fun _ h ↦ Classical.byContradiction fun hn ↦ (TopologyByExample.countablePower_dimensions_of_not_totallyPathDisconnected hn).2.2 h⟩ : ((T2Space X) → (TopologyByExample.FiniteDimensionalSpace (ℕ → X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) ∧ ((T2Space X) → (TopologyByExample.CountableDimensionalSpace (ℕ → X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) ∧ ((T2Space X) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-compact» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.compactSpace_pi_nat_iff : (CompactSpace (ℕ → X)) ↔ (CompactSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-connected» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.preconnectedSpace_pi_nat_iff : (PreconnectedSpace (ℕ → X)) ↔ (PreconnectedSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-corson-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] ↦ (TopologyByExample.CompactHausdorff.countablePower_corsonCompact : TopologyByExample.CorsonCompactSpace (ℕ → X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-t2» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.t2Space_pi_nat_iff : (T2Space (ℕ → X)) ↔ (T2Space X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-spread-implies-countable-chain-condition» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableSpread X] ↦ (TopologyByExample.ccc_of_countableSpread : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countably-compact-implies-limit-point-compact» :=
  fun (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] ↦ (TopologyByExample.limitPointCompact_of_countablyCompactSpace : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countably-compact-implies-pseudocompact» :=
  fun (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] ↦ (inferInstance : TopologyByExample.PseudocompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countably-compact-meta-lindelof-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.MetaLindelofSpace X] ↦ (TopologyByExample.compactSpace_of_meta : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countably-compact-sigma-locally-finite-network-implies-countable-network» :=
  fun (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] ↦ (TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_countablyCompact : TopologyByExample.CountableNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countably-compact-submetacompact-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.SubmetacompactSpace X] ↦ (TopologyByExample.compactSpace_of_submeta : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countably-paracompact-implies-countably-metacompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] ↦ (inferInstance : TopologyByExample.CountablyMetacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] ↦ (TopologyByExample.CWComplexes.cw_compact_dimAtMostOne_finitelyManyOrbits : TopologyByExample.FinitelyManyOrbitsSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-complex-compact-implies-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] ↦ (TopologyByExample.CWComplexes.cw_compact_locallyCompact : LocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-complex-compact-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] ↦ (TopologyByExample.CWComplexes.cw_compact_separable : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-complex-implies-locally-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] ↦ (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-complex-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] ↦ (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.developable-t1-implies-semimetrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] [T1Space X] ↦ (TopologyByExample.Develop.semi : TopologyByExample.Develop.Semi X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.dim-at-most-one-implies-finite-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.DimAtMostOneSpace X] ↦ (TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional : TopologyByExample.FiniteDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-countable-dense-homogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete : TopologyByExample.CountableDenseHomogeneousSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-linearly-orderable» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-locally-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : TopologyByExample.LocallyInjectivelyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-locally-connected» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : LocallyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-scattered» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : TopologyByExample.ScatteredSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-weakly-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : WeaklyLocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.door-t2-not-discrete-implies-almost-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [T2Space X] (h3 : ¬(DiscreteTopology X)) ↦ (TopologyByExample.DoorSpace.almostDiscrete h3 : TopologyByExample.AlmostDiscreteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.dyadic-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] ↦ (TopologyByExample.CompactHausdorff.dyadic_compact : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.dyadic-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] ↦ (TopologyByExample.CompactHausdorff.dyadic_t2 : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.eberlein-compact-implies-corson-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] ↦ (TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact : TopologyByExample.CorsonCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.embeddable-in-real-line-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] ↦ (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.empty-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [IsEmpty X] ↦ (inferInstance : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [TopologyByExample.SemiregularSpace X] ↦ (TopologyByExample.zeroDimensionalSpace_of_extremallyDisconnected_of_semiregularSpace : ZeroDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] ↦ (TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected : TopologyByExample.SequentiallyDiscreteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.extremally-disconnected-t2-implies-totally-separated» :=
  fun (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] ↦ (TopologyByExample.ExtremallyDisconnected.totallySeparatedSpace : TotallySeparatedSpace X)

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
private abbrev «conditional_rule.finite-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (Finite.compactSpace : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (inferInstance : Countable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-implies-noetherian» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (inferInstance : TopologicalSpace.NoetherianSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finitely-many-open-sets-t0-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) [T0Space X] ↦ (TopologyByExample.FiniteOpens.finite h1 : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-implies-countable-pi-character» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] ↦ (TopologyByExample.CountablePiCharacter.of_first : TopologyByExample.CountablePiCharacter X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-implies-frechet-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] ↦ (inferInstance : FrechetUrysohnSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-implies-w-space» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] ↦ (TopologyByExample.WSpace.of_first : TopologyByExample.WSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-implies-weakly-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] ↦ (TopologyByExample.RadialMore.weak_first : TopologyByExample.RadialMore.Weak X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) ↦ (TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_anticompact h2 : TopologyByExample.AnticompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.fixed-point-property-implies-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] ↦ (TopologyByExample.PolishSpaces.fixedPointProperty_preconnected : PreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.fixed-point-property-implies-hfpp» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] ↦ (TopologyByExample.HomeoGroups.fixedPointProperty_hfpp : TopologyByExample.HomeomorphismFixedPointProperty X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.fixed-point-property-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] ↦ (TopologyByExample.fixedPointProperty_t0Space : T0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.fully-t4-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] ↦ (inferInstance : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.functionally-hausdorff-implies-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] ↦ (inferInstance : T25Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hausdorff-path-connected-implies-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] [TopologyByExample.PathPreconnectedSpace X] ↦ (TopologyByExample.injectivelyPathConnectedSpace_of_t2_pathPreconnected : TopologyByExample.InjectivelyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-collectionwise-normal-implies-collectionwise-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] ↦ (TopologyByExample.collectionwise_of_hereditary : TopologyByExample.CollectionwiseNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» :=
  fun (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] ↦ (TopologyByExample.countableChainCondition_of_hereditarilyLindelofSpace : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-lindelof-implies-countable-spread» :=
  fun (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] ↦ (TopologyByExample.countableSpread_of_hereditarilyLindelof : TopologyByExample.CountableSpread X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-lindelof-tychonoff-space-implies-hereditarily-realcompact» :=
  fun (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] (h2 : CompletelyRegularSpace X ∧ T2Space X) ↦ (TopologyByExample.hereditarilyRealcompact_of_lindelof h2 : TopologyByExample.HereditarilyRealcompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-separable-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] ↦ (TopologyByExample.CompactHausdorff.hereditarilySeparable_separable : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.homogeneous-has-isolated-point-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasIsolatedPoint X] ↦ (TopologyByExample.PolishSpaces.homogeneous_hasIsolatedPoint_discrete : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [CompletelyNormalSpace X] ↦ (TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace : TopologyByExample.HereditarilyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-implies-strongly-connected» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] ↦ (inferInstance : TopologyByExample.StronglyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-locally-relatively-compact-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] ↦ (TopologyByExample.compactSpace_of_preirreducibleSpace_of_locallyRelativelyCompactSpace : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-t2-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [T2Space X] ↦ (TopologyByExample.subsingleton_of_preirreducibleSpace_of_t2Space : Subsingleton X)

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
private abbrev «conditional_rule.k1-hausdorff-implies-kc-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] ↦ (TopologyByExample.CompactTests.k1h_kc : TopologyByExample.KCSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k1-space-k1-hausdorff-implies-k3-space» :=
  fun (X : Type _) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] ↦ (TopologyByExample.CompactTests.one_three : TopologyByExample.CompactTests.KThree X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k2-space-weak-hausdorff-implies-cgwh» :=
  fun (X : Type _) [TopologicalSpace X] [CompactlyGeneratedSpace X] [TopologyByExample.WeakHausdorffSpace X] ↦ (TopologyByExample.cgwh_of_compactlyGenerated_weakHausdorff : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.kc-implies-coherent» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] ↦ (TopologyByExample.coherentSpace_of_kcSpace : TopologyByExample.CoherentSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.kc-space-implies-weak-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] ↦ (TopologyByExample.weakHausdorff_of_kc : TopologyByExample.WeakHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.lc-one-implies-locally-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) ↦ (TopologyByExample.LocalHomotopy.local_of_one h1 : LocallyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.limit-point-compact-implies-countable-extent» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ↦ (TopologyByExample.countableExtent_of_limitPointCompact h1 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.lindelof-implies-countable-extent» :=
  fun (X : Type _) [TopologicalSpace X] [LindelofSpace X] ↦ (TopologyByExample.countableExtent_of_lindelofSpace : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-arc-connected-implies-locally-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] ↦ (inferInstance : LocallyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-arc-connected-scattered-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_scatteredSpace : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-compact-implies-core-compact» :=
  fun (X : Type _) [TopologicalSpace X] [LocallyCompactSpace X] ↦ (TopologyByExample.coreCompactSpace_of_locallyCompactSpace : TopologyByExample.CoreCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-connected-implies-open-components» :=
  fun (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] ↦ (TopologyByExample.LocalHomotopy.components_of_local : TopologyByExample.LocalHomotopy.OpenComponents (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-connected-totally-disconnected-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [TotallyDisconnectedSpace X] ↦ (TopologyByExample.discreteTopology_of_locallyConnectedSpace : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-contractible-implies-locally-simply-connected» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) ↦ (TopologyByExample.LocalHomotopy.simple_of_local h1 : TopologyByExample.LocalHomotopy.LocalSimple (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-countable-lindelof-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [LindelofSpace X] ↦ (TopologyByExample.LocallyCountableSpace.countable : Countable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-countable-locally-metrizable-implies-locally-orderable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [TopologyByExample.LocallyMetrizableSpace X] ↦ (TopologyByExample.LocallyOrderableSpace.of_countable_metrizable : TopologyByExample.LocallyOrderableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-euclidean-half-space-implies-locally-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) ↦ (TopologyByExample.LocalModels.Variable.local_metric_space h1 : TopologyByExample.LocallyMetrizableSpace X)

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
private abbrev «conditional_rule.locally-metrizable-implies-locally-pseudometrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] ↦ (TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable : TopologyByExample.LocallyPseudoMetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-n-euclidean-half-space-implies-locally-euclidean-half-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) ↦ (TopologyByExample.LocalModels.Fixed.variable h1 : TopologyByExample.LocalModels.Variable true X)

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
private abbrev «conditional_rule.markov-menger-implies-2-markov-menger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .current X) ↦ (TopologyByExample.CoverGames.Wins.two h1 : TopologyByExample.CoverGames.Wins .point .fin .two X)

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
private abbrev «conditional_rule.metrizable-implies-locally-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (TopologyByExample.LocallyMetrizableSpace.of_metrizable : TopologyByExample.LocallyMetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metrizable-implies-monotonically-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace X)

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
private abbrev «conditional_rule.metrizable-implies-pseudometrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (inferInstance : TopologicalSpace.PseudoMetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metrizable-implies-regular» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (inferInstance : RegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metrizable-implies-sigma-locally-finite-base» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (TopologyByExample.sigmaLocallyFiniteBase_of_metrizableSpace : TopologyByExample.SigmaLocallyFiniteBase X)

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
private abbrev «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [WeaklyLocallyCompactSpace X] ↦ (TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace : TopologicalSpace.IsCompletelyMetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.monotonically-normal-implies-hereditarily-collectionwise-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] ↦ (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [Nonempty X] ↦ (TopologyByExample.TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace : ¬(TopologyByExample.EulerCharacteristicZeroSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.nonempty-unique-path-class-implies-simply-connected» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : IsEmpty X ∨ SimplyConnectedSpace X) (h2 : ¬(IsEmpty X)) ↦ (TopologyByExample.simplyConnectedSpace_of_uniquePathClass h1 h2 : SimplyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.normal-connected-locally-arc-connected-implies-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] [PreconnectedSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] ↦ (TopologyByExample.injectivelyPathConnectedSpace_of_normal_preconnected_locally : TopologyByExample.InjectivelyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.FiniteDimensionalSpace X] ↦ (TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_of_normal_finiteDimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace X)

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
private abbrev «conditional_rule.normal-paracompact-implies-shrinking» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] ↦ (TopologyByExample.shrinking_of_normal_paracompact : TopologyByExample.ShrinkingSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.normal-strongly-connected-implies-ultraconnected» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyConnectedSpace X] ↦ (TopologyByExample.ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace : TopologyByExample.UltraconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.not-subsingleton-implies-nondegenerate» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ¬(Subsingleton X)) ↦ (not_subsingleton_iff_nontrivial.1 ‹¬ Subsingleton X› : Nontrivial X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.open-orbits-connected-implies-homogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [PreconnectedSpace X] ↦ (TopologyByExample.HomeoGroups.openOrbits_connected_homogeneous : TopologyByExample.HomogeneousSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.para-lindelof-implies-meta-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ParaLindelofSpace X] ↦ (TopologyByExample.meta_of_para : TopologyByExample.MetaLindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.paracompact-t2-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] ↦ (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace X)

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
private abbrev «conditional_rule.perfectly-normal-implies-countably-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] ↦ (TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace : TopologyByExample.CountablyParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.perfectly-normal-implies-gdelta-space» :=
  fun (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] ↦ (TopologyByExample.GDeltaSpace.of_perfectlyNormal : TopologyByExample.GDeltaSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.perfectly-normal-t1-implies-gdelta-points» :=
  fun (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] [T1Space X] ↦ (TopologyByExample.gdeltaPoints_of_perfectlyNormal : ∀ x : X, IsGδ ({x} : Set X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-has-countable-dispersion-set-factors» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (⟨fun h ↦ @TopologyByExample.CoreProductTransfers.hasCountableDispersionSet_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.CoreProductTransfers.hasCountableDispersionSet_of_prod_right X Y _ _ _ h⟩ : ((TopologyByExample.HasCountableDispersionSet (X × Y)) → (TopologyByExample.HasCountableDispersionSet X)) ∧ ((TopologyByExample.HasCountableDispersionSet (X × Y)) → (TopologyByExample.HasCountableDispersionSet Y)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.pseudometrizable-implies-embeds-in-w-group» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] ↦ (TopologyByExample.PointGames.pseudometrizable_group : TopologyByExample.EmbedsInWGroup X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.pseudometrizable-implies-proximal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] ↦ (TopologyByExample.ProximalSpace.of_pseudometrizable : TopologyByExample.ProximalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.r1-t0-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [R1Space X] [T0Space X] ↦ (TopologyByExample.t2_of_r1_t0 : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.realcompact-implies-dieudonne-complete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] ↦ (TopologyByExample.dieudonneComplete_of_realcompact : TopologyByExample.DieudonneCompleteSpace X)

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
private abbrev «conditional_rule.regular-hausdorff-developable-implies-moore-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.Develop.Developable X] ↦ (TopologyByExample.Develop.moore h1 : TopologyByExample.Develop.Moore X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-hausdorff-implies-regular» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) ↦ (TopologyByExample.PropertyCombinations.RegularHausdorff.toRegular h1 : RegularSpace X)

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
private abbrev «conditional_rule.regular-implies-r0» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] ↦ (TopologyByExample.r0Space_of_regularSpace : R0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-implies-semiregular» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] ↦ (inferInstance : TopologyByExample.SemiregularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] ↦ (TopologyByExample.completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace : CompletelyRegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-second-countable-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.PolishSpaces.scattered_secondCountable_countable : Countable X)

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
private abbrev «conditional_rule.second-countable-implies-countable-pi-weight» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (TopologyByExample.CountablePiWeight.of_second : TopologyByExample.CountablePiWeight X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-implies-hereditarily-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (inferInstance : HereditarilyLindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-implies-hereditarily-separable» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-implies-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (inferInstance : LindelofSpace X)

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
private abbrev «conditional_rule.separable-implies-density-at-most-c» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] ↦ (TopologyByExample.SmallDensity.of_separable : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.separable-metrizable-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] ↦ (letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; UniformSpace.secondCountable_of_separable X : SecondCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequential-countably-compact-implies-sequentially-compact» :=
  fun (X : Type _) [TopologicalSpace X] [SequentialSpace X] [CountablyCompactSpace X] ↦ (inferInstance : SeqCompactSpace X)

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
private abbrev «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] ↦ (TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace : TopologyByExample.TotallyPathDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.shrinking-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ShrinkingSpace X] ↦ (TopologyByExample.normal_of_shrinking : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sigma-compact-implies-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] ↦ (inferInstance : LindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sigma-compact-implies-sigma-relatively-compact» :=
  fun (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] ↦ (TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact : TopologyByExample.CoverGames.SigmaRelative X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sigma-compact-weakly-locally-compact-implies-sigma-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] [WeaklyLocallyCompactSpace X] ↦ (TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)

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
private abbrev «conditional_rule.sigma-locally-finite-network-lindelof-implies-countable-network» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] [LindelofSpace X] ↦ (TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_lindelof : TopologyByExample.CountableNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sigma-relatively-compact-implies-markov-menger» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CoverGames.SigmaRelative X] ↦ (TopologyByExample.CoverGames.markov_of_sigmaRelative : TopologyByExample.CoverGames.Wins .point .fin .current X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.simply-connected-implies-finite-fundamental-group» :=
  fun (X : Type _) [TopologicalSpace X] [SimplyConnectedSpace X] ↦ (TopologyByExample.CWComplexes.simplyConnected_finiteFundamentalGroup : TopologyByExample.FiniteFundamentalGroupSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.simply-connected-implies-unique-path-class» :=
  fun (X : Type _) [TopologicalSpace X] [SimplyConnectedSpace X] ↦ (TopologyByExample.uniquePathClass_of_simplyConnectedSpace : IsEmpty X ∨ SimplyConnectedSpace X)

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
private abbrev «conditional_rule.stone-space-implies-spectral» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ↦ (TopologyByExample.Spectral.of_stone h1 : SpectralSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strategically-menger-implies-menger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .history X) ↦ (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-collectionwise-normal-implies-collectionwise-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyCollectionwiseNormalSpace X] ↦ (TopologyByExample.collectionwise_of_strongCollectionwise : TopologyByExample.CollectionwiseNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [CompletelyRegularSpace X] ↦ (TopologyByExample.indiscreteTopology_of_stronglyConnectedSpace_of_completelyRegularSpace : IndiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-connected-implies-basically-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] ↦ (TopologyByExample.stronglyConnected_basicallyDisconnected : TopologyByExample.BasicallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-kc-implies-kc-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyKCSpace X] ↦ (TopologyByExample.kc_of_stronglyKC : TopologyByExample.KCSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-paracompact-implies-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyParacompactSpace X] ↦ (TopologyByExample.paracompact_of_strong : ParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.submetrizable-completely-regular-cardinality-at-most-2-to-c-implies-realcompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [CompletelyRegularSpace X] (h3 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ↦ (TopologyByExample.realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum h3 : TopologyByExample.RealcompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.submetrizable-implies-functionally-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] ↦ (TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace : TopologyByExample.FunctionallyHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.submetrizable-implies-strongly-kc» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] ↦ (TopologyByExample.stronglyKC_of_submetrizable : TopologyByExample.StronglyKCSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.submetrizable-separable-implies-separable-compression» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [TopologicalSpace.SeparableSpace X] ↦ (TopologyByExample.SeparableCompression.of_separable : TopologyByExample.SeparableCompression X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.subparacompact-implies-submetacompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubparacompactSpace X] ↦ (TopologyByExample.submeta_of_subpara : TopologyByExample.SubmetacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-compact» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.compactSpace_sum_iff : (CompactSpace (X ⊕ Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-countable-chain-condition» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.ccc_sum_iff : (∀ S : Set (Set (X ⊕ Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-hereditarily-lindelof» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.hereditarilyLindelofSpace_sum_iff : (HereditarilyLindelofSpace (X ⊕ Y)) ↔ (HereditarilyLindelofSpace X) ∧ (HereditarilyLindelofSpace Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-hereditarily-separable» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.CompactHausdorff.hereditarilySeparableSpace_sum_iff : (TopologyByExample.HereditarilySeparableSpace (X ⊕ Y)) ↔ (TopologyByExample.HereditarilySeparableSpace X) ∧ (TopologyByExample.HereditarilySeparableSpace Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-lindelof» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.lindelofSpace_sum_iff : (LindelofSpace (X ⊕ Y)) ↔ (LindelofSpace X) ∧ (LindelofSpace Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-locally-connected» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.locallyConnectedSpace_sum_iff : (LocallyConnectedSpace (X ⊕ Y)) ↔ (LocallyConnectedSpace X) ∧ (LocallyConnectedSpace Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-locally-path-connected» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.locallyPathConnectedSpace_sum_iff : (LocallyPathConnectedSpace (X ⊕ Y)) ↔ (LocallyPathConnectedSpace X) ∧ (LocallyPathConnectedSpace Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-separable» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologicalSpace.separableSpace_sum_iff : (TopologicalSpace.SeparableSpace (X ⊕ Y)) ↔ (TopologicalSpace.SeparableSpace X) ∧ (TopologicalSpace.SeparableSpace Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-sigma-compact» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.sigmaCompactSpace_sum_iff : (SigmaCompactSpace (X ⊕ Y)) ↔ (SigmaCompactSpace X) ∧ (SigmaCompactSpace Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-weakly-locally-compact» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.weaklyLocallyCompactSpace_sum_iff : (WeaklyLocallyCompactSpace (X ⊕ Y)) ↔ (WeaklyLocallyCompactSpace X) ∧ (WeaklyLocallyCompactSpace Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t-d-c-space-implies-alexandrov» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TDSpace X] [TopologyByExample.CSpace X] ↦ (TopologyByExample.alexandrovDiscrete_of_tdSpace_of_cSpace : AlexandrovDiscrete X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t-d-scott-implies-alexandrov» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TDSpace X] [TopologyByExample.ScottTopologySpace X] ↦ (TopologyByExample.alexandrovDiscrete_of_tdSpace_of_scott : AlexandrovDiscrete X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t0-countable-dimensional-hereditarily-connected-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [T0Space X] [TopologyByExample.CountableDimensionalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] ↦ (TopologyByExample.countable_of_countableDimensional_hereditarilyConnected : Countable X)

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
private abbrev «conditional_rule.t1-nonempty-implies-has-closed-point» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] [Nonempty X] ↦ (TopologyByExample.hasClosedPoint_of_t1Space : TopologyByExample.HasClosedPoint X)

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
private abbrev «conditional_rule.t2-implies-kc-square» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] ↦ (TopologyByExample.kcSquare_of_t2Space : TopologyByExample.KCSquare X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t2-implies-t1» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] ↦ (inferInstance : T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.toronto-almost-discrete-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] [TopologyByExample.AlmostDiscreteSpace X] ↦ (TopologyByExample.TorontoSpace.finite_of_almostDiscrete : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-disconnected-implies-punctiform» :=
  fun (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] ↦ (TopologyByExample.PolishSpaces.totallyDisconnected_punctiform : TopologyByExample.PunctiformSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-path-disconnected-implies-semilocally-simply-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] ↦ (TopologyByExample.LocalHomotopy.semiSimple_of_disconnected : TopologyByExample.LocalHomotopy.SemiSimple (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [LocallyPathConnectedSpace X] ↦ (TopologyByExample.TotallyPathDisconnectedSpace.discreteTopology : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-separated-implies-totally-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] ↦ (inferInstance : TotallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.tychonoff-implies-completely-regular» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : CompletelyRegularSpace X ∧ T2Space X) ↦ (TopologyByExample.PropertyCombinations.Tychonoff.toCompletelyRegular h1 : CompletelyRegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.tychonoff-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : CompletelyRegularSpace X ∧ T2Space X) ↦ (TopologyByExample.PropertyCombinations.Tychonoff.toT2 h1 : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.ultraconnected-has-closed-point-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] ↦ (TopologyByExample.compactSpace_of_ultraconnectedSpace_of_hasClosedPoint : CompactSpace X)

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
private abbrev «conditional_rule.ultraparacompact-prod-discrete-left» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (fun h h' ↦ by let := h; let := h'; exact TopologyByExample.ultra_prod_left : ((DiscreteTopology X) → (TopologyByExample.UltraparacompactSpace Y) → (TopologyByExample.UltraparacompactSpace (X × Y))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.urysohn-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [T25Space X] ↦ (inferInstance : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-first-countable-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialMore.Weak X] ↦ (TopologyByExample.RadialMore.sequential : SequentialSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-infinite-dimensional-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.WeaklyInfiniteDimensionalSpace X] ↦ (TopologyByExample.PolishSpaces.normalSpace_of_weaklyInfiniteDimensional : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» :=
  fun (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [SigmaCompactSpace X] ↦ (TopologyByExample.CompactTests.weak_sigma_hemi : TopologyByExample.CompactTests.Hemicompact X)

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

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.zero-set-f-space-implies-f-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ZeroSetFSpace X] ↦ (TopologyByExample.zeroSetF_fSpace : TopologyByExample.FSpace X)


private theorem propLogic0 (P1 P2 : Prop) : (P1) → ((P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic1 (P1 P2 : Prop) : (P2) → ((P2) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic2 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P4) → (P3) → (¬(P2)) → ((P1) → (P4) → (P3) → (P5) → (P2)) → (¬(P5)) := by
  classical
  tauto

private theorem propLogic3 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic4 (P1 P2 : Prop) : (¬(P1)) → ((P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic5 (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic6 (P1 P2 P3 : Prop) : (P2) → (P3) → ((P2) → (P3) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic7 (P1 P2 P3 : Prop) : (P3) → (P2) → ((P3) → (P2) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic8 (P1 P2 : Prop) : (P1) → ((P2) → (¬(P1))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic9 (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic10 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic11 (P1 P2 : Prop) : (¬(P2)) → ((P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic12 (P1 P2 : Prop) : (¬(P2)) → ((¬(P2)) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic13 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic14 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P2)) → ((P3) → (P4) → (¬(P2)) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic15 (P1 P2 P3 P4 : Prop) : (P2) → (P1) → (P3) → ((P2) → (P1) → (P3) → (P4)) → (P4) := by
  classical
  tauto

private theorem propLogic16 (P1 P2 P3 : Prop) : (¬(P3)) → (P2) → ((P1) → (¬(P3)) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic17 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic18 (P1 P2 : Prop) : (P2) → ((P1) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic19 (P1 P2 P3 P4 : Prop) : (P4) → (¬(P2)) → (¬(P1)) → ((P3) → (P4) → (¬(P2)) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic20 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P2) → ((P1) → (P4) → (P2) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic21 (P1 P2 P3 : Prop) : (P1) → (P2) → ((P1) → (P2) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic22 (P1 P2 P3 : Prop) : (¬(P1)) → (¬(P2)) → ((P3) → (¬(P1)) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic23 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic24 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic25 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (¬(P3)) → (P1)) → (P3) := by
  classical
  tauto

private theorem propLogic26 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic27 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic28 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P3) → ((P2) → (P1) → (P4) → (¬(P3))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic29 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic30 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic31 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (P2) → ((P1) → (P3) → (P2) → (P4)) → (P4) := by
  classical
  tauto

private theorem propLogic32 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic33 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic34 (P1 P2 P3 : Prop) : (¬(P3)) → (¬(P2)) → ((P1) → (¬(P3)) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic35 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (¬(P1)) → ((P4) → (P2) → (P3) → (P1)) → (¬(P4)) := by
  classical
  tauto

private theorem propLogic36 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic37 (P1 P2 P3 : Prop) : (P2) → (P1) → (((P3) ↔ (P2) ∧ (P1))) → (P3) := by
  classical
  tauto

private theorem propLogic38 (P1 P2 P3 : Prop) : (¬(P2)) → (((P3) ↔ (P2) ∧ (P1))) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic39 (P1 P2 : Prop) : (P1) → ((P1) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic40 (P1 P2 : Prop) : (P1) → (((P2) ↔ (P1))) → (P2) := by
  classical
  tauto

private theorem propLogic41 (P1 P2 P3 P4 P5 : Prop) : (P3) → (¬(P4)) → ((((P3) → (P2) → (P4)) ∧ ((P3) → (P1) → (P4)) ∧ ((P3) → (P5) → (P4)))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic42 (P1 P2 P3 P4 P5 : Prop) : (P3) → (¬(P4)) → ((((P3) → (P2) → (P4)) ∧ ((P3) → (P1) → (P4)) ∧ ((P3) → (P5) → (P4)))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic43 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (P4) → ((P1) → (P3) → (P4) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic44 (P1 P2 P3 P4 : Prop) : (P4) → (P2) → (P1) → ((P4) → (P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic45 (P1 P2 P3 P4 : Prop) : (P2) → (P4) → (P3) → ((P2) → (P4) → (P3) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic46 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (¬(P3)) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic47 (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P1)) → ((P4) → (P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic48 (P1 P2 P3 : Prop) : (¬(P2)) → ((((P1) → (P3)) ∧ ((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic49 (P1 P2 P3 : Prop) : (P1) → (P3) → ((((P1) → (P3) → (P2)))) → (P2) := by
  classical
  tauto



private theorem fact0 : CompactSpace Circle := TopologyByExample.Circle.compactSpace

private theorem fact1 : SigmaCompactSpace Circle := by
  have h5 : (CompactSpace Circle) → (SigmaCompactSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : CompactSpace Circle := h1
    exact («conditional_rule.compact-implies-sigma-compact» (X := X) : SigmaCompactSpace Circle)
  have h4 : SigmaCompactSpace Circle := propLogic0 (CompactSpace Circle) (SigmaCompactSpace Circle) fact0 h5
  exact h4

private theorem fact2 : TopologyByExample.CoverGames.SigmaRelative Circle := by
  have h6 : (SigmaCompactSpace Circle) → (TopologyByExample.CoverGames.SigmaRelative Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : SigmaCompactSpace Circle := h1
    exact («conditional_rule.sigma-compact-implies-sigma-relatively-compact» (X := X) : TopologyByExample.CoverGames.SigmaRelative Circle)
  have h3 : TopologyByExample.CoverGames.SigmaRelative Circle := propLogic0 (SigmaCompactSpace Circle) (TopologyByExample.CoverGames.SigmaRelative Circle) fact1 h6
  exact h3

private theorem fact3 : TopologyByExample.CoverGames.Wins .point .fin .current Circle := by
  have h7 : (TopologyByExample.CoverGames.SigmaRelative Circle) → (TopologyByExample.CoverGames.Wins .point .fin .current Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.CoverGames.SigmaRelative Circle := h1
    exact («conditional_rule.sigma-relatively-compact-implies-markov-menger» (X := X) : TopologyByExample.CoverGames.Wins .point .fin .current Circle)
  have h2 : TopologyByExample.CoverGames.Wins .point .fin .current Circle := propLogic1 (TopologyByExample.CoverGames.Wins .point .fin .current Circle) (TopologyByExample.CoverGames.SigmaRelative Circle) fact2 h7
  exact h2

private theorem fact4 : TopologyByExample.CoverGames.Wins .point .fin .two Circle := by
  have h8 : (TopologyByExample.CoverGames.Wins .point .fin .current Circle) → (TopologyByExample.CoverGames.Wins .point .fin .two Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    exact («conditional_rule.markov-menger-implies-2-markov-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .two Circle)
  have h1 : TopologyByExample.CoverGames.Wins .point .fin .two Circle := propLogic1 (TopologyByExample.CoverGames.Wins .point .fin .two Circle) (TopologyByExample.CoverGames.Wins .point .fin .current Circle) fact3 h8
  exact h1

private theorem fact5 : TopologyByExample.LocalModels.Charts Circle ℝ := TopologyByExample.LocalModels.circle

private theorem fact6 : TopologyByExample.LocalModels.Fixed false Circle := by
  have h10 : (TopologyByExample.LocalModels.Charts Circle ℝ) → (TopologyByExample.LocalModels.Fixed false Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    exact («conditional_rule.locally-one-euclidean-implies-locally-n-euclidean» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Fixed false Circle)
  have h9 : TopologyByExample.LocalModels.Fixed false Circle := propLogic1 (TopologyByExample.LocalModels.Fixed false Circle) (TopologyByExample.LocalModels.Charts Circle ℝ) fact5 h10
  exact h9

private theorem fact7 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace

private theorem fact8 : PerfectlyNormalSpace Circle := by
  have h12 : (TopologicalSpace.MetrizableSpace Circle) → (PerfectlyNormalSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.MetrizableSpace Circle := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace Circle)
  have h11 : PerfectlyNormalSpace Circle := propLogic0 (TopologicalSpace.MetrizableSpace Circle) (PerfectlyNormalSpace Circle) fact7 h12
  exact h11

private theorem fact9 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure

private theorem fact10 : TopologyByExample.CompactTests.KOmega false Circle := by
  have h14 : (CompactSpace Circle) → (TopologyByExample.CompactTests.KOmega false Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : CompactSpace Circle := h1
    exact («conditional_rule.compact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false Circle)
  have h13 : TopologyByExample.CompactTests.KOmega false Circle := propLogic0 (CompactSpace Circle) (TopologyByExample.CompactTests.KOmega false Circle) fact0 h14
  exact h13

private theorem fact11 : CompletelyRegularSpace Circle := by
  have h18 : (TopologyByExample.AdmitsTopologicalGroupStructure Circle) → (CompletelyRegularSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure Circle := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace Circle)
  have h17 : CompletelyRegularSpace Circle := propLogic0 (TopologyByExample.AdmitsTopologicalGroupStructure Circle) (CompletelyRegularSpace Circle) fact9 h18
  exact h17

private theorem fact12 : T2Space Circle := by
  have h21 : (TopologicalSpace.MetrizableSpace Circle) → (T2Space Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.MetrizableSpace Circle := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space Circle)
  have h20 : T2Space Circle := propLogic0 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) fact7 h21
  exact h20

private theorem fact13 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable

private theorem fact14 : ¬(ZeroDimensionalSpace Circle) := by
  have h22 : (CompactSpace Circle) → (T2Space Circle) → (TopologicalSpace.MetrizableSpace Circle) → (ZeroDimensionalSpace Circle) → (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2 h3 h4
    let : CompactSpace Circle := h1
    let : T2Space Circle := h2
    let : TopologicalSpace.MetrizableSpace Circle := h3
    let : ZeroDimensionalSpace Circle := h4
    exact («conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)
  have h19 : ¬(ZeroDimensionalSpace Circle) := propLogic2 (CompactSpace Circle) (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (ZeroDimensionalSpace Circle) fact0 fact12 fact7 fact13 h22
  exact h19

private theorem fact15 : ¬(TopologyByExample.StronglyZeroDimensionalSpace Circle) := by
  have h23 : (CompletelyRegularSpace Circle) → (TopologyByExample.StronglyZeroDimensionalSpace Circle) → (ZeroDimensionalSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : CompletelyRegularSpace Circle := h1
    let : TopologyByExample.StronglyZeroDimensionalSpace Circle := h2
    exact («conditional_rule.completely-regular-strongly-zero-dimensional-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace Circle)
  have h16 : ¬(TopologyByExample.StronglyZeroDimensionalSpace Circle) := propLogic3 (CompletelyRegularSpace Circle) (TopologyByExample.StronglyZeroDimensionalSpace Circle) (ZeroDimensionalSpace Circle) fact11 fact14 h23
  exact h16

private theorem fact16 : ¬(TopologyByExample.UltranormalSpace Circle) := by
  have h24 : (TopologyByExample.UltranormalSpace Circle) → (TopologyByExample.StronglyZeroDimensionalSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.UltranormalSpace Circle := h1
    exact («conditional_rule.ultranormal-implies-strongly-zero-dimensional» (X := X) : TopologyByExample.StronglyZeroDimensionalSpace Circle)
  have h15 : ¬(TopologyByExample.UltranormalSpace Circle) := propLogic4 (TopologyByExample.StronglyZeroDimensionalSpace Circle) (TopologyByExample.UltranormalSpace Circle) fact15 h24
  exact h15

private theorem fact17 : RegularSpace Circle := by
  have h28 : (TopologicalSpace.MetrizableSpace Circle) → (RegularSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.MetrizableSpace Circle := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace Circle)
  have h27 : RegularSpace Circle := propLogic0 (TopologicalSpace.MetrizableSpace Circle) (RegularSpace Circle) fact7 h28
  exact h27

private theorem fact18 : RegularSpace Circle ∧ T2Space Circle := by
  have h29 : (RegularSpace Circle) → (T2Space Circle) → (RegularSpace Circle ∧ T2Space Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : RegularSpace Circle := h1
    let : T2Space Circle := h2
    exact («conditional_rule.conditions-imply-regular-hausdorff» (X := X) : RegularSpace Circle ∧ T2Space Circle)
  have h26 : RegularSpace Circle ∧ T2Space Circle := propLogic5 (RegularSpace Circle) (RegularSpace Circle ∧ T2Space Circle) (T2Space Circle) fact17 fact12 h29
  exact h26

private theorem fact19 : TopologyByExample.SigmaLocallyFiniteBase Circle := by
  have h32 : (TopologicalSpace.MetrizableSpace Circle) → (TopologyByExample.SigmaLocallyFiniteBase Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.MetrizableSpace Circle := h1
    exact («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := X) : TopologyByExample.SigmaLocallyFiniteBase Circle)
  have h31 : TopologyByExample.SigmaLocallyFiniteBase Circle := propLogic0 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) fact7 h32
  exact h31

private theorem fact20 : TopologyByExample.SigmaLocallyFiniteKNetwork Circle := by
  have h33 : (TopologyByExample.SigmaLocallyFiniteBase Circle) → (TopologyByExample.SigmaLocallyFiniteKNetwork Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteBase Circle := h1
    exact («conditional_rule.sigma-locally-finite-base-implies-sigma-locally-finite-k-network» (X := X) : TopologyByExample.SigmaLocallyFiniteKNetwork Circle)
  have h30 : TopologyByExample.SigmaLocallyFiniteKNetwork Circle := propLogic0 (TopologyByExample.SigmaLocallyFiniteBase Circle) (TopologyByExample.SigmaLocallyFiniteKNetwork Circle) fact19 h33
  exact h30

private theorem fact21 : (RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork Circle := by
  have h34 : (RegularSpace Circle ∧ T2Space Circle) → (TopologyByExample.SigmaLocallyFiniteKNetwork Circle) → ((RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.SigmaLocallyFiniteKNetwork Circle := h2
    exact («conditional_rule.regular-hausdorff-sigma-locally-finite-k-network-implies-aleph-space» (X := X) (h1 := h1) : (RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork Circle)
  have h25 : (RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork Circle := propLogic6 ((RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork Circle) (RegularSpace Circle ∧ T2Space Circle) (TopologyByExample.SigmaLocallyFiniteKNetwork Circle) fact18 fact20 h34
  exact h25

private theorem fact22 : TopologyByExample.CompactTests.KOneHausdorff Circle := by
  have h37 : (T2Space Circle) → (TopologyByExample.CompactTests.KOneHausdorff Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : T2Space Circle := h1
    exact («conditional_rule.t2-implies-k1-hausdorff» (X := X) : TopologyByExample.CompactTests.KOneHausdorff Circle)
  have h36 : TopologyByExample.CompactTests.KOneHausdorff Circle := propLogic1 (TopologyByExample.CompactTests.KOneHausdorff Circle) (T2Space Circle) fact12 h37
  exact h36

private theorem fact23 : TopologyByExample.CompactTests.KOmega true Circle := by
  have h38 : (TopologyByExample.CompactTests.KOmega false Circle) → (TopologyByExample.CompactTests.KOneHausdorff Circle) → (TopologyByExample.CompactTests.KOmega true Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.CompactTests.KOneHausdorff Circle := h2
    exact («conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» (X := X) (h1 := h1) : TopologyByExample.CompactTests.KOmega true Circle)
  have h35 : TopologyByExample.CompactTests.KOmega true Circle := propLogic5 (TopologyByExample.CompactTests.KOmega false Circle) (TopologyByExample.CompactTests.KOmega true Circle) (TopologyByExample.CompactTests.KOneHausdorff Circle) fact10 fact22 h38
  exact h35

private theorem fact24 : TopologyByExample.CoverGames.Wins .point .fin .history Circle := by
  have h41 : (TopologyByExample.CoverGames.Wins .point .fin .two Circle) → (TopologyByExample.CoverGames.Wins .point .fin .history Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    exact («conditional_rule.2-markov-menger-implies-strategically-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .history Circle)
  have h40 : TopologyByExample.CoverGames.Wins .point .fin .history Circle := propLogic0 (TopologyByExample.CoverGames.Wins .point .fin .two Circle) (TopologyByExample.CoverGames.Wins .point .fin .history Circle) fact4 h41
  exact h40

private theorem fact25 : TopologyByExample.CoverGames.Wins .point .fin .sequence Circle := by
  have h42 : (TopologyByExample.CoverGames.Wins .point .fin .history Circle) → (TopologyByExample.CoverGames.Wins .point .fin .sequence Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    exact («conditional_rule.strategically-menger-implies-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .sequence Circle)
  have h39 : TopologyByExample.CoverGames.Wins .point .fin .sequence Circle := propLogic1 (TopologyByExample.CoverGames.Wins .point .fin .sequence Circle) (TopologyByExample.CoverGames.Wins .point .fin .history Circle) fact24 h42
  exact h39

private theorem fact26 : WeaklyLocallyCompactSpace Circle := by
  have h45 : (CompactSpace Circle) → (WeaklyLocallyCompactSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : CompactSpace Circle := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace Circle)
  have h44 : WeaklyLocallyCompactSpace Circle := propLogic0 (CompactSpace Circle) (WeaklyLocallyCompactSpace Circle) fact0 h45
  exact h44

private theorem fact27 : TopologyByExample.CompactTests.Hemicompact Circle := by
  have h46 : (WeaklyLocallyCompactSpace Circle) → (SigmaCompactSpace Circle) → (TopologyByExample.CompactTests.Hemicompact Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : WeaklyLocallyCompactSpace Circle := h1
    let : SigmaCompactSpace Circle := h2
    exact («conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X := X) : TopologyByExample.CompactTests.Hemicompact Circle)
  have h43 : TopologyByExample.CompactTests.Hemicompact Circle := propLogic7 (TopologyByExample.CompactTests.Hemicompact Circle) (SigmaCompactSpace Circle) (WeaklyLocallyCompactSpace Circle) fact26 fact1 h46
  exact h43

private theorem fact28 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero

private theorem condition29 : Nonempty Circle := by
  have h48 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h48

private theorem fact30 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) := by
  have h49 : Nonempty Circle := condition29
  have h50 : (TopologyByExample.TotallyPathDisconnectedSpace Circle) → (¬(TopologyByExample.EulerCharacteristicZeroSpace Circle)) := by
    clear * - h49
    let X : Type _ := Circle
    let : Nonempty Circle := h49
    intro h1
    let : TopologyByExample.TotallyPathDisconnectedSpace Circle := h1
    exact («conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := X) : ¬(TopologyByExample.EulerCharacteristicZeroSpace Circle))
  have h47 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) := propLogic8 (TopologyByExample.EulerCharacteristicZeroSpace Circle) (TopologyByExample.TotallyPathDisconnectedSpace Circle) fact28 h50
  exact h47

private theorem fact31 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace

private theorem fact32 : TopologicalSpace.SeparableSpace Circle := by
  have h55 : (TopologyByExample.CWComplexSpace Circle) → (CompactSpace Circle) → (TopologicalSpace.SeparableSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.CWComplexSpace Circle := h1
    let : CompactSpace Circle := h2
    exact («conditional_rule.cw-complex-compact-implies-separable» (X := X) : TopologicalSpace.SeparableSpace Circle)
  have h54 : TopologicalSpace.SeparableSpace Circle := propLogic9 (CompactSpace Circle) (TopologyByExample.CWComplexSpace Circle) (TopologicalSpace.SeparableSpace Circle) fact31 fact0 h55
  exact h54

private theorem fact33 : SecondCountableTopology Circle := by
  have h56 : (TopologicalSpace.MetrizableSpace Circle) → (TopologicalSpace.SeparableSpace Circle) → (SecondCountableTopology Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace Circle := h1
    let : TopologicalSpace.SeparableSpace Circle := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology Circle)
  have h53 : SecondCountableTopology Circle := propLogic5 (TopologicalSpace.MetrizableSpace Circle) (SecondCountableTopology Circle) (TopologicalSpace.SeparableSpace Circle) fact7 fact32 h56
  exact h53

private theorem fact34 : TopologyByExample.CountableKNetwork Circle := by
  have h57 : (SecondCountableTopology Circle) → (TopologyByExample.CountableKNetwork Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : SecondCountableTopology Circle := h1
    exact («conditional_rule.second-countable-implies-countable-k-network» (X := X) : TopologyByExample.CountableKNetwork Circle)
  have h52 : TopologyByExample.CountableKNetwork Circle := propLogic1 (TopologyByExample.CountableKNetwork Circle) (SecondCountableTopology Circle) fact33 h57
  exact h52

private theorem fact35 : (RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.CountableKNetwork Circle := by
  have h58 : (RegularSpace Circle ∧ T2Space Circle) → (TopologyByExample.CountableKNetwork Circle) → ((RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.CountableKNetwork Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.CountableKNetwork Circle := h2
    exact («conditional_rule.regular-hausdorff-countable-k-network-implies-aleph-zero-space» (X := X) (h1 := h1) : (RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.CountableKNetwork Circle)
  have h51 : (RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.CountableKNetwork Circle := propLogic7 ((RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.CountableKNetwork Circle) (TopologyByExample.CountableKNetwork Circle) (RegularSpace Circle ∧ T2Space Circle) fact18 fact34 h58
  exact h51

private theorem fact36 : TopologyByExample.CechCompleteSpace Circle := by
  have h60 : (WeaklyLocallyCompactSpace Circle) → (T2Space Circle) → (TopologyByExample.CechCompleteSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : WeaklyLocallyCompactSpace Circle := h1
    let : T2Space Circle := h2
    exact («conditional_rule.weakly-locally-compact-t2-implies-cech-complete» (X := X) : TopologyByExample.CechCompleteSpace Circle)
  have h59 : TopologyByExample.CechCompleteSpace Circle := propLogic7 (TopologyByExample.CechCompleteSpace Circle) (T2Space Circle) (WeaklyLocallyCompactSpace Circle) fact26 fact12 h60
  exact h59

private theorem fact37 : LocallyCompactSpace Circle := by
  have h63 : (TopologyByExample.CWComplexSpace Circle) → (CompactSpace Circle) → (LocallyCompactSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.CWComplexSpace Circle := h1
    let : CompactSpace Circle := h2
    exact («conditional_rule.cw-complex-compact-implies-locally-compact» (X := X) : LocallyCompactSpace Circle)
  have h62 : LocallyCompactSpace Circle := propLogic9 (CompactSpace Circle) (TopologyByExample.CWComplexSpace Circle) (LocallyCompactSpace Circle) fact31 fact0 h63
  exact h62

private theorem fact38 : TopologyByExample.CoreCompactSpace Circle := by
  have h64 : (LocallyCompactSpace Circle) → (TopologyByExample.CoreCompactSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : LocallyCompactSpace Circle := h1
    exact («conditional_rule.locally-compact-implies-core-compact» (X := X) : TopologyByExample.CoreCompactSpace Circle)
  have h61 : TopologyByExample.CoreCompactSpace Circle := propLogic1 (TopologyByExample.CoreCompactSpace Circle) (LocallyCompactSpace Circle) fact37 h64
  exact h61

private theorem fact39 : TopologyByExample.LocalModels.Variable false Circle := by
  have h66 : (TopologyByExample.LocalModels.Fixed false Circle) → (TopologyByExample.LocalModels.Variable false Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    exact («conditional_rule.locally-n-euclidean-implies-locally-euclidean» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Variable false Circle)
  have h65 : TopologyByExample.LocalModels.Variable false Circle := propLogic1 (TopologyByExample.LocalModels.Variable false Circle) (TopologyByExample.LocalModels.Fixed false Circle) fact6 h66
  exact h65

private theorem fact40 : TopologyByExample.InjectivelyPathConnectedSpace Circle := TopologyByExample.injectivelyPathConnectedSpace_circle

private theorem fact41 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible

private theorem fact42 : ¬(TopologyByExample.UltraconnectedSpace Circle) := by
  have h69 : Nonempty Circle := condition29
  have h70 : (CompactSpace Circle) → (TopologyByExample.UltraconnectedSpace Circle) → (ContractibleSpace Circle) := by
    clear * - h69
    let X : Type _ := Circle
    let : Nonempty Circle := h69
    intro h1 h2
    let : CompactSpace Circle := h1
    let : TopologyByExample.UltraconnectedSpace Circle := h2
    exact («conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := X) : ContractibleSpace Circle)
  have h68 : ¬(TopologyByExample.UltraconnectedSpace Circle) := propLogic10 (CompactSpace Circle) (ContractibleSpace Circle) (TopologyByExample.UltraconnectedSpace Circle) fact0 fact41 h70
  exact h68

private theorem fact43 : ¬(IndiscreteTopology Circle) := by
  have h71 : (IndiscreteTopology Circle) → (TopologyByExample.UltraconnectedSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : IndiscreteTopology Circle := h1
    exact («conditional_rule.indiscrete-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace Circle)
  have h67 : ¬(IndiscreteTopology Circle) := propLogic11 (IndiscreteTopology Circle) (TopologyByExample.UltraconnectedSpace Circle) fact42 h71
  exact h67

private theorem fact44 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite

private theorem fact45 : 4 ≤ Cardinal.mk Circle := by
  have h73 : (¬(Finite Circle)) → (4 ≤ Cardinal.mk Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    exact («conditional_rule.infinite-implies-at-least-four-points» (X := X) (h1 := h1) : 4 ≤ Cardinal.mk Circle)
  have h72 : 4 ≤ Cardinal.mk Circle := propLogic12 (4 ≤ Cardinal.mk Circle) (Finite Circle) fact44 h73
  exact h72

private theorem fact46 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous

private theorem fact47 : T0Space Circle := by
  have h76 : (TopologicalSpace.SeparableSpace Circle) → (TopologyByExample.CountableDenseHomogeneousSpace Circle) → (T0Space Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologicalSpace.SeparableSpace Circle := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace Circle := h2
    exact («conditional_rule.separable-cdh-implies-t0» (X := X) : T0Space Circle)
  have h75 : T0Space Circle := propLogic9 (TopologyByExample.CountableDenseHomogeneousSpace Circle) (TopologicalSpace.SeparableSpace Circle) (T0Space Circle) fact32 fact46 h76
  exact h75

private theorem fact48 : ¬(Cardinal.mk Circle < Cardinal.continuum) := by
  have h78 : (T2Space Circle) → (Cardinal.mk Circle < Cardinal.continuum) → (TopologyByExample.TotallyPathDisconnectedSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : T2Space Circle := h1
    exact («conditional_rule.t2-cardinality-less-than-c-implies-totally-path-disconnected» (X := X) (h2 := h2) : TopologyByExample.TotallyPathDisconnectedSpace Circle)
  have h77 : ¬(Cardinal.mk Circle < Cardinal.continuum) := propLogic13 (Cardinal.mk Circle < Cardinal.continuum) (T2Space Circle) (TopologyByExample.TotallyPathDisconnectedSpace Circle) fact12 fact30 h78
  exact h77

private theorem fact49 : Cardinal.mk Circle = Cardinal.continuum := by
  have h79 : (SecondCountableTopology Circle) → (T0Space Circle) → (¬(Cardinal.mk Circle < Cardinal.continuum)) → (Cardinal.mk Circle = Cardinal.continuum) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2 h3
    let : SecondCountableTopology Circle := h1
    let : T0Space Circle := h2
    exact («conditional_rule.second-countable-t0-not-smaller-than-continuum-implies-cardinality-c» (X := X) (h3 := h3) : Cardinal.mk Circle = Cardinal.continuum)
  have h74 : Cardinal.mk Circle = Cardinal.continuum := propLogic14 (Cardinal.mk Circle = Cardinal.continuum) (Cardinal.mk Circle < Cardinal.continuum) (SecondCountableTopology Circle) (T0Space Circle) fact33 fact47 fact48 h79
  exact h74

private theorem fact50 : TopologyByExample.CountableNetwork Circle := by
  have h81 : (TopologyByExample.CountableKNetwork Circle) → (TopologyByExample.CountableNetwork Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.CountableKNetwork Circle := h1
    exact («conditional_rule.countable-k-network-implies-countable-network» (X := X) : TopologyByExample.CountableNetwork Circle)
  have h80 : TopologyByExample.CountableNetwork Circle := propLogic0 (TopologyByExample.CountableKNetwork Circle) (TopologyByExample.CountableNetwork Circle) fact34 h81
  exact h80

private theorem fact51 : SequentialSpace Circle := by
  have h85 : (TopologyByExample.CWComplexSpace Circle) → (SequentialSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.CWComplexSpace Circle := h1
    exact («conditional_rule.cw-complex-implies-sequential» (X := X) : SequentialSpace Circle)
  have h84 : SequentialSpace Circle := propLogic0 (TopologyByExample.CWComplexSpace Circle) (SequentialSpace Circle) fact31 h85
  exact h84

private theorem fact52 : CompactlyGeneratedSpace Circle := by
  have h86 : (SequentialSpace Circle) → (CompactlyGeneratedSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : SequentialSpace Circle := h1
    exact («conditional_rule.sequential-implies-k2-space» (X := X) : CompactlyGeneratedSpace Circle)
  have h83 : CompactlyGeneratedSpace Circle := propLogic1 (CompactlyGeneratedSpace Circle) (SequentialSpace Circle) fact51 h86
  exact h83

private theorem fact53 : TopologyByExample.KCSpace Circle := by
  have h89 : (T2Space Circle) → (TopologyByExample.KCSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : T2Space Circle := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace Circle)
  have h88 : TopologyByExample.KCSpace Circle := propLogic1 (TopologyByExample.KCSpace Circle) (T2Space Circle) fact12 h89
  exact h88

private theorem fact54 : TopologyByExample.WeakHausdorffSpace Circle := by
  have h90 : (TopologyByExample.KCSpace Circle) → (TopologyByExample.WeakHausdorffSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.KCSpace Circle := h1
    exact («conditional_rule.kc-space-implies-weak-hausdorff» (X := X) : TopologyByExample.WeakHausdorffSpace Circle)
  have h87 : TopologyByExample.WeakHausdorffSpace Circle := propLogic0 (TopologyByExample.KCSpace Circle) (TopologyByExample.WeakHausdorffSpace Circle) fact53 h90
  exact h87

private theorem fact55 : CompactlyGeneratedSpace Circle ∧ TopologyByExample.WeakHausdorffSpace Circle := by
  have h91 : (CompactlyGeneratedSpace Circle) → (TopologyByExample.WeakHausdorffSpace Circle) → (CompactlyGeneratedSpace Circle ∧ TopologyByExample.WeakHausdorffSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : CompactlyGeneratedSpace Circle := h1
    let : TopologyByExample.WeakHausdorffSpace Circle := h2
    exact («conditional_rule.k2-space-weak-hausdorff-implies-cgwh» (X := X) : CompactlyGeneratedSpace Circle ∧ TopologyByExample.WeakHausdorffSpace Circle)
  have h82 : CompactlyGeneratedSpace Circle ∧ TopologyByExample.WeakHausdorffSpace Circle := propLogic6 (CompactlyGeneratedSpace Circle ∧ TopologyByExample.WeakHausdorffSpace Circle) (CompactlyGeneratedSpace Circle) (TopologyByExample.WeakHausdorffSpace Circle) fact52 fact54 h91
  exact h82

private theorem fact56 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne

private theorem fact57 : TopologyByExample.FinitelyManyOrbitsSpace Circle := by
  have h94 : (TopologyByExample.CWComplexSpace Circle) → (CompactSpace Circle) → (TopologyByExample.DimAtMostOneSpace Circle) → (TopologyByExample.FinitelyManyOrbitsSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2 h3
    let : TopologyByExample.CWComplexSpace Circle := h1
    let : CompactSpace Circle := h2
    let : TopologyByExample.DimAtMostOneSpace Circle := h3
    exact («conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace Circle)
  have h93 : TopologyByExample.FinitelyManyOrbitsSpace Circle := propLogic15 (CompactSpace Circle) (TopologyByExample.CWComplexSpace Circle) (TopologyByExample.DimAtMostOneSpace Circle) (TopologyByExample.FinitelyManyOrbitsSpace Circle) fact31 fact0 fact56 h94
  exact h93

private theorem fact58 : ¬(DiscreteTopology Circle) := by
  have h97 : (DiscreteTopology Circle) → (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : DiscreteTopology Circle := h1
    exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)
  have h96 : ¬(DiscreteTopology Circle) := propLogic11 (DiscreteTopology Circle) (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) fact13 h97
  exact h96

private theorem fact59 : ¬(Countable Circle) := by
  have h98 : (Countable Circle) → (¬(DiscreteTopology Circle)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace Circle)) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : Countable Circle := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace Circle))
  have h95 : ¬(Countable Circle) := propLogic16 (Countable Circle) (TopologyByExample.CountableDenseHomogeneousSpace Circle) (DiscreteTopology Circle) fact58 fact46 h98
  exact h95

private theorem fact60 : ¬(TopologyByExample.CountableHomeomorphismGroup Circle) := by
  have h99 : (TopologyByExample.CountableHomeomorphismGroup Circle) → (TopologyByExample.FinitelyManyOrbitsSpace Circle) → (Countable Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.CountableHomeomorphismGroup Circle := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace Circle := h2
    exact («conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := X) : Countable Circle)
  have h92 : ¬(TopologyByExample.CountableHomeomorphismGroup Circle) := propLogic17 (Countable Circle) (TopologyByExample.CountableHomeomorphismGroup Circle) (TopologyByExample.FinitelyManyOrbitsSpace Circle) fact57 fact59 h99
  exact h92

private theorem fact61 : TopologyByExample.StronglyLocallyHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_slh

private theorem fact62 : TopologyByExample.OpenOrbitsSpace Circle := by
  have h103 : (TopologyByExample.StronglyLocallyHomogeneousSpace Circle) → (TopologyByExample.OpenOrbitsSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace Circle := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace Circle)
  have h102 : TopologyByExample.OpenOrbitsSpace Circle := propLogic1 (TopologyByExample.OpenOrbitsSpace Circle) (TopologyByExample.StronglyLocallyHomogeneousSpace Circle) fact61 h103
  exact h102

private theorem fact63 : ¬(TopologyByExample.AlmostDiscreteSpace Circle) := by
  have h104 : (TopologyByExample.AlmostDiscreteSpace Circle) → (¬(TopologyByExample.OpenOrbitsSpace Circle)) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.AlmostDiscreteSpace Circle := h1
    exact («conditional_rule.almost-discrete-implies-not-open-orbits» (X := X) : ¬(TopologyByExample.OpenOrbitsSpace Circle))
  have h101 : ¬(TopologyByExample.AlmostDiscreteSpace Circle) := propLogic18 (TopologyByExample.AlmostDiscreteSpace Circle) (TopologyByExample.OpenOrbitsSpace Circle) fact62 h104
  exact h101

private theorem fact64 : ¬(TopologyByExample.DoorSpace Circle) := by
  have h105 : (TopologyByExample.DoorSpace Circle) → (T2Space Circle) → (¬(DiscreteTopology Circle)) → (TopologyByExample.AlmostDiscreteSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2 h3
    let : TopologyByExample.DoorSpace Circle := h1
    let : T2Space Circle := h2
    exact («conditional_rule.door-t2-not-discrete-implies-almost-discrete» (X := X) (h3 := h3) : TopologyByExample.AlmostDiscreteSpace Circle)
  have h100 : ¬(TopologyByExample.DoorSpace Circle) := propLogic19 (TopologyByExample.AlmostDiscreteSpace Circle) (DiscreteTopology Circle) (TopologyByExample.DoorSpace Circle) (T2Space Circle) fact12 fact58 fact63 h105
  exact h100

private theorem fact65 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion

private theorem fact66 : TopologyByExample.MonotonicallyNormalSpace Circle := by
  have h109 : (TopologicalSpace.MetrizableSpace Circle) → (TopologyByExample.MonotonicallyNormalSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.MetrizableSpace Circle := h1
    exact («conditional_rule.metrizable-implies-monotonically-normal» (X := X) : TopologyByExample.MonotonicallyNormalSpace Circle)
  have h108 : TopologyByExample.MonotonicallyNormalSpace Circle := propLogic0 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.MonotonicallyNormalSpace Circle) fact7 h109
  exact h108

private theorem fact67 : TopologyByExample.HereditarilyCollectionwiseNormalSpace Circle := by
  have h110 : (TopologyByExample.MonotonicallyNormalSpace Circle) → (TopologyByExample.HereditarilyCollectionwiseNormalSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.MonotonicallyNormalSpace Circle := h1
    exact («conditional_rule.monotonically-normal-implies-hereditarily-collectionwise-normal» (X := X) : TopologyByExample.HereditarilyCollectionwiseNormalSpace Circle)
  have h107 : TopologyByExample.HereditarilyCollectionwiseNormalSpace Circle := propLogic1 (TopologyByExample.HereditarilyCollectionwiseNormalSpace Circle) (TopologyByExample.MonotonicallyNormalSpace Circle) fact66 h110
  exact h107

private theorem fact68 : TopologyByExample.CollectionwiseNormalSpace Circle := by
  have h111 : (TopologyByExample.HereditarilyCollectionwiseNormalSpace Circle) → (TopologyByExample.CollectionwiseNormalSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.HereditarilyCollectionwiseNormalSpace Circle := h1
    exact («conditional_rule.hereditarily-collectionwise-normal-implies-collectionwise-normal» (X := X) : TopologyByExample.CollectionwiseNormalSpace Circle)
  have h106 : TopologyByExample.CollectionwiseNormalSpace Circle := propLogic1 (TopologyByExample.CollectionwiseNormalSpace Circle) (TopologyByExample.HereditarilyCollectionwiseNormalSpace Circle) fact67 h111
  exact h106

private theorem fact69 : TopologicalSpace.IsCompletelyMetrizableSpace Circle := by
  have h113 : (TopologicalSpace.MetrizableSpace Circle) → (WeaklyLocallyCompactSpace Circle) → (TopologicalSpace.IsCompletelyMetrizableSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace Circle := h1
    let : WeaklyLocallyCompactSpace Circle := h2
    exact («conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := X) : TopologicalSpace.IsCompletelyMetrizableSpace Circle)
  have h112 : TopologicalSpace.IsCompletelyMetrizableSpace Circle := propLogic6 (TopologicalSpace.IsCompletelyMetrizableSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (WeaklyLocallyCompactSpace Circle) fact7 fact26 h113
  exact h112

private theorem fact70 : TopologyByExample.Cardinals.density Circle ≤ Cardinal.continuum := by
  have h115 : (TopologicalSpace.SeparableSpace Circle) → (TopologyByExample.Cardinals.density Circle ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.SeparableSpace Circle := h1
    exact («conditional_rule.separable-implies-density-at-most-c» (X := X) : TopologyByExample.Cardinals.density Circle ≤ Cardinal.continuum)
  have h114 : TopologyByExample.Cardinals.density Circle ≤ Cardinal.continuum := propLogic1 (TopologyByExample.Cardinals.density Circle ≤ Cardinal.continuum) (TopologicalSpace.SeparableSpace Circle) fact32 h115
  exact h114

private theorem fact71 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform

private theorem fact72 : ¬(TotallyDisconnectedSpace Circle) := by
  have h117 : (TotallyDisconnectedSpace Circle) → (TopologyByExample.PunctiformSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TotallyDisconnectedSpace Circle := h1
    exact («conditional_rule.totally-disconnected-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace Circle)
  have h116 : ¬(TotallyDisconnectedSpace Circle) := propLogic4 (TopologyByExample.PunctiformSpace Circle) (TotallyDisconnectedSpace Circle) fact71 h117
  exact h116

private theorem fact73 : CompletelyNormalSpace Circle := by
  have h119 : (PerfectlyNormalSpace Circle) → (CompletelyNormalSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : PerfectlyNormalSpace Circle := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace Circle)
  have h118 : CompletelyNormalSpace Circle := propLogic1 (CompletelyNormalSpace Circle) (PerfectlyNormalSpace Circle) fact8 h119
  exact h118

private theorem fact74 : TopologyByExample.PathPreconnectedSpace Circle := by
  have h122 : (TopologyByExample.InjectivelyPathConnectedSpace Circle) → (TopologyByExample.PathPreconnectedSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.InjectivelyPathConnectedSpace Circle := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace Circle)
  have h121 : TopologyByExample.PathPreconnectedSpace Circle := propLogic0 (TopologyByExample.InjectivelyPathConnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) fact40 h122
  exact h121

private theorem fact75 : PreconnectedSpace Circle := by
  have h123 : (TopologyByExample.PathPreconnectedSpace Circle) → (PreconnectedSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.PathPreconnectedSpace Circle := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace Circle)
  have h120 : PreconnectedSpace Circle := propLogic1 (PreconnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) fact74 h123
  exact h120

private theorem fact76 : TopologyByExample.LocalHomotopy.OpenPathComponents (Circle) := by
  have h125 : (TopologyByExample.PathPreconnectedSpace Circle) → (TopologyByExample.LocalHomotopy.OpenPathComponents (Circle)) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.PathPreconnectedSpace Circle := h1
    exact («conditional_rule.path-connected-implies-open-path-components» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents (Circle))
  have h124 : TopologyByExample.LocalHomotopy.OpenPathComponents (Circle) := propLogic1 (TopologyByExample.LocalHomotopy.OpenPathComponents (Circle)) (TopologyByExample.PathPreconnectedSpace Circle) fact74 h125
  exact h124

private theorem fact77 : CompactSpace Circle ∧ T2Space Circle ∧ PreconnectedSpace Circle := by
  have h127 : (CompactSpace Circle) → (T2Space Circle) → (PreconnectedSpace Circle) → (CompactSpace Circle ∧ T2Space Circle ∧ PreconnectedSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2 h3
    let : CompactSpace Circle := h1
    let : T2Space Circle := h2
    let : PreconnectedSpace Circle := h3
    exact («conditional_rule.conditions-imply-continuum-space» (X := X) : CompactSpace Circle ∧ T2Space Circle ∧ PreconnectedSpace Circle)
  have h126 : CompactSpace Circle ∧ T2Space Circle ∧ PreconnectedSpace Circle := propLogic20 (CompactSpace Circle) (PreconnectedSpace Circle) (CompactSpace Circle ∧ T2Space Circle ∧ PreconnectedSpace Circle) (T2Space Circle) fact0 fact12 fact75 h127
  exact h126

private theorem fact78 : TopologyByExample.LocallyMetrizableSpace Circle := by
  have h130 : (TopologicalSpace.MetrizableSpace Circle) → (TopologyByExample.LocallyMetrizableSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.MetrizableSpace Circle := h1
    exact («conditional_rule.metrizable-implies-locally-metrizable» (X := X) : TopologyByExample.LocallyMetrizableSpace Circle)
  have h129 : TopologyByExample.LocallyMetrizableSpace Circle := propLogic1 (TopologyByExample.LocallyMetrizableSpace Circle) (TopologicalSpace.MetrizableSpace Circle) fact7 h130
  exact h129

private theorem fact79 : TopologyByExample.LocallyPseudoMetrizableSpace Circle := by
  have h131 : (TopologyByExample.LocallyMetrizableSpace Circle) → (TopologyByExample.LocallyPseudoMetrizableSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.LocallyMetrizableSpace Circle := h1
    exact («conditional_rule.locally-metrizable-implies-locally-pseudometrizable» (X := X) : TopologyByExample.LocallyPseudoMetrizableSpace Circle)
  have h128 : TopologyByExample.LocallyPseudoMetrizableSpace Circle := propLogic0 (TopologyByExample.LocallyMetrizableSpace Circle) (TopologyByExample.LocallyPseudoMetrizableSpace Circle) fact78 h131
  exact h128

private theorem fact80 : TopologyByExample.SigmaLocallyFiniteNetwork Circle := by
  have h134 : (TopologyByExample.SigmaLocallyFiniteKNetwork Circle) → (TopologyByExample.SigmaLocallyFiniteNetwork Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteKNetwork Circle := h1
    exact («conditional_rule.sigma-locally-finite-k-network-implies-sigma-locally-finite-network» (X := X) : TopologyByExample.SigmaLocallyFiniteNetwork Circle)
  have h133 : TopologyByExample.SigmaLocallyFiniteNetwork Circle := propLogic0 (TopologyByExample.SigmaLocallyFiniteKNetwork Circle) (TopologyByExample.SigmaLocallyFiniteNetwork Circle) fact20 h134
  exact h133

private theorem fact81 : (RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.SigmaLocallyFiniteNetwork Circle := by
  have h135 : (RegularSpace Circle ∧ T2Space Circle) → (TopologyByExample.SigmaLocallyFiniteNetwork Circle) → ((RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.SigmaLocallyFiniteNetwork Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.SigmaLocallyFiniteNetwork Circle := h2
    exact («conditional_rule.regular-hausdorff-sigma-locally-finite-network-implies-sigma-space» (X := X) (h1 := h1) : (RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.SigmaLocallyFiniteNetwork Circle)
  have h132 : (RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.SigmaLocallyFiniteNetwork Circle := propLogic21 (RegularSpace Circle ∧ T2Space Circle) (TopologyByExample.SigmaLocallyFiniteNetwork Circle) ((RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.SigmaLocallyFiniteNetwork Circle) fact18 fact80 h135
  exact h132

private theorem fact82 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine

private theorem fact83 : ¬(Subsingleton Circle) := by
  have h137 : (Subsingleton Circle) → (TopologyByExample.EmbeddableInRealLine Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : Subsingleton Circle := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.embeddable-in-real-line.True» (X := X) : TopologyByExample.EmbeddableInRealLine Circle)
  have h136 : ¬(Subsingleton Circle) := propLogic4 (TopologyByExample.EmbeddableInRealLine Circle) (Subsingleton Circle) fact82 h137
  exact h136

private theorem fact84 : TopologyByExample.EberleinCompactSpace Circle := by
  have h140 : (CompactSpace Circle) → (TopologicalSpace.MetrizableSpace Circle) → (TopologyByExample.EberleinCompactSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : CompactSpace Circle := h1
    let : TopologicalSpace.MetrizableSpace Circle := h2
    exact («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := X) : TopologyByExample.EberleinCompactSpace Circle)
  have h139 : TopologyByExample.EberleinCompactSpace Circle := propLogic5 (CompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) fact0 fact7 h140
  exact h139

private theorem fact85 : TopologyByExample.CorsonCompactSpace Circle := by
  have h141 : (TopologyByExample.EberleinCompactSpace Circle) → (TopologyByExample.CorsonCompactSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.EberleinCompactSpace Circle := h1
    exact («conditional_rule.eberlein-compact-implies-corson-compact» (X := X) : TopologyByExample.CorsonCompactSpace Circle)
  have h138 : TopologyByExample.CorsonCompactSpace Circle := propLogic1 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) fact84 h141
  exact h138

private theorem fact86 : FirstCountableTopology Circle := by
  have h144 : (TopologicalSpace.MetrizableSpace Circle) → (FirstCountableTopology Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.MetrizableSpace Circle := h1
    exact («conditional_rule.metrizable-implies-first-countable» (X := X) : FirstCountableTopology Circle)
  have h143 : FirstCountableTopology Circle := propLogic1 (FirstCountableTopology Circle) (TopologicalSpace.MetrizableSpace Circle) fact7 h144
  exact h143

private theorem fact87 : TopologyByExample.RadialMore.Weak Circle := by
  have h145 : (FirstCountableTopology Circle) → (TopologyByExample.RadialMore.Weak Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : FirstCountableTopology Circle := h1
    exact («conditional_rule.first-countable-implies-weakly-first-countable» (X := X) : TopologyByExample.RadialMore.Weak Circle)
  have h142 : TopologyByExample.RadialMore.Weak Circle := propLogic0 (FirstCountableTopology Circle) (TopologyByExample.RadialMore.Weak Circle) fact86 h145
  exact h142

private theorem fact88 : ¬(TotallySeparatedSpace Circle) := by
  have h147 : (TotallySeparatedSpace Circle) → (TotallyDisconnectedSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TotallySeparatedSpace Circle := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace Circle)
  have h146 : ¬(TotallySeparatedSpace Circle) := propLogic4 (TotallyDisconnectedSpace Circle) (TotallySeparatedSpace Circle) fact72 h147
  exact h146

private theorem fact89 : (RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.CountableNetwork Circle := by
  have h149 : (RegularSpace Circle ∧ T2Space Circle) → (TopologyByExample.CountableNetwork Circle) → ((RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.CountableNetwork Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.CountableNetwork Circle := h2
    exact («conditional_rule.regular-hausdorff-countable-network-implies-cosmic» (X := X) (h1 := h1) : (RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.CountableNetwork Circle)
  have h148 : (RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.CountableNetwork Circle := propLogic7 ((RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.CountableNetwork Circle) (TopologyByExample.CountableNetwork Circle) (RegularSpace Circle ∧ T2Space Circle) fact18 fact50 h149
  exact h148

private theorem fact90 : CompactlyCoherentSpace Circle := by
  have h152 : (TopologyByExample.CompactTests.KOmega false Circle) → (CompactlyCoherentSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    exact («conditional_rule.k-omega-1-space-implies-k1-space» (X := X) (h1 := h1) : CompactlyCoherentSpace Circle)
  have h151 : CompactlyCoherentSpace Circle := propLogic0 (TopologyByExample.CompactTests.KOmega false Circle) (CompactlyCoherentSpace Circle) fact10 h152
  exact h151

private theorem fact91 : TopologyByExample.CompactTests.KThree Circle := by
  have h153 : (CompactlyCoherentSpace Circle) → (TopologyByExample.CompactTests.KOneHausdorff Circle) → (TopologyByExample.CompactTests.KThree Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : CompactlyCoherentSpace Circle := h1
    let : TopologyByExample.CompactTests.KOneHausdorff Circle := h2
    exact («conditional_rule.k1-space-k1-hausdorff-implies-k3-space» (X := X) : TopologyByExample.CompactTests.KThree Circle)
  have h150 : TopologyByExample.CompactTests.KThree Circle := propLogic9 (TopologyByExample.CompactTests.KOneHausdorff Circle) (CompactlyCoherentSpace Circle) (TopologyByExample.CompactTests.KThree Circle) fact90 fact22 h153
  exact h150

private theorem fact92 : CountablyCompactSpace Circle := by
  have h156 : (CompactSpace Circle) → (CountablyCompactSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : CompactSpace Circle := h1
    exact («conditional_rule.compact-implies-countably-compact» (X := X) : CountablyCompactSpace Circle)
  have h155 : CountablyCompactSpace Circle := propLogic0 (CompactSpace Circle) (CountablyCompactSpace Circle) fact0 h156
  exact h155

private theorem fact93 : ∀ s : Set Circle, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h157 : (CountablyCompactSpace Circle) → (∀ s : Set Circle, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : CountablyCompactSpace Circle := h1
    exact («conditional_rule.countably-compact-implies-limit-point-compact» (X := X) : ∀ s : Set Circle, s.Infinite → ∃ x, AccPt x (𝓟 s))
  have h154 : ∀ s : Set Circle, s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogic0 (CountablyCompactSpace Circle) (∀ s : Set Circle, s.Infinite → ∃ x, AccPt x (𝓟 s)) fact92 h157
  exact h154

private theorem fact94 : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have h159 : (CompactSpace Circle) → (TopologyByExample.AdmitsTopologicalGroupStructure Circle) → (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : CompactSpace Circle := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure Circle := h2
    exact («conditional_rule.compact-admits-group-implies-ccc» (X := X) : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h158 : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := propLogic9 (TopologyByExample.AdmitsTopologicalGroupStructure Circle) (CompactSpace Circle) (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) fact0 fact9 h159
  exact h158

private theorem fact95 : TopologicalSpace.PseudoMetrizableSpace Circle := by
  have h161 : (TopologicalSpace.MetrizableSpace Circle) → (TopologicalSpace.PseudoMetrizableSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.MetrizableSpace Circle := h1
    exact («conditional_rule.metrizable-implies-pseudometrizable» (X := X) : TopologicalSpace.PseudoMetrizableSpace Circle)
  have h160 : TopologicalSpace.PseudoMetrizableSpace Circle := propLogic0 (TopologicalSpace.MetrizableSpace Circle) (TopologicalSpace.PseudoMetrizableSpace Circle) fact7 h161
  exact h160

private theorem fact96 : LindelofSpace Circle := by
  have h164 : (SigmaCompactSpace Circle) → (LindelofSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : SigmaCompactSpace Circle := h1
    exact («conditional_rule.sigma-compact-implies-lindelof» (X := X) : LindelofSpace Circle)
  have h163 : LindelofSpace Circle := propLogic1 (LindelofSpace Circle) (SigmaCompactSpace Circle) fact1 h164
  exact h163

private theorem fact97 : ∀ s : Set Circle, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  have h165 : (LindelofSpace Circle) → (∀ s : Set Circle, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : LindelofSpace Circle := h1
    exact («conditional_rule.lindelof-implies-countable-extent» (X := X) : ∀ s : Set Circle, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  have h162 : ∀ s : Set Circle, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := propLogic1 (∀ s : Set Circle, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (LindelofSpace Circle) fact96 h165
  exact h162

private theorem fact98 : T1Space Circle := by
  have h167 : (T2Space Circle) → (T1Space Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : T2Space Circle := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space Circle)
  have h166 : T1Space Circle := propLogic1 (T1Space Circle) (T2Space Circle) fact12 h167
  exact h166

private theorem fact99 : TopologyByExample.CountablePiCharacter Circle := by
  have h169 : (FirstCountableTopology Circle) → (TopologyByExample.CountablePiCharacter Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : FirstCountableTopology Circle := h1
    exact («conditional_rule.first-countable-implies-countable-pi-character» (X := X) : TopologyByExample.CountablePiCharacter Circle)
  have h168 : TopologyByExample.CountablePiCharacter Circle := propLogic1 (TopologyByExample.CountablePiCharacter Circle) (FirstCountableTopology Circle) fact86 h169
  exact h168

private theorem fact100 : TopologyByExample.CountablePiWeight Circle := by
  have h171 : (SecondCountableTopology Circle) → (TopologyByExample.CountablePiWeight Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : SecondCountableTopology Circle := h1
    exact («conditional_rule.second-countable-implies-countable-pi-weight» (X := X) : TopologyByExample.CountablePiWeight Circle)
  have h170 : TopologyByExample.CountablePiWeight Circle := propLogic1 (TopologyByExample.CountablePiWeight Circle) (SecondCountableTopology Circle) fact33 h171
  exact h170

private theorem fact101 : TopologyByExample.DieudonneCompleteSpace Circle := by
  have h173 : (TopologicalSpace.IsCompletelyMetrizableSpace Circle) → (TopologyByExample.DieudonneCompleteSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace Circle := h1
    exact («conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := X) : TopologyByExample.DieudonneCompleteSpace Circle)
  have h172 : TopologyByExample.DieudonneCompleteSpace Circle := propLogic0 (TopologicalSpace.IsCompletelyMetrizableSpace Circle) (TopologyByExample.DieudonneCompleteSpace Circle) fact69 h173
  exact h172

private theorem fact102 : TopologyByExample.CountablyParacompactSpace Circle := by
  have h175 : (PerfectlyNormalSpace Circle) → (TopologyByExample.CountablyParacompactSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : PerfectlyNormalSpace Circle := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace Circle)
  have h174 : TopologyByExample.CountablyParacompactSpace Circle := propLogic1 (TopologyByExample.CountablyParacompactSpace Circle) (PerfectlyNormalSpace Circle) fact8 h175
  exact h174

private theorem fact103 : TopologyByExample.Develop.Developable Circle := by
  have h177 : (TopologicalSpace.MetrizableSpace Circle) → (TopologyByExample.Develop.Developable Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.MetrizableSpace Circle := h1
    exact («conditional_rule.metrizable-implies-developable» (X := X) : TopologyByExample.Develop.Developable Circle)
  have h176 : TopologyByExample.Develop.Developable Circle := propLogic1 (TopologyByExample.Develop.Developable Circle) (TopologicalSpace.MetrizableSpace Circle) fact7 h177
  exact h176

private theorem fact104 : ∀ s : Set Circle, s.Countable → IsCompact (closure s) := by
  have h179 : (CompactSpace Circle) → (∀ s : Set Circle, s.Countable → IsCompact (closure s)) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : CompactSpace Circle := h1
    exact («conditional_rule.compact-implies-omega-bounded» (X := X) : ∀ s : Set Circle, s.Countable → IsCompact (closure s))
  have h178 : ∀ s : Set Circle, s.Countable → IsCompact (closure s) := propLogic0 (CompactSpace Circle) (∀ s : Set Circle, s.Countable → IsCompact (closure s)) fact0 h179
  exact h178

private theorem fact105 : TopologyByExample.PseudocompactSpace Circle := by
  have h181 : (CountablyCompactSpace Circle) → (TopologyByExample.PseudocompactSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : CountablyCompactSpace Circle := h1
    exact («conditional_rule.countably-compact-implies-pseudocompact» (X := X) : TopologyByExample.PseudocompactSpace Circle)
  have h180 : TopologyByExample.PseudocompactSpace Circle := propLogic0 (CountablyCompactSpace Circle) (TopologyByExample.PseudocompactSpace Circle) fact92 h181
  exact h180

private theorem fact106 : TopologyByExample.DyadicSpace Circle := by
  have h183 : (CompactSpace Circle) → (TopologicalSpace.MetrizableSpace Circle) → (TopologyByExample.DyadicSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : CompactSpace Circle := h1
    let : TopologicalSpace.MetrizableSpace Circle := h2
    exact («conditional_rule.compact-metrizable-implies-dyadic» (X := X) : TopologyByExample.DyadicSpace Circle)
  have h182 : TopologyByExample.DyadicSpace Circle := propLogic5 (CompactSpace Circle) (TopologyByExample.DyadicSpace Circle) (TopologicalSpace.MetrizableSpace Circle) fact0 fact7 h183
  exact h182

private theorem fact107 : ¬(Finite (TopologicalSpace.Opens Circle)) := by
  have h185 : (Finite (TopologicalSpace.Opens Circle)) → (T0Space Circle) → (Finite Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : T0Space Circle := h2
    exact («conditional_rule.finitely-many-open-sets-t0-implies-finite» (X := X) (h1 := h1) : Finite Circle)
  have h184 : ¬(Finite (TopologicalSpace.Opens Circle)) := propLogic17 (Finite Circle) (Finite (TopologicalSpace.Opens Circle)) (T0Space Circle) fact47 fact44 h185
  exact h184

private theorem fact108 : TopologyByExample.ArcConnectedSpace Circle := by
  have h187 : (TopologyByExample.InjectivelyPathConnectedSpace Circle) → (T2Space Circle) → (TopologyByExample.ArcConnectedSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.InjectivelyPathConnectedSpace Circle := h1
    let : T2Space Circle := h2
    exact («conditional_rule.arc-connected-t2-implies-embedded-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace Circle)
  have h186 : TopologyByExample.ArcConnectedSpace Circle := propLogic5 (TopologyByExample.InjectivelyPathConnectedSpace Circle) (TopologyByExample.ArcConnectedSpace Circle) (T2Space Circle) fact40 fact12 h187
  exact h186

private theorem fact109 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) := by
  have h189 : (TopologyByExample.FiniteHomeomorphismGroup Circle) → (TopologyByExample.TorsionHomeomorphismGroup Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup Circle := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup Circle)
  have h188 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) := propLogic11 (TopologyByExample.FiniteHomeomorphismGroup Circle) (TopologyByExample.TorsionHomeomorphismGroup Circle) fact65 h189
  exact h188

private theorem fact110 : ¬(IsEmpty Circle) := by
  have h192 : (IsEmpty Circle) → (Subsingleton Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : IsEmpty Circle := h1
    exact («conditional_rule.empty-implies-subsingleton» (X := X) : Subsingleton Circle)
  have h191 : ¬(IsEmpty Circle) := propLogic11 (IsEmpty Circle) (Subsingleton Circle) fact83 h192
  exact h191

private theorem fact111 : ¬(TopologyByExample.FiniteFundamentalGroupSpace Circle) := TopologyByExample.CWManifolds.circle_not_finiteFundamentalGroup

private theorem fact112 : ¬(SimplyConnectedSpace Circle) := by
  have h194 : (SimplyConnectedSpace Circle) → (TopologyByExample.FiniteFundamentalGroupSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : SimplyConnectedSpace Circle := h1
    exact («conditional_rule.simply-connected-implies-finite-fundamental-group» (X := X) : TopologyByExample.FiniteFundamentalGroupSpace Circle)
  have h193 : ¬(SimplyConnectedSpace Circle) := propLogic4 (TopologyByExample.FiniteFundamentalGroupSpace Circle) (SimplyConnectedSpace Circle) fact111 h194
  exact h193

private theorem fact113 : ¬(IsEmpty Circle ∨ SimplyConnectedSpace Circle) := by
  have h195 : (IsEmpty Circle ∨ SimplyConnectedSpace Circle) → (¬(IsEmpty Circle)) → (SimplyConnectedSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    exact («conditional_rule.nonempty-unique-path-class-implies-simply-connected» (X := X) (h1 := h1) (h2 := h2) : SimplyConnectedSpace Circle)
  have h190 : ¬(IsEmpty Circle ∨ SimplyConnectedSpace Circle) := propLogic22 (IsEmpty Circle) (SimplyConnectedSpace Circle) (IsEmpty Circle ∨ SimplyConnectedSpace Circle) fact110 fact112 h195
  exact h190

private theorem fact114 : TopologyByExample.EmbedsInWGroup Circle := by
  have h197 : (TopologicalSpace.PseudoMetrizableSpace Circle) → (TopologyByExample.EmbedsInWGroup Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.PseudoMetrizableSpace Circle := h1
    exact («conditional_rule.pseudometrizable-implies-embeds-in-w-group» (X := X) : TopologyByExample.EmbedsInWGroup Circle)
  have h196 : TopologyByExample.EmbedsInWGroup Circle := propLogic1 (TopologyByExample.EmbedsInWGroup Circle) (TopologicalSpace.PseudoMetrizableSpace Circle) fact95 h197
  exact h196

private theorem fact115 : TopologyByExample.Develop.Semi Circle := by
  have h200 : (TopologyByExample.Develop.Developable Circle) → (T1Space Circle) → (TopologyByExample.Develop.Semi Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.Develop.Developable Circle := h1
    let : T1Space Circle := h2
    exact («conditional_rule.developable-t1-implies-semimetrizable» (X := X) : TopologyByExample.Develop.Semi Circle)
  have h199 : TopologyByExample.Develop.Semi Circle := propLogic5 (TopologyByExample.Develop.Developable Circle) (TopologyByExample.Develop.Semi Circle) (T1Space Circle) fact103 fact98 h200
  exact h199

private theorem fact116 : TopologyByExample.Develop.Symmetrizable Circle := by
  have h201 : (TopologyByExample.Develop.Semi Circle) → (TopologyByExample.Develop.Symmetrizable Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.Develop.Semi Circle := h1
    exact («conditional_rule.semimetrizable-implies-symmetrizable» (X := X) : TopologyByExample.Develop.Symmetrizable Circle)
  have h198 : TopologyByExample.Develop.Symmetrizable Circle := propLogic0 (TopologyByExample.Develop.Semi Circle) (TopologyByExample.Develop.Symmetrizable Circle) fact115 h201
  exact h198

private theorem fact117 : NormalSpace Circle := by
  have h205 : (CompactSpace Circle) → (T2Space Circle) → (NormalSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : CompactSpace Circle := h1
    let : T2Space Circle := h2
    exact («conditional_rule.compact-t2-implies-normal» (X := X) : NormalSpace Circle)
  have h204 : NormalSpace Circle := propLogic5 (CompactSpace Circle) (NormalSpace Circle) (T2Space Circle) fact0 fact12 h205
  exact h204

private theorem fact118 : ¬(TopologyByExample.StronglyConnectedSpace Circle) := by
  have h206 : (NormalSpace Circle) → (TopologyByExample.StronglyConnectedSpace Circle) → (TopologyByExample.UltraconnectedSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : NormalSpace Circle := h1
    let : TopologyByExample.StronglyConnectedSpace Circle := h2
    exact («conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace Circle)
  have h203 : ¬(TopologyByExample.StronglyConnectedSpace Circle) := propLogic3 (NormalSpace Circle) (TopologyByExample.StronglyConnectedSpace Circle) (TopologyByExample.UltraconnectedSpace Circle) fact117 fact42 h206
  exact h203

private theorem fact119 : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence Circle) := by
  have h207 : (PreconnectedSpace Circle) → (TopologyByExample.CoverGames.Wins .point .one .sequence Circle) → (TopologyByExample.StronglyConnectedSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : PreconnectedSpace Circle := h1
    exact («conditional_rule.connected-rothberger-implies-strongly-connected» (X := X) (h2 := h2) : TopologyByExample.StronglyConnectedSpace Circle)
  have h202 : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence Circle) := propLogic3 (PreconnectedSpace Circle) (TopologyByExample.CoverGames.Wins .point .one .sequence Circle) (TopologyByExample.StronglyConnectedSpace Circle) fact75 fact118 h207
  exact h202

private theorem fact120 : FrechetUrysohnSpace Circle := by
  have h209 : (FirstCountableTopology Circle) → (FrechetUrysohnSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : FirstCountableTopology Circle := h1
    exact («conditional_rule.first-countable-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace Circle)
  have h208 : FrechetUrysohnSpace Circle := propLogic0 (FirstCountableTopology Circle) (FrechetUrysohnSpace Circle) fact86 h209
  exact h208

private theorem fact121 : TopologyByExample.KCSquare Circle := by
  have h211 : (T2Space Circle) → (TopologyByExample.KCSquare Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : T2Space Circle := h1
    exact («conditional_rule.t2-implies-kc-square» (X := X) : TopologyByExample.KCSquare Circle)
  have h210 : TopologyByExample.KCSquare Circle := propLogic1 (TopologyByExample.KCSquare Circle) (T2Space Circle) fact12 h211
  exact h210

private theorem fact122 : TopologyByExample.LocallyInjectivelyPathConnectedSpace Circle := TopologyByExample.locallyInjectivelyPathConnectedSpace_circle

private theorem fact123 : ¬(TopologyByExample.ScatteredSpace Circle) := by
  have h213 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace Circle) → (TopologyByExample.ScatteredSpace Circle) → (DiscreteTopology Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace Circle := h1
    let : TopologyByExample.ScatteredSpace Circle := h2
    exact («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := X) : DiscreteTopology Circle)
  have h212 : ¬(TopologyByExample.ScatteredSpace Circle) := propLogic23 (DiscreteTopology Circle) (TopologyByExample.LocallyInjectivelyPathConnectedSpace Circle) (TopologyByExample.ScatteredSpace Circle) fact122 fact58 h213
  exact h212

private theorem fact124 : ParacompactSpace Circle := by
  have h216 : (TopologicalSpace.MetrizableSpace Circle) → (ParacompactSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.MetrizableSpace Circle := h1
    exact («conditional_rule.metrizable-implies-paracompact» (X := X) : ParacompactSpace Circle)
  have h215 : ParacompactSpace Circle := propLogic0 (TopologicalSpace.MetrizableSpace Circle) (ParacompactSpace Circle) fact7 h216
  exact h215

private theorem fact125 : TopologyByExample.FullyT4Space Circle := by
  have h217 : (NormalSpace Circle) → (ParacompactSpace Circle) → (TopologyByExample.FullyT4Space Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : NormalSpace Circle := h1
    let : ParacompactSpace Circle := h2
    exact («conditional_rule.normal-paracompact-implies-fully-t4» (X := X) : TopologyByExample.FullyT4Space Circle)
  have h214 : TopologyByExample.FullyT4Space Circle := propLogic6 (TopologyByExample.FullyT4Space Circle) (NormalSpace Circle) (ParacompactSpace Circle) fact117 fact124 h217
  exact h214

private theorem fact126 : TopologyByExample.SubmetrizableSpace Circle := by
  have h220 : (TopologicalSpace.MetrizableSpace Circle) → (TopologyByExample.SubmetrizableSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.MetrizableSpace Circle := h1
    exact («conditional_rule.metrizable-implies-submetrizable» (X := X) : TopologyByExample.SubmetrizableSpace Circle)
  have h219 : TopologyByExample.SubmetrizableSpace Circle := propLogic0 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SubmetrizableSpace Circle) fact7 h220
  exact h219

private theorem fact127 : TopologyByExample.FunctionallyHausdorffSpace Circle := by
  have h221 : (TopologyByExample.SubmetrizableSpace Circle) → (TopologyByExample.FunctionallyHausdorffSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.SubmetrizableSpace Circle := h1
    exact («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace Circle)
  have h218 : TopologyByExample.FunctionallyHausdorffSpace Circle := propLogic1 (TopologyByExample.FunctionallyHausdorffSpace Circle) (TopologyByExample.SubmetrizableSpace Circle) fact126 h221
  exact h218

private theorem fact128 : ¬(TopologyByExample.SequentiallyDiscreteSpace Circle) := by
  have h223 : (TopologyByExample.SequentiallyDiscreteSpace Circle) → (TopologyByExample.TotallyPathDisconnectedSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.SequentiallyDiscreteSpace Circle := h1
    exact («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace Circle)
  have h222 : ¬(TopologyByExample.SequentiallyDiscreteSpace Circle) := propLogic11 (TopologyByExample.SequentiallyDiscreteSpace Circle) (TopologyByExample.TotallyPathDisconnectedSpace Circle) fact30 h223
  exact h222

private theorem fact129 : ∀ x : Circle, IsGδ ({x} : Set Circle) := by
  have h225 : (PerfectlyNormalSpace Circle) → (T1Space Circle) → (∀ x : Circle, IsGδ ({x} : Set Circle)) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : PerfectlyNormalSpace Circle := h1
    let : T1Space Circle := h2
    exact («conditional_rule.perfectly-normal-t1-implies-gdelta-points» (X := X) : ∀ x : Circle, IsGδ ({x} : Set Circle))
  have h224 : ∀ x : Circle, IsGδ ({x} : Set Circle) := propLogic6 (∀ x : Circle, IsGδ ({x} : Set Circle)) (PerfectlyNormalSpace Circle) (T1Space Circle) fact8 fact98 h225
  exact h224

private theorem fact130 : TopologyByExample.RadialMore.Pseudo Circle := by
  have h227 : (SequentialSpace Circle) → (TopologyByExample.RadialMore.Pseudo Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : SequentialSpace Circle := h1
    exact («conditional_rule.sequential-implies-pseudoradial» (X := X) : TopologyByExample.RadialMore.Pseudo Circle)
  have h226 : TopologyByExample.RadialMore.Pseudo Circle := propLogic1 (TopologyByExample.RadialMore.Pseudo Circle) (SequentialSpace Circle) fact51 h227
  exact h226

private theorem fact131 : TopologyByExample.GDeltaSpace Circle := by
  have h229 : (PerfectlyNormalSpace Circle) → (TopologyByExample.GDeltaSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : PerfectlyNormalSpace Circle := h1
    exact («conditional_rule.perfectly-normal-implies-gdelta-space» (X := X) : TopologyByExample.GDeltaSpace Circle)
  have h228 : TopologyByExample.GDeltaSpace Circle := propLogic1 (TopologyByExample.GDeltaSpace Circle) (PerfectlyNormalSpace Circle) fact8 h229
  exact h228

private theorem fact132 : TopologyByExample.HasClosedPoint Circle := by
  have h231 : Nonempty Circle := condition29
  have h232 : (T1Space Circle) → (TopologyByExample.HasClosedPoint Circle) := by
    clear * - h231
    let X : Type _ := Circle
    let : Nonempty Circle := h231
    intro h1
    let : T1Space Circle := h1
    exact («conditional_rule.t1-nonempty-implies-has-closed-point» (X := X) : TopologyByExample.HasClosedPoint Circle)
  have h230 : TopologyByExample.HasClosedPoint Circle := propLogic1 (TopologyByExample.HasClosedPoint Circle) (T1Space Circle) fact98 h232
  exact h230

private theorem fact133 : TopologyByExample.BihomogeneousSpace Circle := by
  have h235 : (TopologyByExample.AdmitsTopologicalGroupStructure Circle) → (TopologyByExample.BihomogeneousSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure Circle := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace Circle)
  have h234 : TopologyByExample.BihomogeneousSpace Circle := propLogic0 (TopologyByExample.AdmitsTopologicalGroupStructure Circle) (TopologyByExample.BihomogeneousSpace Circle) fact9 h235
  exact h234

private theorem fact134 : TopologyByExample.HomogeneousSpace Circle := by
  have h236 : (TopologyByExample.BihomogeneousSpace Circle) → (TopologyByExample.HomogeneousSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.BihomogeneousSpace Circle := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace Circle)
  have h233 : TopologyByExample.HomogeneousSpace Circle := propLogic0 (TopologyByExample.BihomogeneousSpace Circle) (TopologyByExample.HomogeneousSpace Circle) fact133 h236
  exact h233

private theorem fact135 : TopologyByExample.StronglyTwoHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_stronglyTwoHomogeneous

private theorem fact136 : ¬(TopologyByExample.AnticompactSpace Circle) := by
  have h239 : (TopologyByExample.AnticompactSpace Circle) → (CompactSpace Circle) → (Finite Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.AnticompactSpace Circle := h1
    let : CompactSpace Circle := h2
    exact («conditional_rule.anticompact-compact-implies-finite» (X := X) : Finite Circle)
  have h238 : ¬(TopologyByExample.AnticompactSpace Circle) := propLogic24 (TopologyByExample.AnticompactSpace Circle) (CompactSpace Circle) (Finite Circle) fact0 fact44 h239
  exact h238

private theorem fact137 : TopologyByExample.HasNontrivialConvergentSequence Circle := by
  have h240 : (FirstCountableTopology Circle) → (¬(TopologyByExample.HasNontrivialConvergentSequence Circle)) → (TopologyByExample.AnticompactSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : FirstCountableTopology Circle := h1
    exact («conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact» (X := X) (h2 := h2) : TopologyByExample.AnticompactSpace Circle)
  have h237 : TopologyByExample.HasNontrivialConvergentSequence Circle := propLogic25 (TopologyByExample.AnticompactSpace Circle) (FirstCountableTopology Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) fact86 fact136 h240
  exact h237

private theorem fact138 : LocallyConnectedSpace Circle := by
  have h243 : (TopologyByExample.CWComplexSpace Circle) → (LocallyConnectedSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.CWComplexSpace Circle := h1
    exact («conditional_rule.cw-complex-implies-locally-connected» (X := X) : LocallyConnectedSpace Circle)
  have h242 : LocallyConnectedSpace Circle := propLogic0 (TopologyByExample.CWComplexSpace Circle) (LocallyConnectedSpace Circle) fact31 h243
  exact h242

private theorem fact139 : TopologyByExample.LocalHomotopy.OpenComponents (Circle) := by
  have h244 : (LocallyConnectedSpace Circle) → (TopologyByExample.LocalHomotopy.OpenComponents (Circle)) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : LocallyConnectedSpace Circle := h1
    exact («conditional_rule.locally-connected-implies-open-components» (X := X) : TopologyByExample.LocalHomotopy.OpenComponents (Circle))
  have h241 : TopologyByExample.LocalHomotopy.OpenComponents (Circle) := propLogic0 (LocallyConnectedSpace Circle) (TopologyByExample.LocalHomotopy.OpenComponents (Circle)) fact138 h244
  exact h241

private theorem fact140 : HereditarilyLindelofSpace Circle := by
  have h246 : (SecondCountableTopology Circle) → (HereditarilyLindelofSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : SecondCountableTopology Circle := h1
    exact («conditional_rule.second-countable-implies-hereditarily-lindelof» (X := X) : HereditarilyLindelofSpace Circle)
  have h245 : HereditarilyLindelofSpace Circle := propLogic1 (HereditarilyLindelofSpace Circle) (SecondCountableTopology Circle) fact33 h246
  exact h245

private theorem fact141 : CompletelyRegularSpace Circle ∧ T2Space Circle := by
  have h249 : (CompletelyRegularSpace Circle) → (T2Space Circle) → (CompletelyRegularSpace Circle ∧ T2Space Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : CompletelyRegularSpace Circle := h1
    let : T2Space Circle := h2
    exact («conditional_rule.conditions-imply-tychonoff» (X := X) : CompletelyRegularSpace Circle ∧ T2Space Circle)
  have h248 : CompletelyRegularSpace Circle ∧ T2Space Circle := propLogic21 (CompletelyRegularSpace Circle) (T2Space Circle) (CompletelyRegularSpace Circle ∧ T2Space Circle) fact11 fact12 h249
  exact h248

private theorem fact142 : TopologyByExample.HereditarilyRealcompactSpace Circle := by
  have h250 : (HereditarilyLindelofSpace Circle) → (CompletelyRegularSpace Circle ∧ T2Space Circle) → (TopologyByExample.HereditarilyRealcompactSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : HereditarilyLindelofSpace Circle := h1
    exact («conditional_rule.hereditarily-lindelof-tychonoff-space-implies-hereditarily-realcompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyRealcompactSpace Circle)
  have h247 : TopologyByExample.HereditarilyRealcompactSpace Circle := propLogic5 (HereditarilyLindelofSpace Circle) (TopologyByExample.HereditarilyRealcompactSpace Circle) (CompletelyRegularSpace Circle ∧ T2Space Circle) fact140 fact141 h250
  exact h247

private theorem fact143 : TopologyByExample.HereditarilySeparableSpace Circle := by
  have h252 : (SecondCountableTopology Circle) → (TopologyByExample.HereditarilySeparableSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : SecondCountableTopology Circle := h1
    exact («conditional_rule.second-countable-implies-hereditarily-separable» (X := X) : TopologyByExample.HereditarilySeparableSpace Circle)
  have h251 : TopologyByExample.HereditarilySeparableSpace Circle := propLogic1 (TopologyByExample.HereditarilySeparableSpace Circle) (SecondCountableTopology Circle) fact33 h252
  exact h251

private theorem fact144 : SeqCompactSpace Circle := by
  have h254 : (SequentialSpace Circle) → (CountablyCompactSpace Circle) → (SeqCompactSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : SequentialSpace Circle := h1
    let : CountablyCompactSpace Circle := h2
    exact («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := X) : SeqCompactSpace Circle)
  have h253 : SeqCompactSpace Circle := propLogic9 (CountablyCompactSpace Circle) (SequentialSpace Circle) (SeqCompactSpace Circle) fact51 fact92 h254
  exact h253

private theorem fact145 : LocallyPathConnectedSpace Circle := by
  have h256 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace Circle) → (LocallyPathConnectedSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace Circle := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace Circle)
  have h255 : LocallyPathConnectedSpace Circle := propLogic0 (TopologyByExample.LocallyInjectivelyPathConnectedSpace Circle) (LocallyPathConnectedSpace Circle) fact122 h256
  exact h255

private theorem fact146 : TopologyByExample.Develop.Moore Circle := by
  have h258 : (RegularSpace Circle ∧ T2Space Circle) → (TopologyByExample.Develop.Developable Circle) → (TopologyByExample.Develop.Moore Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.Develop.Developable Circle := h2
    exact («conditional_rule.regular-hausdorff-developable-implies-moore-space» (X := X) (h1 := h1) : TopologyByExample.Develop.Moore Circle)
  have h257 : TopologyByExample.Develop.Moore Circle := propLogic26 (TopologyByExample.Develop.Developable Circle) (TopologyByExample.Develop.Moore Circle) (RegularSpace Circle ∧ T2Space Circle) fact18 fact103 h258
  exact h257

private theorem fact147 : TopologyByExample.StronglyKCSpace Circle := by
  have h260 : (TopologyByExample.SubmetrizableSpace Circle) → (TopologyByExample.StronglyKCSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.SubmetrizableSpace Circle := h1
    exact («conditional_rule.submetrizable-implies-strongly-kc» (X := X) : TopologyByExample.StronglyKCSpace Circle)
  have h259 : TopologyByExample.StronglyKCSpace Circle := propLogic1 (TopologyByExample.StronglyKCSpace Circle) (TopologyByExample.SubmetrizableSpace Circle) fact126 h260
  exact h259

private theorem fact148 : TopologyByExample.SeparableCompression Circle := by
  have h262 : (TopologyByExample.SubmetrizableSpace Circle) → (TopologicalSpace.SeparableSpace Circle) → (TopologyByExample.SeparableCompression Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.SubmetrizableSpace Circle := h1
    let : TopologicalSpace.SeparableSpace Circle := h2
    exact («conditional_rule.submetrizable-separable-implies-separable-compression» (X := X) : TopologyByExample.SeparableCompression Circle)
  have h261 : TopologyByExample.SeparableCompression Circle := propLogic26 (TopologicalSpace.SeparableSpace Circle) (TopologyByExample.SeparableCompression Circle) (TopologyByExample.SubmetrizableSpace Circle) fact126 fact32 h262
  exact h261

private theorem fact149 : ¬(TopologyByExample.LocallyCountableSpace Circle) := by
  have h264 : (TopologyByExample.LocallyCountableSpace Circle) → (LindelofSpace Circle) → (Countable Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.LocallyCountableSpace Circle := h1
    let : LindelofSpace Circle := h2
    exact («conditional_rule.locally-countable-lindelof-implies-countable» (X := X) : Countable Circle)
  have h263 : ¬(TopologyByExample.LocallyCountableSpace Circle) := propLogic27 (Countable Circle) (LindelofSpace Circle) (TopologyByExample.LocallyCountableSpace Circle) fact96 fact59 h264
  exact h263

private theorem fact150 : ¬(TopologyByExample.FSpace Circle) := by
  have h267 : (TopologyByExample.FSpace Circle) → (CompletelyRegularSpace Circle) → (T2Space Circle) → (¬(TopologyByExample.HasNontrivialConvergentSequence Circle)) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2 h3
    let : TopologyByExample.FSpace Circle := h1
    let : CompletelyRegularSpace Circle := h2
    let : T2Space Circle := h3
    exact («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := X) : ¬(TopologyByExample.HasNontrivialConvergentSequence Circle))
  have h266 : ¬(TopologyByExample.FSpace Circle) := propLogic28 (CompletelyRegularSpace Circle) (TopologyByExample.FSpace Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (T2Space Circle) fact11 fact12 fact137 h267
  exact h266

private theorem fact151 : ¬(TopologyByExample.ZeroSetFSpace Circle) := by
  have h268 : (TopologyByExample.ZeroSetFSpace Circle) → (TopologyByExample.FSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.ZeroSetFSpace Circle := h1
    exact («conditional_rule.zero-set-f-space-implies-f-space» (X := X) : TopologyByExample.FSpace Circle)
  have h265 : ¬(TopologyByExample.ZeroSetFSpace Circle) := propLogic4 (TopologyByExample.FSpace Circle) (TopologyByExample.ZeroSetFSpace Circle) fact150 h268
  exact h265

private theorem fact152 : PerfectlyNormalSpace Circle ∧ T1Space Circle := by
  have h270 : (PerfectlyNormalSpace Circle) → (T1Space Circle) → (PerfectlyNormalSpace Circle ∧ T1Space Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : PerfectlyNormalSpace Circle := h1
    let : T1Space Circle := h2
    exact («conditional_rule.conditions-imply-perfectly-normal-t1» (X := X) : PerfectlyNormalSpace Circle ∧ T1Space Circle)
  have h269 : PerfectlyNormalSpace Circle ∧ T1Space Circle := propLogic5 (PerfectlyNormalSpace Circle) (PerfectlyNormalSpace Circle ∧ T1Space Circle) (T1Space Circle) fact8 fact98 h270
  exact h269

private theorem fact153 : TopologicalSpace.SeparableSpace Circle ∧ TopologicalSpace.IsCompletelyMetrizableSpace Circle := by
  have h272 : (TopologicalSpace.SeparableSpace Circle) → (TopologicalSpace.IsCompletelyMetrizableSpace Circle) → (TopologicalSpace.SeparableSpace Circle ∧ TopologicalSpace.IsCompletelyMetrizableSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologicalSpace.SeparableSpace Circle := h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace Circle := h2
    exact («conditional_rule.conditions-imply-polish» (X := X) : TopologicalSpace.SeparableSpace Circle ∧ TopologicalSpace.IsCompletelyMetrizableSpace Circle)
  have h271 : TopologicalSpace.SeparableSpace Circle ∧ TopologicalSpace.IsCompletelyMetrizableSpace Circle := propLogic26 (TopologicalSpace.IsCompletelyMetrizableSpace Circle) (TopologicalSpace.SeparableSpace Circle ∧ TopologicalSpace.IsCompletelyMetrizableSpace Circle) (TopologicalSpace.SeparableSpace Circle) fact32 fact69 h272
  exact h271

private theorem fact154 : TopologyByExample.WSpace Circle := by
  have h274 : (FirstCountableTopology Circle) → (TopologyByExample.WSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : FirstCountableTopology Circle := h1
    exact («conditional_rule.first-countable-implies-w-space» (X := X) : TopologyByExample.WSpace Circle)
  have h273 : TopologyByExample.WSpace Circle := propLogic0 (FirstCountableTopology Circle) (TopologyByExample.WSpace Circle) fact86 h274
  exact h273

private theorem fact155 : NormalSpace Circle ∧ T2Space Circle := by
  have h276 : (NormalSpace Circle) → (T2Space Circle) → (NormalSpace Circle ∧ T2Space Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : NormalSpace Circle := h1
    let : T2Space Circle := h2
    exact («conditional_rule.conditions-imply-normal-hausdorff» (X := X) : NormalSpace Circle ∧ T2Space Circle)
  have h275 : NormalSpace Circle ∧ T2Space Circle := propLogic5 (NormalSpace Circle) (NormalSpace Circle ∧ T2Space Circle) (T2Space Circle) fact117 fact12 h276
  exact h275

private theorem fact156 : R0Space Circle := by
  have h278 : (RegularSpace Circle) → (R0Space Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : RegularSpace Circle := h1
    exact («conditional_rule.regular-implies-r0» (X := X) : R0Space Circle)
  have h277 : R0Space Circle := propLogic1 (R0Space Circle) (RegularSpace Circle) fact17 h278
  exact h277

private theorem fact157 : TopologyByExample.TDSpace Circle := by
  have h281 : (T1Space Circle) → (TopologyByExample.TDSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : T1Space Circle := h1
    exact («conditional_rule.t1-implies-t-d» (X := X) : TopologyByExample.TDSpace Circle)
  have h280 : TopologyByExample.TDSpace Circle := propLogic1 (TopologyByExample.TDSpace Circle) (T1Space Circle) fact98 h281
  exact h280

private theorem fact158 : ¬(AlexandrovDiscrete Circle) := by
  have h283 : (AlexandrovDiscrete Circle) → (T1Space Circle) → (DiscreteTopology Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : AlexandrovDiscrete Circle := h1
    let : T1Space Circle := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology Circle)
  have h282 : ¬(AlexandrovDiscrete Circle) := propLogic29 (AlexandrovDiscrete Circle) (DiscreteTopology Circle) (T1Space Circle) fact98 fact58 h283
  exact h282

private theorem fact159 : ¬(TopologyByExample.ScottTopologySpace Circle) := by
  have h284 : (TopologyByExample.TDSpace Circle) → (TopologyByExample.ScottTopologySpace Circle) → (AlexandrovDiscrete Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.TDSpace Circle := h1
    let : TopologyByExample.ScottTopologySpace Circle := h2
    exact («conditional_rule.t-d-scott-implies-alexandrov» (X := X) : AlexandrovDiscrete Circle)
  have h279 : ¬(TopologyByExample.ScottTopologySpace Circle) := propLogic30 (AlexandrovDiscrete Circle) (TopologyByExample.ScottTopologySpace Circle) (TopologyByExample.TDSpace Circle) fact157 fact158 h284
  exact h279

private theorem fact160 : SigmaCompactSpace Circle ∧ WeaklyLocallyCompactSpace Circle := by
  have h286 : (SigmaCompactSpace Circle) → (WeaklyLocallyCompactSpace Circle) → (SigmaCompactSpace Circle ∧ WeaklyLocallyCompactSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : SigmaCompactSpace Circle := h1
    let : WeaklyLocallyCompactSpace Circle := h2
    exact («conditional_rule.sigma-compact-weakly-locally-compact-implies-sigma-locally-compact» (X := X) : SigmaCompactSpace Circle ∧ WeaklyLocallyCompactSpace Circle)
  have h285 : SigmaCompactSpace Circle ∧ WeaklyLocallyCompactSpace Circle := propLogic5 (SigmaCompactSpace Circle) (SigmaCompactSpace Circle ∧ WeaklyLocallyCompactSpace Circle) (WeaklyLocallyCompactSpace Circle) fact1 fact26 h286
  exact h285

private theorem fact161 : TopologyByExample.ProximalSpace Circle := by
  have h288 : (TopologicalSpace.PseudoMetrizableSpace Circle) → (TopologyByExample.ProximalSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.PseudoMetrizableSpace Circle := h1
    exact («conditional_rule.pseudometrizable-implies-proximal» (X := X) : TopologyByExample.ProximalSpace Circle)
  have h287 : TopologyByExample.ProximalSpace Circle := propLogic1 (TopologyByExample.ProximalSpace Circle) (TopologicalSpace.PseudoMetrizableSpace Circle) fact95 h288
  exact h287

private theorem fact162 : TopologyByExample.LocalModels.Manifold false Circle := by
  have h290 : (TopologyByExample.LocalModels.Fixed false Circle) → (T2Space Circle) → (SecondCountableTopology Circle) → (TopologyByExample.LocalModels.Manifold false Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2 h3
    let : T2Space Circle := h2
    let : SecondCountableTopology Circle := h3
    exact («conditional_rule.locally-n-euclidean-t2-second-countable-implies-topological-manifold» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Manifold false Circle)
  have h289 : TopologyByExample.LocalModels.Manifold false Circle := propLogic31 (TopologyByExample.LocalModels.Fixed false Circle) (SecondCountableTopology Circle) (T2Space Circle) (TopologyByExample.LocalModels.Manifold false Circle) fact6 fact12 fact33 h290
  exact h289

private theorem fact163 : TopologyByExample.WeaklyLindelofSpace Circle := by
  have h292 : (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (TopologyByExample.WeaklyLindelofSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    exact («conditional_rule.countable-chain-condition-implies-weakly-lindelof» (X := X) (h1 := h1) : TopologyByExample.WeaklyLindelofSpace Circle)
  have h291 : TopologyByExample.WeaklyLindelofSpace Circle := propLogic0 (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.WeaklyLindelofSpace Circle) fact94 h292
  exact h291

private theorem fact164 : TopologyByExample.RealcompactSpace Circle := by
  have h294 : (CompactSpace Circle) → (T2Space Circle) → (TopologyByExample.RealcompactSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : CompactSpace Circle := h1
    let : T2Space Circle := h2
    exact («conditional_rule.compact-hausdorff-implies-realcompact» (X := X) : TopologyByExample.RealcompactSpace Circle)
  have h293 : TopologyByExample.RealcompactSpace Circle := propLogic5 (CompactSpace Circle) (TopologyByExample.RealcompactSpace Circle) (T2Space Circle) fact0 fact12 h294
  exact h293

private theorem fact165 : TopologyByExample.ShrinkingSpace Circle := by
  have h296 : (NormalSpace Circle) → (ParacompactSpace Circle) → (TopologyByExample.ShrinkingSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : NormalSpace Circle := h1
    let : ParacompactSpace Circle := h2
    exact («conditional_rule.normal-paracompact-implies-shrinking» (X := X) : TopologyByExample.ShrinkingSpace Circle)
  have h295 : TopologyByExample.ShrinkingSpace Circle := propLogic21 (NormalSpace Circle) (ParacompactSpace Circle) (TopologyByExample.ShrinkingSpace Circle) fact117 fact124 h296
  exact h295

private theorem fact166 : TopologyByExample.RadialMore.SigmaConnected Circle := by
  have h298 : (TopologyByExample.PathPreconnectedSpace Circle) → (TopologyByExample.RadialMore.SigmaConnected Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.PathPreconnectedSpace Circle := h1
    exact («conditional_rule.path-connected-implies-sigma-connected» (X := X) : TopologyByExample.RadialMore.SigmaConnected Circle)
  have h297 : TopologyByExample.RadialMore.SigmaConnected Circle := propLogic0 (TopologyByExample.PathPreconnectedSpace Circle) (TopologyByExample.RadialMore.SigmaConnected Circle) fact74 h298
  exact h297

private theorem fact167 : ¬(TopologyByExample.TrivialFirstHomologySpace Circle) := TopologyByExample.CWManifolds.circle_not_trivialFirstHomology

private theorem fact168 : ¬(TopologyByExample.AbelianHomeomorphismGroup Circle) := by
  have h300 : (TopologyByExample.BihomogeneousSpace Circle) → (TopologyByExample.AbelianHomeomorphismGroup Circle) → (TopologyByExample.TorsionHomeomorphismGroup Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace Circle := h1
    let : TopologyByExample.AbelianHomeomorphismGroup Circle := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup Circle)
  have h299 : ¬(TopologyByExample.AbelianHomeomorphismGroup Circle) := propLogic13 (TopologyByExample.AbelianHomeomorphismGroup Circle) (TopologyByExample.BihomogeneousSpace Circle) (TopologyByExample.TorsionHomeomorphismGroup Circle) fact133 fact65 h300
  exact h299

private theorem fact169 : ¬(PrespectralSpace Circle) := by
  have h303 : (PrespectralSpace Circle) → (RegularSpace Circle) → (ZeroDimensionalSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : PrespectralSpace Circle := h1
    let : RegularSpace Circle := h2
    exact («conditional_rule.compact-open-basis-regular-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace Circle)
  have h302 : ¬(PrespectralSpace Circle) := propLogic24 (PrespectralSpace Circle) (RegularSpace Circle) (ZeroDimensionalSpace Circle) fact17 fact14 h303
  exact h302

private theorem fact170 : ¬(TopologyByExample.BSpace Circle) := by
  have h304 : (TopologyByExample.BSpace Circle) → (PrespectralSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.BSpace Circle := h1
    exact («conditional_rule.b-space-implies-compact-open-basis» (X := X) : PrespectralSpace Circle)
  have h301 : ¬(TopologyByExample.BSpace Circle) := propLogic11 (TopologyByExample.BSpace Circle) (PrespectralSpace Circle) fact169 h304
  exact h301

private theorem fact171 : ¬(TopologyByExample.FixedPointProperty Circle) := by
  have h306 : (TopologyByExample.AdmitsTopologicalGroupStructure Circle) → (TopologyByExample.FixedPointProperty Circle) → (Subsingleton Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.AdmitsTopologicalGroupStructure Circle := h1
    let : TopologyByExample.FixedPointProperty Circle := h2
    exact («conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := X) : Subsingleton Circle)
  have h305 : ¬(TopologyByExample.FixedPointProperty Circle) := propLogic3 (TopologyByExample.AdmitsTopologicalGroupStructure Circle) (TopologyByExample.FixedPointProperty Circle) (Subsingleton Circle) fact9 fact83 h306
  exact h305

private theorem fact172 : ¬(PreirreducibleSpace Circle) := by
  have h308 : (PreirreducibleSpace Circle) → (T2Space Circle) → (Subsingleton Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : PreirreducibleSpace Circle := h1
    let : T2Space Circle := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton Circle)
  have h307 : ¬(PreirreducibleSpace Circle) := propLogic29 (PreirreducibleSpace Circle) (Subsingleton Circle) (T2Space Circle) fact12 fact83 h308
  exact h307

private theorem fact173 : TopologyByExample.FiniteDimensionalSpace Circle := by
  have h311 : (TopologyByExample.DimAtMostOneSpace Circle) → (TopologyByExample.FiniteDimensionalSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologyByExample.DimAtMostOneSpace Circle := h1
    exact («conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := X) : TopologyByExample.FiniteDimensionalSpace Circle)
  have h310 : TopologyByExample.FiniteDimensionalSpace Circle := propLogic0 (TopologyByExample.DimAtMostOneSpace Circle) (TopologyByExample.FiniteDimensionalSpace Circle) fact56 h311
  exact h310

private theorem fact174 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle := by
  have h312 : (NormalSpace Circle) → (TopologyByExample.FiniteDimensionalSpace Circle) → (TopologyByExample.WeaklyInfiniteDimensionalSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : NormalSpace Circle := h1
    let : TopologyByExample.FiniteDimensionalSpace Circle := h2
    exact («conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := X) : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle)
  have h309 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle := propLogic9 (TopologyByExample.FiniteDimensionalSpace Circle) (NormalSpace Circle) (TopologyByExample.WeaklyInfiniteDimensionalSpace Circle) fact117 fact173 h312
  exact h309

private theorem fact175 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace

private theorem fact176 : RegularSpace unitInterval := by
  have h316 : (TopologicalSpace.MetrizableSpace unitInterval) → (RegularSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologicalSpace.MetrizableSpace unitInterval := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace unitInterval)
  have h315 : RegularSpace unitInterval := propLogic0 (TopologicalSpace.MetrizableSpace unitInterval) (RegularSpace unitInterval) fact175 h316
  exact h315

private theorem fact177 : T2Space unitInterval := by
  have h318 : (TopologicalSpace.MetrizableSpace unitInterval) → (T2Space unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologicalSpace.MetrizableSpace unitInterval := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space unitInterval)
  have h317 : T2Space unitInterval := propLogic0 (TopologicalSpace.MetrizableSpace unitInterval) (T2Space unitInterval) fact175 h318
  exact h317

private theorem fact178 : RegularSpace unitInterval ∧ T2Space unitInterval := by
  have h319 : (RegularSpace unitInterval) → (T2Space unitInterval) → (RegularSpace unitInterval ∧ T2Space unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : RegularSpace unitInterval := h1
    let : T2Space unitInterval := h2
    exact («conditional_rule.conditions-imply-regular-hausdorff» (X := X) : RegularSpace unitInterval ∧ T2Space unitInterval)
  have h314 : RegularSpace unitInterval ∧ T2Space unitInterval := propLogic5 (RegularSpace unitInterval) (RegularSpace unitInterval ∧ T2Space unitInterval) (T2Space unitInterval) fact176 fact177 h319
  exact h314

private theorem fact179 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine

private theorem fact180 : SecondCountableTopology unitInterval := by
  have h322 : (TopologyByExample.EmbeddableInRealLine unitInterval) → (SecondCountableTopology unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.EmbeddableInRealLine unitInterval := h1
    exact («conditional_rule.embeddable-in-real-line-implies-second-countable» (X := X) : SecondCountableTopology unitInterval)
  have h321 : SecondCountableTopology unitInterval := propLogic0 (TopologyByExample.EmbeddableInRealLine unitInterval) (SecondCountableTopology unitInterval) fact179 h322
  exact h321

private theorem fact181 : TopologyByExample.CountableKNetwork unitInterval := by
  have h323 : (SecondCountableTopology unitInterval) → (TopologyByExample.CountableKNetwork unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : SecondCountableTopology unitInterval := h1
    exact («conditional_rule.second-countable-implies-countable-k-network» (X := X) : TopologyByExample.CountableKNetwork unitInterval)
  have h320 : TopologyByExample.CountableKNetwork unitInterval := propLogic1 (TopologyByExample.CountableKNetwork unitInterval) (SecondCountableTopology unitInterval) fact180 h323
  exact h320

private theorem fact182 : (RegularSpace unitInterval ∧ T2Space unitInterval) ∧ TopologyByExample.CountableKNetwork unitInterval := by
  have h324 : (RegularSpace unitInterval ∧ T2Space unitInterval) → (TopologyByExample.CountableKNetwork unitInterval) → ((RegularSpace unitInterval ∧ T2Space unitInterval) ∧ TopologyByExample.CountableKNetwork unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : TopologyByExample.CountableKNetwork unitInterval := h2
    exact («conditional_rule.regular-hausdorff-countable-k-network-implies-aleph-zero-space» (X := X) (h1 := h1) : (RegularSpace unitInterval ∧ T2Space unitInterval) ∧ TopologyByExample.CountableKNetwork unitInterval)
  have h313 : (RegularSpace unitInterval ∧ T2Space unitInterval) ∧ TopologyByExample.CountableKNetwork unitInterval := propLogic7 ((RegularSpace unitInterval ∧ T2Space unitInterval) ∧ TopologyByExample.CountableKNetwork unitInterval) (TopologyByExample.CountableKNetwork unitInterval) (RegularSpace unitInterval ∧ T2Space unitInterval) fact178 fact181 h324
  exact h313

private theorem fact183 : TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ)) := TopologyByExample.LocalModels.interval

private theorem fact184 : TopologyByExample.LocalModels.Fixed true unitInterval := by
  have h326 : (TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ))) → (TopologyByExample.LocalModels.Fixed true unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    exact («conditional_rule.locally-half-line-implies-locally-n-euclidean-half-space» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Fixed true unitInterval)
  have h325 : TopologyByExample.LocalModels.Fixed true unitInterval := propLogic0 (TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ))) (TopologyByExample.LocalModels.Fixed true unitInterval) fact183 h326
  exact h325

private theorem fact185 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite

private theorem fact186 : 4 ≤ Cardinal.mk unitInterval := by
  have h329 : (¬(Finite unitInterval)) → (4 ≤ Cardinal.mk unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    exact («conditional_rule.infinite-implies-at-least-four-points» (X := X) (h1 := h1) : 4 ≤ Cardinal.mk unitInterval)
  have h328 : 4 ≤ Cardinal.mk unitInterval := propLogic12 (4 ≤ Cardinal.mk unitInterval) (Finite unitInterval) fact185 h329
  exact h328

private theorem fact187 : 3 ≤ Cardinal.mk unitInterval := by
  have h330 : (4 ≤ Cardinal.mk unitInterval) → (3 ≤ Cardinal.mk unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    exact («conditional_rule.at-least-four-points-implies-at-least-three-points» (X := X) (h1 := h1) : 3 ≤ Cardinal.mk unitInterval)
  have h327 : 3 ≤ Cardinal.mk unitInterval := propLogic0 (4 ≤ Cardinal.mk unitInterval) (3 ≤ Cardinal.mk unitInterval) fact186 h330
  exact h327

private theorem fact188 : TopologyByExample.LocalModels.Manifold true unitInterval := by
  have h332 : (TopologyByExample.LocalModels.Fixed true unitInterval) → (T2Space unitInterval) → (SecondCountableTopology unitInterval) → (TopologyByExample.LocalModels.Manifold true unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2 h3
    let : T2Space unitInterval := h2
    let : SecondCountableTopology unitInterval := h3
    exact («conditional_rule.locally-n-euclidean-half-space-t2-second-countable-implies-topological-manifold-with-boundary» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Manifold true unitInterval)
  have h331 : TopologyByExample.LocalModels.Manifold true unitInterval := propLogic31 (TopologyByExample.LocalModels.Fixed true unitInterval) (SecondCountableTopology unitInterval) (T2Space unitInterval) (TopologyByExample.LocalModels.Manifold true unitInterval) fact184 fact177 fact180 h332
  exact h331

private theorem fact189 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty

private theorem fact190 : T0Space unitInterval := by
  have h336 : (TopologyByExample.FixedPointProperty unitInterval) → (T0Space unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.FixedPointProperty unitInterval := h1
    exact («conditional_rule.fixed-point-property-implies-t0» (X := X) : T0Space unitInterval)
  have h335 : T0Space unitInterval := propLogic0 (TopologyByExample.FixedPointProperty unitInterval) (T0Space unitInterval) fact189 h336
  exact h335

private theorem fact191 : Cardinal.mk unitInterval ≤ 2 ^ Cardinal.continuum := by
  have h337 : (SecondCountableTopology unitInterval) → (T0Space unitInterval) → (Cardinal.mk unitInterval ≤ 2 ^ Cardinal.continuum) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : SecondCountableTopology unitInterval := h1
    let : T0Space unitInterval := h2
    exact («conditional_rule.second-countable-t0-implies-cardinality-at-most-2-to-c» (X := X) : Cardinal.mk unitInterval ≤ 2 ^ Cardinal.continuum)
  have h334 : Cardinal.mk unitInterval ≤ 2 ^ Cardinal.continuum := propLogic6 (Cardinal.mk unitInterval ≤ 2 ^ Cardinal.continuum) (SecondCountableTopology unitInterval) (T0Space unitInterval) fact180 fact190 h337
  exact h334

private theorem fact192 : TopologyByExample.BelowMeasurable unitInterval := by
  have h338 : (Cardinal.mk unitInterval ≤ 2 ^ Cardinal.continuum) → (TopologyByExample.BelowMeasurable unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    exact («conditional_rule.cardinality-at-most-2-to-c-implies-below-measurable» (X := X) (h1 := h1) : TopologyByExample.BelowMeasurable unitInterval)
  have h333 : TopologyByExample.BelowMeasurable unitInterval := propLogic1 (TopologyByExample.BelowMeasurable unitInterval) (Cardinal.mk unitInterval ≤ 2 ^ Cardinal.continuum) fact191 h338
  exact h333

private theorem fact193 : PreconnectedSpace unitInterval := by
  have h340 : (TopologyByExample.FixedPointProperty unitInterval) → (PreconnectedSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.FixedPointProperty unitInterval := h1
    exact («conditional_rule.fixed-point-property-implies-connected» (X := X) : PreconnectedSpace unitInterval)
  have h339 : PreconnectedSpace unitInterval := propLogic1 (PreconnectedSpace unitInterval) (TopologyByExample.FixedPointProperty unitInterval) fact189 h340
  exact h339

private theorem fact194 : TopologyByExample.LocalModels.Variable true unitInterval := by
  have h342 : (TopologyByExample.LocalModels.Fixed true unitInterval) → (TopologyByExample.LocalModels.Variable true unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    exact («conditional_rule.locally-n-euclidean-half-space-implies-locally-euclidean-half-space» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Variable true unitInterval)
  have h341 : TopologyByExample.LocalModels.Variable true unitInterval := propLogic1 (TopologyByExample.LocalModels.Variable true unitInterval) (TopologyByExample.LocalModels.Fixed true unitInterval) fact184 h342
  exact h341

private theorem fact195 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace

private theorem fact196 : TopologyByExample.EberleinCompactSpace unitInterval := by
  have h345 : (CompactSpace unitInterval) → (TopologicalSpace.MetrizableSpace unitInterval) → (TopologyByExample.EberleinCompactSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : CompactSpace unitInterval := h1
    let : TopologicalSpace.MetrizableSpace unitInterval := h2
    exact («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := X) : TopologyByExample.EberleinCompactSpace unitInterval)
  have h344 : TopologyByExample.EberleinCompactSpace unitInterval := propLogic5 (CompactSpace unitInterval) (TopologyByExample.EberleinCompactSpace unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) fact195 fact175 h345
  exact h344

private theorem fact197 : TopologyByExample.CorsonCompactSpace unitInterval := by
  have h346 : (TopologyByExample.EberleinCompactSpace unitInterval) → (TopologyByExample.CorsonCompactSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.EberleinCompactSpace unitInterval := h1
    exact («conditional_rule.eberlein-compact-implies-corson-compact» (X := X) : TopologyByExample.CorsonCompactSpace unitInterval)
  have h343 : TopologyByExample.CorsonCompactSpace unitInterval := propLogic1 (TopologyByExample.CorsonCompactSpace unitInterval) (TopologyByExample.EberleinCompactSpace unitInterval) fact196 h346
  exact h343

private theorem fact198 : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible

private theorem fact199 : TopologyByExample.LocalHomotopy.WeakContractible (unitInterval) := by
  have h348 : (ContractibleSpace unitInterval) → (TopologyByExample.LocalHomotopy.WeakContractible (unitInterval)) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : ContractibleSpace unitInterval := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible (unitInterval))
  have h347 : TopologyByExample.LocalHomotopy.WeakContractible (unitInterval) := propLogic0 (ContractibleSpace unitInterval) (TopologyByExample.LocalHomotopy.WeakContractible (unitInterval)) fact198 h348
  exact h347

private theorem fact200 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace

private theorem fact201 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous

private theorem fact202 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) := by
  have h351 : (TopologyByExample.OpenOrbitsSpace unitInterval) → (PreconnectedSpace unitInterval) → (TopologyByExample.HomogeneousSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace unitInterval := h1
    let : PreconnectedSpace unitInterval := h2
    exact («conditional_rule.open-orbits-connected-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace unitInterval)
  have h350 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) := propLogic32 (PreconnectedSpace unitInterval) (TopologyByExample.HomogeneousSpace unitInterval) (TopologyByExample.OpenOrbitsSpace unitInterval) fact193 fact201 h351
  exact h350

private theorem fact203 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval) := by
  have h352 : (TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval) → (TopologyByExample.OpenOrbitsSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace unitInterval)
  have h349 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval) := propLogic4 (TopologyByExample.OpenOrbitsSpace unitInterval) (TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval) fact202 h352
  exact h349

private theorem fact204 : TopologyByExample.DyadicSpace unitInterval := by
  have h354 : (CompactSpace unitInterval) → (TopologicalSpace.MetrizableSpace unitInterval) → (TopologyByExample.DyadicSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : CompactSpace unitInterval := h1
    let : TopologicalSpace.MetrizableSpace unitInterval := h2
    exact («conditional_rule.compact-metrizable-implies-dyadic» (X := X) : TopologyByExample.DyadicSpace unitInterval)
  have h353 : TopologyByExample.DyadicSpace unitInterval := propLogic5 (CompactSpace unitInterval) (TopologyByExample.DyadicSpace unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) fact195 fact175 h354
  exact h353

private theorem fact205 : TopologyByExample.LocalHomotopy.WeakLocalContractible (unitInterval) := by
  have h357 : (ContractibleSpace unitInterval) → (TopologyByExample.LocalHomotopy.WeakLocalContractible (unitInterval)) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : ContractibleSpace unitInterval := h1
    exact («conditional_rule.contractible-implies-weakly-locally-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalContractible (unitInterval))
  have h356 : TopologyByExample.LocalHomotopy.WeakLocalContractible (unitInterval) := propLogic0 (ContractibleSpace unitInterval) (TopologyByExample.LocalHomotopy.WeakLocalContractible (unitInterval)) fact198 h357
  exact h356

private theorem fact206 : TopologyByExample.LocalHomotopy.SemiContractible (unitInterval) := by
  have h358 : (TopologyByExample.LocalHomotopy.WeakLocalContractible (unitInterval)) → (TopologyByExample.LocalHomotopy.SemiContractible (unitInterval)) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    exact («conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.SemiContractible (unitInterval))
  have h355 : TopologyByExample.LocalHomotopy.SemiContractible (unitInterval) := propLogic1 (TopologyByExample.LocalHomotopy.SemiContractible (unitInterval)) (TopologyByExample.LocalHomotopy.WeakLocalContractible (unitInterval)) fact205 h358
  exact h355

private theorem fact207 : WeaklyLocallyCompactSpace unitInterval := by
  have h362 : (CompactSpace unitInterval) → (WeaklyLocallyCompactSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : CompactSpace unitInterval := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace unitInterval)
  have h361 : WeaklyLocallyCompactSpace unitInterval := propLogic0 (CompactSpace unitInterval) (WeaklyLocallyCompactSpace unitInterval) fact195 h362
  exact h361

private theorem fact208 : CompletelyRegularSpace unitInterval := by
  have h363 : (RegularSpace unitInterval) → (WeaklyLocallyCompactSpace unitInterval) → (CompletelyRegularSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : RegularSpace unitInterval := h1
    let : WeaklyLocallyCompactSpace unitInterval := h2
    exact («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := X) : CompletelyRegularSpace unitInterval)
  have h360 : CompletelyRegularSpace unitInterval := propLogic6 (CompletelyRegularSpace unitInterval) (RegularSpace unitInterval) (WeaklyLocallyCompactSpace unitInterval) fact176 fact207 h363
  exact h360

private theorem fact209 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian

private theorem fact210 : ¬(Subsingleton unitInterval) := by
  have h366 : (Subsingleton unitInterval) → (TopologyByExample.AbelianHomeomorphismGroup unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : Subsingleton unitInterval := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.abelian-homeomorphism-group.True» (X := X) : TopologyByExample.AbelianHomeomorphismGroup unitInterval)
  have h365 : ¬(Subsingleton unitInterval) := propLogic4 (TopologyByExample.AbelianHomeomorphismGroup unitInterval) (Subsingleton unitInterval) fact209 h366
  exact h365

private theorem fact211 : ¬(IndiscreteTopology unitInterval) := by
  have h367 : (IndiscreteTopology unitInterval) → (T0Space unitInterval) → (Subsingleton unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : IndiscreteTopology unitInterval := h1
    let : T0Space unitInterval := h2
    exact («conditional_rule.indiscrete-t0-implies-subsingleton» (X := X) : Subsingleton unitInterval)
  have h364 : ¬(IndiscreteTopology unitInterval) := propLogic29 (IndiscreteTopology unitInterval) (Subsingleton unitInterval) (T0Space unitInterval) fact190 fact210 h367
  exact h364

private theorem fact212 : ¬(TopologyByExample.StronglyConnectedSpace unitInterval) := by
  have h368 : (TopologyByExample.StronglyConnectedSpace unitInterval) → (CompletelyRegularSpace unitInterval) → (IndiscreteTopology unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace unitInterval := h1
    let : CompletelyRegularSpace unitInterval := h2
    exact («conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := X) : IndiscreteTopology unitInterval)
  have h359 : ¬(TopologyByExample.StronglyConnectedSpace unitInterval) := propLogic32 (CompletelyRegularSpace unitInterval) (IndiscreteTopology unitInterval) (TopologyByExample.StronglyConnectedSpace unitInterval) fact208 fact211 h368
  exact h359

private theorem fact213 : TopologyByExample.HomeomorphismFixedPointProperty unitInterval := by
  have h370 : (TopologyByExample.FixedPointProperty unitInterval) → (TopologyByExample.HomeomorphismFixedPointProperty unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.FixedPointProperty unitInterval := h1
    exact («conditional_rule.fixed-point-property-implies-hfpp» (X := X) : TopologyByExample.HomeomorphismFixedPointProperty unitInterval)
  have h369 : TopologyByExample.HomeomorphismFixedPointProperty unitInterval := propLogic0 (TopologyByExample.FixedPointProperty unitInterval) (TopologyByExample.HomeomorphismFixedPointProperty unitInterval) fact189 h370
  exact h369

private theorem fact214 : Nontrivial unitInterval := by
  have h372 : (¬(Subsingleton unitInterval)) → (Nontrivial unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    exact («conditional_rule.not-subsingleton-implies-nondegenerate» (X := X) (h1 := h1) : Nontrivial unitInterval)
  have h371 : Nontrivial unitInterval := propLogic12 (Nontrivial unitInterval) (Subsingleton unitInterval) fact210 h372
  exact h371

private theorem fact215 : TopologyByExample.KCSquare unitInterval := by
  have h374 : (T2Space unitInterval) → (TopologyByExample.KCSquare unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : T2Space unitInterval := h1
    exact («conditional_rule.t2-implies-kc-square» (X := X) : TopologyByExample.KCSquare unitInterval)
  have h373 : TopologyByExample.KCSquare unitInterval := propLogic1 (TopologyByExample.KCSquare unitInterval) (T2Space unitInterval) fact177 h374
  exact h373

private theorem fact216 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform

private theorem fact217 : ¬(TotallyDisconnectedSpace unitInterval) := by
  have h376 : (TotallyDisconnectedSpace unitInterval) → (TopologyByExample.PunctiformSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TotallyDisconnectedSpace unitInterval := h1
    exact («conditional_rule.totally-disconnected-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace unitInterval)
  have h375 : ¬(TotallyDisconnectedSpace unitInterval) := propLogic4 (TopologyByExample.PunctiformSpace unitInterval) (TotallyDisconnectedSpace unitInterval) fact216 h376
  exact h375

private theorem fact218 : SigmaCompactSpace unitInterval := by
  have h380 : (CompactSpace unitInterval) → (SigmaCompactSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : CompactSpace unitInterval := h1
    exact («conditional_rule.compact-implies-sigma-compact» (X := X) : SigmaCompactSpace unitInterval)
  have h379 : SigmaCompactSpace unitInterval := propLogic0 (CompactSpace unitInterval) (SigmaCompactSpace unitInterval) fact195 h380
  exact h379

private theorem fact219 : TopologyByExample.CoverGames.SigmaRelative unitInterval := by
  have h381 : (SigmaCompactSpace unitInterval) → (TopologyByExample.CoverGames.SigmaRelative unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : SigmaCompactSpace unitInterval := h1
    exact («conditional_rule.sigma-compact-implies-sigma-relatively-compact» (X := X) : TopologyByExample.CoverGames.SigmaRelative unitInterval)
  have h378 : TopologyByExample.CoverGames.SigmaRelative unitInterval := propLogic0 (SigmaCompactSpace unitInterval) (TopologyByExample.CoverGames.SigmaRelative unitInterval) fact218 h381
  exact h378

private theorem fact220 : TopologyByExample.CoverGames.Wins .point .fin .current unitInterval := by
  have h382 : (TopologyByExample.CoverGames.SigmaRelative unitInterval) → (TopologyByExample.CoverGames.Wins .point .fin .current unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.CoverGames.SigmaRelative unitInterval := h1
    exact («conditional_rule.sigma-relatively-compact-implies-markov-menger» (X := X) : TopologyByExample.CoverGames.Wins .point .fin .current unitInterval)
  have h377 : TopologyByExample.CoverGames.Wins .point .fin .current unitInterval := propLogic1 (TopologyByExample.CoverGames.Wins .point .fin .current unitInterval) (TopologyByExample.CoverGames.SigmaRelative unitInterval) fact219 h382
  exact h377

private theorem fact221 : TopologyByExample.KCSpace unitInterval := by
  have h385 : (T2Space unitInterval) → (TopologyByExample.KCSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : T2Space unitInterval := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace unitInterval)
  have h384 : TopologyByExample.KCSpace unitInterval := propLogic1 (TopologyByExample.KCSpace unitInterval) (T2Space unitInterval) fact177 h385
  exact h384

private theorem fact222 : TopologyByExample.WeakHausdorffSpace unitInterval := by
  have h386 : (TopologyByExample.KCSpace unitInterval) → (TopologyByExample.WeakHausdorffSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.KCSpace unitInterval := h1
    exact («conditional_rule.kc-space-implies-weak-hausdorff» (X := X) : TopologyByExample.WeakHausdorffSpace unitInterval)
  have h383 : TopologyByExample.WeakHausdorffSpace unitInterval := propLogic0 (TopologyByExample.KCSpace unitInterval) (TopologyByExample.WeakHausdorffSpace unitInterval) fact221 h386
  exact h383

private theorem fact223 : ¬(TotallySeparatedSpace unitInterval) := by
  have h388 : (TotallySeparatedSpace unitInterval) → (TotallyDisconnectedSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TotallySeparatedSpace unitInterval := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace unitInterval)
  have h387 : ¬(TotallySeparatedSpace unitInterval) := propLogic4 (TotallyDisconnectedSpace unitInterval) (TotallySeparatedSpace unitInterval) fact217 h388
  exact h387

private theorem fact224 : FirstCountableTopology unitInterval := by
  have h393 : (TopologicalSpace.MetrizableSpace unitInterval) → (FirstCountableTopology unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologicalSpace.MetrizableSpace unitInterval := h1
    exact («conditional_rule.metrizable-implies-first-countable» (X := X) : FirstCountableTopology unitInterval)
  have h392 : FirstCountableTopology unitInterval := propLogic1 (FirstCountableTopology unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) fact175 h393
  exact h392

private theorem fact225 : ¬(TopologyByExample.AnticompactSpace unitInterval) := by
  have h395 : (TopologyByExample.AnticompactSpace unitInterval) → (CompactSpace unitInterval) → (Finite unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : TopologyByExample.AnticompactSpace unitInterval := h1
    let : CompactSpace unitInterval := h2
    exact («conditional_rule.anticompact-compact-implies-finite» (X := X) : Finite unitInterval)
  have h394 : ¬(TopologyByExample.AnticompactSpace unitInterval) := propLogic24 (TopologyByExample.AnticompactSpace unitInterval) (CompactSpace unitInterval) (Finite unitInterval) fact195 fact185 h395
  exact h394

private theorem fact226 : TopologyByExample.HasNontrivialConvergentSequence unitInterval := by
  have h396 : (FirstCountableTopology unitInterval) → (¬(TopologyByExample.HasNontrivialConvergentSequence unitInterval)) → (TopologyByExample.AnticompactSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : FirstCountableTopology unitInterval := h1
    exact («conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact» (X := X) (h2 := h2) : TopologyByExample.AnticompactSpace unitInterval)
  have h391 : TopologyByExample.HasNontrivialConvergentSequence unitInterval := propLogic25 (TopologyByExample.AnticompactSpace unitInterval) (FirstCountableTopology unitInterval) (TopologyByExample.HasNontrivialConvergentSequence unitInterval) fact224 fact225 h396
  exact h391

private theorem fact227 : ¬(TopologyByExample.FSpace unitInterval) := by
  have h397 : (TopologyByExample.FSpace unitInterval) → (CompletelyRegularSpace unitInterval) → (T2Space unitInterval) → (¬(TopologyByExample.HasNontrivialConvergentSequence unitInterval)) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2 h3
    let : TopologyByExample.FSpace unitInterval := h1
    let : CompletelyRegularSpace unitInterval := h2
    let : T2Space unitInterval := h3
    exact («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := X) : ¬(TopologyByExample.HasNontrivialConvergentSequence unitInterval))
  have h390 : ¬(TopologyByExample.FSpace unitInterval) := propLogic28 (CompletelyRegularSpace unitInterval) (TopologyByExample.FSpace unitInterval) (TopologyByExample.HasNontrivialConvergentSequence unitInterval) (T2Space unitInterval) fact208 fact177 fact226 h397
  exact h390

private theorem fact228 : ¬(TopologyByExample.ZeroSetFSpace unitInterval) := by
  have h398 : (TopologyByExample.ZeroSetFSpace unitInterval) → (TopologyByExample.FSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.ZeroSetFSpace unitInterval := h1
    exact («conditional_rule.zero-set-f-space-implies-f-space» (X := X) : TopologyByExample.FSpace unitInterval)
  have h389 : ¬(TopologyByExample.ZeroSetFSpace unitInterval) := propLogic4 (TopologyByExample.FSpace unitInterval) (TopologyByExample.ZeroSetFSpace unitInterval) fact227 h398
  exact h389

private theorem fact229 : T1Space unitInterval := by
  have h403 : (T2Space unitInterval) → (T1Space unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : T2Space unitInterval := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space unitInterval)
  have h402 : T1Space unitInterval := propLogic1 (T1Space unitInterval) (T2Space unitInterval) fact177 h403
  exact h402

private theorem fact230 : TopologyByExample.TDSpace unitInterval := by
  have h404 : (T1Space unitInterval) → (TopologyByExample.TDSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : T1Space unitInterval := h1
    exact («conditional_rule.t1-implies-t-d» (X := X) : TopologyByExample.TDSpace unitInterval)
  have h401 : TopologyByExample.TDSpace unitInterval := propLogic1 (TopologyByExample.TDSpace unitInterval) (T1Space unitInterval) fact229 h404
  exact h401

private theorem fact231 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous

private theorem fact232 : ¬(DiscreteTopology unitInterval) := by
  have h407 : (DiscreteTopology unitInterval) → (TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : DiscreteTopology unitInterval := h1
    exact («conditional_rule.discrete-implies-countable-dense-homogeneous» (X := X) : TopologyByExample.CountableDenseHomogeneousSpace unitInterval)
  have h406 : ¬(DiscreteTopology unitInterval) := propLogic4 (TopologyByExample.CountableDenseHomogeneousSpace unitInterval) (DiscreteTopology unitInterval) fact231 h407
  exact h406

private theorem fact233 : ¬(AlexandrovDiscrete unitInterval) := by
  have h408 : (AlexandrovDiscrete unitInterval) → (T1Space unitInterval) → (DiscreteTopology unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : AlexandrovDiscrete unitInterval := h1
    let : T1Space unitInterval := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology unitInterval)
  have h405 : ¬(AlexandrovDiscrete unitInterval) := propLogic29 (AlexandrovDiscrete unitInterval) (DiscreteTopology unitInterval) (T1Space unitInterval) fact229 fact232 h408
  exact h405

private theorem fact234 : ¬(TopologyByExample.CSpace unitInterval) := by
  have h409 : (TopologyByExample.TDSpace unitInterval) → (TopologyByExample.CSpace unitInterval) → (AlexandrovDiscrete unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : TopologyByExample.TDSpace unitInterval := h1
    let : TopologyByExample.CSpace unitInterval := h2
    exact («conditional_rule.t-d-c-space-implies-alexandrov» (X := X) : AlexandrovDiscrete unitInterval)
  have h400 : ¬(TopologyByExample.CSpace unitInterval) := propLogic30 (AlexandrovDiscrete unitInterval) (TopologyByExample.CSpace unitInterval) (TopologyByExample.TDSpace unitInterval) fact230 fact233 h409
  exact h400

private theorem fact235 : ¬(TopologyByExample.BSpace unitInterval) := by
  have h410 : (TopologyByExample.BSpace unitInterval) → (TopologyByExample.CSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.BSpace unitInterval := h1
    exact («conditional_rule.b-space-implies-c-space» (X := X) : TopologyByExample.CSpace unitInterval)
  have h399 : ¬(TopologyByExample.BSpace unitInterval) := propLogic11 (TopologyByExample.BSpace unitInterval) (TopologyByExample.CSpace unitInterval) fact234 h410
  exact h399

private theorem fact236 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) := by
  have h412 : (TopologyByExample.BihomogeneousSpace unitInterval) → (TopologyByExample.HomogeneousSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.BihomogeneousSpace unitInterval := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace unitInterval)
  have h411 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) := propLogic11 (TopologyByExample.BihomogeneousSpace unitInterval) (TopologyByExample.HomogeneousSpace unitInterval) fact201 h412
  exact h411

private theorem fact237 : TopologyByExample.LocalHomotopy.OpenComponents (unitInterval) := by
  have h414 : (PreconnectedSpace unitInterval) → (TopologyByExample.LocalHomotopy.OpenComponents (unitInterval)) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : PreconnectedSpace unitInterval := h1
    exact («conditional_rule.connected-implies-open-components» (X := X) : TopologyByExample.LocalHomotopy.OpenComponents (unitInterval))
  have h413 : TopologyByExample.LocalHomotopy.OpenComponents (unitInterval) := propLogic0 (PreconnectedSpace unitInterval) (TopologyByExample.LocalHomotopy.OpenComponents (unitInterval)) fact193 h414
  exact h413

private theorem fact238 : SimplyConnectedSpace unitInterval := by
  have h417 : (ContractibleSpace unitInterval) → (SimplyConnectedSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : ContractibleSpace unitInterval := h1
    exact («conditional_rule.contractible-implies-simply-connected» (X := X) : SimplyConnectedSpace unitInterval)
  have h416 : SimplyConnectedSpace unitInterval := propLogic0 (ContractibleSpace unitInterval) (SimplyConnectedSpace unitInterval) fact198 h417
  exact h416

private theorem fact239 : TopologyByExample.LocalHomotopy.WeakLocalSimple (unitInterval) := by
  have h418 : (SimplyConnectedSpace unitInterval) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (unitInterval)) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : SimplyConnectedSpace unitInterval := h1
    exact («conditional_rule.simply-connected-implies-weakly-locally-simply-connected» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalSimple (unitInterval))
  have h415 : TopologyByExample.LocalHomotopy.WeakLocalSimple (unitInterval) := propLogic0 (SimplyConnectedSpace unitInterval) (TopologyByExample.LocalHomotopy.WeakLocalSimple (unitInterval)) fact238 h418
  exact h415

private theorem fact240 : ¬(ZeroDimensionalSpace unitInterval) := by
  have h421 : (ZeroDimensionalSpace unitInterval) → (T0Space unitInterval) → (TotallySeparatedSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : ZeroDimensionalSpace unitInterval := h1
    let : T0Space unitInterval := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace unitInterval)
  have h420 : ¬(ZeroDimensionalSpace unitInterval) := propLogic32 (T0Space unitInterval) (TotallySeparatedSpace unitInterval) (ZeroDimensionalSpace unitInterval) fact190 fact223 h421
  exact h420

private theorem fact241 : ¬(PrespectralSpace unitInterval) := by
  have h422 : (PrespectralSpace unitInterval) → (RegularSpace unitInterval) → (ZeroDimensionalSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : PrespectralSpace unitInterval := h1
    let : RegularSpace unitInterval := h2
    exact («conditional_rule.compact-open-basis-regular-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace unitInterval)
  have h419 : ¬(PrespectralSpace unitInterval) := propLogic24 (PrespectralSpace unitInterval) (RegularSpace unitInterval) (ZeroDimensionalSpace unitInterval) fact176 fact240 h422
  exact h419

private theorem fact242 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable

private theorem condition243 : Nonempty unitInterval := by
  have h424 : Nonempty unitInterval := inferInstance
  exact h424

private theorem fact244 : ∃ o : CompleteLinearOrder unitInterval, @OrderTopology unitInterval inferInstance o.toLinearOrder.toPartialOrder.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h425 : Nonempty unitInterval := condition243
    have h426 : (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : CompleteLinearOrder unitInterval, @OrderTopology unitInterval inferInstance o.toLinearOrder.toPartialOrder.toPreorder) := by
      clear * - h425
      let X : Type _ := unitInterval
      let : Nonempty unitInterval := h425
      intro h1 h2
      let : CompactSpace unitInterval := h1
      first
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := h2) : ∃ o : CompleteLinearOrder unitInterval, @OrderTopology unitInterval inferInstance o.toLinearOrder.toPartialOrder.toPreorder)
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : ∃ o : CompleteLinearOrder unitInterval, @OrderTopology unitInterval inferInstance o.toLinearOrder.toPartialOrder.toPreorder)
    have h423 : ∃ o : CompleteLinearOrder unitInterval, @OrderTopology unitInterval inferInstance o.toLinearOrder.toPartialOrder.toPreorder := propLogic5 (CompactSpace unitInterval) (∃ o : CompleteLinearOrder unitInterval, @OrderTopology unitInterval inferInstance o.toLinearOrder.toPartialOrder.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact195 fact242 h426
    exact h423

private theorem fact245 : TopologyByExample.InjectivelyPathConnectedSpace unitInterval := TopologyByExample.injectivelyPathConnectedSpace_unitInterval

private theorem fact246 : ¬(Countable unitInterval) := by
  have h428 : (Countable unitInterval) → (TopologyByExample.InjectivelyPathConnectedSpace unitInterval) → (Subsingleton unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : Countable unitInterval := h1
    let : TopologyByExample.InjectivelyPathConnectedSpace unitInterval := h2
    exact («conditional_rule.countable-arc-connected-implies-subsingleton» (X := X) : Subsingleton unitInterval)
  have h427 : ¬(Countable unitInterval) := propLogic33 (TopologyByExample.InjectivelyPathConnectedSpace unitInterval) (Countable unitInterval) (Subsingleton unitInterval) fact245 fact210 h428
  exact h427

private theorem fact247 : TopologyByExample.CompactTests.KOmega false unitInterval := by
  have h431 : (CompactSpace unitInterval) → (TopologyByExample.CompactTests.KOmega false unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : CompactSpace unitInterval := h1
    exact («conditional_rule.compact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false unitInterval)
  have h430 : TopologyByExample.CompactTests.KOmega false unitInterval := propLogic0 (CompactSpace unitInterval) (TopologyByExample.CompactTests.KOmega false unitInterval) fact195 h431
  exact h430

private theorem fact248 : TopologyByExample.CompactTests.KOneHausdorff unitInterval := by
  have h433 : (T2Space unitInterval) → (TopologyByExample.CompactTests.KOneHausdorff unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : T2Space unitInterval := h1
    exact («conditional_rule.t2-implies-k1-hausdorff» (X := X) : TopologyByExample.CompactTests.KOneHausdorff unitInterval)
  have h432 : TopologyByExample.CompactTests.KOneHausdorff unitInterval := propLogic1 (TopologyByExample.CompactTests.KOneHausdorff unitInterval) (T2Space unitInterval) fact177 h433
  exact h432

private theorem fact249 : TopologyByExample.CompactTests.KOmega true unitInterval := by
  have h434 : (TopologyByExample.CompactTests.KOmega false unitInterval) → (TopologyByExample.CompactTests.KOneHausdorff unitInterval) → (TopologyByExample.CompactTests.KOmega true unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : TopologyByExample.CompactTests.KOneHausdorff unitInterval := h2
    exact («conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» (X := X) (h1 := h1) : TopologyByExample.CompactTests.KOmega true unitInterval)
  have h429 : TopologyByExample.CompactTests.KOmega true unitInterval := propLogic5 (TopologyByExample.CompactTests.KOmega false unitInterval) (TopologyByExample.CompactTests.KOmega true unitInterval) (TopologyByExample.CompactTests.KOneHausdorff unitInterval) fact247 fact248 h434
  exact h429

private theorem fact250 : TopologyByExample.PathPreconnectedSpace unitInterval := by
  have h437 : (TopologyByExample.InjectivelyPathConnectedSpace unitInterval) → (TopologyByExample.PathPreconnectedSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.InjectivelyPathConnectedSpace unitInterval := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace unitInterval)
  have h436 : TopologyByExample.PathPreconnectedSpace unitInterval := propLogic0 (TopologyByExample.InjectivelyPathConnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) fact245 h437
  exact h436

private theorem fact251 : TopologyByExample.LocalHomotopy.OpenPathComponents (unitInterval) := by
  have h438 : (TopologyByExample.PathPreconnectedSpace unitInterval) → (TopologyByExample.LocalHomotopy.OpenPathComponents (unitInterval)) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.PathPreconnectedSpace unitInterval := h1
    exact («conditional_rule.path-connected-implies-open-path-components» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents (unitInterval))
  have h435 : TopologyByExample.LocalHomotopy.OpenPathComponents (unitInterval) := propLogic1 (TopologyByExample.LocalHomotopy.OpenPathComponents (unitInterval)) (TopologyByExample.PathPreconnectedSpace unitInterval) fact250 h438
  exact h435

private theorem fact252 : ¬(TopologyByExample.StronglyZeroDimensionalSpace unitInterval) := by
  have h440 : (CompletelyRegularSpace unitInterval) → (TopologyByExample.StronglyZeroDimensionalSpace unitInterval) → (ZeroDimensionalSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : CompletelyRegularSpace unitInterval := h1
    let : TopologyByExample.StronglyZeroDimensionalSpace unitInterval := h2
    exact («conditional_rule.completely-regular-strongly-zero-dimensional-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace unitInterval)
  have h439 : ¬(TopologyByExample.StronglyZeroDimensionalSpace unitInterval) := propLogic3 (CompletelyRegularSpace unitInterval) (TopologyByExample.StronglyZeroDimensionalSpace unitInterval) (ZeroDimensionalSpace unitInterval) fact208 fact240 h440
  exact h439

private theorem fact253 : TopologyByExample.AnticompactSpace TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.anticompactSpace

private theorem fact254 : Cardinal.mk TopologyByExample.NovakSpace.Carrier = 2 ^ Cardinal.continuum := TopologyByExample.NovakSpace.cardinal_carrier

private theorem fact255 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance

private theorem fact256 : ¬(TopologyByExample.CountableSpread TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_countableSpread

private theorem fact257 : ¬(HereditarilyLindelofSpace TopologyByExample.NovakSpace.Carrier) := by
  have h445 : (HereditarilyLindelofSpace TopologyByExample.NovakSpace.Carrier) → (TopologyByExample.CountableSpread TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : HereditarilyLindelofSpace TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.hereditarily-lindelof-implies-countable-spread» (X := X) : TopologyByExample.CountableSpread TopologyByExample.NovakSpace.Carrier)
  have h444 : ¬(HereditarilyLindelofSpace TopologyByExample.NovakSpace.Carrier) := propLogic4 (TopologyByExample.CountableSpread TopologyByExample.NovakSpace.Carrier) (HereditarilyLindelofSpace TopologyByExample.NovakSpace.Carrier) fact256 h445
  exact h444

private theorem fact258 : ¬(TopologyByExample.CountableNetwork TopologyByExample.NovakSpace.Carrier) := by
  have h446 : (TopologyByExample.CountableNetwork TopologyByExample.NovakSpace.Carrier) → (HereditarilyLindelofSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : TopologyByExample.CountableNetwork TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.countable-network-implies-hereditarily-lindelof» (X := X) : HereditarilyLindelofSpace TopologyByExample.NovakSpace.Carrier)
  have h443 : ¬(TopologyByExample.CountableNetwork TopologyByExample.NovakSpace.Carrier) := propLogic11 (TopologyByExample.CountableNetwork TopologyByExample.NovakSpace.Carrier) (HereditarilyLindelofSpace TopologyByExample.NovakSpace.Carrier) fact257 h446
  exact h443

private theorem fact259 : ¬(TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.NovakSpace.Carrier) := by
  have h447 : (CountablyCompactSpace TopologyByExample.NovakSpace.Carrier) → (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.NovakSpace.Carrier) → (TopologyByExample.CountableNetwork TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := h1
    let : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.NovakSpace.Carrier := h2
    exact («conditional_rule.countably-compact-sigma-locally-finite-network-implies-countable-network» (X := X) : TopologyByExample.CountableNetwork TopologyByExample.NovakSpace.Carrier)
  have h442 : ¬(TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.NovakSpace.Carrier) := propLogic23 (TopologyByExample.CountableNetwork TopologyByExample.NovakSpace.Carrier) (CountablyCompactSpace TopologyByExample.NovakSpace.Carrier) (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.NovakSpace.Carrier) fact255 fact258 h447
  exact h442

private theorem fact260 : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.NovakSpace.Carrier) := by
  have h448 : (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.NovakSpace.Carrier) → (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.sigma-locally-finite-k-network-implies-sigma-locally-finite-network» (X := X) : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.NovakSpace.Carrier)
  have h441 : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.NovakSpace.Carrier) := propLogic11 (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.NovakSpace.Carrier) (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.NovakSpace.Carrier) fact259 h448
  exact h441

private theorem fact261 : ∀ s : Set TopologyByExample.NovakSpace.Carrier, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h451 : (CountablyCompactSpace TopologyByExample.NovakSpace.Carrier) → (∀ s : Set TopologyByExample.NovakSpace.Carrier, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.countably-compact-implies-limit-point-compact» (X := X) : ∀ s : Set TopologyByExample.NovakSpace.Carrier, s.Infinite → ∃ x, AccPt x (𝓟 s))
  have h450 : ∀ s : Set TopologyByExample.NovakSpace.Carrier, s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogic0 (CountablyCompactSpace TopologyByExample.NovakSpace.Carrier) (∀ s : Set TopologyByExample.NovakSpace.Carrier, s.Infinite → ∃ x, AccPt x (𝓟 s)) fact255 h451
  exact h450

private theorem fact262 : ∀ s : Set TopologyByExample.NovakSpace.Carrier, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  have h452 : (∀ s : Set TopologyByExample.NovakSpace.Carrier, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set TopologyByExample.NovakSpace.Carrier, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    exact («conditional_rule.limit-point-compact-implies-countable-extent» (X := X) (h1 := h1) : ∀ s : Set TopologyByExample.NovakSpace.Carrier, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  have h449 : ∀ s : Set TopologyByExample.NovakSpace.Carrier, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := propLogic1 (∀ s : Set TopologyByExample.NovakSpace.Carrier, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (∀ s : Set TopologyByExample.NovakSpace.Carrier, s.Infinite → ∃ x, AccPt x (𝓟 s)) fact261 h452
  exact h449

private theorem fact263 : TopologicalSpace.SeparableSpace TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.separableSpace

private theorem fact264 : TopologyByExample.Cardinals.density TopologyByExample.NovakSpace.Carrier ≤ Cardinal.continuum := by
  have h454 : (TopologicalSpace.SeparableSpace TopologyByExample.NovakSpace.Carrier) → (TopologyByExample.Cardinals.density TopologyByExample.NovakSpace.Carrier ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.separable-implies-density-at-most-c» (X := X) : TopologyByExample.Cardinals.density TopologyByExample.NovakSpace.Carrier ≤ Cardinal.continuum)
  have h453 : TopologyByExample.Cardinals.density TopologyByExample.NovakSpace.Carrier ≤ Cardinal.continuum := propLogic1 (TopologyByExample.Cardinals.density TopologyByExample.NovakSpace.Carrier ≤ Cardinal.continuum) (TopologicalSpace.SeparableSpace TopologyByExample.NovakSpace.Carrier) fact263 h454
  exact h453

private theorem fact265 : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier := inferInstance

private theorem fact266 : ¬(NormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_normalSpace

private theorem fact267 : ¬(TopologyByExample.ShrinkingSpace TopologyByExample.NovakSpace.Carrier) := by
  have h456 : (TopologyByExample.ShrinkingSpace TopologyByExample.NovakSpace.Carrier) → (NormalSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : TopologyByExample.ShrinkingSpace TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.shrinking-implies-normal» (X := X) : NormalSpace TopologyByExample.NovakSpace.Carrier)
  have h455 : ¬(TopologyByExample.ShrinkingSpace TopologyByExample.NovakSpace.Carrier) := propLogic4 (NormalSpace TopologyByExample.NovakSpace.Carrier) (TopologyByExample.ShrinkingSpace TopologyByExample.NovakSpace.Carrier) fact266 h456
  exact h455

private theorem fact268 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace

private theorem fact269 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.NovakSpace.Carrier) := by
  have h458 : (TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.NovakSpace.Carrier) → (WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.locally-relatively-compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier)
  have h457 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.NovakSpace.Carrier) := propLogic11 (TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.NovakSpace.Carrier) (WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) fact268 h458
  exact h457

private theorem fact270 : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.extremallyDisconnected

private theorem fact271 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance

private theorem fact272 : TotallySeparatedSpace TopologyByExample.NovakSpace.Carrier := by
  have h462 : (ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier) → (T2Space TopologyByExample.NovakSpace.Carrier) → (TotallySeparatedSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1 h2
    let : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := h1
    let : T2Space TopologyByExample.NovakSpace.Carrier := h2
    exact («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.NovakSpace.Carrier)
  have h461 : TotallySeparatedSpace TopologyByExample.NovakSpace.Carrier := propLogic21 (ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier) (T2Space TopologyByExample.NovakSpace.Carrier) (TotallySeparatedSpace TopologyByExample.NovakSpace.Carrier) fact270 fact271 h462
  exact h461

private theorem fact273 : TotallyDisconnectedSpace TopologyByExample.NovakSpace.Carrier := by
  have h463 : (TotallySeparatedSpace TopologyByExample.NovakSpace.Carrier) → (TotallyDisconnectedSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : TotallySeparatedSpace TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.NovakSpace.Carrier)
  have h460 : TotallyDisconnectedSpace TopologyByExample.NovakSpace.Carrier := propLogic1 (TotallyDisconnectedSpace TopologyByExample.NovakSpace.Carrier) (TotallySeparatedSpace TopologyByExample.NovakSpace.Carrier) fact272 h463
  exact h460

private theorem fact274 : ¬(DiscreteTopology TopologyByExample.NovakSpace.Carrier) := by
  have h465 : (DiscreteTopology TopologyByExample.NovakSpace.Carrier) → (WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : DiscreteTopology TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.discrete-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier)
  have h464 : ¬(DiscreteTopology TopologyByExample.NovakSpace.Carrier) := propLogic11 (DiscreteTopology TopologyByExample.NovakSpace.Carrier) (WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) fact268 h465
  exact h464

private theorem fact275 : ¬(LocallyConnectedSpace TopologyByExample.NovakSpace.Carrier) := by
  have h466 : (LocallyConnectedSpace TopologyByExample.NovakSpace.Carrier) → (TotallyDisconnectedSpace TopologyByExample.NovakSpace.Carrier) → (DiscreteTopology TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1 h2
    let : LocallyConnectedSpace TopologyByExample.NovakSpace.Carrier := h1
    let : TotallyDisconnectedSpace TopologyByExample.NovakSpace.Carrier := h2
    exact («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.NovakSpace.Carrier)
  have h459 : ¬(LocallyConnectedSpace TopologyByExample.NovakSpace.Carrier) := propLogic17 (DiscreteTopology TopologyByExample.NovakSpace.Carrier) (LocallyConnectedSpace TopologyByExample.NovakSpace.Carrier) (TotallyDisconnectedSpace TopologyByExample.NovakSpace.Carrier) fact273 fact274 h466
  exact h459

private theorem fact276 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier := by
  have h468 : (ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier) → (T2Space TopologyByExample.NovakSpace.Carrier) → (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1 h2
    let : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := h1
    let : T2Space TopologyByExample.NovakSpace.Carrier := h2
    exact («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := X) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier)
  have h467 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier := propLogic5 (ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier) (T2Space TopologyByExample.NovakSpace.Carrier) fact270 fact271 h468
  exact h467

private theorem fact277 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace

private theorem fact278 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) := by
  have h471 : (CompactSpace TopologyByExample.NovakSpace.Carrier) → (SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : CompactSpace TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.compact-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.NovakSpace.Carrier)
  have h470 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) := propLogic11 (CompactSpace TopologyByExample.NovakSpace.Carrier) (SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) fact277 h471
  exact h470

private theorem fact279 : ¬(TopologyByExample.SubmetacompactSpace TopologyByExample.NovakSpace.Carrier) := by
  have h472 : (CountablyCompactSpace TopologyByExample.NovakSpace.Carrier) → (TopologyByExample.SubmetacompactSpace TopologyByExample.NovakSpace.Carrier) → (CompactSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := h1
    let : TopologyByExample.SubmetacompactSpace TopologyByExample.NovakSpace.Carrier := h2
    exact («conditional_rule.countably-compact-submetacompact-implies-compact» (X := X) : CompactSpace TopologyByExample.NovakSpace.Carrier)
  have h469 : ¬(TopologyByExample.SubmetacompactSpace TopologyByExample.NovakSpace.Carrier) := propLogic23 (CompactSpace TopologyByExample.NovakSpace.Carrier) (CountablyCompactSpace TopologyByExample.NovakSpace.Carrier) (TopologyByExample.SubmetacompactSpace TopologyByExample.NovakSpace.Carrier) fact255 fact278 h472
  exact h469

private theorem fact280 : ¬(TopologyByExample.SubparacompactSpace TopologyByExample.NovakSpace.Carrier) := by
  have h474 : (TopologyByExample.SubparacompactSpace TopologyByExample.NovakSpace.Carrier) → (TopologyByExample.SubmetacompactSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : TopologyByExample.SubparacompactSpace TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.subparacompact-implies-submetacompact» (X := X) : TopologyByExample.SubmetacompactSpace TopologyByExample.NovakSpace.Carrier)
  have h473 : ¬(TopologyByExample.SubparacompactSpace TopologyByExample.NovakSpace.Carrier) := propLogic4 (TopologyByExample.SubmetacompactSpace TopologyByExample.NovakSpace.Carrier) (TopologyByExample.SubparacompactSpace TopologyByExample.NovakSpace.Carrier) fact279 h474
  exact h473

private theorem fact281 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier < Cardinal.continuum) := TopologyByExample.NovakSpace.not_cardinalityLessThanContinuum

private theorem fact282 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier = Cardinal.continuum) := TopologyByExample.NovakSpace.not_cardinalityContinuum

private theorem fact283 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier ≤ Cardinal.continuum) := by
  have h476 : (Cardinal.mk TopologyByExample.NovakSpace.Carrier ≤ Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.NovakSpace.Carrier = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.NovakSpace.Carrier = Cardinal.continuum)
  have h475 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier ≤ Cardinal.continuum) := propLogic34 (Cardinal.mk TopologyByExample.NovakSpace.Carrier ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.NovakSpace.Carrier = Cardinal.continuum) (Cardinal.mk TopologyByExample.NovakSpace.Carrier < Cardinal.continuum) fact281 fact282 h476
  exact h475

private theorem fact284 : ¬(TopologyByExample.CollectionwiseNormalSpace TopologyByExample.NovakSpace.Carrier) := by
  have h478 : (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.NovakSpace.Carrier) → (NormalSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.collectionwise-normal-implies-normal» (X := X) : NormalSpace TopologyByExample.NovakSpace.Carrier)
  have h477 : ¬(TopologyByExample.CollectionwiseNormalSpace TopologyByExample.NovakSpace.Carrier) := propLogic11 (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.NovakSpace.Carrier) (NormalSpace TopologyByExample.NovakSpace.Carrier) fact266 h478
  exact h477

private theorem fact285 : RegularSpace TopologyByExample.NovakSpace.Carrier := by
  have h480 : (CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier) → (RegularSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace TopologyByExample.NovakSpace.Carrier)
  have h479 : RegularSpace TopologyByExample.NovakSpace.Carrier := propLogic0 (CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier) (RegularSpace TopologyByExample.NovakSpace.Carrier) fact265 h480
  exact h479

private theorem fact286 : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.NovakSpace.Carrier) := by
  have h482 : (CountablyCompactSpace TopologyByExample.NovakSpace.Carrier) → (TopologyByExample.MetaLindelofSpace TopologyByExample.NovakSpace.Carrier) → (CompactSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := h1
    let : TopologyByExample.MetaLindelofSpace TopologyByExample.NovakSpace.Carrier := h2
    exact («conditional_rule.countably-compact-meta-lindelof-implies-compact» (X := X) : CompactSpace TopologyByExample.NovakSpace.Carrier)
  have h481 : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.NovakSpace.Carrier) := propLogic23 (CompactSpace TopologyByExample.NovakSpace.Carrier) (CountablyCompactSpace TopologyByExample.NovakSpace.Carrier) (TopologyByExample.MetaLindelofSpace TopologyByExample.NovakSpace.Carrier) fact255 fact278 h482
  exact h481

private theorem fact287 : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier ∧ T2Space TopologyByExample.NovakSpace.Carrier := by
  have h484 : (CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier) → (T2Space TopologyByExample.NovakSpace.Carrier) → (CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier ∧ T2Space TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1 h2
    let : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier := h1
    let : T2Space TopologyByExample.NovakSpace.Carrier := h2
    exact («conditional_rule.conditions-imply-tychonoff» (X := X) : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier ∧ T2Space TopologyByExample.NovakSpace.Carrier)
  have h483 : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier ∧ T2Space TopologyByExample.NovakSpace.Carrier := propLogic21 (CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier) (T2Space TopologyByExample.NovakSpace.Carrier) (CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier ∧ T2Space TopologyByExample.NovakSpace.Carrier) fact265 fact271 h484
  exact h483

private theorem fact288 : TopologyByExample.SemiregularSpace TopologyByExample.NovakSpace.Carrier := by
  have h487 : (RegularSpace TopologyByExample.NovakSpace.Carrier) → (TopologyByExample.SemiregularSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : RegularSpace TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.regular-implies-semiregular» (X := X) : TopologyByExample.SemiregularSpace TopologyByExample.NovakSpace.Carrier)
  have h486 : TopologyByExample.SemiregularSpace TopologyByExample.NovakSpace.Carrier := propLogic0 (RegularSpace TopologyByExample.NovakSpace.Carrier) (TopologyByExample.SemiregularSpace TopologyByExample.NovakSpace.Carrier) fact285 h487
  exact h486

private theorem fact289 : ZeroDimensionalSpace TopologyByExample.NovakSpace.Carrier := by
  have h488 : (ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier) → (TopologyByExample.SemiregularSpace TopologyByExample.NovakSpace.Carrier) → (ZeroDimensionalSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1 h2
    let : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := h1
    let : TopologyByExample.SemiregularSpace TopologyByExample.NovakSpace.Carrier := h2
    exact («conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.NovakSpace.Carrier)
  have h485 : ZeroDimensionalSpace TopologyByExample.NovakSpace.Carrier := propLogic21 (ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier) (TopologyByExample.SemiregularSpace TopologyByExample.NovakSpace.Carrier) (ZeroDimensionalSpace TopologyByExample.NovakSpace.Carrier) fact270 fact288 h488
  exact h485

private theorem fact290 : ¬(TopologyByExample.ParaLindelofSpace TopologyByExample.NovakSpace.Carrier) := by
  have h490 : (TopologyByExample.ParaLindelofSpace TopologyByExample.NovakSpace.Carrier) → (TopologyByExample.MetaLindelofSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : TopologyByExample.ParaLindelofSpace TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.para-lindelof-implies-meta-lindelof» (X := X) : TopologyByExample.MetaLindelofSpace TopologyByExample.NovakSpace.Carrier)
  have h489 : ¬(TopologyByExample.ParaLindelofSpace TopologyByExample.NovakSpace.Carrier) := propLogic4 (TopologyByExample.MetaLindelofSpace TopologyByExample.NovakSpace.Carrier) (TopologyByExample.ParaLindelofSpace TopologyByExample.NovakSpace.Carrier) fact286 h490
  exact h489

private theorem fact291 : ¬(TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.NovakSpace.Carrier) := by
  have h492 : (TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.NovakSpace.Carrier) → (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.strongly-collectionwise-normal-implies-collectionwise-normal» (X := X) : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.NovakSpace.Carrier)
  have h491 : ¬(TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.NovakSpace.Carrier) := propLogic4 (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.NovakSpace.Carrier) (TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.NovakSpace.Carrier) fact284 h492
  exact h491

private theorem fact292 : ¬(TopologyByExample.UltranormalSpace TopologyByExample.NovakSpace.Carrier) := by
  have h494 : (TopologyByExample.UltranormalSpace TopologyByExample.NovakSpace.Carrier) → (NormalSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : TopologyByExample.UltranormalSpace TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.ultranormal-implies-normal» (X := X) : NormalSpace TopologyByExample.NovakSpace.Carrier)
  have h493 : ¬(TopologyByExample.UltranormalSpace TopologyByExample.NovakSpace.Carrier) := propLogic4 (NormalSpace TopologyByExample.NovakSpace.Carrier) (TopologyByExample.UltranormalSpace TopologyByExample.NovakSpace.Carrier) fact266 h494
  exact h493

private theorem fact293 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_countablyTightSpace

private theorem fact294 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) := by
  have h497 : (SequentialSpace TopologyByExample.NovakSpace.Carrier) → (TopologyByExample.CountablyTightSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : SequentialSpace TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.sequential-implies-countable-tightness» (X := X) : TopologyByExample.CountablyTightSpace TopologyByExample.NovakSpace.Carrier)
  have h496 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) := propLogic4 (TopologyByExample.CountablyTightSpace TopologyByExample.NovakSpace.Carrier) (SequentialSpace TopologyByExample.NovakSpace.Carrier) fact293 h497
  exact h496

private theorem fact295 : ¬(TopologyByExample.RadialMore.Weak TopologyByExample.NovakSpace.Carrier) := by
  have h498 : (TopologyByExample.RadialMore.Weak TopologyByExample.NovakSpace.Carrier) → (SequentialSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : TopologyByExample.RadialMore.Weak TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.weakly-first-countable-implies-sequential» (X := X) : SequentialSpace TopologyByExample.NovakSpace.Carrier)
  have h495 : ¬(TopologyByExample.RadialMore.Weak TopologyByExample.NovakSpace.Carrier) := propLogic4 (SequentialSpace TopologyByExample.NovakSpace.Carrier) (TopologyByExample.RadialMore.Weak TopologyByExample.NovakSpace.Carrier) fact294 h498
  exact h495

private theorem fact296 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.NovakSpace.Carrier) := by
  have h500 : (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.NovakSpace.Carrier) → (NormalSpace TopologyByExample.NovakSpace.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.NovakSpace.Carrier
    intro h1
    let : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.NovakSpace.Carrier := h1
    exact («conditional_rule.weakly-infinite-dimensional-implies-normal» (X := X) : NormalSpace TopologyByExample.NovakSpace.Carrier)
  have h499 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.NovakSpace.Carrier) := propLogic4 (NormalSpace TopologyByExample.NovakSpace.Carrier) (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.NovakSpace.Carrier) fact266 h500
  exact h499

private theorem fact297 : TopologyByExample.LocalModels.Charts TopologyByExample.Telophase (Set.Ici (0 : ℝ)) := TopologyByExample.LocalModels.telophase

private theorem fact298 : TopologyByExample.LocalModels.Fixed true TopologyByExample.Telophase := by
  have h503 : (TopologyByExample.LocalModels.Charts TopologyByExample.Telophase (Set.Ici (0 : ℝ))) → (TopologyByExample.LocalModels.Fixed true TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    exact («conditional_rule.locally-half-line-implies-locally-n-euclidean-half-space» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Fixed true TopologyByExample.Telophase)
  have h502 : TopologyByExample.LocalModels.Fixed true TopologyByExample.Telophase := propLogic0 (TopologyByExample.LocalModels.Charts TopologyByExample.Telophase (Set.Ici (0 : ℝ))) (TopologyByExample.LocalModels.Fixed true TopologyByExample.Telophase) fact297 h503
  exact h502

private theorem fact299 : TopologyByExample.LocalModels.Variable true TopologyByExample.Telophase := by
  have h504 : (TopologyByExample.LocalModels.Fixed true TopologyByExample.Telophase) → (TopologyByExample.LocalModels.Variable true TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    exact («conditional_rule.locally-n-euclidean-half-space-implies-locally-euclidean-half-space» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Variable true TopologyByExample.Telophase)
  have h501 : TopologyByExample.LocalModels.Variable true TopologyByExample.Telophase := propLogic1 (TopologyByExample.LocalModels.Variable true TopologyByExample.Telophase) (TopologyByExample.LocalModels.Fixed true TopologyByExample.Telophase) fact298 h504
  exact h501

private theorem fact300 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace

private theorem fact301 : PreconnectedSpace TopologyByExample.Telophase := by
  have h508 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase) → (PreconnectedSpace TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Telophase)
  have h507 : PreconnectedSpace TopologyByExample.Telophase := propLogic1 (PreconnectedSpace TopologyByExample.Telophase) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase) fact300 h508
  exact h507

private theorem fact302 : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.locallyInjectivelyPathConnectedSpace

private theorem fact303 : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_injectivelyPathConnectedSpace

private theorem fact304 : ¬(NormalSpace TopologyByExample.Telophase) := by
  have h509 : (NormalSpace TopologyByExample.Telophase) → (PreconnectedSpace TopologyByExample.Telophase) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Telophase) → (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1 h2 h3
    let : NormalSpace TopologyByExample.Telophase := h1
    let : PreconnectedSpace TopologyByExample.Telophase := h2
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Telophase := h3
    exact («conditional_rule.normal-connected-locally-arc-connected-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Telophase)
  have h506 : ¬(NormalSpace TopologyByExample.Telophase) := propLogic35 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Telophase) (PreconnectedSpace TopologyByExample.Telophase) (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Telophase) (NormalSpace TopologyByExample.Telophase) fact301 fact302 fact303 h509
  exact h506

private theorem fact305 : ¬(TopologyByExample.ShrinkingSpace TopologyByExample.Telophase) := by
  have h510 : (TopologyByExample.ShrinkingSpace TopologyByExample.Telophase) → (NormalSpace TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : TopologyByExample.ShrinkingSpace TopologyByExample.Telophase := h1
    exact («conditional_rule.shrinking-implies-normal» (X := X) : NormalSpace TopologyByExample.Telophase)
  have h505 : ¬(TopologyByExample.ShrinkingSpace TopologyByExample.Telophase) := propLogic4 (NormalSpace TopologyByExample.Telophase) (TopologyByExample.ShrinkingSpace TopologyByExample.Telophase) fact304 h510
  exact h505

private theorem fact306 : ¬(TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Telophase) := by
  have h513 : (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Telophase) → (NormalSpace TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Telophase := h1
    exact («conditional_rule.collectionwise-normal-implies-normal» (X := X) : NormalSpace TopologyByExample.Telophase)
  have h512 : ¬(TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Telophase) := propLogic11 (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Telophase) (NormalSpace TopologyByExample.Telophase) fact304 h513
  exact h512

private theorem fact307 : ¬(TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.Telophase) := by
  have h514 : (TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.Telophase) → (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.Telophase := h1
    exact («conditional_rule.strongly-collectionwise-normal-implies-collectionwise-normal» (X := X) : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Telophase)
  have h511 : ¬(TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.Telophase) := propLogic4 (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Telophase) (TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.Telophase) fact306 h514
  exact h511

private theorem fact308 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.Telophase) := by
  have h516 : (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.Telophase) → (NormalSpace TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.Telophase := h1
    exact («conditional_rule.weakly-infinite-dimensional-implies-normal» (X := X) : NormalSpace TopologyByExample.Telophase)
  have h515 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.Telophase) := propLogic4 (NormalSpace TopologyByExample.Telophase) (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.Telophase) fact304 h516
  exact h515

private theorem fact309 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space

private theorem fact310 : T0Space TopologyByExample.Telophase := by
  have h519 : (T1Space TopologyByExample.Telophase) → (T0Space TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : T1Space TopologyByExample.Telophase := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.Telophase)
  have h518 : T0Space TopologyByExample.Telophase := propLogic1 (T0Space TopologyByExample.Telophase) (T1Space TopologyByExample.Telophase) fact309 h519
  exact h518

private theorem fact311 : ¬(T2Space TopologyByExample.Telophase) := by
  have h521 : (T2Space TopologyByExample.Telophase) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase) → (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1 h2
    let : T2Space TopologyByExample.Telophase := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Telophase)
  have h520 : ¬(T2Space TopologyByExample.Telophase) := propLogic27 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Telophase) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase) (T2Space TopologyByExample.Telophase) fact300 fact303 h521
  exact h520

private theorem fact312 : ¬(R1Space TopologyByExample.Telophase) := by
  have h522 : (R1Space TopologyByExample.Telophase) → (T0Space TopologyByExample.Telophase) → (T2Space TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1 h2
    let : R1Space TopologyByExample.Telophase := h1
    let : T0Space TopologyByExample.Telophase := h2
    exact («conditional_rule.r1-t0-implies-t2» (X := X) : T2Space TopologyByExample.Telophase)
  have h517 : ¬(R1Space TopologyByExample.Telophase) := propLogic24 (R1Space TopologyByExample.Telophase) (T0Space TopologyByExample.Telophase) (T2Space TopologyByExample.Telophase) fact310 fact311 h522
  exact h517

private theorem fact313 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.Telophase := by
  have h524 : (TopologyByExample.LocalModels.Variable true TopologyByExample.Telophase) → (TopologyByExample.LocallyMetrizableSpace TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    exact («conditional_rule.locally-euclidean-half-space-implies-locally-metrizable» (X := X) (h1 := h1) : TopologyByExample.LocallyMetrizableSpace TopologyByExample.Telophase)
  have h523 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.Telophase := propLogic0 (TopologyByExample.LocalModels.Variable true TopologyByExample.Telophase) (TopologyByExample.LocallyMetrizableSpace TopologyByExample.Telophase) fact299 h524
  exact h523

private theorem fact314 : ¬(T25Space TopologyByExample.Telophase) := by
  have h526 : (T25Space TopologyByExample.Telophase) → (T2Space TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : T25Space TopologyByExample.Telophase := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space TopologyByExample.Telophase)
  have h525 : ¬(T25Space TopologyByExample.Telophase) := propLogic4 (T2Space TopologyByExample.Telophase) (T25Space TopologyByExample.Telophase) fact311 h526
  exact h525

private theorem fact315 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_semiregularSpace

private theorem fact316 : ContractibleSpace TopologyByExample.Telophase := TopologyByExample.HomotopyMore.telophase

private theorem fact317 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.Telophase) := by
  have h528 : (ContractibleSpace TopologyByExample.Telophase) → (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.Telophase)) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : ContractibleSpace TopologyByExample.Telophase := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.Telophase))
  have h527 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.Telophase) := propLogic0 (ContractibleSpace TopologyByExample.Telophase) (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.Telophase)) fact316 h528
  exact h527

private theorem fact318 : ¬(RegularSpace TopologyByExample.Telophase) := by
  have h531 : (RegularSpace TopologyByExample.Telophase) → (TopologyByExample.SemiregularSpace TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : RegularSpace TopologyByExample.Telophase := h1
    exact («conditional_rule.regular-implies-semiregular» (X := X) : TopologyByExample.SemiregularSpace TopologyByExample.Telophase)
  have h530 : ¬(RegularSpace TopologyByExample.Telophase) := propLogic11 (RegularSpace TopologyByExample.Telophase) (TopologyByExample.SemiregularSpace TopologyByExample.Telophase) fact315 h531
  exact h530

private theorem fact319 : ¬(CompletelyRegularSpace TopologyByExample.Telophase) := by
  have h532 : (CompletelyRegularSpace TopologyByExample.Telophase) → (RegularSpace TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : CompletelyRegularSpace TopologyByExample.Telophase := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace TopologyByExample.Telophase)
  have h529 : ¬(CompletelyRegularSpace TopologyByExample.Telophase) := propLogic11 (CompletelyRegularSpace TopologyByExample.Telophase) (RegularSpace TopologyByExample.Telophase) fact318 h532
  exact h529

private theorem fact320 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Telophase) := by
  have h534 : (TopologyByExample.FullyT4Space TopologyByExample.Telophase) → (NormalSpace TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : TopologyByExample.FullyT4Space TopologyByExample.Telophase := h1
    exact («conditional_rule.fully-t4-implies-normal» (X := X) : NormalSpace TopologyByExample.Telophase)
  have h533 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Telophase) := propLogic11 (TopologyByExample.FullyT4Space TopologyByExample.Telophase) (NormalSpace TopologyByExample.Telophase) fact304 h534
  exact h533

private theorem fact321 : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.Telophase) := by
  have h537 : (ContractibleSpace TopologyByExample.Telophase) → (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.Telophase)) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : ContractibleSpace TopologyByExample.Telophase := h1
    exact («conditional_rule.contractible-implies-weakly-locally-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.Telophase))
  have h536 : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.Telophase) := propLogic0 (ContractibleSpace TopologyByExample.Telophase) (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.Telophase)) fact316 h537
  exact h536

private theorem fact322 : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.Telophase) := by
  have h538 : (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.Telophase)) → (TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.Telophase)) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    exact («conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.Telophase))
  have h535 : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.Telophase) := propLogic1 (TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.Telophase)) (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.Telophase)) fact321 h538
  exact h535

private theorem fact323 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Telophase) := by
  have h540 : (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Telophase) → (T25Space TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Telophase := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space TopologyByExample.Telophase)
  have h539 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Telophase) := propLogic11 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Telophase) (T25Space TopologyByExample.Telophase) fact314 h540
  exact h539

private theorem fact324 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace

private theorem fact325 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) := by
  have h543 : (TopologyByExample.KCSpace TopologyByExample.Telophase) → (TopologyByExample.CoherentSpace TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : TopologyByExample.KCSpace TopologyByExample.Telophase := h1
    exact («conditional_rule.kc-implies-coherent» (X := X) : TopologyByExample.CoherentSpace TopologyByExample.Telophase)
  have h542 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) := propLogic4 (TopologyByExample.CoherentSpace TopologyByExample.Telophase) (TopologyByExample.KCSpace TopologyByExample.Telophase) fact324 h543
  exact h542

private theorem fact326 : ¬(TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.Telophase) := by
  have h544 : (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.Telophase) → (TopologyByExample.KCSpace TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.Telophase := h1
    exact («conditional_rule.k1-hausdorff-implies-kc-space» (X := X) : TopologyByExample.KCSpace TopologyByExample.Telophase)
  have h541 : ¬(TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.Telophase) := propLogic11 (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.Telophase) (TopologyByExample.KCSpace TopologyByExample.Telophase) fact325 h544
  exact h541

private theorem fact327 : TopologyByExample.LocallyHausdorffSpace TopologyByExample.Telophase := by
  have h546 : (TopologyByExample.LocallyMetrizableSpace TopologyByExample.Telophase) → (TopologyByExample.LocallyHausdorffSpace TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : TopologyByExample.LocallyMetrizableSpace TopologyByExample.Telophase := h1
    exact («conditional_rule.locally-metrizable-implies-locally-hausdorff» (X := X) : TopologyByExample.LocallyHausdorffSpace TopologyByExample.Telophase)
  have h545 : TopologyByExample.LocallyHausdorffSpace TopologyByExample.Telophase := propLogic1 (TopologyByExample.LocallyHausdorffSpace TopologyByExample.Telophase) (TopologyByExample.LocallyMetrizableSpace TopologyByExample.Telophase) fact313 h546
  exact h545

private theorem fact328 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.Telophase) := by
  have h548 : (T1Space TopologyByExample.Telophase) → (TopologyByExample.PseudonormalSpace TopologyByExample.Telophase) → (RegularSpace TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1 h2
    let : T1Space TopologyByExample.Telophase := h1
    let : TopologyByExample.PseudonormalSpace TopologyByExample.Telophase := h2
    exact («conditional_rule.t1-pseudonormal-implies-regular» (X := X) : RegularSpace TopologyByExample.Telophase)
  have h547 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.Telophase) := propLogic36 (TopologyByExample.PseudonormalSpace TopologyByExample.Telophase) (RegularSpace TopologyByExample.Telophase) (T1Space TopologyByExample.Telophase) fact309 fact318 h548
  exact h547

private theorem fact329 : SimplyConnectedSpace TopologyByExample.Telophase := by
  have h551 : (ContractibleSpace TopologyByExample.Telophase) → (SimplyConnectedSpace TopologyByExample.Telophase) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : ContractibleSpace TopologyByExample.Telophase := h1
    exact («conditional_rule.contractible-implies-simply-connected» (X := X) : SimplyConnectedSpace TopologyByExample.Telophase)
  have h550 : SimplyConnectedSpace TopologyByExample.Telophase := propLogic0 (ContractibleSpace TopologyByExample.Telophase) (SimplyConnectedSpace TopologyByExample.Telophase) fact316 h551
  exact h550

private theorem fact330 : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.Telophase) := by
  have h552 : (SimplyConnectedSpace TopologyByExample.Telophase) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.Telophase)) := by
    clear * -
    let X : Type _ := TopologyByExample.Telophase
    intro h1
    let : SimplyConnectedSpace TopologyByExample.Telophase := h1
    exact («conditional_rule.simply-connected-implies-weakly-locally-simply-connected» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.Telophase))
  have h549 : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.Telophase) := propLogic0 (SimplyConnectedSpace TopologyByExample.Telophase) (TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.Telophase)) fact329 h552
  exact h549

private theorem fact331 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h555 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h555

private theorem fact332 : Finite Bool := by
  have h558 : Finite Bool := inferInstance
  let : Finite Bool := h558
  have h557 : Finite Bool := (by
    let X := Bool
    let h_finite := h558
    exact (inferInstance))
  exact h557

private theorem fact333 : CompactSpace Bool := by
  have h559 : (Finite Bool) → (CompactSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : Finite Bool := h1
    exact («conditional_rule.finite-implies-compact» (X := X) : CompactSpace Bool)
  have h556 : CompactSpace Bool := propLogic1 (CompactSpace Bool) (Finite Bool) fact332 h559
  exact h556

private theorem fact334 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h560 : ((CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (CompactSpace Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    let Y : Type _ := Bool
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (CompactSpace Bool))
  have h554 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := propLogic37 (CompactSpace Bool) (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact331 fact333 h560
  exact h554

private theorem fact335 : TopologyByExample.CompactTests.KOmega false (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h561 : (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) → (TopologyByExample.CompactTests.KOmega false (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
    intro h1
    let : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1
    exact («conditional_rule.compact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))
  have h553 : TopologyByExample.CompactTests.KOmega false (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := propLogic0 (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (TopologyByExample.CompactTests.KOmega false (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact334 h561
  exact h553

private theorem fact336 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h566 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h566
  have h567 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h566
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h567
  have h568 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h566
    let h_nontrivial := h567
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h568
  have h565 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h566
    let h_nontrivial := h567
    let h_nonempty := h568
    exact (inferInstance))
  exact h565

private theorem fact337 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := by
  have h570 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h570
  have h569 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h570
    exact (not_countable))
  exact h569

private theorem fact338 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h571 : (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) → (∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    intro h1 h2
    let : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1
    exact («conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := X) (h2 := h2) : Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))
  have h564 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic10 (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) fact336 fact337 h571
  exact h564

private theorem fact339 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := by
  have h572 : (TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) → (∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    intro h1
    let : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h563 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := propLogic4 (∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) fact338 h572
  exact h563

private theorem fact340 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
  have h573 : ((TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (TopologicalSpace.SeparableSpace Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    let Y : Type _ := Bool
    exact («conditional_rule.sum-separable» (X := X) (Y := Y) : (TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (TopologicalSpace.SeparableSpace Bool))
  have h562 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := propLogic38 (TopologicalSpace.SeparableSpace Bool) (TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact339 h573
  exact h562

private theorem fact341 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h579 : (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) → (SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    intro h1
    let : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1
    exact («conditional_rule.compact-implies-sigma-compact» (X := X) : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))
  have h578 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := propLogic0 (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) fact331 h579
  exact h578

private theorem fact342 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h580 : (SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) → (LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    intro h1
    let : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1
    exact («conditional_rule.sigma-compact-implies-lindelof» (X := X) : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))
  have h577 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := propLogic1 (LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) fact341 h580
  exact h577

private theorem fact343 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine

private theorem fact344 : SecondCountableTopology Bool := by
  have h583 : (TopologyByExample.EmbeddableInRealLine Bool) → (SecondCountableTopology Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.EmbeddableInRealLine Bool := h1
    exact («conditional_rule.embeddable-in-real-line-implies-second-countable» (X := X) : SecondCountableTopology Bool)
  have h582 : SecondCountableTopology Bool := propLogic0 (TopologyByExample.EmbeddableInRealLine Bool) (SecondCountableTopology Bool) fact343 h583
  exact h582

private theorem fact345 : LindelofSpace Bool := by
  have h584 : (SecondCountableTopology Bool) → (LindelofSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : SecondCountableTopology Bool := h1
    exact («conditional_rule.second-countable-implies-lindelof» (X := X) : LindelofSpace Bool)
  have h581 : LindelofSpace Bool := propLogic1 (LindelofSpace Bool) (SecondCountableTopology Bool) fact344 h584
  exact h581

private theorem fact346 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h585 : ((LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (LindelofSpace Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    let Y : Type _ := Bool
    exact («conditional_rule.sum-lindelof» (X := X) (Y := Y) : (LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (LindelofSpace Bool))
  have h576 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := propLogic37 (LindelofSpace Bool) (LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact342 fact345 h585
  exact h576

private theorem fact347 : ¬(HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := by
  have h589 : (HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) → (∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    intro h1
    let : HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1
    exact («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h588 : ¬(HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := propLogic4 (∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) fact338 h589
  exact h588

private theorem fact348 : ¬(HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
  have h590 : ((HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (HereditarilyLindelofSpace Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    let Y : Type _ := Bool
    exact («conditional_rule.sum-hereditarily-lindelof» (X := X) (Y := Y) : (HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (HereditarilyLindelofSpace Bool))
  have h587 : ¬(HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := propLogic38 (HereditarilyLindelofSpace Bool) (HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact347 h590
  exact h587

private theorem fact349 : ¬(TopologyByExample.CountableNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
  have h591 : (TopologyByExample.CountableNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) → (HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
    intro h1
    let : TopologyByExample.CountableNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1
    exact («conditional_rule.countable-network-implies-hereditarily-lindelof» (X := X) : HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))
  have h586 : ¬(TopologyByExample.CountableNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := propLogic11 (TopologyByExample.CountableNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact348 h591
  exact h586

private theorem fact350 : ¬(TopologyByExample.SigmaLocallyFiniteNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
  have h592 : (TopologyByExample.SigmaLocallyFiniteNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) → (LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) → (TopologyByExample.CountableNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
    intro h1 h2
    let : TopologyByExample.SigmaLocallyFiniteNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1
    let : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2
    exact («conditional_rule.sigma-locally-finite-network-lindelof-implies-countable-network» (X := X) : TopologyByExample.CountableNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))
  have h575 : ¬(TopologyByExample.SigmaLocallyFiniteNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := propLogic27 (TopologyByExample.CountableNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (TopologyByExample.SigmaLocallyFiniteNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact346 fact349 h592
  exact h575

private theorem fact351 : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
  have h593 : (TopologyByExample.SigmaLocallyFiniteKNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) → (TopologyByExample.SigmaLocallyFiniteNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteKNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1
    exact («conditional_rule.sigma-locally-finite-k-network-implies-sigma-locally-finite-network» (X := X) : TopologyByExample.SigmaLocallyFiniteNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))
  have h574 : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := propLogic11 (TopologyByExample.SigmaLocallyFiniteKNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (TopologyByExample.SigmaLocallyFiniteNetwork (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact350 h593
  exact h574

private theorem fact352 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h597 : (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) → (WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    intro h1
    let : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))
  have h596 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := propLogic0 (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) fact331 h597
  exact h596

private theorem fact353 : DiscreteTopology Bool := by
  have h599 : DiscreteTopology Bool := (by
    let X := Bool
    exact (inferInstance))
  exact h599

private theorem fact354 : WeaklyLocallyCompactSpace Bool := by
  have h600 : (DiscreteTopology Bool) → (WeaklyLocallyCompactSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : DiscreteTopology Bool := h1
    exact («conditional_rule.discrete-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace Bool)
  have h598 : WeaklyLocallyCompactSpace Bool := propLogic0 (DiscreteTopology Bool) (WeaklyLocallyCompactSpace Bool) fact353 h600
  exact h598

private theorem fact355 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h601 : ((WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (WeaklyLocallyCompactSpace Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    let Y : Type _ := Bool
    exact («conditional_rule.sum-weakly-locally-compact» (X := X) (Y := Y) : (WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (WeaklyLocallyCompactSpace Bool))
  have h595 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := propLogic37 (WeaklyLocallyCompactSpace Bool) (WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact352 fact354 h601
  exact h595

private theorem fact356 : SigmaCompactSpace Bool := by
  have h604 : (CompactSpace Bool) → (SigmaCompactSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : CompactSpace Bool := h1
    exact («conditional_rule.compact-implies-sigma-compact» (X := X) : SigmaCompactSpace Bool)
  have h603 : SigmaCompactSpace Bool := propLogic0 (CompactSpace Bool) (SigmaCompactSpace Bool) fact333 h604
  exact h603

private theorem fact357 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h605 : ((SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (SigmaCompactSpace Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    let Y : Type _ := Bool
    exact («conditional_rule.sum-sigma-compact» (X := X) (Y := Y) : (SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (SigmaCompactSpace Bool))
  have h602 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := propLogic37 (SigmaCompactSpace Bool) (SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact341 fact356 h605
  exact h602

private theorem fact358 : TopologyByExample.CompactTests.Hemicompact (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h606 : (WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) → (SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) → (TopologyByExample.CompactTests.Hemicompact (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
    intro h1 h2
    let : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1
    let : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2
    exact («conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X := X) : TopologyByExample.CompactTests.Hemicompact (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))
  have h594 : TopologyByExample.CompactTests.Hemicompact (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := propLogic7 (TopologyByExample.CompactTests.Hemicompact (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact355 fact357 h606
  exact h594

private theorem fact359 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h611 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h611

private theorem fact360 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h612 : (AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) → (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    intro h1
    let : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1
    exact («conditional_rule.alexandrov-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))
  have h610 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := propLogic0 (AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) fact359 h612
  exact h610

private theorem fact361 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h613 : (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) → (LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))
  have h609 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := propLogic1 (LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) fact360 h613
  exact h609

private theorem fact362 : LocallyConnectedSpace Bool := by
  have h615 : (DiscreteTopology Bool) → (LocallyConnectedSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : DiscreteTopology Bool := h1
    exact («conditional_rule.discrete-implies-locally-connected» (X := X) : LocallyConnectedSpace Bool)
  have h614 : LocallyConnectedSpace Bool := propLogic0 (DiscreteTopology Bool) (LocallyConnectedSpace Bool) fact353 h615
  exact h614

private theorem fact363 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h616 : ((LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (LocallyConnectedSpace Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    let Y : Type _ := Bool
    exact («conditional_rule.sum-locally-connected» (X := X) (Y := Y) : (LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (LocallyConnectedSpace Bool))
  have h608 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := propLogic37 (LocallyConnectedSpace Bool) (LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact361 fact362 h616
  exact h608

private theorem fact364 : TopologyByExample.LocalHomotopy.OpenComponents ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
  have h617 : (LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) → (TopologyByExample.LocalHomotopy.OpenComponents ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
    intro h1
    let : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1
    exact («conditional_rule.locally-connected-implies-open-components» (X := X) : TopologyByExample.LocalHomotopy.OpenComponents ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
  have h607 : TopologyByExample.LocalHomotopy.OpenComponents ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := propLogic0 (LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (TopologyByExample.LocalHomotopy.OpenComponents ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) fact363 h617
  exact h607

private theorem fact365 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.EitherOr.almost

private theorem fact366 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := TopologyByExample.DomainTheorySeedValues.eitherOr_not_noetherianSpace

private theorem fact367 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
  have h620 : (Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) → (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
    intro h1
    let : Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1
    exact («conditional_rule.finite-implies-noetherian» (X := X) : TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))
  have h619 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := propLogic11 (Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact366 h620
  exact h619

private theorem fact368 : ¬(TopologyByExample.TorontoSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
  have h621 : (TopologyByExample.TorontoSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) → (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) → (Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
    intro h1 h2
    let : TopologyByExample.TorontoSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1
    let : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h2
    exact («conditional_rule.toronto-almost-discrete-implies-finite» (X := X) : Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))
  have h618 : ¬(TopologyByExample.TorontoSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := propLogic32 (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (TopologyByExample.TorontoSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact365 fact367 h621
  exact h618

private theorem fact369 : TopologyByExample.LocallyInjectivelyPathConnectedSpace Bool := by
  have h626 : (DiscreteTopology Bool) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : DiscreteTopology Bool := h1
    exact («conditional_rule.discrete-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyInjectivelyPathConnectedSpace Bool)
  have h625 : TopologyByExample.LocallyInjectivelyPathConnectedSpace Bool := propLogic0 (DiscreteTopology Bool) (TopologyByExample.LocallyInjectivelyPathConnectedSpace Bool) fact353 h626
  exact h625

private theorem fact370 : LocallyPathConnectedSpace Bool := by
  have h627 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace Bool) → (LocallyPathConnectedSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace Bool := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace Bool)
  have h624 : LocallyPathConnectedSpace Bool := propLogic0 (TopologyByExample.LocallyInjectivelyPathConnectedSpace Bool) (LocallyPathConnectedSpace Bool) fact369 h627
  exact h624

private theorem fact371 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h628 : ((LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (LocallyPathConnectedSpace Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    let Y : Type _ := Bool
    exact («conditional_rule.sum-locally-path-connected» (X := X) (Y := Y) : (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (LocallyPathConnectedSpace Bool))
  have h623 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := propLogic37 (LocallyPathConnectedSpace Bool) (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact360 fact370 h628
  exact h623

private theorem fact372 : TopologyByExample.LocalHomotopy.OpenPathComponents ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
  have h629 : (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) → (TopologyByExample.LocalHomotopy.OpenPathComponents ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1
    exact («conditional_rule.locally-path-connected-implies-open-path-components» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
  have h622 : TopologyByExample.LocalHomotopy.OpenPathComponents ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := propLogic0 (LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (TopologyByExample.LocalHomotopy.OpenPathComponents ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) fact371 h629
  exact h622

private theorem fact373 : ¬(TopologyByExample.CountablePiWeight (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
  have h631 : (TopologyByExample.CountablePiWeight (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) → (TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
    intro h1
    let : TopologyByExample.CountablePiWeight (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1
    exact («conditional_rule.countable-pi-weight-implies-separable» (X := X) : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))
  have h630 : ¬(TopologyByExample.CountablePiWeight (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := propLogic11 (TopologyByExample.CountablePiWeight (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact340 h631
  exact h630

private theorem fact374 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h634 : ((∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set Bool), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    let Y : Type _ := Bool
    exact («conditional_rule.sum-countable-chain-condition» (X := X) (Y := Y) : (∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set Bool), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
  have h633 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic38 (∀ S : Set (Set Bool), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) fact338 h634
  exact h633

private theorem fact375 : ¬(TopologyByExample.CountableSpread (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
  have h635 : (TopologyByExample.CountableSpread (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) → (∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
    intro h1
    let : TopologyByExample.CountableSpread (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1
    exact («conditional_rule.countable-spread-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h632 : ¬(TopologyByExample.CountableSpread (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := propLogic4 (∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.CountableSpread (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact374 h635
  exact h632

private theorem fact376 : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := by
  have h638 : (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) → (TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    intro h1
    let : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1
    exact («conditional_rule.hereditarily-separable-implies-separable» (X := X) : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))
  have h637 : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := propLogic11 (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) fact339 h638
  exact h637

private theorem fact377 : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := by
  have h639 : ((TopologyByExample.HereditarilySeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.HereditarilySeparableSpace Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
    let Y : Type _ := Bool
    exact («conditional_rule.sum-hereditarily-separable» (X := X) (Y := Y) : (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ↔ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.HereditarilySeparableSpace Bool))
  have h636 : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := propLogic38 (TopologyByExample.HereditarilySeparableSpace Bool) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) fact376 h639
  exact h636

private theorem fact378 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le

private theorem fact379 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace

private theorem fact380 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc := by
  have h645 : (TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := h1
    exact («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc)
  have h644 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc := propLogic1 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc) (TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc) fact379 h645
  exact h644

private theorem fact381 : T25Space TopologyByExample.HalfDisc := by
  have h646 : (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc) → (T25Space TopologyByExample.HalfDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space TopologyByExample.HalfDisc)
  have h643 : T25Space TopologyByExample.HalfDisc := propLogic0 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc) (T25Space TopologyByExample.HalfDisc) fact380 h646
  exact h643

private theorem fact382 : T2Space TopologyByExample.HalfDisc := by
  have h647 : (T25Space TopologyByExample.HalfDisc) → (T2Space TopologyByExample.HalfDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1
    let : T25Space TopologyByExample.HalfDisc := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space TopologyByExample.HalfDisc)
  have h642 : T2Space TopologyByExample.HalfDisc := propLogic1 (T2Space TopologyByExample.HalfDisc) (T25Space TopologyByExample.HalfDisc) fact381 h647
  exact h642

private theorem fact383 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace

private theorem fact384 : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.HalfDisc := by
  have h648 : (T2Space TopologyByExample.HalfDisc) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc) → (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.HalfDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1 h2
    let : T2Space TopologyByExample.HalfDisc := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.HalfDisc)
  have h641 : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.HalfDisc := propLogic7 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.HalfDisc) (TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc) (T2Space TopologyByExample.HalfDisc) fact382 fact383 h648
  exact h641

private theorem fact385 : TopologyByExample.ArcConnectedSpace TopologyByExample.HalfDisc := by
  have h649 : (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.HalfDisc) → (T2Space TopologyByExample.HalfDisc) → (TopologyByExample.ArcConnectedSpace TopologyByExample.HalfDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1 h2
    let : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.HalfDisc := h1
    let : T2Space TopologyByExample.HalfDisc := h2
    exact («conditional_rule.arc-connected-t2-implies-embedded-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace TopologyByExample.HalfDisc)
  have h640 : TopologyByExample.ArcConnectedSpace TopologyByExample.HalfDisc := propLogic5 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.HalfDisc) (TopologyByExample.ArcConnectedSpace TopologyByExample.HalfDisc) (T2Space TopologyByExample.HalfDisc) fact384 fact382 h649
  exact h640

private theorem fact386 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace

private theorem fact387 : ∀ S : Set (Set TopologyByExample.HalfDisc), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have h651 : (TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc) → (∀ S : Set (Set TopologyByExample.HalfDisc), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set TopologyByExample.HalfDisc), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h650 : ∀ S : Set (Set TopologyByExample.HalfDisc), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := propLogic1 (∀ S : Set (Set TopologyByExample.HalfDisc), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc) fact386 h651
  exact h650

private theorem fact388 : ¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  have h654 : (∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1
    exact («conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := X) (h1 := h1) : ¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)))
  have h653 : ¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := propLogic39 (∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) fact378 h654
  exact h653

private theorem fact389 : ¬(LindelofSpace TopologyByExample.HalfDisc) := by
  have h655 : (LindelofSpace TopologyByExample.HalfDisc) → (∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1
    let : LindelofSpace TopologyByExample.HalfDisc := h1
    exact («conditional_rule.lindelof-implies-countable-extent» (X := X) : ∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  have h652 : ¬(LindelofSpace TopologyByExample.HalfDisc) := propLogic4 (∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (LindelofSpace TopologyByExample.HalfDisc) fact388 h655
  exact h652

private theorem fact390 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace

private theorem fact391 : ¬(RegularSpace TopologyByExample.HalfDisc) := by
  have h659 : (RegularSpace TopologyByExample.HalfDisc) → (TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1
    let : RegularSpace TopologyByExample.HalfDisc := h1
    exact («conditional_rule.regular-implies-semiregular» (X := X) : TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc)
  have h658 : ¬(RegularSpace TopologyByExample.HalfDisc) := propLogic11 (RegularSpace TopologyByExample.HalfDisc) (TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) fact390 h659
  exact h658

private theorem fact392 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) := by
  have h660 : (CompletelyRegularSpace TopologyByExample.HalfDisc) → (RegularSpace TopologyByExample.HalfDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1
    let : CompletelyRegularSpace TopologyByExample.HalfDisc := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace TopologyByExample.HalfDisc)
  have h657 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) := propLogic11 (CompletelyRegularSpace TopologyByExample.HalfDisc) (RegularSpace TopologyByExample.HalfDisc) fact391 h660
  exact h657

private theorem fact393 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc ∧ T2Space TopologyByExample.HalfDisc) := by
  have h661 : (CompletelyRegularSpace TopologyByExample.HalfDisc ∧ T2Space TopologyByExample.HalfDisc) → (CompletelyRegularSpace TopologyByExample.HalfDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1
    exact («conditional_rule.tychonoff-implies-completely-regular» (X := X) (h1 := h1) : CompletelyRegularSpace TopologyByExample.HalfDisc)
  have h656 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc ∧ T2Space TopologyByExample.HalfDisc) := propLogic4 (CompletelyRegularSpace TopologyByExample.HalfDisc) (CompletelyRegularSpace TopologyByExample.HalfDisc ∧ T2Space TopologyByExample.HalfDisc) fact392 h661
  exact h656

private theorem fact394 : TopologyByExample.KCSquare TopologyByExample.HalfDisc := by
  have h663 : (T2Space TopologyByExample.HalfDisc) → (TopologyByExample.KCSquare TopologyByExample.HalfDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1
    let : T2Space TopologyByExample.HalfDisc := h1
    exact («conditional_rule.t2-implies-kc-square» (X := X) : TopologyByExample.KCSquare TopologyByExample.HalfDisc)
  have h662 : TopologyByExample.KCSquare TopologyByExample.HalfDisc := propLogic1 (TopologyByExample.KCSquare TopologyByExample.HalfDisc) (T2Space TopologyByExample.HalfDisc) fact382 h663
  exact h662

private theorem fact395 : ¬(TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.HalfDisc) := by
  have h665 : (TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.HalfDisc) → (∀ S : Set (Set TopologyByExample.HalfDisc), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1 h2
    let : TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.HalfDisc := h1
    exact («conditional_rule.collectionwise-hausdorff-countable-chain-condition-implies-countable-extent» (X := X) (h2 := h2) : ∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  have h664 : ¬(TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.HalfDisc) := propLogic24 (TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.HalfDisc) (∀ S : Set (Set TopologyByExample.HalfDisc), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) fact387 fact388 h665
  exact h664

private theorem fact396 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.HalfDisc) := by
  have h667 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc) → (TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.HalfDisc)) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := h1
    exact («conditional_rule.path-connected-implies-open-path-components» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.HalfDisc))
  have h666 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.HalfDisc) := propLogic1 (TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.HalfDisc)) (TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc) fact383 h667
  exact h666

private theorem fact397 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.LocalMore.half_disc

private theorem fact398 : TopologyByExample.LocallyHausdorffSpace TopologyByExample.HalfDisc := by
  have h671 : (TopologyByExample.LocallyMetrizableSpace TopologyByExample.HalfDisc) → (TopologyByExample.LocallyHausdorffSpace TopologyByExample.HalfDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1
    let : TopologyByExample.LocallyMetrizableSpace TopologyByExample.HalfDisc := h1
    exact («conditional_rule.locally-metrizable-implies-locally-hausdorff» (X := X) : TopologyByExample.LocallyHausdorffSpace TopologyByExample.HalfDisc)
  have h670 : TopologyByExample.LocallyHausdorffSpace TopologyByExample.HalfDisc := propLogic1 (TopologyByExample.LocallyHausdorffSpace TopologyByExample.HalfDisc) (TopologyByExample.LocallyMetrizableSpace TopologyByExample.HalfDisc) fact397 h671
  exact h670

private theorem fact399 : T1Space TopologyByExample.HalfDisc := by
  have h672 : (TopologyByExample.LocallyHausdorffSpace TopologyByExample.HalfDisc) → (T1Space TopologyByExample.HalfDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1
    let : TopologyByExample.LocallyHausdorffSpace TopologyByExample.HalfDisc := h1
    exact («conditional_rule.locally-hausdorff-implies-t1» (X := X) : T1Space TopologyByExample.HalfDisc)
  have h669 : T1Space TopologyByExample.HalfDisc := propLogic0 (TopologyByExample.LocallyHausdorffSpace TopologyByExample.HalfDisc) (T1Space TopologyByExample.HalfDisc) fact398 h672
  exact h669

private theorem fact400 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.HalfDisc) := by
  have h673 : (T1Space TopologyByExample.HalfDisc) → (TopologyByExample.PseudonormalSpace TopologyByExample.HalfDisc) → (RegularSpace TopologyByExample.HalfDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1 h2
    let : T1Space TopologyByExample.HalfDisc := h1
    let : TopologyByExample.PseudonormalSpace TopologyByExample.HalfDisc := h2
    exact («conditional_rule.t1-pseudonormal-implies-regular» (X := X) : RegularSpace TopologyByExample.HalfDisc)
  have h668 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.HalfDisc) := propLogic36 (TopologyByExample.PseudonormalSpace TopologyByExample.HalfDisc) (RegularSpace TopologyByExample.HalfDisc) (T1Space TopologyByExample.HalfDisc) fact399 fact391 h673
  exact h668

private theorem fact401 : TopologyByExample.StronglyKCSpace TopologyByExample.HalfDisc := by
  have h677 : (TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc) → (TopologyByExample.StronglyKCSpace TopologyByExample.HalfDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := h1
    exact («conditional_rule.submetrizable-implies-strongly-kc» (X := X) : TopologyByExample.StronglyKCSpace TopologyByExample.HalfDisc)
  have h676 : TopologyByExample.StronglyKCSpace TopologyByExample.HalfDisc := propLogic1 (TopologyByExample.StronglyKCSpace TopologyByExample.HalfDisc) (TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc) fact379 h677
  exact h676

private theorem fact402 : TopologyByExample.KCSpace TopologyByExample.HalfDisc := by
  have h678 : (TopologyByExample.StronglyKCSpace TopologyByExample.HalfDisc) → (TopologyByExample.KCSpace TopologyByExample.HalfDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1
    let : TopologyByExample.StronglyKCSpace TopologyByExample.HalfDisc := h1
    exact («conditional_rule.strongly-kc-implies-kc-space» (X := X) : TopologyByExample.KCSpace TopologyByExample.HalfDisc)
  have h675 : TopologyByExample.KCSpace TopologyByExample.HalfDisc := propLogic1 (TopologyByExample.KCSpace TopologyByExample.HalfDisc) (TopologyByExample.StronglyKCSpace TopologyByExample.HalfDisc) fact401 h678
  exact h675

private theorem fact403 : TopologyByExample.WeakHausdorffSpace TopologyByExample.HalfDisc := by
  have h679 : (TopologyByExample.KCSpace TopologyByExample.HalfDisc) → (TopologyByExample.WeakHausdorffSpace TopologyByExample.HalfDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.HalfDisc
    intro h1
    let : TopologyByExample.KCSpace TopologyByExample.HalfDisc := h1
    exact («conditional_rule.kc-space-implies-weak-hausdorff» (X := X) : TopologyByExample.WeakHausdorffSpace TopologyByExample.HalfDisc)
  have h674 : TopologyByExample.WeakHausdorffSpace TopologyByExample.HalfDisc := propLogic0 (TopologyByExample.KCSpace TopologyByExample.HalfDisc) (TopologyByExample.WeakHausdorffSpace TopologyByExample.HalfDisc) fact402 h679
  exact h674

private theorem fact404 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance

private theorem fact405 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace

private theorem fact406 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.Gao.Space)) := by
  have h683 : (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.Gao.Space)) → (LocallyPathConnectedSpace TopologyByExample.Gao.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Gao.Space
    intro h1
    exact («conditional_rule.lc-one-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.Gao.Space)
  have h682 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.Gao.Space)) := propLogic11 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.Gao.Space)) (LocallyPathConnectedSpace TopologyByExample.Gao.Space) fact405 h683
  exact h682

private theorem fact407 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.Gao.Space)) := by
  have h684 : (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.Gao.Space)) → (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.Gao.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.Gao.Space
    intro h1
    exact («conditional_rule.locally-simply-connected-implies-lc-one» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.Gao.Space))
  have h681 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.Gao.Space)) := propLogic4 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.Gao.Space)) (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.Gao.Space)) fact406 h684
  exact h681

private theorem fact408 : ¬(TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.Gao.Space)) := by
  have h685 : (TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.Gao.Space)) → (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.Gao.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.Gao.Space
    intro h1
    exact («conditional_rule.locally-contractible-implies-locally-simply-connected» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.Gao.Space))
  have h680 : ¬(TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.Gao.Space)) := propLogic11 (TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.Gao.Space)) (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.Gao.Space)) fact407 h685
  exact h680

private theorem fact409 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace

private theorem fact410 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) := by
  have h687 : (TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Gao.Space
    intro h1
    let : TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space)
  have h686 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) := propLogic4 (TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) (TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) fact409 h687
  exact h686

private theorem fact411 : SimplyConnectedSpace TopologyByExample.Gao.Space := TopologyByExample.HomotopyMore.gaoSimple

private theorem fact412 : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.Gao.Space) := by
  have h689 : (SimplyConnectedSpace TopologyByExample.Gao.Space) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.Gao.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.Gao.Space
    intro h1
    let : SimplyConnectedSpace TopologyByExample.Gao.Space := h1
    exact («conditional_rule.simply-connected-implies-weakly-locally-simply-connected» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.Gao.Space))
  have h688 : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.Gao.Space) := propLogic0 (SimplyConnectedSpace TopologyByExample.Gao.Space) (TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.Gao.Space)) fact411 h689
  exact h688

private theorem fact413 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance

private theorem fact414 : ¬(ContractibleSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_contractibleSpace

private theorem condition415 : Nonempty TopologyByExample.Gao.Space := by
  have h692 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h692

private theorem fact416 : ¬(CompactSpace TopologyByExample.Gao.Space) := by
  have h693 : Nonempty TopologyByExample.Gao.Space := condition415
  have h694 : (CompactSpace TopologyByExample.Gao.Space) → (TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space) → (ContractibleSpace TopologyByExample.Gao.Space) := by
    clear * - h693
    let X : Type _ := TopologyByExample.Gao.Space
    let : Nonempty TopologyByExample.Gao.Space := h693
    intro h1 h2
    let : CompactSpace TopologyByExample.Gao.Space := h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := h2
    exact («conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := X) : ContractibleSpace TopologyByExample.Gao.Space)
  have h691 : ¬(CompactSpace TopologyByExample.Gao.Space) := propLogic29 (CompactSpace TopologyByExample.Gao.Space) (ContractibleSpace TopologyByExample.Gao.Space) (TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space) fact413 fact414 h694
  exact h691

private theorem fact417 : ¬(TopologyByExample.HasClosedPoint TopologyByExample.Gao.Space) := by
  have h695 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space) → (TopologyByExample.HasClosedPoint TopologyByExample.Gao.Space) → (CompactSpace TopologyByExample.Gao.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Gao.Space
    intro h1 h2
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := h1
    let : TopologyByExample.HasClosedPoint TopologyByExample.Gao.Space := h2
    exact («conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := X) : CompactSpace TopologyByExample.Gao.Space)
  have h690 : ¬(TopologyByExample.HasClosedPoint TopologyByExample.Gao.Space) := propLogic30 (CompactSpace TopologyByExample.Gao.Space) (TopologyByExample.HasClosedPoint TopologyByExample.Gao.Space) (TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space) fact413 fact416 h695
  exact h690

private theorem fact418 : IsEmpty TopologyByExample.Gao.Space ∨ SimplyConnectedSpace TopologyByExample.Gao.Space := by
  have h697 : (SimplyConnectedSpace TopologyByExample.Gao.Space) → (IsEmpty TopologyByExample.Gao.Space ∨ SimplyConnectedSpace TopologyByExample.Gao.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Gao.Space
    intro h1
    let : SimplyConnectedSpace TopologyByExample.Gao.Space := h1
    exact («conditional_rule.simply-connected-implies-unique-path-class» (X := X) : IsEmpty TopologyByExample.Gao.Space ∨ SimplyConnectedSpace TopologyByExample.Gao.Space)
  have h696 : IsEmpty TopologyByExample.Gao.Space ∨ SimplyConnectedSpace TopologyByExample.Gao.Space := propLogic0 (SimplyConnectedSpace TopologyByExample.Gao.Space) (IsEmpty TopologyByExample.Gao.Space ∨ SimplyConnectedSpace TopologyByExample.Gao.Space) fact411 h697
  exact h696

private theorem fact419 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.Gao.Space) := by
  have h699 : (PreirreducibleSpace TopologyByExample.Gao.Space) → (TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.Gao.Space) → (CompactSpace TopologyByExample.Gao.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Gao.Space
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.Gao.Space := h1
    let : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.Gao.Space := h2
    exact («conditional_rule.hyperconnected-locally-relatively-compact-implies-compact» (X := X) : CompactSpace TopologyByExample.Gao.Space)
  have h698 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.Gao.Space) := propLogic23 (CompactSpace TopologyByExample.Gao.Space) (PreirreducibleSpace TopologyByExample.Gao.Space) (TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.Gao.Space) fact404 fact416 h699
  exact h698

private theorem fact420 : CompactSpace (ℕ → unitInterval) := by
  have h702 : ((CompactSpace (ℕ → unitInterval)) ↔ (CompactSpace unitInterval)) := by
    clear * -
    let X : Type _ := unitInterval
    exact («conditional_rule.countable-power-compact» (X := X) : (CompactSpace (ℕ → unitInterval)) ↔ (CompactSpace unitInterval))
  have h701 : CompactSpace (ℕ → unitInterval) := propLogic40 (CompactSpace unitInterval) (CompactSpace (ℕ → unitInterval)) fact195 h702
  exact h701

private theorem fact421 : T2Space (ℕ → unitInterval) := by
  have h704 : ((T2Space (ℕ → unitInterval)) ↔ (T2Space unitInterval)) := by
    clear * -
    let X : Type _ := unitInterval
    exact («conditional_rule.countable-power-t2» (X := X) : (T2Space (ℕ → unitInterval)) ↔ (T2Space unitInterval))
  have h703 : T2Space (ℕ → unitInterval) := propLogic40 (T2Space unitInterval) (T2Space (ℕ → unitInterval)) fact177 h704
  exact h703

private theorem fact422 : PreconnectedSpace (ℕ → unitInterval) := by
  have h706 : ((PreconnectedSpace (ℕ → unitInterval)) ↔ (PreconnectedSpace unitInterval)) := by
    clear * -
    let X : Type _ := unitInterval
    exact («conditional_rule.countable-power-connected» (X := X) : (PreconnectedSpace (ℕ → unitInterval)) ↔ (PreconnectedSpace unitInterval))
  have h705 : PreconnectedSpace (ℕ → unitInterval) := propLogic40 (PreconnectedSpace unitInterval) (PreconnectedSpace (ℕ → unitInterval)) fact193 h706
  exact h705

private theorem fact423 : CompactSpace (ℕ → unitInterval) ∧ T2Space (ℕ → unitInterval) ∧ PreconnectedSpace (ℕ → unitInterval) := by
  have h707 : (CompactSpace (ℕ → unitInterval)) → (T2Space (ℕ → unitInterval)) → (PreconnectedSpace (ℕ → unitInterval)) → (CompactSpace (ℕ → unitInterval) ∧ T2Space (ℕ → unitInterval) ∧ PreconnectedSpace (ℕ → unitInterval)) := by
    clear * -
    let X : Type _ := ℕ → unitInterval
    intro h1 h2 h3
    let : CompactSpace (ℕ → unitInterval) := h1
    let : T2Space (ℕ → unitInterval) := h2
    let : PreconnectedSpace (ℕ → unitInterval) := h3
    exact («conditional_rule.conditions-imply-continuum-space» (X := X) : CompactSpace (ℕ → unitInterval) ∧ T2Space (ℕ → unitInterval) ∧ PreconnectedSpace (ℕ → unitInterval))
  have h700 : CompactSpace (ℕ → unitInterval) ∧ T2Space (ℕ → unitInterval) ∧ PreconnectedSpace (ℕ → unitInterval) := propLogic20 (CompactSpace (ℕ → unitInterval)) (PreconnectedSpace (ℕ → unitInterval)) (CompactSpace (ℕ → unitInterval) ∧ T2Space (ℕ → unitInterval) ∧ PreconnectedSpace (ℕ → unitInterval)) (T2Space (ℕ → unitInterval)) fact420 fact421 fact422 h707
  exact h700

private theorem fact424 : TopologyByExample.LocallyInjectivelyPathConnectedSpace unitInterval := TopologyByExample.locallyInjectivelyPathConnectedSpace_unitInterval

private theorem fact425 : LocallyPathConnectedSpace unitInterval := by
  have h711 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace unitInterval) → (LocallyPathConnectedSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace unitInterval := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace unitInterval)
  have h710 : LocallyPathConnectedSpace unitInterval := propLogic0 (TopologyByExample.LocallyInjectivelyPathConnectedSpace unitInterval) (LocallyPathConnectedSpace unitInterval) fact424 h711
  exact h710

private theorem fact426 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) := by
  have h712 : (TopologyByExample.TotallyPathDisconnectedSpace unitInterval) → (LocallyPathConnectedSpace unitInterval) → (DiscreteTopology unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace unitInterval := h1
    let : LocallyPathConnectedSpace unitInterval := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology unitInterval)
  have h709 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) := propLogic27 (DiscreteTopology unitInterval) (LocallyPathConnectedSpace unitInterval) (TopologyByExample.TotallyPathDisconnectedSpace unitInterval) fact425 fact232 h712
  exact h709

private theorem fact427 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) := by
  have h713 : (((T2Space unitInterval) → (TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) → (TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ ((T2Space unitInterval) → (TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) → (TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ ((T2Space unitInterval) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) → (TopologyByExample.TotallyPathDisconnectedSpace unitInterval))) := by
    clear * -
    let X : Type _ := unitInterval
    exact («conditional_rule.countable-power-closed-arc-dimension» (X := X) : ((T2Space unitInterval) → (TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) → (TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ ((T2Space unitInterval) → (TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) → (TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ ((T2Space unitInterval) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) → (TopologyByExample.TotallyPathDisconnectedSpace unitInterval)))
  have h708 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) := propLogic41 (TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) (TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) (T2Space unitInterval) (TopologyByExample.TotallyPathDisconnectedSpace unitInterval) (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) fact177 fact426 h713
  exact h708

private theorem fact428 : TopologyByExample.CorsonCompactSpace (ℕ → unitInterval) := by
  have h715 : (TopologyByExample.CorsonCompactSpace unitInterval) → (TopologyByExample.CorsonCompactSpace (ℕ → unitInterval)) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.CorsonCompactSpace unitInterval := h1
    exact («conditional_rule.countable-power-corson-compact» (X := X) : TopologyByExample.CorsonCompactSpace (ℕ → unitInterval))
  have h714 : TopologyByExample.CorsonCompactSpace (ℕ → unitInterval) := propLogic0 (TopologyByExample.CorsonCompactSpace unitInterval) (TopologyByExample.CorsonCompactSpace (ℕ → unitInterval)) fact197 h715
  exact h714

private theorem fact429 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) := by
  have h717 : (((T2Space unitInterval) → (TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) → (TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ ((T2Space unitInterval) → (TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) → (TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ ((T2Space unitInterval) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) → (TopologyByExample.TotallyPathDisconnectedSpace unitInterval))) := by
    clear * -
    let X : Type _ := unitInterval
    exact («conditional_rule.countable-power-closed-arc-dimension» (X := X) : ((T2Space unitInterval) → (TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) → (TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ ((T2Space unitInterval) → (TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) → (TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ ((T2Space unitInterval) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) → (TopologyByExample.TotallyPathDisconnectedSpace unitInterval)))
  have h716 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) := propLogic42 (TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) (TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) (T2Space unitInterval) (TopologyByExample.TotallyPathDisconnectedSpace unitInterval) (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) fact177 fact426 h717
  exact h716

private theorem fact430 : TopologyByExample.CompactTests.KOmega false (ℕ → unitInterval) := by
  have h720 : (CompactSpace (ℕ → unitInterval)) → (TopologyByExample.CompactTests.KOmega false (ℕ → unitInterval)) := by
    clear * -
    let X : Type _ := ℕ → unitInterval
    intro h1
    let : CompactSpace (ℕ → unitInterval) := h1
    exact («conditional_rule.compact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false (ℕ → unitInterval))
  have h719 : TopologyByExample.CompactTests.KOmega false (ℕ → unitInterval) := propLogic0 (CompactSpace (ℕ → unitInterval)) (TopologyByExample.CompactTests.KOmega false (ℕ → unitInterval)) fact420 h720
  exact h719

private theorem fact431 : TopologyByExample.CompactTests.KOneHausdorff (ℕ → unitInterval) := by
  have h722 : (T2Space (ℕ → unitInterval)) → (TopologyByExample.CompactTests.KOneHausdorff (ℕ → unitInterval)) := by
    clear * -
    let X : Type _ := ℕ → unitInterval
    intro h1
    let : T2Space (ℕ → unitInterval) := h1
    exact («conditional_rule.t2-implies-k1-hausdorff» (X := X) : TopologyByExample.CompactTests.KOneHausdorff (ℕ → unitInterval))
  have h721 : TopologyByExample.CompactTests.KOneHausdorff (ℕ → unitInterval) := propLogic1 (TopologyByExample.CompactTests.KOneHausdorff (ℕ → unitInterval)) (T2Space (ℕ → unitInterval)) fact421 h722
  exact h721

private theorem fact432 : TopologyByExample.CompactTests.KOmega true (ℕ → unitInterval) := by
  have h723 : (TopologyByExample.CompactTests.KOmega false (ℕ → unitInterval)) → (TopologyByExample.CompactTests.KOneHausdorff (ℕ → unitInterval)) → (TopologyByExample.CompactTests.KOmega true (ℕ → unitInterval)) := by
    clear * -
    let X : Type _ := ℕ → unitInterval
    intro h1 h2
    let : TopologyByExample.CompactTests.KOneHausdorff (ℕ → unitInterval) := h2
    exact («conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» (X := X) (h1 := h1) : TopologyByExample.CompactTests.KOmega true (ℕ → unitInterval))
  have h718 : TopologyByExample.CompactTests.KOmega true (ℕ → unitInterval) := propLogic5 (TopologyByExample.CompactTests.KOmega false (ℕ → unitInterval)) (TopologyByExample.CompactTests.KOmega true (ℕ → unitInterval)) (TopologyByExample.CompactTests.KOneHausdorff (ℕ → unitInterval)) fact430 fact431 h723
  exact h718

private theorem fact433 : Cardinal.mk (Ultrafilter ℕ) = 2 ^ Cardinal.continuum := TopologyByExample.UltrafilterCardinalities.stoneCech

private theorem fact434 : CompactSpace (Ultrafilter ℕ) := inferInstance

private theorem fact435 : T2Space (Ultrafilter ℕ) := inferInstance

private theorem fact436 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected

private theorem fact437 : TotallySeparatedSpace (Ultrafilter ℕ) := by
  have h728 : (ExtremallyDisconnected (Ultrafilter ℕ)) → (T2Space (Ultrafilter ℕ)) → (TotallySeparatedSpace (Ultrafilter ℕ)) := by
    clear * -
    let X : Type _ := Ultrafilter ℕ
    intro h1 h2
    let : ExtremallyDisconnected (Ultrafilter ℕ) := h1
    let : T2Space (Ultrafilter ℕ) := h2
    exact («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := X) : TotallySeparatedSpace (Ultrafilter ℕ))
  have h727 : TotallySeparatedSpace (Ultrafilter ℕ) := propLogic21 (ExtremallyDisconnected (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (TotallySeparatedSpace (Ultrafilter ℕ)) fact436 fact435 h728
  exact h727

private theorem fact438 : TotallyDisconnectedSpace (Ultrafilter ℕ) := by
  have h729 : (TotallySeparatedSpace (Ultrafilter ℕ)) → (TotallyDisconnectedSpace (Ultrafilter ℕ)) := by
    clear * -
    let X : Type _ := Ultrafilter ℕ
    intro h1
    let : TotallySeparatedSpace (Ultrafilter ℕ) := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (Ultrafilter ℕ))
  have h726 : TotallyDisconnectedSpace (Ultrafilter ℕ) := propLogic1 (TotallyDisconnectedSpace (Ultrafilter ℕ)) (TotallySeparatedSpace (Ultrafilter ℕ)) fact437 h729
  exact h726

private theorem fact439 : CompactSpace (Ultrafilter ℕ) ∧ T2Space (Ultrafilter ℕ) ∧ TotallyDisconnectedSpace (Ultrafilter ℕ) := by
  have h730 : (CompactSpace (Ultrafilter ℕ)) → (T2Space (Ultrafilter ℕ)) → (TotallyDisconnectedSpace (Ultrafilter ℕ)) → (CompactSpace (Ultrafilter ℕ) ∧ T2Space (Ultrafilter ℕ) ∧ TotallyDisconnectedSpace (Ultrafilter ℕ)) := by
    clear * -
    let X : Type _ := Ultrafilter ℕ
    intro h1 h2 h3
    let : CompactSpace (Ultrafilter ℕ) := h1
    let : T2Space (Ultrafilter ℕ) := h2
    let : TotallyDisconnectedSpace (Ultrafilter ℕ) := h3
    exact («conditional_rule.conditions-imply-stone-space» (X := X) : CompactSpace (Ultrafilter ℕ) ∧ T2Space (Ultrafilter ℕ) ∧ TotallyDisconnectedSpace (Ultrafilter ℕ))
  have h725 : CompactSpace (Ultrafilter ℕ) ∧ T2Space (Ultrafilter ℕ) ∧ TotallyDisconnectedSpace (Ultrafilter ℕ) := propLogic43 (CompactSpace (Ultrafilter ℕ)) (CompactSpace (Ultrafilter ℕ) ∧ T2Space (Ultrafilter ℕ) ∧ TotallyDisconnectedSpace (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) (TotallyDisconnectedSpace (Ultrafilter ℕ)) fact434 fact435 fact438 h730
  exact h725

private theorem fact440 : SpectralSpace (Ultrafilter ℕ) := by
  have h731 : (CompactSpace (Ultrafilter ℕ) ∧ T2Space (Ultrafilter ℕ) ∧ TotallyDisconnectedSpace (Ultrafilter ℕ)) → (SpectralSpace (Ultrafilter ℕ)) := by
    clear * -
    let X : Type _ := Ultrafilter ℕ
    intro h1
    exact («conditional_rule.stone-space-implies-spectral» (X := X) (h1 := h1) : SpectralSpace (Ultrafilter ℕ))
  have h724 : SpectralSpace (Ultrafilter ℕ) := propLogic1 (SpectralSpace (Ultrafilter ℕ)) (CompactSpace (Ultrafilter ℕ) ∧ T2Space (Ultrafilter ℕ) ∧ TotallyDisconnectedSpace (Ultrafilter ℕ)) fact439 h731
  exact h724

private theorem fact441 : T1Space (Ultrafilter ℕ) := by
  have h735 : (T2Space (Ultrafilter ℕ)) → (T1Space (Ultrafilter ℕ)) := by
    clear * -
    let X : Type _ := Ultrafilter ℕ
    intro h1
    let : T2Space (Ultrafilter ℕ) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (Ultrafilter ℕ))
  have h734 : T1Space (Ultrafilter ℕ) := propLogic1 (T1Space (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) fact435 h735
  exact h734

private theorem fact442 : T0Space (Ultrafilter ℕ) := by
  have h736 : (T1Space (Ultrafilter ℕ)) → (T0Space (Ultrafilter ℕ)) := by
    clear * -
    let X : Type _ := Ultrafilter ℕ
    intro h1
    let : T1Space (Ultrafilter ℕ) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (Ultrafilter ℕ))
  have h733 : T0Space (Ultrafilter ℕ) := propLogic1 (T0Space (Ultrafilter ℕ)) (T1Space (Ultrafilter ℕ)) fact441 h736
  exact h733

private theorem fact443 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace

private theorem fact444 : ¬(TopologyByExample.ArtinianSpace (Ultrafilter ℕ)) := by
  have h737 : (TopologyByExample.ArtinianSpace (Ultrafilter ℕ)) → (T0Space (Ultrafilter ℕ)) → (TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := by
    clear * -
    let X : Type _ := Ultrafilter ℕ
    intro h1 h2
    let : TopologyByExample.ArtinianSpace (Ultrafilter ℕ) := h1
    let : T0Space (Ultrafilter ℕ) := h2
    exact («conditional_rule.artinian-t0-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (Ultrafilter ℕ))
  have h732 : ¬(TopologyByExample.ArtinianSpace (Ultrafilter ℕ)) := propLogic29 (TopologyByExample.ArtinianSpace (Ultrafilter ℕ)) (TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) (T0Space (Ultrafilter ℕ)) fact442 fact443 h737
  exact h732

private theorem fact445 : CompactSpace (Ultrafilter ℕ) ∧ T2Space (Ultrafilter ℕ) ∧ ExtremallyDisconnected (Ultrafilter ℕ) := by
  have h739 : (CompactSpace (Ultrafilter ℕ)) → (T2Space (Ultrafilter ℕ)) → (ExtremallyDisconnected (Ultrafilter ℕ)) → (CompactSpace (Ultrafilter ℕ) ∧ T2Space (Ultrafilter ℕ) ∧ ExtremallyDisconnected (Ultrafilter ℕ)) := by
    clear * -
    let X : Type _ := Ultrafilter ℕ
    intro h1 h2 h3
    let : CompactSpace (Ultrafilter ℕ) := h1
    let : T2Space (Ultrafilter ℕ) := h2
    let : ExtremallyDisconnected (Ultrafilter ℕ) := h3
    exact («conditional_rule.conditions-imply-stonean» (X := X) : CompactSpace (Ultrafilter ℕ) ∧ T2Space (Ultrafilter ℕ) ∧ ExtremallyDisconnected (Ultrafilter ℕ))
  have h738 : CompactSpace (Ultrafilter ℕ) ∧ T2Space (Ultrafilter ℕ) ∧ ExtremallyDisconnected (Ultrafilter ℕ) := propLogic20 (CompactSpace (Ultrafilter ℕ)) (ExtremallyDisconnected (Ultrafilter ℕ)) (CompactSpace (Ultrafilter ℕ) ∧ T2Space (Ultrafilter ℕ) ∧ ExtremallyDisconnected (Ultrafilter ℕ)) (T2Space (Ultrafilter ℕ)) fact434 fact435 fact436 h739
  exact h738

private theorem fact446 : TopologyByExample.HasIsolatedPoint (Ultrafilter ℕ) := TopologyByExample.IsolatedMore.stone

private theorem fact447 : ¬(DiscreteTopology (Ultrafilter ℕ)) := by
  have h743 : (DiscreteTopology (Ultrafilter ℕ)) → (TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := by
    clear * -
    let X : Type _ := Ultrafilter ℕ
    intro h1
    let : DiscreteTopology (Ultrafilter ℕ) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (Ultrafilter ℕ))
  have h742 : ¬(DiscreteTopology (Ultrafilter ℕ)) := propLogic11 (DiscreteTopology (Ultrafilter ℕ)) (TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) fact443 h743
  exact h742

private theorem fact448 : ¬(TopologyByExample.HomogeneousSpace (Ultrafilter ℕ)) := by
  have h744 : (TopologyByExample.HomogeneousSpace (Ultrafilter ℕ)) → (TopologyByExample.HasIsolatedPoint (Ultrafilter ℕ)) → (DiscreteTopology (Ultrafilter ℕ)) := by
    clear * -
    let X : Type _ := Ultrafilter ℕ
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (Ultrafilter ℕ) := h1
    let : TopologyByExample.HasIsolatedPoint (Ultrafilter ℕ) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (Ultrafilter ℕ))
  have h741 : ¬(TopologyByExample.HomogeneousSpace (Ultrafilter ℕ)) := propLogic27 (DiscreteTopology (Ultrafilter ℕ)) (TopologyByExample.HasIsolatedPoint (Ultrafilter ℕ)) (TopologyByExample.HomogeneousSpace (Ultrafilter ℕ)) fact446 fact447 h744
  exact h741

private theorem fact449 : ¬(TopologyByExample.BihomogeneousSpace (Ultrafilter ℕ)) := by
  have h745 : (TopologyByExample.BihomogeneousSpace (Ultrafilter ℕ)) → (TopologyByExample.HomogeneousSpace (Ultrafilter ℕ)) := by
    clear * -
    let X : Type _ := Ultrafilter ℕ
    intro h1
    let : TopologyByExample.BihomogeneousSpace (Ultrafilter ℕ) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (Ultrafilter ℕ))
  have h740 : ¬(TopologyByExample.BihomogeneousSpace (Ultrafilter ℕ)) := propLogic11 (TopologyByExample.BihomogeneousSpace (Ultrafilter ℕ)) (TopologyByExample.HomogeneousSpace (Ultrafilter ℕ)) fact448 h745
  exact h740

private theorem fact450 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less

private theorem fact451 : ¬(Countable (Ultrafilter ℕ)) := by
  have h748 : (Countable (Ultrafilter ℕ)) → (Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := by
    clear * -
    let X : Type _ := Ultrafilter ℕ
    intro h1
    let : Countable (Ultrafilter ℕ) := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum)
  have h747 : ¬(Countable (Ultrafilter ℕ)) := propLogic4 (Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) (Countable (Ultrafilter ℕ)) fact450 h748
  exact h747

private theorem fact452 : ¬(Finite (Ultrafilter ℕ)) := by
  have h749 : (Finite (Ultrafilter ℕ)) → (Countable (Ultrafilter ℕ)) := by
    clear * -
    let X : Type _ := Ultrafilter ℕ
    intro h1
    let : Finite (Ultrafilter ℕ) := h1
    exact («conditional_rule.finite-implies-countable» (X := X) : Countable (Ultrafilter ℕ))
  have h746 : ¬(Finite (Ultrafilter ℕ)) := propLogic4 (Countable (Ultrafilter ℕ)) (Finite (Ultrafilter ℕ)) fact451 h749
  exact h746

private theorem fact453 : TopologicalSpace.SeparableSpace TopologyByExample.Niemytzki := TopologyByExample.Niemytzki.separableSpace

private theorem fact454 : ∀ S : Set (Set TopologyByExample.Niemytzki), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have h752 : (TopologicalSpace.SeparableSpace TopologyByExample.Niemytzki) → (∀ S : Set (Set TopologyByExample.Niemytzki), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.Niemytzki
    intro h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.Niemytzki := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set TopologyByExample.Niemytzki), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h751 : ∀ S : Set (Set TopologyByExample.Niemytzki), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := propLogic1 (∀ S : Set (Set TopologyByExample.Niemytzki), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Niemytzki) fact453 h752
  exact h751

private theorem fact455 : ∃ s : Set TopologyByExample.Niemytzki, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.Niemytzki.exists_closed_discrete_continuum_le

private theorem fact456 : ¬(∀ s : Set TopologyByExample.Niemytzki, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  have h754 : (∃ s : Set TopologyByExample.Niemytzki, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (¬(∀ s : Set TopologyByExample.Niemytzki, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) := by
    clear * -
    let X : Type _ := TopologyByExample.Niemytzki
    intro h1
    exact («conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := X) (h1 := h1) : ¬(∀ s : Set TopologyByExample.Niemytzki, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)))
  have h753 : ¬(∀ s : Set TopologyByExample.Niemytzki, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := propLogic39 (∃ s : Set TopologyByExample.Niemytzki, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (∀ s : Set TopologyByExample.Niemytzki, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) fact455 h754
  exact h753

private theorem fact457 : ¬(TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.Niemytzki) := by
  have h755 : (TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.Niemytzki) → (∀ S : Set (Set TopologyByExample.Niemytzki), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ s : Set TopologyByExample.Niemytzki, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.Niemytzki
    intro h1 h2
    let : TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.Niemytzki := h1
    exact («conditional_rule.collectionwise-hausdorff-countable-chain-condition-implies-countable-extent» (X := X) (h2 := h2) : ∀ s : Set TopologyByExample.Niemytzki, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  have h750 : ¬(TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.Niemytzki) := propLogic24 (TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.Niemytzki) (∀ S : Set (Set TopologyByExample.Niemytzki), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (∀ s : Set TopologyByExample.Niemytzki, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) fact454 fact456 h755
  exact h750

private theorem fact458 : ContractibleSpace TopologyByExample.Niemytzki := TopologyByExample.HomotopyMore.niemytzki

private theorem fact459 : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.Niemytzki) := by
  have h758 : (ContractibleSpace TopologyByExample.Niemytzki) → (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.Niemytzki)) := by
    clear * -
    let X : Type _ := TopologyByExample.Niemytzki
    intro h1
    let : ContractibleSpace TopologyByExample.Niemytzki := h1
    exact («conditional_rule.contractible-implies-weakly-locally-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.Niemytzki))
  have h757 : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.Niemytzki) := propLogic0 (ContractibleSpace TopologyByExample.Niemytzki) (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.Niemytzki)) fact458 h758
  exact h757

private theorem fact460 : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.Niemytzki) := by
  have h759 : (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.Niemytzki)) → (TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.Niemytzki)) := by
    clear * -
    let X : Type _ := TopologyByExample.Niemytzki
    intro h1
    exact («conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.Niemytzki))
  have h756 : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.Niemytzki) := propLogic1 (TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.Niemytzki)) (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.Niemytzki)) fact459 h759
  exact h756

private theorem fact461 : SimplyConnectedSpace TopologyByExample.Niemytzki := by
  have h762 : (ContractibleSpace TopologyByExample.Niemytzki) → (SimplyConnectedSpace TopologyByExample.Niemytzki) := by
    clear * -
    let X : Type _ := TopologyByExample.Niemytzki
    intro h1
    let : ContractibleSpace TopologyByExample.Niemytzki := h1
    exact («conditional_rule.contractible-implies-simply-connected» (X := X) : SimplyConnectedSpace TopologyByExample.Niemytzki)
  have h761 : SimplyConnectedSpace TopologyByExample.Niemytzki := propLogic0 (ContractibleSpace TopologyByExample.Niemytzki) (SimplyConnectedSpace TopologyByExample.Niemytzki) fact458 h762
  exact h761

private theorem fact462 : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.Niemytzki) := by
  have h763 : (SimplyConnectedSpace TopologyByExample.Niemytzki) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.Niemytzki)) := by
    clear * -
    let X : Type _ := TopologyByExample.Niemytzki
    intro h1
    let : SimplyConnectedSpace TopologyByExample.Niemytzki := h1
    exact («conditional_rule.simply-connected-implies-weakly-locally-simply-connected» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.Niemytzki))
  have h760 : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.Niemytzki) := propLogic0 (SimplyConnectedSpace TopologyByExample.Niemytzki) (TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.Niemytzki)) fact461 h763
  exact h760

private theorem fact463 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.Niemytzki) := TopologyByExample.Niemytzki.not_pseudonormal

private theorem fact464 : ¬(NormalSpace TopologyByExample.Niemytzki) := by
  have h766 : (NormalSpace TopologyByExample.Niemytzki) → (TopologyByExample.PseudonormalSpace TopologyByExample.Niemytzki) := by
    clear * -
    let X : Type _ := TopologyByExample.Niemytzki
    intro h1
    let : NormalSpace TopologyByExample.Niemytzki := h1
    exact («conditional_rule.normal-implies-pseudonormal» (X := X) : TopologyByExample.PseudonormalSpace TopologyByExample.Niemytzki)
  have h765 : ¬(NormalSpace TopologyByExample.Niemytzki) := propLogic11 (NormalSpace TopologyByExample.Niemytzki) (TopologyByExample.PseudonormalSpace TopologyByExample.Niemytzki) fact463 h766
  exact h765

private theorem fact465 : ¬(TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Niemytzki) := by
  have h767 : (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Niemytzki) → (NormalSpace TopologyByExample.Niemytzki) := by
    clear * -
    let X : Type _ := TopologyByExample.Niemytzki
    intro h1
    let : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Niemytzki := h1
    exact («conditional_rule.collectionwise-normal-implies-normal» (X := X) : NormalSpace TopologyByExample.Niemytzki)
  have h764 : ¬(TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Niemytzki) := propLogic11 (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Niemytzki) (NormalSpace TopologyByExample.Niemytzki) fact464 h767
  exact h764

private theorem fact466 : TopologyByExample.SeparableCompression TopologyByExample.Niemytzki := TopologyByExample.SeparableCompression.niemytzki

private theorem fact467 : TopologyByExample.SubmetrizableSpace TopologyByExample.Niemytzki := by
  have h771 : (TopologyByExample.SeparableCompression TopologyByExample.Niemytzki) → (TopologyByExample.SubmetrizableSpace TopologyByExample.Niemytzki) := by
    clear * -
    let X : Type _ := TopologyByExample.Niemytzki
    intro h1
    let : TopologyByExample.SeparableCompression TopologyByExample.Niemytzki := h1
    exact («conditional_rule.separable-compression-implies-submetrizable» (X := X) : TopologyByExample.SubmetrizableSpace TopologyByExample.Niemytzki)
  have h770 : TopologyByExample.SubmetrizableSpace TopologyByExample.Niemytzki := propLogic0 (TopologyByExample.SeparableCompression TopologyByExample.Niemytzki) (TopologyByExample.SubmetrizableSpace TopologyByExample.Niemytzki) fact466 h771
  exact h770

private theorem fact468 : CompletelyRegularSpace TopologyByExample.Niemytzki := TopologyByExample.Niemytzki.completelyRegularSpace

private theorem fact469 : Cardinal.mk TopologyByExample.Niemytzki = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.niemytzki

private theorem fact470 : Cardinal.mk TopologyByExample.Niemytzki ≤ 2 ^ Cardinal.continuum := by
  have h773 : (Cardinal.mk TopologyByExample.Niemytzki = Cardinal.continuum) → (Cardinal.mk TopologyByExample.Niemytzki ≤ 2 ^ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.Niemytzki
    intro h1
    exact («conditional_rule.cardinality-c-implies-cardinality-at-most-2-to-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.Niemytzki ≤ 2 ^ Cardinal.continuum)
  have h772 : Cardinal.mk TopologyByExample.Niemytzki ≤ 2 ^ Cardinal.continuum := propLogic1 (Cardinal.mk TopologyByExample.Niemytzki ≤ 2 ^ Cardinal.continuum) (Cardinal.mk TopologyByExample.Niemytzki = Cardinal.continuum) fact469 h773
  exact h772

private theorem fact471 : TopologyByExample.RealcompactSpace TopologyByExample.Niemytzki := by
  have h774 : (TopologyByExample.SubmetrizableSpace TopologyByExample.Niemytzki) → (CompletelyRegularSpace TopologyByExample.Niemytzki) → (Cardinal.mk TopologyByExample.Niemytzki ≤ 2 ^ Cardinal.continuum) → (TopologyByExample.RealcompactSpace TopologyByExample.Niemytzki) := by
    clear * -
    let X : Type _ := TopologyByExample.Niemytzki
    intro h1 h2 h3
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.Niemytzki := h1
    let : CompletelyRegularSpace TopologyByExample.Niemytzki := h2
    exact («conditional_rule.submetrizable-completely-regular-cardinality-at-most-2-to-c-implies-realcompact» (X := X) (h3 := h3) : TopologyByExample.RealcompactSpace TopologyByExample.Niemytzki)
  have h769 : TopologyByExample.RealcompactSpace TopologyByExample.Niemytzki := propLogic44 (Cardinal.mk TopologyByExample.Niemytzki ≤ 2 ^ Cardinal.continuum) (CompletelyRegularSpace TopologyByExample.Niemytzki) (TopologyByExample.RealcompactSpace TopologyByExample.Niemytzki) (TopologyByExample.SubmetrizableSpace TopologyByExample.Niemytzki) fact467 fact468 fact470 h774
  exact h769

private theorem fact472 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.Niemytzki := by
  have h775 : (TopologyByExample.RealcompactSpace TopologyByExample.Niemytzki) → (TopologyByExample.DieudonneCompleteSpace TopologyByExample.Niemytzki) := by
    clear * -
    let X : Type _ := TopologyByExample.Niemytzki
    intro h1
    let : TopologyByExample.RealcompactSpace TopologyByExample.Niemytzki := h1
    exact («conditional_rule.realcompact-implies-dieudonne-complete» (X := X) : TopologyByExample.DieudonneCompleteSpace TopologyByExample.Niemytzki)
  have h768 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.Niemytzki := propLogic1 (TopologyByExample.DieudonneCompleteSpace TopologyByExample.Niemytzki) (TopologyByExample.RealcompactSpace TopologyByExample.Niemytzki) fact471 h775
  exact h768

private theorem fact473 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ 2 ^ Cardinal.continuum) := TopologyByExample.CardinalityOnlyMainClosures.cantorCubeTwoToC_not_cardinalityAtMostTwoToC

private theorem fact474 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.dyadicSpace

private theorem fact475 : CompactSpace TopologyByExample.CantorCubeTwoToC.Space := by
  have h779 : (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) → (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1
    let : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := h1
    exact («conditional_rule.dyadic-implies-compact» (X := X) : CompactSpace TopologyByExample.CantorCubeTwoToC.Space)
  have h778 : CompactSpace TopologyByExample.CantorCubeTwoToC.Space := propLogic1 (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) fact474 h779
  exact h778

private theorem fact476 : TopologyByExample.CompactTests.KOmega false TopologyByExample.CantorCubeTwoToC.Space := by
  have h780 : (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) → (TopologyByExample.CompactTests.KOmega false TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1
    let : CompactSpace TopologyByExample.CantorCubeTwoToC.Space := h1
    exact («conditional_rule.compact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false TopologyByExample.CantorCubeTwoToC.Space)
  have h777 : TopologyByExample.CompactTests.KOmega false TopologyByExample.CantorCubeTwoToC.Space := propLogic0 (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.CompactTests.KOmega false TopologyByExample.CantorCubeTwoToC.Space) fact475 h780
  exact h777

private theorem fact477 : T2Space TopologyByExample.CantorCubeTwoToC.Space := by
  have h783 : (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) → (T2Space TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1
    let : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := h1
    exact («conditional_rule.dyadic-implies-t2» (X := X) : T2Space TopologyByExample.CantorCubeTwoToC.Space)
  have h782 : T2Space TopologyByExample.CantorCubeTwoToC.Space := propLogic0 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) fact474 h783
  exact h782

private theorem fact478 : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.CantorCubeTwoToC.Space := by
  have h784 : (T2Space TopologyByExample.CantorCubeTwoToC.Space) → (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1
    let : T2Space TopologyByExample.CantorCubeTwoToC.Space := h1
    exact («conditional_rule.t2-implies-k1-hausdorff» (X := X) : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.CantorCubeTwoToC.Space)
  have h781 : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.CantorCubeTwoToC.Space := propLogic1 (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) fact477 h784
  exact h781

private theorem fact479 : TopologyByExample.CompactTests.KOmega true TopologyByExample.CantorCubeTwoToC.Space := by
  have h785 : (TopologyByExample.CompactTests.KOmega false TopologyByExample.CantorCubeTwoToC.Space) → (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.CantorCubeTwoToC.Space) → (TopologyByExample.CompactTests.KOmega true TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.CantorCubeTwoToC.Space := h2
    exact («conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» (X := X) (h1 := h1) : TopologyByExample.CompactTests.KOmega true TopologyByExample.CantorCubeTwoToC.Space)
  have h776 : TopologyByExample.CompactTests.KOmega true TopologyByExample.CantorCubeTwoToC.Space := propLogic5 (TopologyByExample.CompactTests.KOmega false TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.CompactTests.KOmega true TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.CantorCubeTwoToC.Space) fact476 fact478 h785
  exact h776

private theorem fact480 : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace

private theorem fact481 : T1Space TopologyByExample.CantorCubeTwoToC.Space := by
  have h791 : (T2Space TopologyByExample.CantorCubeTwoToC.Space) → (T1Space TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1
    let : T2Space TopologyByExample.CantorCubeTwoToC.Space := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.CantorCubeTwoToC.Space)
  have h790 : T1Space TopologyByExample.CantorCubeTwoToC.Space := propLogic1 (T1Space TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) fact477 h791
  exact h790

private theorem fact482 : T0Space TopologyByExample.CantorCubeTwoToC.Space := by
  have h792 : (T1Space TopologyByExample.CantorCubeTwoToC.Space) → (T0Space TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1
    let : T1Space TopologyByExample.CantorCubeTwoToC.Space := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.CantorCubeTwoToC.Space)
  have h789 : T0Space TopologyByExample.CantorCubeTwoToC.Space := propLogic1 (T0Space TopologyByExample.CantorCubeTwoToC.Space) (T1Space TopologyByExample.CantorCubeTwoToC.Space) fact481 h792
  exact h789

private theorem fact483 : TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space := by
  have h793 : (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) → (T0Space TopologyByExample.CantorCubeTwoToC.Space) → (TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space := h1
    let : T0Space TopologyByExample.CantorCubeTwoToC.Space := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space)
  have h788 : TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space := propLogic26 (T0Space TopologyByExample.CantorCubeTwoToC.Space) (TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) fact480 fact482 h793
  exact h788

private theorem fact484 : TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space := by
  have h794 : (TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space) → (TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1
    let : TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space)
  have h787 : TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space := propLogic1 (TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) (TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space) fact483 h794
  exact h787

private theorem fact485 : CompactSpace TopologyByExample.CantorCubeTwoToC.Space ∧ T2Space TopologyByExample.CantorCubeTwoToC.Space ∧ TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space := by
  have h795 : (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) → (T2Space TopologyByExample.CantorCubeTwoToC.Space) → (TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) → (CompactSpace TopologyByExample.CantorCubeTwoToC.Space ∧ T2Space TopologyByExample.CantorCubeTwoToC.Space ∧ TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.CantorCubeTwoToC.Space := h1
    let : T2Space TopologyByExample.CantorCubeTwoToC.Space := h2
    let : TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space := h3
    exact («conditional_rule.conditions-imply-stone-space» (X := X) : CompactSpace TopologyByExample.CantorCubeTwoToC.Space ∧ T2Space TopologyByExample.CantorCubeTwoToC.Space ∧ TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space)
  have h786 : CompactSpace TopologyByExample.CantorCubeTwoToC.Space ∧ T2Space TopologyByExample.CantorCubeTwoToC.Space ∧ TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space := propLogic43 (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (CompactSpace TopologyByExample.CantorCubeTwoToC.Space ∧ T2Space TopologyByExample.CantorCubeTwoToC.Space ∧ TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) fact475 fact477 fact484 h795
  exact h786

private theorem fact486 : CompactSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.instCompactSpace

private theorem fact487 : TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.metrizableSpace

private theorem fact488 : T2Space TopologyByExample.HawaiianEarring := by
  have h799 : (TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring) → (T2Space TopologyByExample.HawaiianEarring) := by
    clear * -
    let X : Type _ := TopologyByExample.HawaiianEarring
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.HawaiianEarring)
  have h798 : T2Space TopologyByExample.HawaiianEarring := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring) (T2Space TopologyByExample.HawaiianEarring) fact487 h799
  exact h798

private theorem fact489 : FirstCountableTopology TopologyByExample.HawaiianEarring := by
  have h801 : (TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring) → (FirstCountableTopology TopologyByExample.HawaiianEarring) := by
    clear * -
    let X : Type _ := TopologyByExample.HawaiianEarring
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring := h1
    exact («conditional_rule.metrizable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.HawaiianEarring)
  have h800 : FirstCountableTopology TopologyByExample.HawaiianEarring := propLogic1 (FirstCountableTopology TopologyByExample.HawaiianEarring) (TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring) fact487 h801
  exact h800

private theorem fact490 : Cardinal.mk TopologyByExample.HawaiianEarring ≤ Cardinal.continuum := by
  have h802 : (CompactSpace TopologyByExample.HawaiianEarring) → (T2Space TopologyByExample.HawaiianEarring) → (FirstCountableTopology TopologyByExample.HawaiianEarring) → (Cardinal.mk TopologyByExample.HawaiianEarring ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.HawaiianEarring
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.HawaiianEarring := h1
    let : T2Space TopologyByExample.HawaiianEarring := h2
    let : FirstCountableTopology TopologyByExample.HawaiianEarring := h3
    exact («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := X) : Cardinal.mk TopologyByExample.HawaiianEarring ≤ Cardinal.continuum)
  have h797 : Cardinal.mk TopologyByExample.HawaiianEarring ≤ Cardinal.continuum := propLogic45 (Cardinal.mk TopologyByExample.HawaiianEarring ≤ Cardinal.continuum) (CompactSpace TopologyByExample.HawaiianEarring) (FirstCountableTopology TopologyByExample.HawaiianEarring) (T2Space TopologyByExample.HawaiianEarring) fact486 fact488 fact489 h802
  exact h797

private theorem fact491 : ¬(TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.HawaiianEarring)) := TopologyByExample.HomotopyMore.earring

private theorem fact492 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring) := by
  have h805 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring) → (TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.HawaiianEarring)) := by
    clear * -
    let X : Type _ := TopologyByExample.HawaiianEarring
    intro h1
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring := h1
    exact («conditional_rule.totally-path-disconnected-implies-semilocally-simply-connected» (X := X) : TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.HawaiianEarring))
  have h804 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring) := propLogic4 (TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.HawaiianEarring)) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring) fact491 h805
  exact h804

private theorem fact493 : ¬(Cardinal.mk TopologyByExample.HawaiianEarring < Cardinal.continuum) := by
  have h806 : (T2Space TopologyByExample.HawaiianEarring) → (Cardinal.mk TopologyByExample.HawaiianEarring < Cardinal.continuum) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring) := by
    clear * -
    let X : Type _ := TopologyByExample.HawaiianEarring
    intro h1 h2
    let : T2Space TopologyByExample.HawaiianEarring := h1
    exact («conditional_rule.t2-cardinality-less-than-c-implies-totally-path-disconnected» (X := X) (h2 := h2) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring)
  have h803 : ¬(Cardinal.mk TopologyByExample.HawaiianEarring < Cardinal.continuum) := propLogic13 (Cardinal.mk TopologyByExample.HawaiianEarring < Cardinal.continuum) (T2Space TopologyByExample.HawaiianEarring) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring) fact488 fact492 h806
  exact h803

private theorem fact494 : Cardinal.mk TopologyByExample.HawaiianEarring = Cardinal.continuum := by
  have h807 : (Cardinal.mk TopologyByExample.HawaiianEarring ≤ Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.HawaiianEarring < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.HawaiianEarring = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.HawaiianEarring
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.HawaiianEarring = Cardinal.continuum)
  have h796 : Cardinal.mk TopologyByExample.HawaiianEarring = Cardinal.continuum := propLogic46 (Cardinal.mk TopologyByExample.HawaiianEarring ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.HawaiianEarring = Cardinal.continuum) (Cardinal.mk TopologyByExample.HawaiianEarring < Cardinal.continuum) fact490 fact493 h807
  exact h796

private theorem fact495 : PreirreducibleSpace TopologyByExample.RealScottSpace := TopologyByExample.RealScottSpace.preirreducibleSpace

private theorem fact496 : TopologyByExample.StronglyConnectedSpace TopologyByExample.RealScottSpace := by
  have h810 : (PreirreducibleSpace TopologyByExample.RealScottSpace) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.RealScottSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RealScottSpace
    intro h1
    let : PreirreducibleSpace TopologyByExample.RealScottSpace := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace TopologyByExample.RealScottSpace)
  have h809 : TopologyByExample.StronglyConnectedSpace TopologyByExample.RealScottSpace := propLogic0 (PreirreducibleSpace TopologyByExample.RealScottSpace) (TopologyByExample.StronglyConnectedSpace TopologyByExample.RealScottSpace) fact495 h810
  exact h809

private theorem fact497 : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.RealScottSpace := by
  have h811 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.RealScottSpace) → (TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.RealScottSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RealScottSpace
    intro h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.RealScottSpace := h1
    exact («conditional_rule.strongly-connected-implies-basically-disconnected» (X := X) : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.RealScottSpace)
  have h808 : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.RealScottSpace := propLogic1 (TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.RealScottSpace) (TopologyByExample.StronglyConnectedSpace TopologyByExample.RealScottSpace) fact496 h811
  exact h808

private theorem fact498 : T0Space TopologyByExample.RealScottSpace := inferInstance

private theorem fact499 : CompletelyNormalSpace TopologyByExample.RealScottSpace := TopologyByExample.realScottSpace_completelyNormalSpace

private theorem fact500 : TopologyByExample.HereditarilyConnectedSpace TopologyByExample.RealScottSpace := by
  have h814 : (PreirreducibleSpace TopologyByExample.RealScottSpace) → (CompletelyNormalSpace TopologyByExample.RealScottSpace) → (TopologyByExample.HereditarilyConnectedSpace TopologyByExample.RealScottSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RealScottSpace
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.RealScottSpace := h1
    let : CompletelyNormalSpace TopologyByExample.RealScottSpace := h2
    exact («conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := X) : TopologyByExample.HereditarilyConnectedSpace TopologyByExample.RealScottSpace)
  have h813 : TopologyByExample.HereditarilyConnectedSpace TopologyByExample.RealScottSpace := propLogic26 (CompletelyNormalSpace TopologyByExample.RealScottSpace) (TopologyByExample.HereditarilyConnectedSpace TopologyByExample.RealScottSpace) (PreirreducibleSpace TopologyByExample.RealScottSpace) fact495 fact499 h814
  exact h813

private theorem fact501 : ¬(Countable TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_countable

private theorem fact502 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RealScottSpace) := by
  have h815 : (T0Space TopologyByExample.RealScottSpace) → (TopologyByExample.CountableDimensionalSpace TopologyByExample.RealScottSpace) → (TopologyByExample.HereditarilyConnectedSpace TopologyByExample.RealScottSpace) → (Countable TopologyByExample.RealScottSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RealScottSpace
    intro h1 h2 h3
    let : T0Space TopologyByExample.RealScottSpace := h1
    let : TopologyByExample.CountableDimensionalSpace TopologyByExample.RealScottSpace := h2
    let : TopologyByExample.HereditarilyConnectedSpace TopologyByExample.RealScottSpace := h3
    exact («conditional_rule.t0-countable-dimensional-hereditarily-connected-implies-countable» (X := X) : Countable TopologyByExample.RealScottSpace)
  have h812 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RealScottSpace) := propLogic47 (Countable TopologyByExample.RealScottSpace) (TopologyByExample.CountableDimensionalSpace TopologyByExample.RealScottSpace) (TopologyByExample.HereditarilyConnectedSpace TopologyByExample.RealScottSpace) (T0Space TopologyByExample.RealScottSpace) fact498 fact500 fact501 h815
  exact h812

private theorem fact503 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace

private theorem fact504 : T2Space TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.t2Space

private theorem fact505 : T1Space TopologyByExample.TightNovak.Space := by
  have h818 : (T2Space TopologyByExample.TightNovak.Space) → (T1Space TopologyByExample.TightNovak.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.TightNovak.Space
    intro h1
    let : T2Space TopologyByExample.TightNovak.Space := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.TightNovak.Space)
  have h817 : T1Space TopologyByExample.TightNovak.Space := propLogic1 (T1Space TopologyByExample.TightNovak.Space) (T2Space TopologyByExample.TightNovak.Space) fact504 h818
  exact h817

private theorem fact506 : ¬(RegularSpace TopologyByExample.TightNovak.Space) := TopologyByExample.TightNovak.not_regularSpace

private theorem fact507 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.TightNovak.Space) := by
  have h819 : (T1Space TopologyByExample.TightNovak.Space) → (TopologyByExample.PseudonormalSpace TopologyByExample.TightNovak.Space) → (RegularSpace TopologyByExample.TightNovak.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.TightNovak.Space
    intro h1 h2
    let : T1Space TopologyByExample.TightNovak.Space := h1
    let : TopologyByExample.PseudonormalSpace TopologyByExample.TightNovak.Space := h2
    exact («conditional_rule.t1-pseudonormal-implies-regular» (X := X) : RegularSpace TopologyByExample.TightNovak.Space)
  have h816 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.TightNovak.Space) := propLogic36 (TopologyByExample.PseudonormalSpace TopologyByExample.TightNovak.Space) (RegularSpace TopologyByExample.TightNovak.Space) (T1Space TopologyByExample.TightNovak.Space) fact505 fact506 h819
  exact h816

private theorem fact508 : TotallySeparatedSpace TopologyByExample.TightNovak.Space := TopologyByExample.TightNovak.totallySeparatedSpace

private theorem fact509 : ¬(RegularSpace TopologyByExample.TightNovak.Space ∧ T2Space TopologyByExample.TightNovak.Space) := by
  have h821 : (RegularSpace TopologyByExample.TightNovak.Space ∧ T2Space TopologyByExample.TightNovak.Space) → (RegularSpace TopologyByExample.TightNovak.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.TightNovak.Space
    intro h1
    exact («conditional_rule.regular-hausdorff-implies-regular» (X := X) (h1 := h1) : RegularSpace TopologyByExample.TightNovak.Space)
  have h820 : ¬(RegularSpace TopologyByExample.TightNovak.Space ∧ T2Space TopologyByExample.TightNovak.Space) := propLogic4 (RegularSpace TopologyByExample.TightNovak.Space) (RegularSpace TopologyByExample.TightNovak.Space ∧ T2Space TopologyByExample.TightNovak.Space) fact506 h821
  exact h820

private theorem fact510 : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.BingH := TopologyByExample.BridgeProfiles.BingH.biconnectedSpace

private theorem fact511 : ¬(Cardinal.mk TopologyByExample.BridgeProfiles.BingH ≤ 2 ^ Cardinal.continuum) := TopologyByExample.BridgeProfiles.BingH.not_power

private theorem fact512 : ¬(TopologyByExample.HasCountableDispersionSet (WithTopology (ℝ) ⊤)) := TopologyByExample.FamilyMainClosures.indiscreteReals_not_hasCountableDispersionSet

private theorem condition513 : Nonempty ℕ := by
  have h824 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h824
  have h823 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h824
    exact (inferInstance))
  exact h823

private theorem condition514 : Nonempty (WithTopology (ℝ) ⊤) := by
  have h827 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h827
  have h826 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h827
    exact (inferInstance))
  exact h826

private theorem fact515 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DeletedIntegerContinuum.Space) := by
  have h825 : Nonempty ℕ := condition513
  have h828 : Nonempty (WithTopology (ℝ) ⊤) := condition514
  have h829 : (((TopologyByExample.HasCountableDispersionSet TopologyByExample.DeletedIntegerContinuum.Space) → (TopologyByExample.HasCountableDispersionSet ℕ)) ∧ ((TopologyByExample.HasCountableDispersionSet TopologyByExample.DeletedIntegerContinuum.Space) → (TopologyByExample.HasCountableDispersionSet (WithTopology (ℝ) ⊤)))) := by
    clear * - h825 h828
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology (ℝ) ⊤
    let : Nonempty ℕ := h825
    let : Nonempty (WithTopology (ℝ) ⊤) := h828
    exact («conditional_rule.product-has-countable-dispersion-set-factors» (X := X) (Y := Y) : ((TopologyByExample.HasCountableDispersionSet TopologyByExample.DeletedIntegerContinuum.Space) → (TopologyByExample.HasCountableDispersionSet ℕ)) ∧ ((TopologyByExample.HasCountableDispersionSet TopologyByExample.DeletedIntegerContinuum.Space) → (TopologyByExample.HasCountableDispersionSet (WithTopology (ℝ) ⊤))))
  have h822 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DeletedIntegerContinuum.Space) := propLogic48 (TopologyByExample.HasCountableDispersionSet TopologyByExample.DeletedIntegerContinuum.Space) (TopologyByExample.HasCountableDispersionSet (WithTopology (ℝ) ⊤)) (TopologyByExample.HasCountableDispersionSet ℕ) fact512 h829
  exact h822

private theorem fact516 : DiscreteTopology ℕ := by
  have h831 : DiscreteTopology ℕ := (by
    let X := ℕ
    exact (inferInstance))
  exact h831

private theorem fact517 : IndiscreteTopology (WithTopology (ℝ) ⊤) := by
  have h834 : IndiscreteTopology (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
  exact h834

private theorem fact518 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) := by
  have h835 : (IndiscreteTopology (WithTopology (ℝ) ⊤)) → (ZeroDimensionalSpace (WithTopology (ℝ) ⊤)) := by
    clear * -
    let X : Type _ := WithTopology (ℝ) ⊤
    intro h1
    let : IndiscreteTopology (WithTopology (ℝ) ⊤) := h1
    exact («conditional_rule.indiscrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace (WithTopology (ℝ) ⊤))
  have h833 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) := propLogic0 (IndiscreteTopology (WithTopology (ℝ) ⊤)) (ZeroDimensionalSpace (WithTopology (ℝ) ⊤)) fact517 h835
  exact h833

private theorem fact519 : SecondCountableTopology (WithTopology (ℝ) ⊤) := by
  have h837 : SecondCountableTopology (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
  exact h837

private theorem fact520 : LindelofSpace (WithTopology (ℝ) ⊤) := by
  have h838 : (SecondCountableTopology (WithTopology (ℝ) ⊤)) → (LindelofSpace (WithTopology (ℝ) ⊤)) := by
    clear * -
    let X : Type _ := WithTopology (ℝ) ⊤
    intro h1
    let : SecondCountableTopology (WithTopology (ℝ) ⊤) := h1
    exact («conditional_rule.second-countable-implies-lindelof» (X := X) : LindelofSpace (WithTopology (ℝ) ⊤))
  have h836 : LindelofSpace (WithTopology (ℝ) ⊤) := propLogic1 (LindelofSpace (WithTopology (ℝ) ⊤)) (SecondCountableTopology (WithTopology (ℝ) ⊤)) fact519 h838
  exact h836

private theorem fact521 : TopologyByExample.UltraparacompactSpace (WithTopology (ℝ) ⊤) := by
  have h839 : (ZeroDimensionalSpace (WithTopology (ℝ) ⊤)) → (LindelofSpace (WithTopology (ℝ) ⊤)) → (TopologyByExample.UltraparacompactSpace (WithTopology (ℝ) ⊤)) := by
    clear * -
    let X : Type _ := WithTopology (ℝ) ⊤
    intro h1 h2
    let : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) := h1
    let : LindelofSpace (WithTopology (ℝ) ⊤) := h2
    exact («conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := X) : TopologyByExample.UltraparacompactSpace (WithTopology (ℝ) ⊤))
  have h832 : TopologyByExample.UltraparacompactSpace (WithTopology (ℝ) ⊤) := propLogic26 (LindelofSpace (WithTopology (ℝ) ⊤)) (TopologyByExample.UltraparacompactSpace (WithTopology (ℝ) ⊤)) (ZeroDimensionalSpace (WithTopology (ℝ) ⊤)) fact518 fact520 h839
  exact h832

private theorem fact522 : TopologyByExample.UltraparacompactSpace TopologyByExample.DeletedIntegerContinuum.Space := by
  have h840 : (((DiscreteTopology ℕ) → (TopologyByExample.UltraparacompactSpace (WithTopology (ℝ) ⊤)) → (TopologyByExample.UltraparacompactSpace TopologyByExample.DeletedIntegerContinuum.Space))) := by
    clear * -
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology (ℝ) ⊤
    exact («conditional_rule.ultraparacompact-prod-discrete-left» (X := X) (Y := Y) : ((DiscreteTopology ℕ) → (TopologyByExample.UltraparacompactSpace (WithTopology (ℝ) ⊤)) → (TopologyByExample.UltraparacompactSpace TopologyByExample.DeletedIntegerContinuum.Space)))
  have h830 : TopologyByExample.UltraparacompactSpace TopologyByExample.DeletedIntegerContinuum.Space := propLogic49 (DiscreteTopology ℕ) (TopologyByExample.UltraparacompactSpace TopologyByExample.DeletedIntegerContinuum.Space) (TopologyByExample.UltraparacompactSpace (WithTopology (ℝ) ⊤)) fact516 fact521 h840
  exact h830

private theorem fact523 : ¬(TopologyByExample.CozeroComplementedSpace (OnePoint (WithDiscreteTopology ℝ))) := by
  have h842 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h842
  have h841 : ¬(TopologyByExample.CozeroComplementedSpace (OnePoint (WithDiscreteTopology ℝ))) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h842
    exact (TopologyByExample.CozeroMore.fort))
  exact h841

private theorem fact524 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := by
  have h844 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h844

private theorem fact525 : T2Space (OnePoint (WithDiscreteTopology ℝ)) := by
  have h845 : T2Space (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
  exact h845

private theorem fact526 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) := by
  have h849 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h849
  have h850 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h849
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h850
  have h848 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h849
    let h_infinite := h850
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
  exact h848

private theorem fact527 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) := by
  have h851 : (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1
    let : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    exact («conditional_rule.almost-discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)))
  have h847 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) := propLogic0 (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) fact526 h851
  exact h847

private theorem fact528 : T1Space (OnePoint (WithDiscreteTopology ℝ)) := by
  have h853 : (T2Space (OnePoint (WithDiscreteTopology ℝ))) → (T1Space (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1
    let : T2Space (OnePoint (WithDiscreteTopology ℝ)) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (OnePoint (WithDiscreteTopology ℝ)))
  have h852 : T1Space (OnePoint (WithDiscreteTopology ℝ)) := propLogic1 (T1Space (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) fact525 h853
  exact h852

private theorem fact529 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) := by
  have h854 : (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) → (T1Space (OnePoint (WithDiscreteTopology ℝ))) → (TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1 h2
    let : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    let : T1Space (OnePoint (WithDiscreteTopology ℝ)) := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)))
  have h846 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) := propLogic21 (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) (T1Space (OnePoint (WithDiscreteTopology ℝ))) (TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) fact527 fact528 h854
  exact h846

private theorem fact530 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) ∧ T2Space (OnePoint (WithDiscreteTopology ℝ)) ∧ TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) := by
  have h855 : (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (T2Space (OnePoint (WithDiscreteTopology ℝ))) → (TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompactSpace (OnePoint (WithDiscreteTopology ℝ)) ∧ T2Space (OnePoint (WithDiscreteTopology ℝ)) ∧ TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1 h2 h3
    let : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    let : T2Space (OnePoint (WithDiscreteTopology ℝ)) := h2
    let : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) := h3
    exact («conditional_rule.conditions-imply-stone-space» (X := X) : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) ∧ T2Space (OnePoint (WithDiscreteTopology ℝ)) ∧ TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)))
  have h843 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) ∧ T2Space (OnePoint (WithDiscreteTopology ℝ)) ∧ TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) := propLogic43 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (CompactSpace (OnePoint (WithDiscreteTopology ℝ)) ∧ T2Space (OnePoint (WithDiscreteTopology ℝ)) ∧ TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) fact524 fact525 fact529 h855
  exact h843

private theorem fact531 : ZeroDimensionalSpace TopologyByExample.MysiorPlane := inferInstance

private theorem fact532 : CompletelyRegularSpace TopologyByExample.MysiorPlane := by
  have h860 : (ZeroDimensionalSpace TopologyByExample.MysiorPlane) → (CompletelyRegularSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : ZeroDimensionalSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.MysiorPlane)
  have h859 : CompletelyRegularSpace TopologyByExample.MysiorPlane := propLogic1 (CompletelyRegularSpace TopologyByExample.MysiorPlane) (ZeroDimensionalSpace TopologyByExample.MysiorPlane) fact531 h860
  exact h859

private theorem fact533 : RegularSpace TopologyByExample.MysiorPlane := by
  have h861 : (CompletelyRegularSpace TopologyByExample.MysiorPlane) → (RegularSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : CompletelyRegularSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace TopologyByExample.MysiorPlane)
  have h858 : RegularSpace TopologyByExample.MysiorPlane := propLogic0 (CompletelyRegularSpace TopologyByExample.MysiorPlane) (RegularSpace TopologyByExample.MysiorPlane) fact532 h861
  exact h858

private theorem fact534 : TopologyByExample.CechCompleteSpace TopologyByExample.MysiorPlane := TopologyByExample.MysiorPlane.cechComplete

private theorem fact535 : CompletelyRegularSpace TopologyByExample.MysiorPlane ∧ T2Space TopologyByExample.MysiorPlane := by
  have h864 : (TopologyByExample.CechCompleteSpace TopologyByExample.MysiorPlane) → (CompletelyRegularSpace TopologyByExample.MysiorPlane ∧ T2Space TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : TopologyByExample.CechCompleteSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.cech-complete-implies-tychonoff-space» (X := X) : CompletelyRegularSpace TopologyByExample.MysiorPlane ∧ T2Space TopologyByExample.MysiorPlane)
  have h863 : CompletelyRegularSpace TopologyByExample.MysiorPlane ∧ T2Space TopologyByExample.MysiorPlane := propLogic0 (TopologyByExample.CechCompleteSpace TopologyByExample.MysiorPlane) (CompletelyRegularSpace TopologyByExample.MysiorPlane ∧ T2Space TopologyByExample.MysiorPlane) fact534 h864
  exact h863

private theorem fact536 : T2Space TopologyByExample.MysiorPlane := by
  have h865 : (CompletelyRegularSpace TopologyByExample.MysiorPlane ∧ T2Space TopologyByExample.MysiorPlane) → (T2Space TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    exact («conditional_rule.tychonoff-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.MysiorPlane)
  have h862 : T2Space TopologyByExample.MysiorPlane := propLogic1 (T2Space TopologyByExample.MysiorPlane) (CompletelyRegularSpace TopologyByExample.MysiorPlane ∧ T2Space TopologyByExample.MysiorPlane) fact535 h865
  exact h862

private theorem fact537 : RegularSpace TopologyByExample.MysiorPlane ∧ T2Space TopologyByExample.MysiorPlane := by
  have h866 : (RegularSpace TopologyByExample.MysiorPlane) → (T2Space TopologyByExample.MysiorPlane) → (RegularSpace TopologyByExample.MysiorPlane ∧ T2Space TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1 h2
    let : RegularSpace TopologyByExample.MysiorPlane := h1
    let : T2Space TopologyByExample.MysiorPlane := h2
    exact («conditional_rule.conditions-imply-regular-hausdorff» (X := X) : RegularSpace TopologyByExample.MysiorPlane ∧ T2Space TopologyByExample.MysiorPlane)
  have h857 : RegularSpace TopologyByExample.MysiorPlane ∧ T2Space TopologyByExample.MysiorPlane := propLogic5 (RegularSpace TopologyByExample.MysiorPlane) (RegularSpace TopologyByExample.MysiorPlane ∧ T2Space TopologyByExample.MysiorPlane) (T2Space TopologyByExample.MysiorPlane) fact533 fact536 h866
  exact h857

private theorem fact538 : TopologyByExample.Develop.Developable TopologyByExample.MysiorPlane := TopologyByExample.Develop.mysior

private theorem fact539 : TopologyByExample.Develop.Moore TopologyByExample.MysiorPlane := by
  have h867 : (RegularSpace TopologyByExample.MysiorPlane ∧ T2Space TopologyByExample.MysiorPlane) → (TopologyByExample.Develop.Developable TopologyByExample.MysiorPlane) → (TopologyByExample.Develop.Moore TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1 h2
    let : TopologyByExample.Develop.Developable TopologyByExample.MysiorPlane := h2
    exact («conditional_rule.regular-hausdorff-developable-implies-moore-space» (X := X) (h1 := h1) : TopologyByExample.Develop.Moore TopologyByExample.MysiorPlane)
  have h856 : TopologyByExample.Develop.Moore TopologyByExample.MysiorPlane := propLogic26 (TopologyByExample.Develop.Developable TopologyByExample.MysiorPlane) (TopologyByExample.Develop.Moore TopologyByExample.MysiorPlane) (RegularSpace TopologyByExample.MysiorPlane ∧ T2Space TopologyByExample.MysiorPlane) fact537 fact538 h867
  exact h856

private theorem fact540 : ¬(NormalSpace TopologyByExample.MysiorPlane) := TopologyByExample.MysiorPlane.not_normalSpace

private theorem fact541 : ¬(TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MysiorPlane) := by
  have h870 : (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MysiorPlane) → (NormalSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.collectionwise-normal-implies-normal» (X := X) : NormalSpace TopologyByExample.MysiorPlane)
  have h869 : ¬(TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MysiorPlane) := propLogic11 (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MysiorPlane) (NormalSpace TopologyByExample.MysiorPlane) fact540 h870
  exact h869

private theorem fact542 : ¬(TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.MysiorPlane) := by
  have h871 : (TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.MysiorPlane) → (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MysiorPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.MysiorPlane
    intro h1
    let : TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.MysiorPlane := h1
    exact («conditional_rule.strongly-collectionwise-normal-implies-collectionwise-normal» (X := X) : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MysiorPlane)
  have h868 : ¬(TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.MysiorPlane) := propLogic4 (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MysiorPlane) (TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.MysiorPlane) fact541 h871
  exact h868

private theorem fact543 : TopologyByExample.CutPointSpace TopologyByExample.PointedRationalExtension := TopologyByExample.PointedExtension.cutPointSpace

private theorem fact544 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PointedRationalExtension := TopologyByExample.PointedRationalExtension.totallyPathDisconnectedSpace

private theorem fact545 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealsContinuumPower := TopologyByExample.realsContinuumPower_admitsTopologicalGroupStructure

private theorem fact546 : T2Space TopologyByExample.RealsContinuumPower := inferInstance

private theorem fact547 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace

private theorem fact548 : ¬(ParacompactSpace TopologyByExample.RealsContinuumPower) := by
  have h874 : (ParacompactSpace TopologyByExample.RealsContinuumPower) → (T2Space TopologyByExample.RealsContinuumPower) → (NormalSpace TopologyByExample.RealsContinuumPower) := by
    clear * -
    let X : Type _ := TopologyByExample.RealsContinuumPower
    intro h1 h2
    let : ParacompactSpace TopologyByExample.RealsContinuumPower := h1
    let : T2Space TopologyByExample.RealsContinuumPower := h2
    exact («conditional_rule.paracompact-t2-implies-normal» (X := X) : NormalSpace TopologyByExample.RealsContinuumPower)
  have h873 : ¬(ParacompactSpace TopologyByExample.RealsContinuumPower) := propLogic17 (NormalSpace TopologyByExample.RealsContinuumPower) (ParacompactSpace TopologyByExample.RealsContinuumPower) (T2Space TopologyByExample.RealsContinuumPower) fact546 fact547 h874
  exact h873

private theorem fact549 : ¬(TopologyByExample.StronglyParacompactSpace TopologyByExample.RealsContinuumPower) := by
  have h875 : (TopologyByExample.StronglyParacompactSpace TopologyByExample.RealsContinuumPower) → (ParacompactSpace TopologyByExample.RealsContinuumPower) := by
    clear * -
    let X : Type _ := TopologyByExample.RealsContinuumPower
    intro h1
    let : TopologyByExample.StronglyParacompactSpace TopologyByExample.RealsContinuumPower := h1
    exact («conditional_rule.strongly-paracompact-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.RealsContinuumPower)
  have h872 : ¬(TopologyByExample.StronglyParacompactSpace TopologyByExample.RealsContinuumPower) := propLogic4 (ParacompactSpace TopologyByExample.RealsContinuumPower) (TopologyByExample.StronglyParacompactSpace TopologyByExample.RealsContinuumPower) fact548 h875
  exact h872

private theorem fact550 : CompactSpace TopologyByExample.TwoLimitLattice := TopologyByExample.TwoLimitLattice.compactSpace

private theorem fact551 : ¬(TopologyByExample.ClosedRetracts TopologyByExample.TwoLimitLattice) := TopologyByExample.TwoLimitLattice.not_closedRetracts

private theorem fact552 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitLattice) := by
  have h877 : (CompactSpace TopologyByExample.TwoLimitLattice) → (TopologyByExample.KCSpace TopologyByExample.TwoLimitLattice) → (TopologyByExample.ClosedRetracts TopologyByExample.TwoLimitLattice) := by
    clear * -
    let X : Type _ := TopologyByExample.TwoLimitLattice
    intro h1 h2
    let : CompactSpace TopologyByExample.TwoLimitLattice := h1
    let : TopologyByExample.KCSpace TopologyByExample.TwoLimitLattice := h2
    exact («conditional_rule.compact-kc-space-implies-closed-retracts» (X := X) : TopologyByExample.ClosedRetracts TopologyByExample.TwoLimitLattice)
  have h876 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitLattice) := propLogic23 (TopologyByExample.ClosedRetracts TopologyByExample.TwoLimitLattice) (CompactSpace TopologyByExample.TwoLimitLattice) (TopologyByExample.KCSpace TopologyByExample.TwoLimitLattice) fact550 fact551 h877
  exact h876

private theorem fact553 : SecondCountableTopology TopologyByExample.TwoLimitLattice := TopologyByExample.TwoLimitLattice.secondCountableTopology

private theorem fact554 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitLattice := TopologyByExample.TwoLimitLattice.scatteredSpace

private theorem fact555 : Countable TopologyByExample.TwoLimitLattice := by
  have h881 : (SecondCountableTopology TopologyByExample.TwoLimitLattice) → (TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitLattice) → (Countable TopologyByExample.TwoLimitLattice) := by
    clear * -
    let X : Type _ := TopologyByExample.TwoLimitLattice
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.TwoLimitLattice := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitLattice := h2
    exact («conditional_rule.scattered-second-countable-implies-countable» (X := X) : Countable TopologyByExample.TwoLimitLattice)
  have h880 : Countable TopologyByExample.TwoLimitLattice := propLogic7 (Countable TopologyByExample.TwoLimitLattice) (TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitLattice) (SecondCountableTopology TopologyByExample.TwoLimitLattice) fact553 fact554 h881
  exact h880

private theorem fact556 : TopologyByExample.LocallyCountableSpace TopologyByExample.TwoLimitLattice := by
  have h882 : (Countable TopologyByExample.TwoLimitLattice) → (TopologyByExample.LocallyCountableSpace TopologyByExample.TwoLimitLattice) := by
    clear * -
    let X : Type _ := TopologyByExample.TwoLimitLattice
    intro h1
    let : Countable TopologyByExample.TwoLimitLattice := h1
    exact («conditional_rule.countable-implies-locally-countable» (X := X) : TopologyByExample.LocallyCountableSpace TopologyByExample.TwoLimitLattice)
  have h879 : TopologyByExample.LocallyCountableSpace TopologyByExample.TwoLimitLattice := propLogic0 (Countable TopologyByExample.TwoLimitLattice) (TopologyByExample.LocallyCountableSpace TopologyByExample.TwoLimitLattice) fact555 h882
  exact h879

private theorem fact557 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.TwoLimitLattice := TopologyByExample.LocalMore.lattice_metric

private theorem fact558 : TopologyByExample.LocallyOrderableSpace TopologyByExample.TwoLimitLattice := by
  have h883 : (TopologyByExample.LocallyCountableSpace TopologyByExample.TwoLimitLattice) → (TopologyByExample.LocallyMetrizableSpace TopologyByExample.TwoLimitLattice) → (TopologyByExample.LocallyOrderableSpace TopologyByExample.TwoLimitLattice) := by
    clear * -
    let X : Type _ := TopologyByExample.TwoLimitLattice
    intro h1 h2
    let : TopologyByExample.LocallyCountableSpace TopologyByExample.TwoLimitLattice := h1
    let : TopologyByExample.LocallyMetrizableSpace TopologyByExample.TwoLimitLattice := h2
    exact («conditional_rule.locally-countable-locally-metrizable-implies-locally-orderable» (X := X) : TopologyByExample.LocallyOrderableSpace TopologyByExample.TwoLimitLattice)
  have h878 : TopologyByExample.LocallyOrderableSpace TopologyByExample.TwoLimitLattice := propLogic21 (TopologyByExample.LocallyCountableSpace TopologyByExample.TwoLimitLattice) (TopologyByExample.LocallyMetrizableSpace TopologyByExample.TwoLimitLattice) (TopologyByExample.LocallyOrderableSpace TopologyByExample.TwoLimitLattice) fact556 fact557 h883
  exact h878

/-- `circle` realizes `2-markov-menger locally-n-euclidean`. -/
theorem face0001 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .fin .two X) ∧ (TopologyByExample.LocalModels.Fixed false X) := by
  exact ⟨(Circle), inferInstance, fact4, fact6⟩
assert_standard_axioms face0001

/-- `circle` realizes `2-markov-menger perfectly-normal`. -/
theorem face0002 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .fin .two X) ∧ (PerfectlyNormalSpace X) := by
  exact ⟨(Circle), inferInstance, fact4, fact8⟩
assert_standard_axioms face0002

/-- `circle` realizes `admits-topological-group-structure k-omega-1-space`. -/
theorem face0014 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(Circle), inferInstance, fact9, fact10⟩
assert_standard_axioms face0014

/-- `circle` realizes `admits-topological-group-structure ~ultranormal`. -/
theorem face0016 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact9, fact16⟩
assert_standard_axioms face0016

/-- `circle` realizes `admits-topological-group-structure ~zero-dimensional`. -/
theorem face0017 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧ (¬(ZeroDimensionalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact9, fact14⟩
assert_standard_axioms face0017

/-- `circle` realizes `aleph-space k-omega-3-space`. -/
theorem face0019 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Circle), inferInstance, fact21, fact23⟩
assert_standard_axioms face0019

/-- `circle` realizes `aleph-space menger`. -/
theorem face0020 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∧ (TopologyByExample.CoverGames.Wins .point .fin .sequence X) := by
  exact ⟨(Circle), inferInstance, fact21, fact25⟩
assert_standard_axioms face0020

/-- `circle` realizes `aleph-space strategically-k-menger`. -/
theorem face0022 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∧ (TopologyByExample.CoverGames.Wins .compact .fin .history X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current Circle := (@imp0521 (Circle) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .fin .history Circle := (@imp0119 (Circle) inferInstance d1)
  exact ⟨(Circle), inferInstance, fact21, d2⟩
assert_standard_axioms face0022

/-- `circle` realizes `aleph-space ~totally-path-disconnected`. -/
theorem face0026 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact21, fact30⟩
assert_standard_axioms face0026

/-- `circle` realizes `aleph-zero-space cech-complete`. -/
theorem face0027 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ∧ (TopologyByExample.CechCompleteSpace X) := by
  exact ⟨(Circle), inferInstance, fact35, fact36⟩
assert_standard_axioms face0027

/-- `circle` realizes `aleph-zero-space core-compact`. -/
theorem face0028 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ∧ (TopologyByExample.CoreCompactSpace X) := by
  exact ⟨(Circle), inferInstance, fact35, fact38⟩
assert_standard_axioms face0028

/-- `circle` realizes `aleph-zero-space lc`. -/
theorem face0029 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ∧ (LocallyContractibleSpace (X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Circle) := Classical.byContradiction (fun hx ↦ (@a11_3 (Circle) inferInstance fact39 hx))
  have d1 : LocallyContractibleSpace (Circle) := (@imp0392 (Circle) inferInstance d0)
  exact ⟨(Circle), inferInstance, fact35, d1⟩
assert_standard_axioms face0029

/-- `circle` realizes `aleph-zero-space ~strongly-zero-dimensional`. -/
theorem face0035 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ∧ (¬(TopologyByExample.StronglyZeroDimensionalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact35, fact15⟩
assert_standard_axioms face0035

/-- `circle` realizes `arc-connected ~indiscrete`. -/
theorem face0087 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.InjectivelyPathConnectedSpace X) ∧ (¬(IndiscreteTopology X)) := by
  exact ⟨(Circle), inferInstance, fact40, fact43⟩
assert_standard_axioms face0087

/-- `circle` realizes `at-least-four-points locally-euclidean`. -/
theorem face0095 : ∃ (X : Type) (_ : TopologicalSpace X), (4 ≤ Cardinal.mk X) ∧ (TopologyByExample.LocalModels.Variable false X) := by
  exact ⟨(Circle), inferInstance, fact45, fact39⟩
assert_standard_axioms face0095

/-- `circle` realizes `cardinality-c k-omega-1-space`. -/
theorem face0211 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.continuum) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(Circle), inferInstance, fact49, fact10⟩
assert_standard_axioms face0211

/-- `circle` realizes `cardinality-c k-omega-3-space`. -/
theorem face0212 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.continuum) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Circle), inferInstance, fact49, fact23⟩
assert_standard_axioms face0212

/-- `circle` realizes `cech-complete countable-k-network`. -/
theorem face0219 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CechCompleteSpace X) ∧ (TopologyByExample.CountableKNetwork X) := by
  exact ⟨(Circle), inferInstance, fact36, fact34⟩
assert_standard_axioms face0219

/-- `circle` realizes `cech-complete countable-network`. -/
theorem face0220 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CechCompleteSpace X) ∧ (TopologyByExample.CountableNetwork X) := by
  exact ⟨(Circle), inferInstance, fact36, fact50⟩
assert_standard_axioms face0220

/-- `circle` realizes `cgwh ~countable-homeomorphism-group`. -/
theorem face0230 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup X)) := by
  exact ⟨(Circle), inferInstance, fact55, fact60⟩
assert_standard_axioms face0230

/-- `circle` realizes `cgwh ~door`. -/
theorem face0231 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∧ (¬(TopologyByExample.DoorSpace X)) := by
  exact ⟨(Circle), inferInstance, fact55, fact64⟩
assert_standard_axioms face0231

/-- `circle` realizes `cgwh ~torsion-homeomorphism-group`. -/
theorem face0236 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup X)) := by
  exact ⟨(Circle), inferInstance, fact55, fact65⟩
assert_standard_axioms face0236

/-- `circle` realizes `cgwh ~totally-path-disconnected`. -/
theorem face0237 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact55, fact30⟩
assert_standard_axioms face0237

/-- `circle` realizes `collectionwise-normal ~ultranormal`. -/
theorem face0249 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CollectionwiseNormalSpace X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact68, fact16⟩
assert_standard_axioms face0249

/-- `circle` realizes `compact k1-hausdorff`. -/
theorem face0250 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactSpace X) ∧ (TopologyByExample.CompactTests.KOneHausdorff X) := by
  exact ⟨(Circle), inferInstance, fact0, fact22⟩
assert_standard_axioms face0250

/-- `circle` realizes `completely-metrizable density-at-most-c`. -/
theorem face0265 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) := by
  exact ⟨(Circle), inferInstance, fact69, fact70⟩
assert_standard_axioms face0265

/-- `circle` realizes `completely-metrizable ~totally-disconnected`. -/
theorem face0267 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (¬(TotallyDisconnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact69, fact72⟩
assert_standard_axioms face0267

/-- `circle` realizes `completely-normal ~ultranormal`. -/
theorem face0272 : ∃ (X : Type) (_ : TopologicalSpace X), (CompletelyNormalSpace X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact73, fact16⟩
assert_standard_axioms face0272

/-- `circle` realizes `completely-regular k-omega-1-space`. -/
theorem face0277 : ∃ (X : Type) (_ : TopologicalSpace X), (CompletelyRegularSpace X) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(Circle), inferInstance, fact11, fact10⟩
assert_standard_axioms face0277

/-- `circle` realizes `connected open-path-components`. -/
theorem face0282 : ∃ (X : Type) (_ : TopologicalSpace X), (PreconnectedSpace X) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  exact ⟨(Circle), inferInstance, fact75, fact76⟩
assert_standard_axioms face0282

/-- `circle` realizes `continuum-space locally-pseudometrizable`. -/
theorem face0292 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ∧ (TopologyByExample.LocallyPseudoMetrizableSpace X) := by
  exact ⟨(Circle), inferInstance, fact77, fact79⟩
assert_standard_axioms face0292

/-- `circle` realizes `continuum-space sigma-space`. -/
theorem face0293 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ∧ ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) := by
  exact ⟨(Circle), inferInstance, fact77, fact81⟩
assert_standard_axioms face0293

/-- `circle` realizes `continuum-space ~subsingleton`. -/
theorem face0298 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ∧ (¬(Subsingleton X)) := by
  exact ⟨(Circle), inferInstance, fact77, fact83⟩
assert_standard_axioms face0298

/-- `circle` realizes `corson-compact weakly-first-countable`. -/
theorem face0306 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CorsonCompactSpace X) ∧ (TopologyByExample.RadialMore.Weak X) := by
  exact ⟨(Circle), inferInstance, fact85, fact87⟩
assert_standard_axioms face0306

/-- `circle` realizes `corson-compact ~totally-separated`. -/
theorem face0308 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CorsonCompactSpace X) ∧ (¬(TotallySeparatedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact85, fact88⟩
assert_standard_axioms face0308

/-- `circle` realizes `cosmic k-omega-3-space`. -/
theorem face0311 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Circle), inferInstance, fact89, fact23⟩
assert_standard_axioms face0311

/-- `circle` realizes `cosmic k3-space`. -/
theorem face0312 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∧ (TopologyByExample.CompactTests.KThree X) := by
  exact ⟨(Circle), inferInstance, fact89, fact91⟩
assert_standard_axioms face0312

/-- `circle` realizes `cosmic limit-point-compact`. -/
theorem face0313 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∧ (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  exact ⟨(Circle), inferInstance, fact89, fact93⟩
assert_standard_axioms face0313

/-- `circle` realizes `cosmic ~ultranormal`. -/
theorem face0318 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact89, fact16⟩
assert_standard_axioms face0318

/-- `circle` realizes `countable-chain-condition pseudometrizable`. -/
theorem face0324 : ∃ (X : Type) (_ : TopologicalSpace X), (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (TopologicalSpace.PseudoMetrizableSpace X) := by
  exact ⟨(Circle), inferInstance, fact94, fact95⟩
assert_standard_axioms face0324

/-- `circle` realizes `countable-extent metrizable`. -/
theorem face0337 : ∃ (X : Type) (_ : TopologicalSpace X), (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∧ (TopologicalSpace.MetrizableSpace X) := by
  exact ⟨(Circle), inferInstance, fact97, fact7⟩
assert_standard_axioms face0337

/-- `circle` realizes `countable-extent van-douwen-d-space`. -/
theorem face0338 : ∃ (X : Type) (_ : TopologicalSpace X), (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∧ (TopologyByExample.VanDouwenDSpace X) := by
  have d0 : TopologyByExample.VanDouwenDSpace Circle := Classical.byContradiction (fun hx ↦ (@k6_1 (Circle) inferInstance fact98 fact25 hx))
  exact ⟨(Circle), inferInstance, fact97, d0⟩
assert_standard_axioms face0338

/-- `circle` realizes `countable-k-network k-omega-3-space`. -/
theorem face0342 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableKNetwork X) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Circle), inferInstance, fact34, fact23⟩
assert_standard_axioms face0342

/-- `circle` realizes `countable-network t0`. -/
theorem face0349 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableNetwork X) ∧ (T0Space X) := by
  exact ⟨(Circle), inferInstance, fact50, fact47⟩
assert_standard_axioms face0349

/-- `circle` realizes `countable-pi-character separable`. -/
theorem face0354 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountablePiCharacter X) ∧ (TopologicalSpace.SeparableSpace X) := by
  exact ⟨(Circle), inferInstance, fact99, fact32⟩
assert_standard_axioms face0354

/-- `circle` realizes `countable-pi-weight k-omega-3-space`. -/
theorem face0356 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountablePiWeight X) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Circle), inferInstance, fact100, fact23⟩
assert_standard_axioms face0356

/-- `circle` realizes `countably-compact dieudonne-complete`. -/
theorem face0399 : ∃ (X : Type) (_ : TopologicalSpace X), (CountablyCompactSpace X) ∧ (TopologyByExample.DieudonneCompleteSpace X) := by
  exact ⟨(Circle), inferInstance, fact92, fact101⟩
assert_standard_axioms face0399

/-- `circle` realizes `countably-compact omega-menger`. -/
theorem face0400 : ∃ (X : Type) (_ : TopologicalSpace X), (CountablyCompactSpace X) ∧ (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current Circle := (@imp0521 (Circle) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .fin .history Circle := (@imp0119 (Circle) inferInstance d1)
  have d3 : TopologyByExample.CoverGames.Wins .compact .fin .sequence Circle := (@imp0120 (Circle) inferInstance d2)
  have d4 : TopologyByExample.CoverGames.Wins .omega .fin .sequence Circle := Classical.byContradiction (fun hx ↦ (@k14_1 (Circle) inferInstance d3 hx))
  exact ⟨(Circle), inferInstance, fact92, d4⟩
assert_standard_axioms face0400

/-- `circle` realizes `countably-compact strategically-k-rothberger`. -/
theorem face0403 : ∃ (X : Type) (_ : TopologicalSpace X), (CountablyCompactSpace X) ∧ (TopologyByExample.CoverGames.Wins .compact .one .history X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .one .history Circle := (@imp0089 (Circle) inferInstance d0)
  exact ⟨(Circle), inferInstance, fact92, d1⟩
assert_standard_axioms face0403

/-- `circle` realizes `countably-paracompact k-omega-1-space`. -/
theorem face0412 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountablyParacompactSpace X) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(Circle), inferInstance, fact102, fact10⟩
assert_standard_axioms face0412

/-- `circle` realizes `cw-complex strategically-menger`. -/
theorem face0420 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CWComplexSpace X) ∧ (TopologyByExample.CoverGames.Wins .point .fin .history X) := by
  exact ⟨(Circle), inferInstance, fact31, fact24⟩
assert_standard_axioms face0420

/-- `circle` realizes `developable weak-hausdorff`. -/
theorem face0429 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.Develop.Developable X) ∧ (TopologyByExample.WeakHausdorffSpace X) := by
  exact ⟨(Circle), inferInstance, fact103, fact54⟩
assert_standard_axioms face0429

/-- `circle` realizes `dieudonne-complete omega-bounded`. -/
theorem face0432 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DieudonneCompleteSpace X) ∧ (∀ s : Set X, s.Countable → IsCompact (closure s)) := by
  exact ⟨(Circle), inferInstance, fact101, fact104⟩
assert_standard_axioms face0432

/-- `circle` realizes `dieudonne-complete pseudocompact`. -/
theorem face0433 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DieudonneCompleteSpace X) ∧ (TopologyByExample.PseudocompactSpace X) := by
  exact ⟨(Circle), inferInstance, fact101, fact105⟩
assert_standard_axioms face0433

/-- `circle` realizes `dieudonne-complete strategically-k-rothberger`. -/
theorem face0434 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DieudonneCompleteSpace X) ∧ (TopologyByExample.CoverGames.Wins .compact .one .history X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .one .history Circle := (@imp0089 (Circle) inferInstance d0)
  exact ⟨(Circle), inferInstance, fact101, d1⟩
assert_standard_axioms face0434

/-- `circle` realizes `dieudonne-complete ~ultranormal`. -/
theorem face0441 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DieudonneCompleteSpace X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact101, fact16⟩
assert_standard_axioms face0441

/-- `circle` realizes `dyadic lc`. -/
theorem face0453 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DyadicSpace X) ∧ (LocallyContractibleSpace (X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Circle) := Classical.byContradiction (fun hx ↦ (@a11_3 (Circle) inferInstance fact39 hx))
  have d1 : LocallyContractibleSpace (Circle) := (@imp0392 (Circle) inferInstance d0)
  exact ⟨(Circle), inferInstance, fact106, d1⟩
assert_standard_axioms face0453

/-- `circle` realizes `dyadic ~finitely-many-open-sets`. -/
theorem face0456 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DyadicSpace X) ∧ (¬(Finite (TopologicalSpace.Opens X))) := by
  exact ⟨(Circle), inferInstance, fact106, fact107⟩
assert_standard_axioms face0456

/-- `circle` realizes `dyadic ~totally-separated`. -/
theorem face0458 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DyadicSpace X) ∧ (¬(TotallySeparatedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact106, fact88⟩
assert_standard_axioms face0458

/-- `circle` realizes `eberlein-compact lc`. -/
theorem face0459 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EberleinCompactSpace X) ∧ (LocallyContractibleSpace (X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Circle) := Classical.byContradiction (fun hx ↦ (@a11_3 (Circle) inferInstance fact39 hx))
  have d1 : LocallyContractibleSpace (Circle) := (@imp0392 (Circle) inferInstance d0)
  exact ⟨(Circle), inferInstance, fact84, d1⟩
assert_standard_axioms face0459

/-- `circle` realizes `eberlein-compact ~totally-path-disconnected`. -/
theorem face0463 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EberleinCompactSpace X) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact84, fact30⟩
assert_standard_axioms face0463

/-- `circle` realizes `embedded-arc-connected ~finite-homeomorphism-group`. -/
theorem face0478 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArcConnectedSpace X) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup X)) := by
  exact ⟨(Circle), inferInstance, fact108, fact109⟩
assert_standard_axioms face0478

/-- `circle` realizes `embedded-arc-connected ~ultraconnected`. -/
theorem face0487 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArcConnectedSpace X) ∧ (¬(TopologyByExample.UltraconnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact108, fact42⟩
assert_standard_axioms face0487

/-- `circle` realizes `embedded-arc-connected ~unique-path-class`. -/
theorem face0488 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArcConnectedSpace X) ∧ (¬(IsEmpty X ∨ SimplyConnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact108, fact113⟩
assert_standard_axioms face0488

/-- `circle` realizes `embeds-in-w-group symmetrizable`. -/
theorem face0489 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EmbedsInWGroup X) ∧ (TopologyByExample.Develop.Symmetrizable X) := by
  exact ⟨(Circle), inferInstance, fact114, fact116⟩
assert_standard_axioms face0489

/-- `circle` realizes `euler-characteristic-zero ~omega-rothberger`. -/
theorem face0492 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EulerCharacteristicZeroSpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence Circle) := (fun hx ↦ (@k13_4 (Circle) inferInstance hx fact119))
  exact ⟨(Circle), inferInstance, fact28, d0⟩
assert_standard_axioms face0492

/-- `circle` realizes `finitely-many-orbits ~strongly-zero-dimensional`. -/
theorem face0520 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FinitelyManyOrbitsSpace X) ∧ (¬(TopologyByExample.StronglyZeroDimensionalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact57, fact15⟩
assert_standard_axioms face0520

/-- `circle` realizes `first-countable weak-hausdorff`. -/
theorem face0521 : ∃ (X : Type) (_ : TopologicalSpace X), (FirstCountableTopology X) ∧ (TopologyByExample.WeakHausdorffSpace X) := by
  exact ⟨(Circle), inferInstance, fact86, fact54⟩
assert_standard_axioms face0521

/-- `circle` realizes `frechet-urysohn kc-square`. -/
theorem face0532 : ∃ (X : Type) (_ : TopologicalSpace X), (FrechetUrysohnSpace X) ∧ (TopologyByExample.KCSquare X) := by
  exact ⟨(Circle), inferInstance, fact120, fact121⟩
assert_standard_axioms face0532

/-- `circle` realizes `frechet-urysohn ~scattered`. -/
theorem face0535 : ∃ (X : Type) (_ : TopologicalSpace X), (FrechetUrysohnSpace X) ∧ (¬(TopologyByExample.ScatteredSpace X)) := by
  exact ⟨(Circle), inferInstance, fact120, fact123⟩
assert_standard_axioms face0535

/-- `circle` realizes `fully-t4 ~ultranormal`. -/
theorem face0539 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FullyT4Space X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact125, fact16⟩
assert_standard_axioms face0539

/-- `circle` realizes `functionally-hausdorff ~sequentially-discrete`. -/
theorem face0540 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FunctionallyHausdorffSpace X) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace X)) := by
  exact ⟨(Circle), inferInstance, fact127, fact128⟩
assert_standard_axioms face0540

/-- `circle` realizes `gdelta-points pseudoradial`. -/
theorem face0543 : ∃ (X : Type) (_ : TopologicalSpace X), (∀ x : X, IsGδ ({x} : Set X)) ∧ (TopologyByExample.RadialMore.Pseudo X) := by
  exact ⟨(Circle), inferInstance, fact129, fact130⟩
assert_standard_axioms face0543

/-- `circle` realizes `gdelta-points ~totally-path-disconnected`. -/
theorem face0547 : ∃ (X : Type) (_ : TopologicalSpace X), (∀ x : X, IsGδ ({x} : Set X)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact129, fact30⟩
assert_standard_axioms face0547

/-- `circle` realizes `gdelta-space k-omega-1-space`. -/
theorem face0548 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.GDeltaSpace X) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(Circle), inferInstance, fact131, fact10⟩
assert_standard_axioms face0548

/-- `circle` realizes `gdelta-space k-rothberger`. -/
theorem face0549 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.GDeltaSpace X) ∧ (TopologyByExample.CoverGames.Wins .compact .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .one .history Circle := (@imp0089 (Circle) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .one .sequence Circle := (@imp0090 (Circle) inferInstance d1)
  exact ⟨(Circle), inferInstance, fact131, d2⟩
assert_standard_axioms face0549

/-- `circle` realizes `has-closed-point homogeneous`. -/
theorem face0554 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasClosedPoint X) ∧ (TopologyByExample.HomogeneousSpace X) := by
  exact ⟨(Circle), inferInstance, fact132, fact134⟩
assert_standard_axioms face0554

/-- `circle` realizes `has-closed-point strongly-2-homogeneous`. -/
theorem face0555 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasClosedPoint X) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace X) := by
  exact ⟨(Circle), inferInstance, fact132, fact135⟩
assert_standard_axioms face0555

/-- `circle` realizes `has-nontrivial-convergent-sequence open-components`. -/
theorem face0588 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasNontrivialConvergentSequence X) ∧ (TopologyByExample.LocalHomotopy.OpenComponents (X)) := by
  exact ⟨(Circle), inferInstance, fact137, fact139⟩
assert_standard_axioms face0588

/-- `circle` realizes `hemicompact ~ultranormal`. -/
theorem face0592 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.Hemicompact X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact27, fact16⟩
assert_standard_axioms face0592

/-- `circle` realizes `hereditarily-collectionwise-normal ~ultranormal`. -/
theorem face0595 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact67, fact16⟩
assert_standard_axioms face0595

/-- `circle` realizes `hereditarily-lindelof k-omega-3-space`. -/
theorem face0599 : ∃ (X : Type) (_ : TopologicalSpace X), (HereditarilyLindelofSpace X) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Circle), inferInstance, fact140, fact23⟩
assert_standard_axioms face0599

/-- `circle` realizes `hereditarily-realcompact ~zero-dimensional`. -/
theorem face0603 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HereditarilyRealcompactSpace X) ∧ (¬(ZeroDimensionalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact142, fact14⟩
assert_standard_axioms face0603

/-- `circle` realizes `hereditarily-separable van-douwen-d-space`. -/
theorem face0604 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HereditarilySeparableSpace X) ∧ (TopologyByExample.VanDouwenDSpace X) := by
  have d0 : TopologyByExample.VanDouwenDSpace Circle := Classical.byContradiction (fun hx ↦ (@k6_1 (Circle) inferInstance fact98 fact25 hx))
  exact ⟨(Circle), inferInstance, fact143, d0⟩
assert_standard_axioms face0604

/-- `circle` realizes `hereditarily-separable ~scattered`. -/
theorem face0607 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HereditarilySeparableSpace X) ∧ (¬(TopologyByExample.ScatteredSpace X)) := by
  exact ⟨(Circle), inferInstance, fact143, fact123⟩
assert_standard_axioms face0607

/-- `circle` realizes `k-lindelof sequentially-compact`. -/
theorem face0616 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.CountableSubcover .compact X) ∧ (SeqCompactSpace X) := by
  have d0 : TopologyByExample.CoverGames.CountableSubcover .compact Circle := Classical.byContradiction (fun hx ↦ (@k4_1 (Circle) inferInstance fact33 hx))
  exact ⟨(Circle), inferInstance, d0, fact144⟩
assert_standard_axioms face0616

/-- `circle` realizes `k-menger metrizable`. -/
theorem face0619 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) ∧ (TopologicalSpace.MetrizableSpace X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current Circle := (@imp0521 (Circle) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .fin .history Circle := (@imp0119 (Circle) inferInstance d1)
  have d3 : TopologyByExample.CoverGames.Wins .compact .fin .sequence Circle := (@imp0120 (Circle) inferInstance d2)
  exact ⟨(Circle), inferInstance, d3, fact7⟩
assert_standard_axioms face0619

/-- `circle` realizes `k-menger tychonoff-space`. -/
theorem face0620 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) ∧ (CompletelyRegularSpace X ∧ T2Space X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current Circle := (@imp0521 (Circle) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .fin .history Circle := (@imp0119 (Circle) inferInstance d1)
  have d3 : TopologyByExample.CoverGames.Wins .compact .fin .sequence Circle := (@imp0120 (Circle) inferInstance d2)
  exact ⟨(Circle), inferInstance, d3, fact141⟩
assert_standard_axioms face0620

/-- `circle` realizes `k-omega-1-space k1-hausdorff`. -/
theorem face0623 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (TopologyByExample.CompactTests.KOneHausdorff X) := by
  exact ⟨(Circle), inferInstance, fact10, fact22⟩
assert_standard_axioms face0623

/-- `circle` realizes `k-omega-1-space kc-square`. -/
theorem face0624 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (TopologyByExample.KCSquare X) := by
  exact ⟨(Circle), inferInstance, fact10, fact121⟩
assert_standard_axioms face0624

/-- `circle` realizes `k-omega-1-space pseudometrizable`. -/
theorem face0627 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (TopologicalSpace.PseudoMetrizableSpace X) := by
  exact ⟨(Circle), inferInstance, fact10, fact95⟩
assert_standard_axioms face0627

/-- `circle` realizes `k-omega-1-space regular`. -/
theorem face0628 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (RegularSpace X) := by
  exact ⟨(Circle), inferInstance, fact10, fact17⟩
assert_standard_axioms face0628

/-- `circle` realizes `k-omega-1-space sigma-locally-finite-base`. -/
theorem face0629 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (TopologyByExample.SigmaLocallyFiniteBase X) := by
  exact ⟨(Circle), inferInstance, fact10, fact19⟩
assert_standard_axioms face0629

/-- `circle` realizes `k-omega-1-space submetrizable`. -/
theorem face0630 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (TopologyByExample.SubmetrizableSpace X) := by
  exact ⟨(Circle), inferInstance, fact10, fact126⟩
assert_standard_axioms face0630

/-- `circle` realizes `k-omega-1-space t2`. -/
theorem face0631 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (T2Space X) := by
  exact ⟨(Circle), inferInstance, fact10, fact12⟩
assert_standard_axioms face0631

/-- `circle` realizes `k-omega-1-space ~ultranormal`. -/
theorem face0648 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact10, fact16⟩
assert_standard_axioms face0648

/-- `circle` realizes `k-omega-3-space locally-path-connected`. -/
theorem face0651 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (LocallyPathConnectedSpace X) := by
  exact ⟨(Circle), inferInstance, fact23, fact145⟩
assert_standard_axioms face0651

/-- `circle` realizes `k-omega-3-space locally-pseudometrizable`. -/
theorem face0652 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (TopologyByExample.LocallyPseudoMetrizableSpace X) := by
  exact ⟨(Circle), inferInstance, fact23, fact79⟩
assert_standard_axioms face0652

/-- `circle` realizes `k-omega-3-space metrizable`. -/
theorem face0654 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (TopologicalSpace.MetrizableSpace X) := by
  exact ⟨(Circle), inferInstance, fact23, fact7⟩
assert_standard_axioms face0654

/-- `circle` realizes `k-omega-3-space pseudocompact`. -/
theorem face0657 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (TopologyByExample.PseudocompactSpace X) := by
  exact ⟨(Circle), inferInstance, fact23, fact105⟩
assert_standard_axioms face0657

/-- `circle` realizes `k-omega-3-space separable`. -/
theorem face0660 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (TopologicalSpace.SeparableSpace X) := by
  exact ⟨(Circle), inferInstance, fact23, fact32⟩
assert_standard_axioms face0660

/-- `circle` realizes `k-omega-3-space sequentially-compact`. -/
theorem face0661 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (SeqCompactSpace X) := by
  exact ⟨(Circle), inferInstance, fact23, fact144⟩
assert_standard_axioms face0661

/-- `circle` realizes `k-omega-3-space sigma-locally-finite-network`. -/
theorem face0662 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (TopologyByExample.SigmaLocallyFiniteNetwork X) := by
  exact ⟨(Circle), inferInstance, fact23, fact80⟩
assert_standard_axioms face0662

/-- `circle` realizes `k-omega-3-space sigma-space`. -/
theorem face0663 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) := by
  exact ⟨(Circle), inferInstance, fact23, fact81⟩
assert_standard_axioms face0663

/-- `circle` realizes `k-omega-3-space ~sequentially-discrete`. -/
theorem face0680 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace X)) := by
  exact ⟨(Circle), inferInstance, fact23, fact128⟩
assert_standard_axioms face0680

/-- `circle` realizes `k-omega-3-space ~strongly-zero-dimensional`. -/
theorem face0682 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(TopologyByExample.StronglyZeroDimensionalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact23, fact15⟩
assert_standard_axioms face0682

/-- `circle` realizes `k-omega-3-space ~torsion-homeomorphism-group`. -/
theorem face0684 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup X)) := by
  exact ⟨(Circle), inferInstance, fact23, fact65⟩
assert_standard_axioms face0684

/-- `circle` realizes `k-omega-3-space ~totally-disconnected`. -/
theorem face0685 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(TotallyDisconnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact23, fact72⟩
assert_standard_axioms face0685

/-- `circle` realizes `k-omega-3-space ~totally-path-disconnected`. -/
theorem face0686 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact23, fact30⟩
assert_standard_axioms face0686

/-- `circle` realizes `k-omega-3-space ~totally-separated`. -/
theorem face0687 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(TotallySeparatedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact23, fact88⟩
assert_standard_axioms face0687

/-- `circle` realizes `k-omega-3-space ~ultranormal`. -/
theorem face0688 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact23, fact16⟩
assert_standard_axioms face0688

/-- `circle` realizes `k-rothberger moore-space`. -/
theorem face0691 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .one .sequence X) ∧ (TopologyByExample.Develop.Moore X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .one .history Circle := (@imp0089 (Circle) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .one .sequence Circle := (@imp0090 (Circle) inferInstance d1)
  exact ⟨(Circle), inferInstance, d2, fact146⟩
assert_standard_axioms face0691

/-- `circle` realizes `k-rothberger ~omega-rothberger`. -/
theorem face0695 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .one .sequence X) ∧ (¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X)) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .one .history Circle := (@imp0089 (Circle) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .one .sequence Circle := (@imp0090 (Circle) inferInstance d1)
  have d3 : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence Circle) := (fun hx ↦ (@k13_4 (Circle) inferInstance hx fact119))
  exact ⟨(Circle), inferInstance, d2, d3⟩
assert_standard_axioms face0695

/-- `circle` realizes `k1-hausdorff k1-space`. -/
theorem face0697 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOneHausdorff X) ∧ (CompactlyCoherentSpace X) := by
  exact ⟨(Circle), inferInstance, fact22, fact90⟩
assert_standard_axioms face0697

/-- `circle` realizes `k1-hausdorff weakly-locally-compact`. -/
theorem face0698 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOneHausdorff X) ∧ (WeaklyLocallyCompactSpace X) := by
  exact ⟨(Circle), inferInstance, fact22, fact26⟩
assert_standard_axioms face0698

/-- `circle` realizes `k1-space kc-square`. -/
theorem face0703 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactlyCoherentSpace X) ∧ (TopologyByExample.KCSquare X) := by
  exact ⟨(Circle), inferInstance, fact90, fact121⟩
assert_standard_axioms face0703

/-- `circle` realizes `k2-space kc-square`. -/
theorem face0704 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactlyGeneratedSpace X) ∧ (TopologyByExample.KCSquare X) := by
  exact ⟨(Circle), inferInstance, fact52, fact121⟩
assert_standard_axioms face0704

/-- `circle` realizes `k2-space strongly-kc`. -/
theorem face0705 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactlyGeneratedSpace X) ∧ (TopologyByExample.StronglyKCSpace X) := by
  exact ⟨(Circle), inferInstance, fact52, fact147⟩
assert_standard_axioms face0705

/-- `circle` realizes `kc-square locally-one-euclidean`. -/
theorem face0709 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.KCSquare X) ∧ (TopologyByExample.LocalModels.Charts X ℝ) := by
  exact ⟨(Circle), inferInstance, fact121, fact5⟩
assert_standard_axioms face0709

/-- `circle` realizes `kc-square weakly-first-countable`. -/
theorem face0710 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.KCSquare X) ∧ (TopologyByExample.RadialMore.Weak X) := by
  exact ⟨(Circle), inferInstance, fact121, fact87⟩
assert_standard_axioms face0710

/-- `circle` realizes `lc monotonically-normal`. -/
theorem face0716 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (TopologyByExample.MonotonicallyNormalSpace X) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Circle) := Classical.byContradiction (fun hx ↦ (@a11_3 (Circle) inferInstance fact39 hx))
  have d1 : LocallyContractibleSpace (Circle) := (@imp0392 (Circle) inferInstance d0)
  exact ⟨(Circle), inferInstance, d1, fact66⟩
assert_standard_axioms face0716

/-- `circle` realizes `lc moore-space`. -/
theorem face0717 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (TopologyByExample.Develop.Moore X) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Circle) := Classical.byContradiction (fun hx ↦ (@a11_3 (Circle) inferInstance fact39 hx))
  have d1 : LocallyContractibleSpace (Circle) := (@imp0392 (Circle) inferInstance d0)
  exact ⟨(Circle), inferInstance, d1, fact146⟩
assert_standard_axioms face0717

/-- `circle` realizes `lc separable-compression`. -/
theorem face0718 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (TopologyByExample.SeparableCompression X) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Circle) := Classical.byContradiction (fun hx ↦ (@a11_3 (Circle) inferInstance fact39 hx))
  have d1 : LocallyContractibleSpace (Circle) := (@imp0392 (Circle) inferInstance d0)
  exact ⟨(Circle), inferInstance, d1, fact148⟩
assert_standard_axioms face0718

/-- `circle` realizes `lc ~locally-countable`. -/
theorem face0724 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (¬(TopologyByExample.LocallyCountableSpace X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Circle) := Classical.byContradiction (fun hx ↦ (@a11_3 (Circle) inferInstance fact39 hx))
  have d1 : LocallyContractibleSpace (Circle) := (@imp0392 (Circle) inferInstance d0)
  exact ⟨(Circle), inferInstance, d1, fact149⟩
assert_standard_axioms face0724

/-- `circle` realizes `lc ~zero-set-f-space`. -/
theorem face0737 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (¬(TopologyByExample.ZeroSetFSpace X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Circle) := Classical.byContradiction (fun hx ↦ (@a11_3 (Circle) inferInstance fact39 hx))
  have d1 : LocallyContractibleSpace (Circle) := (@imp0392 (Circle) inferInstance d0)
  exact ⟨(Circle), inferInstance, d1, fact151⟩
assert_standard_axioms face0737

/-- `circle` realizes `limit-point-compact perfectly-normal-t1`. -/
theorem face0738 : ∃ (X : Type) (_ : TopologicalSpace X), (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∧ (PerfectlyNormalSpace X ∧ T1Space X) := by
  exact ⟨(Circle), inferInstance, fact93, fact152⟩
assert_standard_axioms face0738

/-- `circle` realizes `lindelof regular`. -/
theorem face0740 : ∃ (X : Type) (_ : TopologicalSpace X), (LindelofSpace X) ∧ (RegularSpace X) := by
  exact ⟨(Circle), inferInstance, fact96, fact17⟩
assert_standard_axioms face0740

/-- `circle` realizes `locally-arc-connected ~ultranormal`. -/
theorem face0746 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyInjectivelyPathConnectedSpace X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact122, fact16⟩
assert_standard_axioms face0746

/-- `circle` realizes `locally-euclidean polish`. -/
theorem face0755 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable false X) ∧ (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) := by
  exact ⟨(Circle), inferInstance, fact39, fact153⟩
assert_standard_axioms face0755

/-- `circle` realizes `locally-euclidean second-countable`. -/
theorem face0757 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable false X) ∧ (SecondCountableTopology X) := by
  exact ⟨(Circle), inferInstance, fact39, fact33⟩
assert_standard_axioms face0757

/-- `circle` realizes `locally-euclidean separable`. -/
theorem face0758 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable false X) ∧ (TopologicalSpace.SeparableSpace X) := by
  exact ⟨(Circle), inferInstance, fact39, fact32⟩
assert_standard_axioms face0758

/-- `circle` realizes `locally-euclidean sigma-relatively-compact`. -/
theorem face0759 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable false X) ∧ (TopologyByExample.CoverGames.SigmaRelative X) := by
  exact ⟨(Circle), inferInstance, fact39, fact2⟩
assert_standard_axioms face0759

/-- `circle` realizes `locally-n-euclidean markov-k-rothberger`. -/
theorem face0790 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed false X) ∧ (TopologyByExample.CoverGames.Wins .compact .one .current X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  exact ⟨(Circle), inferInstance, fact6, d0⟩
assert_standard_axioms face0790

/-- `circle` realizes `locally-n-euclidean ~totally-disconnected`. -/
theorem face0798 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed false X) ∧ (¬(TotallyDisconnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact6, fact72⟩
assert_standard_axioms face0798

/-- `circle` realizes `locally-n-euclidean ~totally-path-disconnected`. -/
theorem face0799 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed false X) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact6, fact30⟩
assert_standard_axioms face0799

/-- `circle` realizes `locally-one-euclidean menger`. -/
theorem face0811 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Charts X ℝ) ∧ (TopologyByExample.CoverGames.Wins .point .fin .sequence X) := by
  exact ⟨(Circle), inferInstance, fact5, fact25⟩
assert_standard_axioms face0811

/-- `circle` realizes `locally-one-euclidean second-countable`. -/
theorem face0812 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Charts X ℝ) ∧ (SecondCountableTopology X) := by
  exact ⟨(Circle), inferInstance, fact5, fact33⟩
assert_standard_axioms face0812

/-- `circle` realizes `locally-one-euclidean weak-hausdorff`. -/
theorem face0813 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Charts X ℝ) ∧ (TopologyByExample.WeakHausdorffSpace X) := by
  exact ⟨(Circle), inferInstance, fact5, fact54⟩
assert_standard_axioms face0813

/-- `circle` realizes `locally-pseudometrizable ~ultranormal`. -/
theorem face0820 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyPseudoMetrizableSpace X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact79, fact16⟩
assert_standard_axioms face0820

/-- `circle` realizes `markov-k-menger moore-space`. -/
theorem face0821 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .fin .current X) ∧ (TopologyByExample.Develop.Moore X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current Circle := (@imp0521 (Circle) inferInstance d0)
  exact ⟨(Circle), inferInstance, d1, fact146⟩
assert_standard_axioms face0821

/-- `circle` realizes `markov-k-menger pseudometrizable`. -/
theorem face0822 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .fin .current X) ∧ (TopologicalSpace.PseudoMetrizableSpace X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current Circle := (@imp0521 (Circle) inferInstance d0)
  exact ⟨(Circle), inferInstance, d1, fact95⟩
assert_standard_axioms face0822

/-- `circle` realizes `markov-k-rothberger regular`. -/
theorem face0825 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .one .current X) ∧ (RegularSpace X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  exact ⟨(Circle), inferInstance, d0, fact17⟩
assert_standard_axioms face0825

/-- `circle` realizes `markov-k-rothberger t1`. -/
theorem face0826 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .one .current X) ∧ (T1Space X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  exact ⟨(Circle), inferInstance, d0, fact98⟩
assert_standard_axioms face0826

/-- `circle` realizes `markov-k-rothberger w-space`. -/
theorem face0827 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .one .current X) ∧ (TopologyByExample.WSpace X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  exact ⟨(Circle), inferInstance, d0, fact154⟩
assert_standard_axioms face0827

/-- `circle` realizes `markov-menger regular`. -/
theorem face0831 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .fin .current X) ∧ (RegularSpace X) := by
  exact ⟨(Circle), inferInstance, fact3, fact17⟩
assert_standard_axioms face0831

/-- `circle` realizes `menger submetrizable`. -/
theorem face0841 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .fin .sequence X) ∧ (TopologyByExample.SubmetrizableSpace X) := by
  exact ⟨(Circle), inferInstance, fact25, fact126⟩
assert_standard_axioms face0841

/-- `circle` realizes `menger t1`. -/
theorem face0842 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .fin .sequence X) ∧ (T1Space X) := by
  exact ⟨(Circle), inferInstance, fact25, fact98⟩
assert_standard_axioms face0842

/-- `circle` realizes `metrizable strategically-menger`. -/
theorem face0846 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.MetrizableSpace X) ∧ (TopologyByExample.CoverGames.Wins .point .fin .history X) := by
  exact ⟨(Circle), inferInstance, fact7, fact24⟩
assert_standard_axioms face0846

/-- `circle` realizes `metrizable ~totally-path-disconnected`. -/
theorem face0849 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.MetrizableSpace X) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact7, fact30⟩
assert_standard_axioms face0849

/-- `circle` realizes `monotonically-normal ~totally-path-disconnected`. -/
theorem face0851 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.MonotonicallyNormalSpace X) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact66, fact30⟩
assert_standard_axioms face0851

/-- `circle` realizes `moore-space ~totally-path-disconnected`. -/
theorem face0854 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.Develop.Moore X) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact146, fact30⟩
assert_standard_axioms face0854

/-- `circle` realizes `normal ~ultranormal`. -/
theorem face0859 : ∃ (X : Type) (_ : TopologicalSpace X), (NormalSpace X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact117, fact16⟩
assert_standard_axioms face0859

/-- `circle` realizes `normal-hausdorff ~punctiform`. -/
theorem face0861 : ∃ (X : Type) (_ : TopologicalSpace X), (NormalSpace X ∧ T2Space X) ∧ (¬(TopologyByExample.PunctiformSpace X)) := by
  exact ⟨(Circle), inferInstance, fact155, fact71⟩
assert_standard_axioms face0861

/-- `circle` realizes `normal-hausdorff ~ultranormal`. -/
theorem face0862 : ∃ (X : Type) (_ : TopologicalSpace X), (NormalSpace X ∧ T2Space X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact155, fact16⟩
assert_standard_axioms face0862

/-- `circle` realizes `omega-bounded sigma-locally-finite-base`. -/
theorem face0865 : ∃ (X : Type) (_ : TopologicalSpace X), (∀ s : Set X, s.Countable → IsCompact (closure s)) ∧ (TopologyByExample.SigmaLocallyFiniteBase X) := by
  exact ⟨(Circle), inferInstance, fact104, fact19⟩
assert_standard_axioms face0865

/-- `circle` realizes `open-components r0`. -/
theorem face0878 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenComponents (X)) ∧ (R0Space X) := by
  exact ⟨(Circle), inferInstance, fact139, fact156⟩
assert_standard_axioms face0878

/-- `circle` realizes `open-components ~torsion-homeomorphism-group`. -/
theorem face0883 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenComponents (X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup X)) := by
  exact ⟨(Circle), inferInstance, fact139, fact65⟩
assert_standard_axioms face0883

/-- `circle` realizes `open-orbits pseudocompact`. -/
theorem face0884 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.OpenOrbitsSpace X) ∧ (TopologyByExample.PseudocompactSpace X) := by
  exact ⟨(Circle), inferInstance, fact62, fact105⟩
assert_standard_axioms face0884

/-- `circle` realizes `open-path-components symmetrizable`. -/
theorem face0889 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (TopologyByExample.Develop.Symmetrizable X) := by
  exact ⟨(Circle), inferInstance, fact76, fact116⟩
assert_standard_axioms face0889

/-- `circle` realizes `open-path-components ~scott`. -/
theorem face0896 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (¬(TopologyByExample.ScottTopologySpace X)) := by
  exact ⟨(Circle), inferInstance, fact76, fact159⟩
assert_standard_axioms face0896

/-- `circle` realizes `perfectly-normal-t1 sigma-locally-compact`. -/
theorem face0909 : ∃ (X : Type) (_ : TopologicalSpace X), (PerfectlyNormalSpace X ∧ T1Space X) ∧ (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) := by
  exact ⟨(Circle), inferInstance, fact152, fact160⟩
assert_standard_axioms face0909

/-- `circle` realizes `polish ~totally-separated`. -/
theorem face0914 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (¬(TotallySeparatedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact153, fact88⟩
assert_standard_axioms face0914

/-- `circle` realizes `polish ~ultranormal`. -/
theorem face0915 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact153, fact16⟩
assert_standard_axioms face0915

/-- `circle` realizes `proximal symmetrizable`. -/
theorem face0916 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ProximalSpace X) ∧ (TopologyByExample.Develop.Symmetrizable X) := by
  exact ⟨(Circle), inferInstance, fact161, fact116⟩
assert_standard_axioms face0916

/-- `circle` realizes `pseudocompact pseudometrizable`. -/
theorem face0918 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.PseudocompactSpace X) ∧ (TopologicalSpace.PseudoMetrizableSpace X) := by
  exact ⟨(Circle), inferInstance, fact105, fact95⟩
assert_standard_axioms face0918

/-- `circle` realizes `pseudocompact topological-manifold`. -/
theorem face0919 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.PseudocompactSpace X) ∧ (TopologyByExample.LocalModels.Manifold false X) := by
  exact ⟨(Circle), inferInstance, fact105, fact162⟩
assert_standard_axioms face0919

/-- `circle` realizes `pseudometrizable strategically-k-menger`. -/
theorem face0920 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.PseudoMetrizableSpace X) ∧ (TopologyByExample.CoverGames.Wins .compact .fin .history X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current Circle := (@imp0521 (Circle) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .fin .history Circle := (@imp0119 (Circle) inferInstance d1)
  exact ⟨(Circle), inferInstance, fact95, d2⟩
assert_standard_axioms face0920

/-- `circle` realizes `pseudometrizable strategically-k-rothberger`. -/
theorem face0921 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.PseudoMetrizableSpace X) ∧ (TopologyByExample.CoverGames.Wins .compact .one .history X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .one .history Circle := (@imp0089 (Circle) inferInstance d0)
  exact ⟨(Circle), inferInstance, fact95, d1⟩
assert_standard_axioms face0921

/-- `circle` realizes `pseudometrizable weakly-lindelof`. -/
theorem face0923 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.PseudoMetrizableSpace X) ∧ (TopologyByExample.WeaklyLindelofSpace X) := by
  exact ⟨(Circle), inferInstance, fact95, fact163⟩
assert_standard_axioms face0923

/-- `circle` realizes `r0 van-douwen-d-space`. -/
theorem face0934 : ∃ (X : Type) (_ : TopologicalSpace X), (R0Space X) ∧ (TopologyByExample.VanDouwenDSpace X) := by
  have d0 : TopologyByExample.VanDouwenDSpace Circle := Classical.byContradiction (fun hx ↦ (@k6_1 (Circle) inferInstance fact98 fact25 hx))
  exact ⟨(Circle), inferInstance, fact156, d0⟩
assert_standard_axioms face0934

/-- `circle` realizes `r0 ~ultranormal`. -/
theorem face0936 : ∃ (X : Type) (_ : TopologicalSpace X), (R0Space X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact156, fact16⟩
assert_standard_axioms face0936

/-- `circle` realizes `realcompact sequentially-compact`. -/
theorem face0940 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.RealcompactSpace X) ∧ (SeqCompactSpace X) := by
  exact ⟨(Circle), inferInstance, fact164, fact144⟩
assert_standard_axioms face0940

/-- `circle` realizes `realcompact ~totally-separated`. -/
theorem face0941 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.RealcompactSpace X) ∧ (¬(TotallySeparatedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact164, fact88⟩
assert_standard_axioms face0941

/-- `circle` realizes `regular strategically-k-rothberger`. -/
theorem face0942 : ∃ (X : Type) (_ : TopologicalSpace X), (RegularSpace X) ∧ (TopologyByExample.CoverGames.Wins .compact .one .history X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Circle := Classical.byContradiction (fun hx ↦ (@k1_1 (Circle) inferInstance fact27 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .one .history Circle := (@imp0089 (Circle) inferInstance d0)
  exact ⟨(Circle), inferInstance, fact17, d1⟩
assert_standard_axioms face0942

/-- `circle` realizes `second-countable weak-hausdorff`. -/
theorem face0952 : ∃ (X : Type) (_ : TopologicalSpace X), (SecondCountableTopology X) ∧ (TopologyByExample.WeakHausdorffSpace X) := by
  exact ⟨(Circle), inferInstance, fact33, fact54⟩
assert_standard_axioms face0952

/-- `circle` realizes `separable-compression ~totally-path-disconnected`. -/
theorem face0973 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.SeparableCompression X) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact148, fact30⟩
assert_standard_axioms face0973

/-- `circle` realizes `shrinking ~ultranormal`. -/
theorem face0986 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ShrinkingSpace X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact165, fact16⟩
assert_standard_axioms face0986

/-- `circle` realizes `sigma-connected ~strongly-connected`. -/
theorem face0988 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.RadialMore.SigmaConnected X) ∧ (¬(TopologyByExample.StronglyConnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact166, fact118⟩
assert_standard_axioms face0988

/-- `circle` realizes `sigma-space strategically-menger`. -/
theorem face0991 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) ∧ (TopologyByExample.CoverGames.Wins .point .fin .history X) := by
  exact ⟨(Circle), inferInstance, fact81, fact24⟩
assert_standard_axioms face0991

/-- `circle` realizes `strongly-2-homogeneous van-douwen-d-space`. -/
theorem face0998 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.StronglyTwoHomogeneousSpace X) ∧ (TopologyByExample.VanDouwenDSpace X) := by
  have d0 : TopologyByExample.VanDouwenDSpace Circle := Classical.byContradiction (fun hx ↦ (@k6_1 (Circle) inferInstance fact98 fact25 hx))
  exact ⟨(Circle), inferInstance, fact135, d0⟩
assert_standard_axioms face0998

/-- `circle` realizes `t2 ~totally-path-disconnected`. -/
theorem face1015 : ∃ (X : Type) (_ : TopologicalSpace X), (T2Space X) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  exact ⟨(Circle), inferInstance, fact12, fact30⟩
assert_standard_axioms face1015

/-- `circle` realizes `t2 ~trivial-first-homology`. -/
theorem face1016 : ∃ (X : Type) (_ : TopologicalSpace X), (T2Space X) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace X)) := by
  exact ⟨(Circle), inferInstance, fact12, fact167⟩
assert_standard_axioms face1016

/-- `circle` realizes `topological-manifold ~ultranormal`. -/
theorem face1019 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Manifold false X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(Circle), inferInstance, fact162, fact16⟩
assert_standard_axioms face1019

/-- `circle` realizes `~abelian-homeomorphism-group arc-connected`. -/
theorem face1058 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AbelianHomeomorphismGroup X)) ∧ (TopologyByExample.InjectivelyPathConnectedSpace X) := by
  exact ⟨(Circle), inferInstance, fact168, fact40⟩
assert_standard_axioms face1058

/-- `circle` realizes `~abelian-homeomorphism-group euler-characteristic-zero`. -/
theorem face1062 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AbelianHomeomorphismGroup X)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace X) := by
  exact ⟨(Circle), inferInstance, fact168, fact28⟩
assert_standard_axioms face1062

/-- `circle` realizes `~abelian-homeomorphism-group k-omega-3-space`. -/
theorem face1063 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AbelianHomeomorphismGroup X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Circle), inferInstance, fact168, fact23⟩
assert_standard_axioms face1063

/-- `circle` realizes `~b-space lc`. -/
theorem face1112 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.BSpace X)) ∧ (LocallyContractibleSpace (X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Circle) := Classical.byContradiction (fun hx ↦ (@a11_3 (Circle) inferInstance fact39 hx))
  have d1 : LocallyContractibleSpace (Circle) := (@imp0392 (Circle) inferInstance d0)
  exact ⟨(Circle), inferInstance, fact170, d1⟩
assert_standard_axioms face1112

/-- `circle` realizes `~b-space locally-n-euclidean`. -/
theorem face1114 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.BSpace X)) ∧ (TopologyByExample.LocalModels.Fixed false X) := by
  exact ⟨(Circle), inferInstance, fact170, fact6⟩
assert_standard_axioms face1114

/-- `circle` realizes `~cardinality-less-than-c topological-manifold`. -/
theorem face1158 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X < Cardinal.continuum)) ∧ (TopologyByExample.LocalModels.Manifold false X) := by
  exact ⟨(Circle), inferInstance, fact48, fact162⟩
assert_standard_axioms face1158

/-- `circle` realizes `~contractible ~empty-space-property`. -/
theorem face1228 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(ContractibleSpace X)) ∧ (¬(IsEmpty X)) := by
  exact ⟨(Circle), inferInstance, fact41, fact110⟩
assert_standard_axioms face1228

/-- `circle` realizes `~countable gdelta-points`. -/
theorem face1234 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Countable X)) ∧ (∀ x : X, IsGδ ({x} : Set X)) := by
  exact ⟨(Circle), inferInstance, fact59, fact129⟩
assert_standard_axioms face1234

/-- `circle` realizes `~countable k-omega-3-space`. -/
theorem face1235 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Countable X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Circle), inferInstance, fact59, fact23⟩
assert_standard_axioms face1235

/-- `circle` realizes `~countable t1`. -/
theorem face1240 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Countable X)) ∧ (T1Space X) := by
  exact ⟨(Circle), inferInstance, fact59, fact98⟩
assert_standard_axioms face1240

/-- `circle` realizes `~countable-homeomorphism-group k-omega-3-space`. -/
theorem face1261 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableHomeomorphismGroup X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Circle), inferInstance, fact60, fact23⟩
assert_standard_axioms face1261

/-- `circle` realizes `~discrete euler-characteristic-zero`. -/
theorem face1313 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(DiscreteTopology X)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace X) := by
  exact ⟨(Circle), inferInstance, fact58, fact28⟩
assert_standard_axioms face1313

/-- `circle` realizes `~embeddable-in-real-line topological-manifold`. -/
theorem face1327 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.EmbeddableInRealLine X)) ∧ (TopologyByExample.LocalModels.Manifold false X) := by
  exact ⟨(Circle), inferInstance, fact82, fact162⟩
assert_standard_axioms face1327

/-- `circle` realizes `~empty-space-property van-douwen-d-space`. -/
theorem face1337 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(IsEmpty X)) ∧ (TopologyByExample.VanDouwenDSpace X) := by
  have d0 : TopologyByExample.VanDouwenDSpace Circle := Classical.byContradiction (fun hx ↦ (@k6_1 (Circle) inferInstance fact98 fact25 hx))
  exact ⟨(Circle), inferInstance, fact110, d0⟩
assert_standard_axioms face1337

/-- `circle` realizes `~finite locally-euclidean`. -/
theorem face1341 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Finite X)) ∧ (TopologyByExample.LocalModels.Variable false X) := by
  exact ⟨(Circle), inferInstance, fact44, fact39⟩
assert_standard_axioms face1341

/-- `circle` realizes `~finite-fundamental-group regular-hausdorff`. -/
theorem face1352 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FiniteFundamentalGroupSpace X)) ∧ (RegularSpace X ∧ T2Space X) := by
  exact ⟨(Circle), inferInstance, fact111, fact18⟩
assert_standard_axioms face1352

/-- `circle` realizes `~finite-fundamental-group t2`. -/
theorem face1353 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FiniteFundamentalGroupSpace X)) ∧ (T2Space X) := by
  exact ⟨(Circle), inferInstance, fact111, fact12⟩
assert_standard_axioms face1353

/-- `circle` realizes `~finite-homeomorphism-group sequentially-compact`. -/
theorem face1354 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FiniteHomeomorphismGroup X)) ∧ (SeqCompactSpace X) := by
  exact ⟨(Circle), inferInstance, fact109, fact144⟩
assert_standard_axioms face1354

/-- `circle` realizes `~finitely-many-open-sets locally-n-euclidean`. -/
theorem face1361 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Finite (TopologicalSpace.Opens X))) ∧ (TopologyByExample.LocalModels.Fixed false X) := by
  exact ⟨(Circle), inferInstance, fact107, fact6⟩
assert_standard_axioms face1361

/-- `circle` realizes `~fixed-point-property k-omega-3-space`. -/
theorem face1372 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FixedPointProperty X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Circle), inferInstance, fact171, fact23⟩
assert_standard_axioms face1372

/-- `circle` realizes `~hyperconnected strongly-2-homogeneous`. -/
theorem face1434 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(PreirreducibleSpace X)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace X) := by
  exact ⟨(Circle), inferInstance, fact172, fact135⟩
assert_standard_axioms face1434

/-- `circle` realizes `~indiscrete strongly-2-homogeneous`. -/
theorem face1436 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(IndiscreteTopology X)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace X) := by
  exact ⟨(Circle), inferInstance, fact43, fact135⟩
assert_standard_axioms face1436

/-- `circle` realizes `~punctiform topological-manifold`. -/
theorem face1580 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.PunctiformSpace X)) ∧ (TopologyByExample.LocalModels.Manifold false X) := by
  exact ⟨(Circle), inferInstance, fact71, fact162⟩
assert_standard_axioms face1580

/-- `circle` realizes `~scott topological-manifold`. -/
theorem face1600 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ScottTopologySpace X)) ∧ (TopologyByExample.LocalModels.Manifold false X) := by
  exact ⟨(Circle), inferInstance, fact159, fact162⟩
assert_standard_axioms face1600

/-- `circle` realizes `~subsingleton topological-manifold`. -/
theorem face1654 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Subsingleton X)) ∧ (TopologyByExample.LocalModels.Manifold false X) := by
  exact ⟨(Circle), inferInstance, fact83, fact162⟩
assert_standard_axioms face1654

/-- `circle` realizes `~ultranormal weakly-infinite-dimensional`. -/
theorem face1666 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.UltranormalSpace X)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace X) := by
  exact ⟨(Circle), inferInstance, fact16, fact174⟩
assert_standard_axioms face1666

/-- `unit-interval` realizes `aleph-zero-space locally-n-euclidean-half-space`. -/
theorem face0030 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ∧ (TopologyByExample.LocalModels.Fixed true X) := by
  exact ⟨(unitInterval), inferInstance, fact182, fact184⟩
assert_standard_axioms face0030

/-- `unit-interval` realizes `at-least-three-points topological-manifold-with-boundary`. -/
theorem face0097 : ∃ (X : Type) (_ : TopologicalSpace X), (3 ≤ Cardinal.mk X) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(unitInterval), inferInstance, fact187, fact188⟩
assert_standard_axioms face0097

/-- `unit-interval` realizes `below-measurable topological-manifold-with-boundary`. -/
theorem face0121 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BelowMeasurable X) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(unitInterval), inferInstance, fact192, fact188⟩
assert_standard_axioms face0121

/-- `unit-interval` realizes `connected locally-euclidean-half-space`. -/
theorem face0280 : ∃ (X : Type) (_ : TopologicalSpace X), (PreconnectedSpace X) ∧ (TopologyByExample.LocalModels.Variable true X) := by
  exact ⟨(unitInterval), inferInstance, fact193, fact194⟩
assert_standard_axioms face0280

/-- `unit-interval` realizes `corson-compact weakly-contractible`. -/
theorem face0305 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CorsonCompactSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(unitInterval), inferInstance, fact197, fact199⟩
assert_standard_axioms face0305

/-- `unit-interval` realizes `cw-complex ~homogeneous`. -/
theorem face0425 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CWComplexSpace X) ∧ (¬(TopologyByExample.HomogeneousSpace X)) := by
  exact ⟨(unitInterval), inferInstance, fact200, fact201⟩
assert_standard_axioms face0425

/-- `unit-interval` realizes `cw-complex ~strongly-locally-homogeneous`. -/
theorem face0426 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CWComplexSpace X) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)) := by
  exact ⟨(unitInterval), inferInstance, fact200, fact203⟩
assert_standard_axioms face0426

/-- `unit-interval` realizes `dyadic weakly-contractible`. -/
theorem face0455 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DyadicSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(unitInterval), inferInstance, fact204, fact199⟩
assert_standard_axioms face0455

/-- `unit-interval` realizes `eberlein-compact weakly-contractible`. -/
theorem face0461 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EberleinCompactSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(unitInterval), inferInstance, fact196, fact199⟩
assert_standard_axioms face0461

/-- `unit-interval` realizes `fixed-point-property semilocally-contractible`. -/
theorem face0526 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FixedPointProperty X) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(unitInterval), inferInstance, fact189, fact206⟩
assert_standard_axioms face0526

/-- `unit-interval` realizes `fixed-point-property topological-manifold-with-boundary`. -/
theorem face0528 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FixedPointProperty X) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(unitInterval), inferInstance, fact189, fact188⟩
assert_standard_axioms face0528

/-- `unit-interval` realizes `fixed-point-property ~strongly-connected`. -/
theorem face0531 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FixedPointProperty X) ∧ (¬(TopologyByExample.StronglyConnectedSpace X)) := by
  exact ⟨(unitInterval), inferInstance, fact189, fact212⟩
assert_standard_axioms face0531

/-- `unit-interval` realizes `homeomorphism-fixed-point-property nondegenerate`. -/
theorem face0608 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HomeomorphismFixedPointProperty X) ∧ (Nontrivial X) := by
  exact ⟨(unitInterval), inferInstance, fact213, fact214⟩
assert_standard_axioms face0608

/-- `unit-interval` realizes `kc-square locally-n-euclidean-half-space`. -/
theorem face0708 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.KCSquare X) ∧ (TopologyByExample.LocalModels.Fixed true X) := by
  exact ⟨(unitInterval), inferInstance, fact215, fact184⟩
assert_standard_axioms face0708

/-- `unit-interval` realizes `locally-euclidean-half-space ~totally-disconnected`. -/
theorem face0774 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable true X) ∧ (¬(TotallyDisconnectedSpace X)) := by
  exact ⟨(unitInterval), inferInstance, fact194, fact217⟩
assert_standard_axioms face0774

/-- `unit-interval` realizes `locally-half-line markov-menger`. -/
theorem face0779 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∧ (TopologyByExample.CoverGames.Wins .point .fin .current X) := by
  exact ⟨(unitInterval), inferInstance, fact183, fact220⟩
assert_standard_axioms face0779

/-- `unit-interval` realizes `locally-half-line second-countable`. -/
theorem face0780 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∧ (SecondCountableTopology X) := by
  exact ⟨(unitInterval), inferInstance, fact183, fact180⟩
assert_standard_axioms face0780

/-- `unit-interval` realizes `locally-half-line t2`. -/
theorem face0781 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∧ (T2Space X) := by
  exact ⟨(unitInterval), inferInstance, fact183, fact177⟩
assert_standard_axioms face0781

/-- `unit-interval` realizes `locally-half-line weak-hausdorff`. -/
theorem face0782 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∧ (TopologyByExample.WeakHausdorffSpace X) := by
  exact ⟨(unitInterval), inferInstance, fact183, fact222⟩
assert_standard_axioms face0782

/-- `unit-interval` realizes `locally-n-euclidean-half-space ~totally-separated`. -/
theorem face0810 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed true X) ∧ (¬(TotallySeparatedSpace X)) := by
  exact ⟨(unitInterval), inferInstance, fact184, fact223⟩
assert_standard_axioms face0810

/-- `unit-interval` realizes `semilocally-contractible ~strongly-locally-homogeneous`. -/
theorem face0965 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.SemiContractible (X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)) := by
  exact ⟨(unitInterval), inferInstance, fact206, fact203⟩
assert_standard_axioms face0965

/-- `unit-interval` realizes `topological-manifold-with-boundary ~zero-set-f-space`. -/
theorem face1021 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Manifold true X) ∧ (¬(TopologyByExample.ZeroSetFSpace X)) := by
  exact ⟨(unitInterval), inferInstance, fact188, fact228⟩
assert_standard_axioms face1021

/-- `unit-interval` realizes `~b-space locally-euclidean-half-space`. -/
theorem face1113 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.BSpace X)) ∧ (TopologyByExample.LocalModels.Variable true X) := by
  exact ⟨(unitInterval), inferInstance, fact235, fact194⟩
assert_standard_axioms face1113

/-- `unit-interval` realizes `~bihomogeneous open-components`. -/
theorem face1124 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.BihomogeneousSpace X)) ∧ (TopologyByExample.LocalHomotopy.OpenComponents (X)) := by
  exact ⟨(unitInterval), inferInstance, fact236, fact237⟩
assert_standard_axioms face1124

/-- `unit-interval` realizes `~bihomogeneous semilocally-contractible`. -/
theorem face1126 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.BihomogeneousSpace X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(unitInterval), inferInstance, fact236, fact206⟩
assert_standard_axioms face1126

/-- `unit-interval` realizes `~bihomogeneous weakly-contractible`. -/
theorem face1130 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.BihomogeneousSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(unitInterval), inferInstance, fact236, fact199⟩
assert_standard_axioms face1130

/-- `unit-interval` realizes `~bihomogeneous weakly-locally-simply-connected`. -/
theorem face1131 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.BihomogeneousSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  exact ⟨(unitInterval), inferInstance, fact236, fact239⟩
assert_standard_axioms face1131

/-- `unit-interval` realizes `~c-space topological-manifold-with-boundary`. -/
theorem face1135 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CSpace X)) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(unitInterval), inferInstance, fact234, fact188⟩
assert_standard_axioms face1135

/-- `unit-interval` realizes `~compact-open-basis complete-linearly-orderable`. -/
theorem face1201 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(PrespectralSpace X)) ∧ (∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) := by
  exact ⟨(unitInterval), inferInstance, fact241, fact244⟩
assert_standard_axioms face1201

/-- `unit-interval` realizes `~countable topological-manifold-with-boundary`. -/
theorem face1241 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Countable X)) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(unitInterval), inferInstance, fact246, fact188⟩
assert_standard_axioms face1241

/-- `unit-interval` realizes `~countable-dense-homogeneous cw-complex`. -/
theorem face1247 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ (TopologyByExample.CWComplexSpace X) := by
  exact ⟨(unitInterval), inferInstance, fact231, fact200⟩
assert_standard_axioms face1247

/-- `unit-interval` realizes `~countable-dense-homogeneous k-omega-3-space`. -/
theorem face1248 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(unitInterval), inferInstance, fact231, fact249⟩
assert_standard_axioms face1248

/-- `unit-interval` realizes `~countable-dense-homogeneous open-path-components`. -/
theorem face1250 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  exact ⟨(unitInterval), inferInstance, fact231, fact251⟩
assert_standard_axioms face1250

/-- `unit-interval` realizes `~discrete topological-manifold-with-boundary`. -/
theorem face1314 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(DiscreteTopology X)) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(unitInterval), inferInstance, fact232, fact188⟩
assert_standard_axioms face1314

/-- `unit-interval` realizes `~finite locally-euclidean-half-space`. -/
theorem face1342 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Finite X)) ∧ (TopologyByExample.LocalModels.Variable true X) := by
  exact ⟨(unitInterval), inferInstance, fact185, fact194⟩
assert_standard_axioms face1342

/-- `unit-interval` realizes `~homogeneous weakly-contractible`. -/
theorem face1432 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HomogeneousSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(unitInterval), inferInstance, fact201, fact199⟩
assert_standard_axioms face1432

/-- `unit-interval` realizes `~open-orbits open-path-components`. -/
theorem face1554 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.OpenOrbitsSpace X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  exact ⟨(unitInterval), inferInstance, fact202, fact251⟩
assert_standard_axioms face1554

/-- `unit-interval` realizes `~strongly-locally-homogeneous topological-manifold-with-boundary`. -/
theorem face1641 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(unitInterval), inferInstance, fact203, fact188⟩
assert_standard_axioms face1641

/-- `unit-interval` realizes `~strongly-locally-homogeneous weakly-locally-simply-connected`. -/
theorem face1643 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  exact ⟨(unitInterval), inferInstance, fact203, fact239⟩
assert_standard_axioms face1643

/-- `unit-interval` realizes `~strongly-zero-dimensional topological-manifold-with-boundary`. -/
theorem face1645 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.StronglyZeroDimensionalSpace X)) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(unitInterval), inferInstance, fact252, fact188⟩
assert_standard_axioms face1645

/-- `novak-space` realizes `anticompact ~cardinality-less-than-2-to-c`. -/
theorem face0073 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) := by
  have d0 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier < 2 ^ Cardinal.continuum) := (fun hx ↦ (@c1_3 (TopologyByExample.NovakSpace.Carrier) fact254 hx))
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact253, d0⟩
assert_standard_axioms face0073

/-- `novak-space` realizes `anticompact ~sigma-locally-finite-k-network`. -/
theorem face0082 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (¬(TopologyByExample.SigmaLocallyFiniteKNetwork X)) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact253, fact260⟩
assert_standard_axioms face0082

/-- `novak-space` realizes `cardinality-2-to-c countable-extent`. -/
theorem face0177 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact254, fact262⟩
assert_standard_axioms face0177

/-- `novak-space` realizes `cardinality-2-to-c density-at-most-c`. -/
theorem face0179 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact254, fact264⟩
assert_standard_axioms face0179

/-- `novak-space` realizes `cardinality-2-to-c limit-point-compact`. -/
theorem face0183 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact254, fact261⟩
assert_standard_axioms face0183

/-- `novak-space` realizes `completely-regular ~shrinking`. -/
theorem face0279 : ∃ (X : Type) (_ : TopologicalSpace X), (CompletelyRegularSpace X) ∧ (¬(TopologyByExample.ShrinkingSpace X)) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact265, fact267⟩
assert_standard_axioms face0279

/-- `novak-space` realizes `countably-compact ~locally-relatively-compact`. -/
theorem face0406 : ∃ (X : Type) (_ : TopologicalSpace X), (CountablyCompactSpace X) ∧ (¬(TopologyByExample.LocallyRelativelyCompactSpace X)) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact255, fact269⟩
assert_standard_axioms face0406

/-- `novak-space` realizes `extremally-disconnected ~locally-connected`. -/
theorem face0497 : ∃ (X : Type) (_ : TopologicalSpace X), (ExtremallyDisconnected X) ∧ (¬(LocallyConnectedSpace X)) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact270, fact275⟩
assert_standard_axioms face0497

/-- `novak-space` realizes `sequentially-discrete ~sigma-locally-finite-k-network`. -/
theorem face0978 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.SequentiallyDiscreteSpace X) ∧ (¬(TopologyByExample.SigmaLocallyFiniteKNetwork X)) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact276, fact260⟩
assert_standard_axioms face0978

/-- `novak-space` realizes `sequentially-discrete ~submetacompact`. -/
theorem face0981 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.SequentiallyDiscreteSpace X) ∧ (¬(TopologyByExample.SubmetacompactSpace X)) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact276, fact279⟩
assert_standard_axioms face0981

/-- `novak-space` realizes `sequentially-discrete ~subparacompact`. -/
theorem face0982 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.SequentiallyDiscreteSpace X) ∧ (¬(TopologyByExample.SubparacompactSpace X)) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact276, fact280⟩
assert_standard_axioms face0982

/-- `novak-space` realizes `~cardinality-at-most-c totally-disconnected`. -/
theorem face1149 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact283, fact273⟩
assert_standard_axioms face1149

/-- `novak-space` realizes `~collectionwise-normal regular`. -/
theorem face1185 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CollectionwiseNormalSpace X)) ∧ (RegularSpace X) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact284, fact285⟩
assert_standard_axioms face1185

/-- `novak-space` realizes `~meta-lindelof sequentially-discrete`. -/
theorem face1526 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.MetaLindelofSpace X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact286, fact276⟩
assert_standard_axioms face1526

/-- `novak-space` realizes `~normal tychonoff-space`. -/
theorem face1536 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(NormalSpace X)) ∧ (CompletelyRegularSpace X ∧ T2Space X) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact266, fact287⟩
assert_standard_axioms face1536

/-- `novak-space` realizes `~normal zero-dimensional`. -/
theorem face1538 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(NormalSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact266, fact289⟩
assert_standard_axioms face1538

/-- `novak-space` realizes `~para-lindelof sequentially-discrete`. -/
theorem face1559 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ParaLindelofSpace X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact290, fact276⟩
assert_standard_axioms face1559

/-- `novak-space` realizes `~shrinking zero-dimensional`. -/
theorem face1617 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ShrinkingSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact267, fact289⟩
assert_standard_axioms face1617

/-- `novak-space` realizes `~strongly-collectionwise-normal zero-dimensional`. -/
theorem face1636 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.StronglyCollectionwiseNormalSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact291, fact289⟩
assert_standard_axioms face1636

/-- `novak-space` realizes `~ultranormal zero-dimensional`. -/
theorem face1667 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.UltranormalSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact292, fact289⟩
assert_standard_axioms face1667

/-- `novak-space` realizes `~weakly-first-countable zero-dimensional`. -/
theorem face1671 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.RadialMore.Weak X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact295, fact289⟩
assert_standard_axioms face1671

/-- `novak-space` realizes `~weakly-infinite-dimensional zero-dimensional`. -/
theorem face1672 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.NovakSpace.Carrier), inferInstance, fact296, fact289⟩
assert_standard_axioms face1672

/-- `telophase` realizes `lc ~shrinking`. -/
theorem face0732 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (¬(TopologyByExample.ShrinkingSpace X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.Telophase) := Classical.byContradiction (fun hx ↦ (@a11_1 (TopologyByExample.Telophase) inferInstance fact299 hx))
  have d1 : LocallyContractibleSpace (TopologyByExample.Telophase) := (@imp0392 (TopologyByExample.Telophase) inferInstance d0)
  exact ⟨(TopologyByExample.Telophase), inferInstance, d1, fact305⟩
assert_standard_axioms face0732

/-- `telophase` realizes `lc ~strongly-collectionwise-normal`. -/
theorem face0734 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (¬(TopologyByExample.StronglyCollectionwiseNormalSpace X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.Telophase) := Classical.byContradiction (fun hx ↦ (@a11_1 (TopologyByExample.Telophase) inferInstance fact299 hx))
  have d1 : LocallyContractibleSpace (TopologyByExample.Telophase) := (@imp0392 (TopologyByExample.Telophase) inferInstance d0)
  exact ⟨(TopologyByExample.Telophase), inferInstance, d1, fact307⟩
assert_standard_axioms face0734

/-- `telophase` realizes `lc ~weakly-infinite-dimensional`. -/
theorem face0736 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.Telophase) := Classical.byContradiction (fun hx ↦ (@a11_1 (TopologyByExample.Telophase) inferInstance fact299 hx))
  have d1 : LocallyContractibleSpace (TopologyByExample.Telophase) := (@imp0392 (TopologyByExample.Telophase) inferInstance d0)
  exact ⟨(TopologyByExample.Telophase), inferInstance, d1, fact308⟩
assert_standard_axioms face0736

/-- `telophase` realizes `locally-half-line ~r1`. -/
theorem face0783 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∧ (¬(R1Space X)) := by
  exact ⟨(TopologyByExample.Telophase), inferInstance, fact297, fact312⟩
assert_standard_axioms face0783

/-- `telophase` realizes `locally-metrizable ~urysohn`. -/
theorem face0788 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyMetrizableSpace X) ∧ (¬(T25Space X)) := by
  exact ⟨(TopologyByExample.Telophase), inferInstance, fact313, fact314⟩
assert_standard_axioms face0788

/-- `telophase` realizes `locally-n-euclidean-half-space ~semiregular`. -/
theorem face0808 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed true X) ∧ (¬(TopologyByExample.SemiregularSpace X)) := by
  exact ⟨(TopologyByExample.Telophase), inferInstance, fact298, fact315⟩
assert_standard_axioms face0808

/-- `telophase` realizes `locally-n-euclidean-half-space ~t2`. -/
theorem face0809 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed true X) ∧ (¬(T2Space X)) := by
  exact ⟨(TopologyByExample.Telophase), inferInstance, fact298, fact311⟩
assert_standard_axioms face0809

/-- `telophase` realizes `~collectionwise-normal weakly-contractible`. -/
theorem face1188 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CollectionwiseNormalSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.Telophase), inferInstance, fact306, fact317⟩
assert_standard_axioms face1188

/-- `telophase` realizes `~completely-regular locally-n-euclidean-half-space`. -/
theorem face1215 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompletelyRegularSpace X)) ∧ (TopologyByExample.LocalModels.Fixed true X) := by
  exact ⟨(TopologyByExample.Telophase), inferInstance, fact319, fact298⟩
assert_standard_axioms face1215

/-- `telophase` realizes `~fully-t4 semilocally-contractible`. -/
theorem face1378 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FullyT4Space X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(TopologyByExample.Telophase), inferInstance, fact320, fact322⟩
assert_standard_axioms face1378

/-- `telophase` realizes `~functionally-hausdorff locally-half-line`. -/
theorem face1382 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FunctionallyHausdorffSpace X)) ∧ (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) := by
  exact ⟨(TopologyByExample.Telophase), inferInstance, fact323, fact297⟩
assert_standard_axioms face1382

/-- `telophase` realizes `~k1-hausdorff locally-hausdorff`. -/
theorem face1457 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.KOneHausdorff X)) ∧ (TopologyByExample.LocallyHausdorffSpace X) := by
  exact ⟨(TopologyByExample.Telophase), inferInstance, fact326, fact327⟩
assert_standard_axioms face1457

/-- `telophase` realizes `~normal weakly-contractible`. -/
theorem face1537 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(NormalSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.Telophase), inferInstance, fact304, fact317⟩
assert_standard_axioms face1537

/-- `telophase` realizes `~pseudonormal semilocally-contractible`. -/
theorem face1574 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.PseudonormalSpace X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(TopologyByExample.Telophase), inferInstance, fact328, fact322⟩
assert_standard_axioms face1574

/-- `telophase` realizes `~pseudonormal weakly-locally-simply-connected`. -/
theorem face1577 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.PseudonormalSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  exact ⟨(TopologyByExample.Telophase), inferInstance, fact328, fact330⟩
assert_standard_axioms face1577

/-- `either-or` realizes `k-omega-1-space ~separable`. -/
theorem face0642 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(TopologicalSpace.SeparableSpace X)) := by
  exact ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, fact335, fact340⟩
assert_standard_axioms face0642

/-- `either-or` realizes `k-omega-1-space ~sigma-locally-finite-k-network`. -/
theorem face0645 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(TopologyByExample.SigmaLocallyFiniteKNetwork X)) := by
  exact ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, fact335, fact351⟩
assert_standard_axioms face0645

/-- `either-or` realizes `markov-k-rothberger ~separable`. -/
theorem face0828 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .one .current X) ∧ (¬(TopologicalSpace.SeparableSpace X)) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) inferInstance fact358 hx))
  exact ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, d0, fact340⟩
assert_standard_axioms face0828

/-- `either-or` realizes `open-components ~toronto`. -/
theorem face0882 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenComponents (X)) ∧ (¬(TopologyByExample.TorontoSpace X)) := by
  exact ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, fact364, fact368⟩
assert_standard_axioms face0882

/-- `either-or` realizes `open-path-components ~toronto`. -/
theorem face0899 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (¬(TopologyByExample.TorontoSpace X)) := by
  exact ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, fact372, fact368⟩
assert_standard_axioms face0899

/-- `either-or` realizes `~countable-pi-weight k-omega-1-space`. -/
theorem face1265 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablePiWeight X)) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, fact373, fact335⟩
assert_standard_axioms face1265

/-- `either-or` realizes `~countable-spread k-omega-1-space`. -/
theorem face1272 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableSpread X)) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, fact375, fact335⟩
assert_standard_axioms face1272

/-- `either-or` realizes `~hereditarily-lindelof markov-k-rothberger`. -/
theorem face1416 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(HereditarilyLindelofSpace X)) ∧ (TopologyByExample.CoverGames.Wins .compact .one .current X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) inferInstance fact358 hx))
  exact ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, fact348, d0⟩
assert_standard_axioms face1416

/-- `either-or` realizes `~hereditarily-separable k-omega-1-space`. -/
theorem face1426 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HereditarilySeparableSpace X)) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, fact377, fact335⟩
assert_standard_axioms face1426

/-- `either-or` realizes `~hereditarily-separable markov-k-menger`. -/
theorem face1427 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HereditarilySeparableSpace X)) ∧ (TopologyByExample.CoverGames.Wins .compact .fin .current X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) inferInstance fact358 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := (@imp0521 (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) inferInstance d0)
  exact ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, fact377, d1⟩
assert_standard_axioms face1427

/-- `half-disc` realizes `closed-discrete-continuum embedded-arc-connected`. -/
theorem face0240 : ∃ (X : Type) (_ : TopologicalSpace X), (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ∧ (TopologyByExample.ArcConnectedSpace X) := by
  exact ⟨(TopologyByExample.HalfDisc), inferInstance, fact378, fact385⟩
assert_standard_axioms face0240

/-- `half-disc` realizes `countable-chain-condition ~k-lindelof`. -/
theorem face0325 : ∃ (X : Type) (_ : TopologicalSpace X), (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(TopologyByExample.CoverGames.CountableSubcover .compact X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.HalfDisc) := (fun hx ↦ (@k2_1 (TopologyByExample.HalfDisc) inferInstance hx fact389))
  exact ⟨(TopologyByExample.HalfDisc), inferInstance, fact387, d0⟩
assert_standard_axioms face0325

/-- `half-disc` realizes `embedded-arc-connected ~tychonoff-space`. -/
theorem face0486 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArcConnectedSpace X) ∧ (¬(CompletelyRegularSpace X ∧ T2Space X)) := by
  exact ⟨(TopologyByExample.HalfDisc), inferInstance, fact385, fact393⟩
assert_standard_axioms face0486

/-- `half-disc` realizes `kc-square ~semiregular`. -/
theorem face0713 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.KCSquare X) ∧ (¬(TopologyByExample.SemiregularSpace X)) := by
  exact ⟨(TopologyByExample.HalfDisc), inferInstance, fact394, fact390⟩
assert_standard_axioms face0713

/-- `half-disc` realizes `~collectionwise-hausdorff open-path-components`. -/
theorem face1176 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CollectionwiseHausdorffSpace X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  exact ⟨(TopologyByExample.HalfDisc), inferInstance, fact395, fact396⟩
assert_standard_axioms face1176

/-- `half-disc` realizes `~pseudonormal submetrizable`. -/
theorem face1575 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.PseudonormalSpace X)) ∧ (TopologyByExample.SubmetrizableSpace X) := by
  exact ⟨(TopologyByExample.HalfDisc), inferInstance, fact400, fact379⟩
assert_standard_axioms face1575

/-- `half-disc` realizes `~semiregular weak-hausdorff`. -/
theorem face1613 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SemiregularSpace X)) ∧ (TopologyByExample.WeakHausdorffSpace X) := by
  exact ⟨(TopologyByExample.HalfDisc), inferInstance, fact390, fact403⟩
assert_standard_axioms face1613

/-- `gao-space` realizes `hyperconnected ~locally-contractible`. -/
theorem face0613 : ∃ (X : Type) (_ : TopologicalSpace X), (PreirreducibleSpace X) ∧ (¬(TopologyByExample.LocalHomotopy.LocalContractible (X))) := by
  exact ⟨(TopologyByExample.Gao.Space), inferInstance, fact404, fact408⟩
assert_standard_axioms face0613

/-- `gao-space` realizes `~countably-paracompact weakly-locally-simply-connected`. -/
theorem face1291 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablyParacompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  exact ⟨(TopologyByExample.Gao.Space), inferInstance, fact410, fact412⟩
assert_standard_axioms face1291

/-- `gao-space` realizes `~has-closed-point ~lc-one`. -/
theorem face1400 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HasClosedPoint X)) ∧ (¬(TopologyByExample.LocalHomotopy.LCOne (X))) := by
  exact ⟨(TopologyByExample.Gao.Space), inferInstance, fact417, fact406⟩
assert_standard_axioms face1400

/-- `gao-space` realizes `~lc-one unique-path-class`. -/
theorem face1480 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocalHomotopy.LCOne (X))) ∧ (IsEmpty X ∨ SimplyConnectedSpace X) := by
  exact ⟨(TopologyByExample.Gao.Space), inferInstance, fact406, fact418⟩
assert_standard_axioms face1480

/-- `gao-space` realizes `~locally-relatively-compact weakly-locally-simply-connected`. -/
theorem face1517 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyRelativelyCompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  exact ⟨(TopologyByExample.Gao.Space), inferInstance, fact419, fact412⟩
assert_standard_axioms face1517

/-- `hilbert-cube` realizes `continuum-space ~countable-dimensional`. -/
theorem face0295 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ∧ (¬(TopologyByExample.CountableDimensionalSpace X)) := by
  exact ⟨(ℕ → unitInterval), inferInstance, fact423, fact427⟩
assert_standard_axioms face0295

/-- `hilbert-cube` realizes `corson-compact ~finite-dimensional`. -/
theorem face0307 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CorsonCompactSpace X) ∧ (¬(TopologyByExample.FiniteDimensionalSpace X)) := by
  exact ⟨(ℕ → unitInterval), inferInstance, fact428, fact429⟩
assert_standard_axioms face0307

/-- `hilbert-cube` realizes `~countable-dimensional k-omega-3-space`. -/
theorem face1255 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableDimensionalSpace X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(ℕ → unitInterval), inferInstance, fact427, fact432⟩
assert_standard_axioms face1255

/-- `hilbert-cube` realizes `~finite-dimensional k-omega-3-space`. -/
theorem face1346 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FiniteDimensionalSpace X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(ℕ → unitInterval), inferInstance, fact429, fact432⟩
assert_standard_axioms face1346

/-- `stone-cech-naturals` realizes `cardinality-2-to-c spectral`. -/
theorem face0195 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (SpectralSpace X) := by
  exact ⟨(Ultrafilter ℕ), inferInstance, fact433, fact440⟩
assert_standard_axioms face0195

/-- `stone-cech-naturals` realizes `~artinian stonean`. -/
theorem face1104 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ArtinianSpace X)) ∧ (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) := by
  exact ⟨(Ultrafilter ℕ), inferInstance, fact444, fact445⟩
assert_standard_axioms face1104

/-- `stone-cech-naturals` realizes `~bihomogeneous stonean`. -/
theorem face1129 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.BihomogeneousSpace X)) ∧ (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) := by
  exact ⟨(Ultrafilter ℕ), inferInstance, fact449, fact445⟩
assert_standard_axioms face1129

/-- `stone-cech-naturals` realizes `~finite stonean`. -/
theorem face1343 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Finite X)) ∧ (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) := by
  exact ⟨(Ultrafilter ℕ), inferInstance, fact452, fact445⟩
assert_standard_axioms face1343

/-- `niemytzki-plane` realizes `~collectionwise-hausdorff semilocally-contractible`. -/
theorem face1178 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CollectionwiseHausdorffSpace X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(TopologyByExample.Niemytzki), inferInstance, fact457, fact460⟩
assert_standard_axioms face1178

/-- `niemytzki-plane` realizes `~collectionwise-hausdorff weakly-locally-simply-connected`. -/
theorem face1181 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CollectionwiseHausdorffSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  exact ⟨(TopologyByExample.Niemytzki), inferInstance, fact457, fact462⟩
assert_standard_axioms face1181

/-- `niemytzki-plane` realizes `~collectionwise-normal dieudonne-complete`. -/
theorem face1182 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CollectionwiseNormalSpace X)) ∧ (TopologyByExample.DieudonneCompleteSpace X) := by
  exact ⟨(TopologyByExample.Niemytzki), inferInstance, fact465, fact472⟩
assert_standard_axioms face1182

/-- `cantor-cube-two-to-c` realizes `~cardinality-at-most-2-to-c k-omega-3-space`. -/
theorem face1138 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(TopologyByExample.CantorCubeTwoToC.Space), inferInstance, fact473, fact479⟩
assert_standard_axioms face1138

/-- `cantor-cube-two-to-c` realizes `~cardinality-at-most-2-to-c stone-space`. -/
theorem face1142 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) ∧ (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.CantorCubeTwoToC.Space), inferInstance, fact473, fact485⟩
assert_standard_axioms face1142

/-- `hawaiian-earring@ch` realizes `cardinality-aleph-one ~semilocally-simply-connected`. -/
theorem face0206 (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (¬(TopologyByExample.LocalHomotopy.SemiSimple (X))) := by
  exact ⟨(TopologyByExample.HawaiianEarring), inferInstance, (aleph_one_of_ch (TopologyByExample.HawaiianEarring) hch fact494), fact491⟩
assert_standard_axioms face0206

/-- `hawaiian-earring@ch` realizes `cardinality-aleph-one ~semilocally-simply-connected t2`. -/
theorem T008_example (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (¬(TopologyByExample.LocalHomotopy.SemiSimple (X))) ∧ (T2Space X) := by
  exact ⟨(TopologyByExample.HawaiianEarring), inferInstance, (aleph_one_of_ch (TopologyByExample.HawaiianEarring) hch fact494), fact491, fact488⟩
assert_standard_axioms T008_example

/-- `real-scott` realizes `basically-disconnected ~countable-dimensional`. -/
theorem face0112 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (¬(TopologyByExample.CountableDimensionalSpace X)) := by
  exact ⟨(TopologyByExample.RealScottSpace), inferInstance, fact497, fact502⟩
assert_standard_axioms face0112

/-- `real-scott` realizes `~baire lc`. -/
theorem face1118 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(BaireSpace X)) ∧ (LocallyContractibleSpace (X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.RealScottSpace) := Classical.byContradiction (fun hx ↦ (@a8_3 (TopologyByExample.RealScottSpace) inferInstance fact500 hx))
  have d1 : LocallyContractibleSpace (TopologyByExample.RealScottSpace) := (@imp0392 (TopologyByExample.RealScottSpace) inferInstance d0)
  exact ⟨(TopologyByExample.RealScottSpace), inferInstance, fact503, d1⟩
assert_standard_axioms face1118

/-- `tight-novak` realizes `~pseudonormal totally-separated`. -/
theorem face1576 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.PseudonormalSpace X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.TightNovak.Space), inferInstance, fact507, fact508⟩
assert_standard_axioms face1576

/-- `tight-novak` realizes `~regular-hausdorff totally-separated`. -/
theorem face1594 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(RegularSpace X ∧ T2Space X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.TightNovak.Space), inferInstance, fact509, fact508⟩
assert_standard_axioms face1594

/-- `bridge-tree-bing-h` realizes `biconnected ~cardinality-less-than-2-to-c`. -/
theorem face0134 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) := by
  have d0 : ¬(Cardinal.mk TopologyByExample.BridgeProfiles.BingH < 2 ^ Cardinal.continuum) := (fun hx ↦ (@c1_4 (TopologyByExample.BridgeProfiles.BingH) hx fact511))
  exact ⟨(TopologyByExample.BridgeProfiles.BingH), inferInstance, fact510, d0⟩
assert_standard_axioms face0134

/-- `deleted-integer` realizes `~has-countable-dispersion-set ultraparacompact`. -/
theorem face1405 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HasCountableDispersionSet X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(TopologyByExample.DeletedIntegerContinuum.Space), inferInstance, fact515, fact522⟩
assert_standard_axioms face1405

/-- `fort-uncountable` realizes `~cozero-complemented stone-space`. -/
theorem face1296 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CozeroComplementedSpace X)) ∧ (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) := by
  exact ⟨(OnePoint (WithDiscreteTopology ℝ)), inferInstance, fact523, fact530⟩
assert_standard_axioms face1296

/-- `mysior-plane` realizes `moore-space ~strongly-collectionwise-normal`. -/
theorem face0853 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.Develop.Moore X) ∧ (¬(TopologyByExample.StronglyCollectionwiseNormalSpace X)) := by
  exact ⟨(TopologyByExample.MysiorPlane), inferInstance, fact539, fact542⟩
assert_standard_axioms face0853

/-- `pointed-rational-extension` realizes `cut-point-space totally-path-disconnected`. -/
theorem face0417 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CutPointSpace X) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.PointedRationalExtension), inferInstance, fact543, fact544⟩
assert_standard_axioms face0417

/-- `reals-continuum-power` realizes `admits-topological-group-structure ~strongly-paracompact`. -/
theorem face0015 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧ (¬(TopologyByExample.StronglyParacompactSpace X)) := by
  exact ⟨(TopologyByExample.RealsContinuumPower), inferInstance, fact545, fact549⟩
assert_standard_axioms face0015

/-- `two-limit-lattice` realizes `~kc-space locally-orderable`. -/
theorem face1473 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.KCSpace X)) ∧ (TopologyByExample.LocallyOrderableSpace X) := by
  exact ⟨(TopologyByExample.TwoLimitLattice), inferInstance, fact552, fact558⟩
assert_standard_axioms face1473

end TopologyByExample.ForbiddenTriples
