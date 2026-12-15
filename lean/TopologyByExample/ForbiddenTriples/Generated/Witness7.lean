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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ColumnLimitProfile
public import TopologyByExample.Spaces.DeletedFortCube
public import TopologyByExample.Spaces.DieudonnePlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.FanCardinality
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongLexicographicOrder
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.NestedRectangles
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PeriodicComponents
public import TopologyByExample.Spaces.PeriodicSpectrum
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BinaryCW
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.CardinalityTransfers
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
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactInterior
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
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CountableOrdinalSpaces
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CuratedHundredResolutions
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
public import TopologyByExample.Theorems.ExtensionDispersion
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomotopyMore
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalArcCardinality
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalMoreObstructions
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParacompactScattered
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PropertyCombinations
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealEmbeddings
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.SampleTrivialResolutions
public import TopologyByExample.Theorems.ScatteredGaps
public import TopologyByExample.Theorems.ScatteredZeroDimensional
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
public import TopologyByExample.Theorems.SequentiallyDiscretePSpace
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SizeTwoGapResolutions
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
public import TopologyByExample.Theorems.TightMore
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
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

private theorem «construction_induced.subsingleton-characterisation.countable.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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

private theorem «construction_induced.subsingleton-characterisation.perfectly-normal.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    PerfectlyNormalSpace X := by
  have s1 : PerfectlyNormalSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    exact v_perfectly_normal
  have s2 : PerfectlyNormalSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    exact v_perfectly_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.perfectlyNormalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.perfectlyNormalSpace_iff h.some).2 s2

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
private abbrev «conditional_rule.alexandrov-t1-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] ↦ (inferInstance : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.almost-discrete-implies-completely-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] ↦ (TopologyByExample.AlmostDiscreteSpace.completelyNormalSpace : CompletelyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.almost-discrete-implies-hereditarily-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] ↦ (TopologyByExample.SizeTwoGapResolutions.hereditarilyParacompactSpace_of_almostDiscrete : TopologyByExample.HereditarilyParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.almost-discrete-implies-scattered» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] ↦ (TopologyByExample.SampleTrivialResolutions.scattered_of_almostDiscrete : TopologyByExample.ScatteredSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.anticompact-sigma-compact-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SigmaCompactSpace X] ↦ (TopologyByExample.AnticompactSpace.countable : Countable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.anticompact-t1-implies-sequentially-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] ↦ (TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace : TopologyByExample.SequentiallyDiscreteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.arc-connected-implies-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] ↦ (inferInstance : TopologyByExample.PathPreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.arc-connected-less-than-continuum-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) ↦ (TopologyByExample.subsingleton_of_injectivelyPathConnectedSpace_of_cardinalityLessThanContinuum h2 : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.arc-connected-t2-implies-embedded-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] [T2Space X] ↦ (TopologyByExample.EmbeddedArcs.of_arc : TopologyByExample.ArcConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.artinian-implies-hereditarily-separable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] ↦ (TopologyByExample.ArtinianSpace.hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.bihomogeneous-implies-homogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] ↦ (TopologyByExample.PolishSpaces.bihomogeneous_homogeneous : TopologyByExample.HomogeneousSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.collectionwise-normal-t1-developable-implies-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] [T1Space X] [TopologyByExample.Develop.Developable X] ↦ (TopologyByExample.metrizable_of_collectionwise_developable : TopologicalSpace.MetrizableSpace X)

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
private abbrev «conditional_rule.compact-implies-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] ↦ (TopologyByExample.paracompactSpace_of_compactSpace : ParacompactSpace X)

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
private abbrev «conditional_rule.compact-scattered-implies-sequentially-compact» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.OpenProblemTheorems.seqCompactSpace_of_compact_scattered : SeqCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-t2-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] ↦ (inferInstance : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.completely-metrizable-implies-dieudonne-complete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] ↦ (TopologyByExample.dieudonneComplete_of_completelyMetrizable : TopologyByExample.DieudonneCompleteSpace X)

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
private abbrev «conditional_rule.conditions-imply-completely-normal-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyNormalSpace X] [T2Space X] ↦ (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.intro : CompletelyNormalSpace X ∧ T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.conditions-imply-continuum-space» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [PreconnectedSpace X] ↦ (TopologyByExample.PropertyCombinations.ContinuumSpace.intro : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.conditions-imply-regular-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] [T2Space X] ↦ (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace X ∧ T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.connected-linearly-orderable-has-cut-point» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ¬(Subsingleton X)) (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ↦ (TopologyByExample.hasCutPoint_of_linearlyOrderable h2 h3 : TopologyByExample.HasCutPoint X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.compact.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.compact.True» : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.countable.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.countable.True» : Countable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.perfectly-normal.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.perfectly-normal.True» : PerfectlyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.continuum-space-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ↦ (TopologyByExample.PropertyCombinations.ContinuumSpace.toCompact h1 : CompactSpace X)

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
private abbrev «conditional_rule.countable-chain-condition-discrete-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [DiscreteTopology X] ↦ (TopologyByExample.countable_of_ccc_of_discreteTopology h1 : Countable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-first-countable-t1-implies-developable» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] [T1Space X] ↦ (TopologyByExample.Develop.countable : TopologyByExample.Develop.Developable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-countable-network» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.CountableNetwork.of_countable : TopologyByExample.CountableNetwork X)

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
private abbrev «conditional_rule.countable-network-implies-hereditarily-separable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] ↦ (TopologyByExample.CountableNetwork.hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-network-implies-sigma-locally-finite-network» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] ↦ (TopologyByExample.SigmaLocallyFiniteNetwork.of_countable : TopologyByExample.SigmaLocallyFiniteNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-pi-weight-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] ↦ (TopologyByExample.CountablePiWeight.separable : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-r0-implies-gdelta-space» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [R0Space X] ↦ (TopologyByExample.GDeltaSpace.of_countable : TopologyByExample.GDeltaSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-spread-implies-countable-chain-condition» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableSpread X] ↦ (TopologyByExample.ccc_of_countableSpread : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-t1-implies-gdelta-diagonal» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [T1Space X] ↦ (TopologyByExample.gdeltaDiagonal_of_countable : IsGδ (Set.diagonal X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-t1-implies-totally-path-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [T1Space X] ↦ (inferInstance : TopologyByExample.TotallyPathDisconnectedSpace X)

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
private abbrev «conditional_rule.cw-complex-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] ↦ (TopologyByExample.CWComplexes.cw_t2 : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.developable-t1-implies-semimetrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] [T1Space X] ↦ (TopologyByExample.Develop.semi : TopologyByExample.Develop.Semi X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-abelian-homeo-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.AbelianHomeomorphismGroup X] ↦ (TopologyByExample.HomeoGroups.discrete_abelianHomeo_finite : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-cardinality-c-implies-realcompact» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] (h2 : Cardinal.mk X = Cardinal.continuum) ↦ (TopologyByExample.realcompactSpace_of_discreteTopology_of_mk_eq_continuum h2 : TopologyByExample.RealcompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-compact-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [CompactSpace X] ↦ (finite_of_compact_of_discrete : Finite X)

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
private abbrev «conditional_rule.discrete-countable-homeo-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.CountableHomeomorphismGroup X] ↦ (TopologyByExample.HomeoGroups.discrete_countableHomeo_finite : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-completely-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-cw-complex» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.CWComplexes.discrete_cwComplexSpace : TopologyByExample.CWComplexSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-extremally-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : ExtremallyDisconnected X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.finiteCantorBendixsonRankSpace_of_discreteTopology : TopologyByExample.FiniteCantorBendixsonRankSpace X)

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
private abbrev «conditional_rule.discrete-implies-locally-finite» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.LocallyFiniteSpace.of_discrete : TopologyByExample.LocallyFiniteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : TopologicalSpace.MetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-p-space» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.DiscreteTopology.pSpace : TopologyByExample.PSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-partition-topology» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.PartitionTopologySpace.of_discrete : TopologyByExample.PartitionTopologySpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-scattered» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : TopologyByExample.ScatteredSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-sigma-locally-finite-base» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : TopologyByExample.SigmaLocallyFiniteBase X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : ZeroDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.dispersion-point-implies-biconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] ↦ (inferInstance : TopologyByExample.BiconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.embeddable-in-real-line-implies-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] ↦ (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.embeddable-in-real-line-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] ↦ (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.embeds-in-w-group-implies-completely-regular» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] ↦ (TopologyByExample.EmbedsInWGroup.completelyRegular : CompletelyRegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.extremally-disconnected-implies-basically-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] ↦ (TopologyByExample.extremallyDisconnected_basicallyDisconnected : TopologyByExample.BasicallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.extremally-disconnected-implies-f-space» :=
  fun (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] ↦ (TopologyByExample.CompactHausdorff.extremallyDisconnected_fSpace : TopologyByExample.FSpace X)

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
private abbrev «conditional_rule.finite-homeo-implies-countable-homeo» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] ↦ (TopologyByExample.HomeoGroups.finiteHomeomorphismGroup_countableHomeomorphismGroup : TopologyByExample.CountableHomeomorphismGroup X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-implies-alexandrov» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (Finite.toAlexandrovDiscrete : AlexandrovDiscrete X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finitely-many-open-sets-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) ↦ (TopologyByExample.FiniteOpens.secondCountable h1 : SecondCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-t1-implies-gdelta-points» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [T1Space X] ↦ (TopologyByExample.gdeltaPoints_of_firstCountable : ∀ x : X, IsGδ ({x} : Set X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-unique-sequential-limits-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.UniqueSequentialLimitsSpace X] ↦ (TopologyByExample.t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.frechet-urysohn-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [FrechetUrysohnSpace X] ↦ (inferInstance : SequentialSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.fully-t4-implies-strongly-collectionwise-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] ↦ (TopologyByExample.strongCollectionwise_of_fullyT4 : TopologyByExample.StronglyCollectionwiseNormalSpace X)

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
private abbrev «conditional_rule.hemicompact-implies-sigma-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] ↦ (TopologyByExample.CompactTests.hemi_sigma : SigmaCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-collectionwise-normal-implies-collectionwise-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] ↦ (TopologyByExample.collectionwise_of_hereditary : TopologyByExample.CollectionwiseNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-collectionwise-normal-implies-completely-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] ↦ (TopologyByExample.completelyNormal_of_hereditaryCollectionwise : CompletelyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» :=
  fun (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] ↦ (TopologyByExample.countableChainCondition_of_hereditarilyLindelofSpace : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-paracompact-implies-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] ↦ (TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact : ParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [T2Space X] ↦ (TopologyByExample.CompactHausdorff.hereditarilyParacompact_t2_completelyNormal : CompletelyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-separable-implies-countable-extent» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] ↦ (TopologyByExample.SizeTwoGapResolutions.countableExtent_of_hereditarilySeparable : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] ↦ (TopologyByExample.HomeoGroups.homogeneous_abelian_uniquelyHomogeneous : TopologyByExample.UniquelyHomogeneousSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [CompletelyNormalSpace X] ↦ (TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace : TopologyByExample.HereditarilyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-has-isolated-point-implies-has-generic-point» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] ↦ (TopologyByExample.HasGenericPoint.of_isolated : TopologyByExample.HasGenericPoint X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-implies-strongly-connected» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] ↦ (inferInstance : TopologyByExample.StronglyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (inferInstance : CompactSpace X)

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
private abbrev «conditional_rule.k1-space-anticompact-t1-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] ↦ (TopologyByExample.CompactTests.anticompact_discrete : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k2-hausdorff-implies-unique-sequential-limits» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CompactTests.KTwoHausdorff X] ↦ (TopologyByExample.CompactTests.k2h_us : TopologyByExample.UniqueSequentialLimitsSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.kc-implies-coherent» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] ↦ (TopologyByExample.coherentSpace_of_kcSpace : TopologyByExample.CoherentSpace X)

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
private abbrev «conditional_rule.lindelof-separable-locally-metrizable-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] [LindelofSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.LocallyMetrizableSpace X] ↦ (TopologyByExample.LocalMore.second_of_local : SecondCountableTopology X)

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
private abbrev «conditional_rule.locally-arc-connected-t2-implies-locally-embedded-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] [T2Space X] ↦ (TopologyByExample.EmbeddedArcs.of_local_arc : TopologyByExample.LocallyArcConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» :=
  fun (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] ↦ (TopologyByExample.alexandrovDiscrete_of_locallyConnectedSpace : AlexandrovDiscrete X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-countable-t1-implies-gdelta-points» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [T1Space X] ↦ (TopologyByExample.gdeltaPoints_of_locallyCountable : ∀ x : X, IsGδ ({x} : Set X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-finite-implies-locally-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] ↦ (TopologyByExample.LocallyFiniteSpace.locally_countable : TopologyByExample.LocallyCountableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-half-line-implies-locally-n-euclidean-half-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ↦ (TopologyByExample.LocalModels.half_fixed h1 : TopologyByExample.LocalModels.Fixed true X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-n-euclidean-half-space-implies-locally-euclidean-half-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) ↦ (TopologyByExample.LocalModels.Fixed.variable h1 : TopologyByExample.LocalModels.Variable true X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-path-connected-implies-open-path-components» :=
  fun (X : Type _) [TopologicalSpace X] [LocallyPathConnectedSpace X] ↦ (TopologyByExample.LocalHomotopy.paths_of_local : TopologyByExample.LocalHomotopy.OpenPathComponents (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-pseudometrizable-t0-implies-locally-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] [T0Space X] ↦ (TopologyByExample.LocallyPseudoMetrizableSpace.locallyMetrizable : TopologyByExample.LocallyMetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.markov-menger-implies-2-markov-menger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .current X) ↦ (TopologyByExample.CoverGames.Wins.two h1 : TopologyByExample.CoverGames.Wins .point .fin .two X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.menger-implies-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) ↦ (TopologyByExample.CoverGames.menger_lindelof h1 : LindelofSpace X)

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
private abbrev «conditional_rule.metrizable-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (inferInstance : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.monotonically-normal-implies-hereditarily-collectionwise-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] ↦ (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.noetherian-implies-compact-open-basis» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] ↦ (inferInstance : PrespectralSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [Nonempty X] ↦ (TopologyByExample.not_nowhere_of_weaklyLocallyCompact : ¬(TopologyByExample.NowhereLocallyCompactSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.normal-gdelta-space-implies-perfectly-normal» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.GDeltaSpace X] ↦ (TopologyByExample.GDeltaSpace.perfectlyNormal : PerfectlyNormalSpace X)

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
private abbrev «conditional_rule.normal-strongly-connected-implies-ultraconnected» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyConnectedSpace X] ↦ (TopologyByExample.ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace : TopologyByExample.UltraconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.not-subsingleton-implies-nondegenerate» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ¬(Subsingleton X)) ↦ (not_subsingleton_iff_nontrivial.1 ‹¬ Subsingleton X› : Nontrivial X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.p-space-countable-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [Countable X] [T1Space X] ↦ (TopologyByExample.PSpace.discreteTopology_of_countable : DiscreteTopology X)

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
private abbrev «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace : ZeroDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.path-connected-implies-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] ↦ (inferInstance : PreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.perfectly-normal-implies-completely-normal» :=
  fun (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] ↦ (inferInstance : CompletelyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.perfectly-normal-implies-gdelta-space» :=
  fun (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] ↦ (TopologyByExample.GDeltaSpace.of_perfectlyNormal : TopologyByExample.GDeltaSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-lindelof-compact-factor» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (⟨fun _ _ ↦ TopologyByExample.lindelofSpace_prod_of_compactSpace, fun _ _ ↦ TopologyByExample.lindelofSpace_prod_of_compactSpace_left⟩ : ((LindelofSpace X) → (CompactSpace Y) → (LindelofSpace (X × Y))) ∧ ((CompactSpace X) → (LindelofSpace Y) → (LindelofSpace (X × Y))))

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
private abbrev «conditional_rule.product-t2» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.t2Space_prod_iff : (T2Space (X × Y)) ↔ (T2Space X) ∧ (T2Space Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-t2.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y] ↦ (inferInstance : T2Space (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-zero-dimensional» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.zeroDimensionalSpace_prod_iff : (ZeroDimensionalSpace (X × Y)) ↔ (ZeroDimensionalSpace X) ∧ (ZeroDimensionalSpace Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-zero-dimensional.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] ↦ (inferInstance : ZeroDimensionalSpace (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.quasi-sober-hyperconnected-implies-has-generic-point» :=
  fun (X : Type _) [TopologicalSpace X] [QuasiSober X] [PreirreducibleSpace X] [Nonempty X] ↦ (TopologyByExample.HasGenericPoint.of_quasi_sober : TopologyByExample.HasGenericPoint X)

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
private abbrev «conditional_rule.realcompact-pseudocompact-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] [TopologyByExample.PseudocompactSpace X] ↦ (TopologyByExample.RealcompactSpace.compactSpace : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-hausdorff-countable-network-implies-cosmic» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.CountableNetwork X] ↦ (TopologyByExample.Networks.Cosmic.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-implies-semiregular» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] ↦ (inferInstance : TopologyByExample.SemiregularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.rigid-implies-abelian-homeomorphism-group» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RigidSpace X] ↦ (TopologyByExample.HomeoGroups.rigid_abelianHomeomorphismGroup : TopologyByExample.AbelianHomeomorphismGroup X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.rigid-implies-finite-homeomorphism-group» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RigidSpace X] ↦ (TopologyByExample.HomeoGroups.rigid_finiteHomeomorphismGroup : TopologyByExample.FiniteHomeomorphismGroup X)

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
private abbrev «conditional_rule.scattered-metrizable-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (TopologyByExample.zeroDimensionalSpace_of_scatteredSpace_of_metrizableSpace : ZeroDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) ↦ (TopologyByExample.PolishSpaces.scattered_no_isolated_nowhereLocallyCompact h2 : TopologyByExample.NowhereLocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-second-countable-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.PolishSpaces.scattered_secondCountable_countable : Countable X)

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
private abbrev «conditional_rule.second-countable-implies-hereditarily-separable» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace X)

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
private abbrev «conditional_rule.separable-compression-implies-submetrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SeparableCompression X] ↦ (TopologyByExample.SeparableCompression.submetrizable : TopologyByExample.SubmetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.separable-implies-countable-chain-condition» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] ↦ (TopologyByExample.countableChainCondition_of_separableSpace : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequential-implies-countable-tightness» :=
  fun (X : Type _) [TopologicalSpace X] [SequentialSpace X] ↦ (TopologyByExample.CompactHausdorff.sequential_countablyTight : TopologyByExample.CountablyTightSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequential-sequentially-discrete-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] ↦ (TopologyByExample.discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequentially-compact-implies-countably-compact» :=
  fun (X : Type _) [TopologicalSpace X] [SeqCompactSpace X] ↦ (inferInstance : CountablyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] ↦ (TopologyByExample.SequentiallyDiscreteSpace.discreteTopology : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequentially-discrete-radial-implies-p-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [TopologyByExample.RadialSpace X] ↦ (TopologyByExample.SequentiallyDiscreteSpace.pSpace_of_radialSpace : TopologyByExample.PSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequentially-discrete-scattered-implies-anticompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace : TopologyByExample.AnticompactSpace X)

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
private abbrev «conditional_rule.sigma-locally-compact-implies-sigma-compact» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ↦ (TopologyByExample.sigmaCompactSpace_of_sigmaLocallyCompact h1 : SigmaCompactSpace X)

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
private abbrev «conditional_rule.sober-core-compact-implies-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [TopologyByExample.CoreCompactSpace X] ↦ (TopologyByExample.locallyCompactSpace_of_sober_of_coreCompact : LocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sober-hyperconnected-nonempty-implies-contractible» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [PreirreducibleSpace X] [Nonempty X] ↦ (TopologyByExample.SpecializationContractions.sober_hyperconnected_contractible : ContractibleSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sober-implies-quasi-sober» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] ↦ (inferInstance : QuasiSober X)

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
private abbrev «conditional_rule.strategically-rothberger-implies-strategically-menger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .history X) ↦ (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .point .fin .history X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strategically-rothberger-product-countable» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.CoverGames.prod_countable : ((TopologyByExample.CoverGames.Wins .point .one .history X) → (Countable Y) → (TopologyByExample.CoverGames.Wins .point .one .history (X × Y))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-collectionwise-normal-implies-collectionwise-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyCollectionwiseNormalSpace X] ↦ (TopologyByExample.collectionwise_of_strongCollectionwise : TopologyByExample.CollectionwiseNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-connected-implies-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] ↦ (inferInstance : PreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-kc-implies-kc-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyKCSpace X] ↦ (TopologyByExample.kc_of_stronglyKC : TopologyByExample.KCSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.submetrizable-countably-compact-implies-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [CountablyCompactSpace X] ↦ (TopologyByExample.metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace : TopologicalSpace.MetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.submetrizable-implies-functionally-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] ↦ (TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace : TopologyByExample.FunctionallyHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.subparacompact-implies-submetacompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubparacompactSpace X] ↦ (TopologyByExample.submeta_of_subpara : TopologyByExample.SubmetacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-locally-euclidean-half-space» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.LocalModels.sum : ((TopologyByExample.LocalModels.Variable true X) → (TopologyByExample.LocalModels.Variable true Y) → (TopologyByExample.LocalModels.Variable true (X ⊕ Y))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-not-path-connected» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.not_pathPreconnectedSpace_sum : ((TopologyByExample.PathPreconnectedSpace (X ⊕ Y)) → False))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t0-regular-implies-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [T0Space X] [RegularSpace X] ↦ (TopologyByExample.t25Space_of_t0Space_of_regularSpace : T25Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t1-implies-r0» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] ↦ (TopologyByExample.r0Space_of_t1Space : R0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t1-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] ↦ (inferInstance : T0Space X)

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
private abbrev «conditional_rule.t1-scattered-implies-sober» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.HarvestedImplications.sober_of_t1_scattered : TopologyByExample.SoberSpace X)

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
private abbrev «conditional_rule.toronto-almost-discrete-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] [TopologyByExample.AlmostDiscreteSpace X] ↦ (TopologyByExample.TorontoSpace.finite_of_almostDiscrete : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-disconnected-connected-quasicomponents-implies-totally-separated» :=
  fun (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] [TopologyByExample.ConnectedQuasicomponents X] ↦ (TopologyByExample.ConnectedQuasicomponents.totallySeparated : TotallySeparatedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-disconnected-implies-punctiform» :=
  fun (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] ↦ (TopologyByExample.PolishSpaces.totallyDisconnected_punctiform : TopologyByExample.PunctiformSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-disconnected-implies-totally-path-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] ↦ (inferInstance : TopologyByExample.TotallyPathDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-path-disconnected-implies-t1» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] ↦ (inferInstance : T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] ↦ (TopologyByExample.TotallyPathDisconnectedSpace.subsingleton : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-separated-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] ↦ (inferInstance : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-separated-implies-totally-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] ↦ (inferInstance : TotallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.ultranormal-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] ↦ (TopologyByExample.normal_of_ultranormal : NormalSpace X)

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
private abbrev «conditional_rule.weakly-infinite-dimensional-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.WeaklyInfiniteDimensionalSpace X] ↦ (TopologyByExample.PolishSpaces.normalSpace_of_weaklyInfiniteDimensional : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-lindelof-sigma-locally-finite-base-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.WeaklyLindelofSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] ↦ (TopologyByExample.WeaklyLindelofSpace.second_countable : SecondCountableTopology X)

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

private theorem propLogic1 (P1 P2 P3 : Prop) : (P2) → (P3) → ((P2) → (P3) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic2 (P1 P2 : Prop) : (P2) → ((P2) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic3 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic4 (P1 P2 : Prop) : (¬(P1)) → ((P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic5 (P1 P2 : Prop) : (¬(P2)) → ((P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic6 (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic7 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic8 (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic9 (P1 P2 P3 : Prop) : (P3) → (P2) → ((P3) → (P2) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic10 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic11 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic12 (P1 P2 : Prop) : (¬(P2)) → ((¬(P2)) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic13 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic14 (P1 P2 P3 P4 : Prop) : (P2) → (P1) → (P4) → ((P2) → (P1) → (P4) → (¬(P3))) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic15 (P1 P2 P3 : Prop) : (P1) → (P2) → ((P1) → (P2) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic16 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (P4) → ((P1) → (P3) → (P4) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic17 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic18 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic19 (P1 P2 P3 P4 : Prop) : (P4) → (P2) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic20 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic21 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic22 (P1 P2 : Prop) : (P2) → ((P2) → (¬(P1))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic23 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (¬(P1)) → (P2)) → (P1) := by
  classical
  tauto

private theorem propLogic24 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic25 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P2)) → ((P3) → (P1) → (P4) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic26 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic27 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (P2) → ((P1) → (P3) → (P2) → (P4)) → (P4) := by
  classical
  tauto

private theorem propLogic28 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P2) → ((P1) → (P4) → (P2) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic29 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic30 (P1 P2 P3 : Prop) : (P2) → (P1) → ((((P2) → (P1) → (P3)))) → (P3) := by
  classical
  tauto

private theorem propLogic31 (P1 P2 P3 : Prop) : (¬(P2)) → (((P3) ↔ (P2) ∧ (P1))) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic32 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P1) → ((((P4) → (P1) → (P5)) ∧ ((P2) → (P3) → (P5)))) → (P5) := by
  classical
  tauto

private theorem propLogic33 (P1 P2 P3 P4 : Prop) : (P1) → (¬(P4)) → (P3) → ((P1) → (¬(P4)) → (P3) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic34 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic35 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P2)) → ((P3) → (P4) → (¬(P2)) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic36 (P1 P2 : Prop) : (P1) → (P1) → ((((P1) → (P1) → (P2)))) → (P2) := by
  classical
  tauto

private theorem propLogic37 (P1 : Prop) : ((((P1) → False))) → (¬(P1)) := by
  classical
  tauto



private theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup

private theorem fact1 : DiscreteTopology (WithDiscreteTopology ℝ) := by
  have h3 : DiscreteTopology (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h3

private theorem fact2 : LocallyConnectedSpace (WithDiscreteTopology ℝ) := by
  have h4 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (LocallyConnectedSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-locally-connected» (X := X) : LocallyConnectedSpace (WithDiscreteTopology ℝ))
  have h2 : LocallyConnectedSpace (WithDiscreteTopology ℝ) := propLogic0 (DiscreteTopology (WithDiscreteTopology ℝ)) (LocallyConnectedSpace (WithDiscreteTopology ℝ)) fact1 h4
  exact h2

private theorem fact3 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) := by
  have h6 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (ZeroDimensionalSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace (WithDiscreteTopology ℝ))
  have h5 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) := propLogic0 (DiscreteTopology (WithDiscreteTopology ℝ)) (ZeroDimensionalSpace (WithDiscreteTopology ℝ)) fact1 h6
  exact h5

private theorem fact4 : AlexandrovDiscrete (WithDiscreteTopology ℝ) := by
  have h7 : (LocallyConnectedSpace (WithDiscreteTopology ℝ)) → (ZeroDimensionalSpace (WithDiscreteTopology ℝ)) → (AlexandrovDiscrete (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : LocallyConnectedSpace (WithDiscreteTopology ℝ) := h1
    let : ZeroDimensionalSpace (WithDiscreteTopology ℝ) := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := X) : AlexandrovDiscrete (WithDiscreteTopology ℝ))
  have h1 : AlexandrovDiscrete (WithDiscreteTopology ℝ) := propLogic1 (AlexandrovDiscrete (WithDiscreteTopology ℝ)) (LocallyConnectedSpace (WithDiscreteTopology ℝ)) (ZeroDimensionalSpace (WithDiscreteTopology ℝ)) fact2 fact3 h7
  exact h1

private theorem fact5 : ExtremallyDisconnected (WithDiscreteTopology ℝ) := by
  have h10 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (ExtremallyDisconnected (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-extremally-disconnected» (X := X) : ExtremallyDisconnected (WithDiscreteTopology ℝ))
  have h9 : ExtremallyDisconnected (WithDiscreteTopology ℝ) := propLogic0 (DiscreteTopology (WithDiscreteTopology ℝ)) (ExtremallyDisconnected (WithDiscreteTopology ℝ)) fact1 h10
  exact h9

private theorem fact6 : TopologyByExample.BasicallyDisconnectedSpace (WithDiscreteTopology ℝ) := by
  have h11 : (ExtremallyDisconnected (WithDiscreteTopology ℝ)) → (TopologyByExample.BasicallyDisconnectedSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : ExtremallyDisconnected (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.extremally-disconnected-implies-basically-disconnected» (X := X) : TopologyByExample.BasicallyDisconnectedSpace (WithDiscreteTopology ℝ))
  have h8 : TopologyByExample.BasicallyDisconnectedSpace (WithDiscreteTopology ℝ) := propLogic2 (TopologyByExample.BasicallyDisconnectedSpace (WithDiscreteTopology ℝ)) (ExtremallyDisconnected (WithDiscreteTopology ℝ)) fact5 h11
  exact h8

private theorem fact7 : ¬(Countable (WithDiscreteTopology ℝ)) := by
  have h19 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h19
  have h18 : ¬(Countable (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h19
    exact (not_countable))
  exact h18

private theorem fact8 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  have h20 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (Countable (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-countable-extent-implies-countable» (X := X) (h2 := h2) : Countable (WithDiscreteTopology ℝ))
  have h17 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := propLogic3 (Countable (WithDiscreteTopology ℝ)) (∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (DiscreteTopology (WithDiscreteTopology ℝ)) fact1 fact7 h20
  exact h17

private theorem fact9 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) := by
  have h21 : (LindelofSpace (WithDiscreteTopology ℝ)) → (∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : LindelofSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.lindelof-implies-countable-extent» (X := X) : ∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  have h16 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) := propLogic4 (∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (LindelofSpace (WithDiscreteTopology ℝ)) fact8 h21
  exact h16

private theorem fact10 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence (WithDiscreteTopology ℝ)) := by
  have h22 : (TopologyByExample.CoverGames.Wins .point .fin .sequence (WithDiscreteTopology ℝ)) → (LindelofSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    exact («conditional_rule.menger-implies-lindelof» (X := X) (h1 := h1) : LindelofSpace (WithDiscreteTopology ℝ))
  have h15 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence (WithDiscreteTopology ℝ)) := propLogic4 (LindelofSpace (WithDiscreteTopology ℝ)) (TopologyByExample.CoverGames.Wins .point .fin .sequence (WithDiscreteTopology ℝ)) fact9 h22
  exact h15

private theorem fact11 : ¬(TopologyByExample.CoverGames.Wins .point .fin .history (WithDiscreteTopology ℝ)) := by
  have h23 : (TopologyByExample.CoverGames.Wins .point .fin .history (WithDiscreteTopology ℝ)) → (TopologyByExample.CoverGames.Wins .point .fin .sequence (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    exact («conditional_rule.strategically-menger-implies-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .sequence (WithDiscreteTopology ℝ))
  have h14 : ¬(TopologyByExample.CoverGames.Wins .point .fin .history (WithDiscreteTopology ℝ)) := propLogic4 (TopologyByExample.CoverGames.Wins .point .fin .sequence (WithDiscreteTopology ℝ)) (TopologyByExample.CoverGames.Wins .point .fin .history (WithDiscreteTopology ℝ)) fact10 h23
  exact h14

private theorem fact12 : ¬(TopologyByExample.CoverGames.Wins .point .fin .two (WithDiscreteTopology ℝ)) := by
  have h24 : (TopologyByExample.CoverGames.Wins .point .fin .two (WithDiscreteTopology ℝ)) → (TopologyByExample.CoverGames.Wins .point .fin .history (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    exact («conditional_rule.2-markov-menger-implies-strategically-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .history (WithDiscreteTopology ℝ))
  have h13 : ¬(TopologyByExample.CoverGames.Wins .point .fin .two (WithDiscreteTopology ℝ)) := propLogic5 (TopologyByExample.CoverGames.Wins .point .fin .two (WithDiscreteTopology ℝ)) (TopologyByExample.CoverGames.Wins .point .fin .history (WithDiscreteTopology ℝ)) fact11 h24
  exact h13

private theorem fact13 : ¬(TopologyByExample.CoverGames.Wins .point .fin .current (WithDiscreteTopology ℝ)) := by
  have h25 : (TopologyByExample.CoverGames.Wins .point .fin .current (WithDiscreteTopology ℝ)) → (TopologyByExample.CoverGames.Wins .point .fin .two (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    exact («conditional_rule.markov-menger-implies-2-markov-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .two (WithDiscreteTopology ℝ))
  have h12 : ¬(TopologyByExample.CoverGames.Wins .point .fin .current (WithDiscreteTopology ℝ)) := propLogic4 (TopologyByExample.CoverGames.Wins .point .fin .two (WithDiscreteTopology ℝ)) (TopologyByExample.CoverGames.Wins .point .fin .current (WithDiscreteTopology ℝ)) fact12 h25
  exact h12

private theorem fact14 : Cardinal.mk (WithDiscreteTopology ℝ) = Cardinal.continuum := TopologyByExample.discreteReals_cardinalityContinuum

private theorem fact15 : TopologyByExample.RealcompactSpace (WithDiscreteTopology ℝ) := by
  have h28 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (Cardinal.mk (WithDiscreteTopology ℝ) = Cardinal.continuum) → (TopologyByExample.RealcompactSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-cardinality-c-implies-realcompact» (X := X) (h2 := h2) : TopologyByExample.RealcompactSpace (WithDiscreteTopology ℝ))
  have h27 : TopologyByExample.RealcompactSpace (WithDiscreteTopology ℝ) := propLogic6 (Cardinal.mk (WithDiscreteTopology ℝ) = Cardinal.continuum) (DiscreteTopology (WithDiscreteTopology ℝ)) (TopologyByExample.RealcompactSpace (WithDiscreteTopology ℝ)) fact1 fact14 h28
  exact h27

private theorem fact16 : ¬(Finite (WithDiscreteTopology ℝ)) := by
  have h31 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h31
  have h32 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h31
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h32
  have h30 : ¬(Finite (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h31
    let h_infinite := h32
    exact (Infinite.not_finite))
  exact h30

private theorem fact17 : ¬(CompactSpace (WithDiscreteTopology ℝ)) := by
  have h33 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (CompactSpace (WithDiscreteTopology ℝ)) → (Finite (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    let : CompactSpace (WithDiscreteTopology ℝ) := h2
    exact («conditional_rule.discrete-compact-implies-finite» (X := X) : Finite (WithDiscreteTopology ℝ))
  have h29 : ¬(CompactSpace (WithDiscreteTopology ℝ)) := propLogic7 (CompactSpace (WithDiscreteTopology ℝ)) (DiscreteTopology (WithDiscreteTopology ℝ)) (Finite (WithDiscreteTopology ℝ)) fact1 fact16 h33
  exact h29

private theorem fact18 : ¬(TopologyByExample.PseudocompactSpace (WithDiscreteTopology ℝ)) := by
  have h34 : (TopologyByExample.RealcompactSpace (WithDiscreteTopology ℝ)) → (TopologyByExample.PseudocompactSpace (WithDiscreteTopology ℝ)) → (CompactSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : TopologyByExample.RealcompactSpace (WithDiscreteTopology ℝ) := h1
    let : TopologyByExample.PseudocompactSpace (WithDiscreteTopology ℝ) := h2
    exact («conditional_rule.realcompact-pseudocompact-implies-compact» (X := X) : CompactSpace (WithDiscreteTopology ℝ))
  have h26 : ¬(TopologyByExample.PseudocompactSpace (WithDiscreteTopology ℝ)) := propLogic3 (CompactSpace (WithDiscreteTopology ℝ)) (TopologyByExample.PseudocompactSpace (WithDiscreteTopology ℝ)) (TopologyByExample.RealcompactSpace (WithDiscreteTopology ℝ)) fact15 fact17 h34
  exact h26

private theorem fact19 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) := by
  have h39 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ))
  have h38 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) := propLogic0 (DiscreteTopology (WithDiscreteTopology ℝ)) (TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ)) fact1 h39
  exact h38

private theorem fact20 : T2Space (WithDiscreteTopology ℝ) := by
  have h40 : (TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ)) → (T2Space (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (WithDiscreteTopology ℝ))
  have h37 : T2Space (WithDiscreteTopology ℝ) := propLogic0 (TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ)) (T2Space (WithDiscreteTopology ℝ)) fact19 h40
  exact h37

private theorem fact21 : TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ) := by
  have h41 : (ExtremallyDisconnected (WithDiscreteTopology ℝ)) → (T2Space (WithDiscreteTopology ℝ)) → (TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : ExtremallyDisconnected (WithDiscreteTopology ℝ) := h1
    let : T2Space (WithDiscreteTopology ℝ) := h2
    exact («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := X) : TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ))
  have h36 : TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ) := propLogic8 (ExtremallyDisconnected (WithDiscreteTopology ℝ)) (TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ)) (T2Space (WithDiscreteTopology ℝ)) fact5 fact20 h41
  exact h36

private theorem fact22 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) := by
  have h43 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ))
  have h42 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) := propLogic0 (DiscreteTopology (WithDiscreteTopology ℝ)) (TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ)) fact1 h43
  exact h42

private theorem fact23 : TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ) := by
  have h44 : (TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ)) → (TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ)) → (TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ) := h1
    let : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) := h2
    exact («conditional_rule.sequentially-discrete-scattered-implies-anticompact» (X := X) : TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ))
  have h35 : TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ) := propLogic9 (TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ)) (TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ)) (TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ)) fact21 fact22 h44
  exact h35

private theorem fact24 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h47 : (∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (DiscreteTopology (WithDiscreteTopology ℝ)) → (Countable (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h2
    exact («conditional_rule.countable-chain-condition-discrete-implies-countable» (X := X) (h1 := h1) : Countable (WithDiscreteTopology ℝ))
  have h46 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic10 (Countable (WithDiscreteTopology ℝ)) (∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (DiscreteTopology (WithDiscreteTopology ℝ)) fact1 fact7 h47
  exact h46

private theorem fact25 : ¬(TopologyByExample.CountableSpread (WithDiscreteTopology ℝ)) := by
  have h48 : (TopologyByExample.CountableSpread (WithDiscreteTopology ℝ)) → (∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologyByExample.CountableSpread (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.countable-spread-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h45 : ¬(TopologyByExample.CountableSpread (WithDiscreteTopology ℝ)) := propLogic4 (∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.CountableSpread (WithDiscreteTopology ℝ)) fact24 h48
  exact h45

private theorem fact26 : ¬(HereditarilyLindelofSpace (WithDiscreteTopology ℝ)) := by
  have h50 : (HereditarilyLindelofSpace (WithDiscreteTopology ℝ)) → (∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : HereditarilyLindelofSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h49 : ¬(HereditarilyLindelofSpace (WithDiscreteTopology ℝ)) := propLogic4 (∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace (WithDiscreteTopology ℝ)) fact24 h50
  exact h49

private theorem fact27 : TopologicalSpace.PseudoMetrizableSpace (WithDiscreteTopology ℝ) := by
  have h52 : (TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ)) → (TopologicalSpace.PseudoMetrizableSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.metrizable-implies-pseudometrizable» (X := X) : TopologicalSpace.PseudoMetrizableSpace (WithDiscreteTopology ℝ))
  have h51 : TopologicalSpace.PseudoMetrizableSpace (WithDiscreteTopology ℝ) := propLogic0 (TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ)) (TopologicalSpace.PseudoMetrizableSpace (WithDiscreteTopology ℝ)) fact19 h52
  exact h51

private theorem fact28 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ)) := by
  have h55 : (SigmaCompactSpace (WithDiscreteTopology ℝ)) → (LindelofSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : SigmaCompactSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.sigma-compact-implies-lindelof» (X := X) : LindelofSpace (WithDiscreteTopology ℝ))
  have h54 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ)) := propLogic4 (LindelofSpace (WithDiscreteTopology ℝ)) (SigmaCompactSpace (WithDiscreteTopology ℝ)) fact9 h55
  exact h54

private theorem fact29 : ¬(TopologyByExample.CompactTests.Hemicompact (WithDiscreteTopology ℝ)) := by
  have h56 : (TopologyByExample.CompactTests.Hemicompact (WithDiscreteTopology ℝ)) → (SigmaCompactSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologyByExample.CompactTests.Hemicompact (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.hemicompact-implies-sigma-compact» (X := X) : SigmaCompactSpace (WithDiscreteTopology ℝ))
  have h53 : ¬(TopologyByExample.CompactTests.Hemicompact (WithDiscreteTopology ℝ)) := propLogic5 (TopologyByExample.CompactTests.Hemicompact (WithDiscreteTopology ℝ)) (SigmaCompactSpace (WithDiscreteTopology ℝ)) fact28 h56
  exact h53

private theorem fact30 : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence (WithDiscreteTopology ℝ)) := by
  have h58 : (TopologyByExample.CoverGames.Wins .point .one .sequence (WithDiscreteTopology ℝ)) → (TopologyByExample.CoverGames.Wins .point .fin .sequence (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    exact («conditional_rule.rothberger-implies-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .sequence (WithDiscreteTopology ℝ))
  have h57 : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence (WithDiscreteTopology ℝ)) := propLogic4 (TopologyByExample.CoverGames.Wins .point .fin .sequence (WithDiscreteTopology ℝ)) (TopologyByExample.CoverGames.Wins .point .one .sequence (WithDiscreteTopology ℝ)) fact10 h58
  exact h57

private theorem fact31 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) := by
  have h60 : (TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) → (∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h59 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) := propLogic4 (∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) fact24 h60
  exact h59

private theorem fact32 : TopologyByExample.LocallyFiniteSpace (WithDiscreteTopology ℝ) := by
  have h63 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (TopologyByExample.LocallyFiniteSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-locally-finite» (X := X) : TopologyByExample.LocallyFiniteSpace (WithDiscreteTopology ℝ))
  have h62 : TopologyByExample.LocallyFiniteSpace (WithDiscreteTopology ℝ) := propLogic0 (DiscreteTopology (WithDiscreteTopology ℝ)) (TopologyByExample.LocallyFiniteSpace (WithDiscreteTopology ℝ)) fact1 h63
  exact h62

private theorem fact33 : TopologyByExample.LocallyCountableSpace (WithDiscreteTopology ℝ) := by
  have h64 : (TopologyByExample.LocallyFiniteSpace (WithDiscreteTopology ℝ)) → (TopologyByExample.LocallyCountableSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologyByExample.LocallyFiniteSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.locally-finite-implies-locally-countable» (X := X) : TopologyByExample.LocallyCountableSpace (WithDiscreteTopology ℝ))
  have h61 : TopologyByExample.LocallyCountableSpace (WithDiscreteTopology ℝ) := propLogic2 (TopologyByExample.LocallyCountableSpace (WithDiscreteTopology ℝ)) (TopologyByExample.LocallyFiniteSpace (WithDiscreteTopology ℝ)) fact32 h64
  exact h61

private theorem fact34 : ∃ s : Set (WithDiscreteTopology ℝ), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.SizeTwoGapResolutions.discreteReals_closedDiscreteContinuum

private theorem fact35 : T1Space (WithDiscreteTopology ℝ) := by
  have h67 : (T2Space (WithDiscreteTopology ℝ)) → (T1Space (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : T2Space (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (WithDiscreteTopology ℝ))
  have h66 : T1Space (WithDiscreteTopology ℝ) := propLogic2 (T1Space (WithDiscreteTopology ℝ)) (T2Space (WithDiscreteTopology ℝ)) fact20 h67
  exact h66

private theorem fact36 : TopologyByExample.PSpace (WithDiscreteTopology ℝ) := by
  have h69 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (TopologyByExample.PSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-p-space» (X := X) : TopologyByExample.PSpace (WithDiscreteTopology ℝ))
  have h68 : TopologyByExample.PSpace (WithDiscreteTopology ℝ) := propLogic0 (DiscreteTopology (WithDiscreteTopology ℝ)) (TopologyByExample.PSpace (WithDiscreteTopology ℝ)) fact1 h69
  exact h68

private theorem fact37 : TopologyByExample.CountableSetsClosed (WithDiscreteTopology ℝ) := by
  have h70 : (T1Space (WithDiscreteTopology ℝ)) → (TopologyByExample.PSpace (WithDiscreteTopology ℝ)) → (TopologyByExample.CountableSetsClosed (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : T1Space (WithDiscreteTopology ℝ) := h1
    let : TopologyByExample.PSpace (WithDiscreteTopology ℝ) := h2
    exact («conditional_rule.t1-p-space-implies-countable-sets-closed» (X := X) : TopologyByExample.CountableSetsClosed (WithDiscreteTopology ℝ))
  have h65 : TopologyByExample.CountableSetsClosed (WithDiscreteTopology ℝ) := propLogic9 (TopologyByExample.CountableSetsClosed (WithDiscreteTopology ℝ)) (TopologyByExample.PSpace (WithDiscreteTopology ℝ)) (T1Space (WithDiscreteTopology ℝ)) fact35 fact36 h70
  exact h65

private theorem fact38 : T0Space (WithDiscreteTopology ℝ) := by
  have h74 : (TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ)) → (T0Space (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space (WithDiscreteTopology ℝ))
  have h73 : T0Space (WithDiscreteTopology ℝ) := propLogic0 (TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ)) (T0Space (WithDiscreteTopology ℝ)) fact22 h74
  exact h73

private theorem fact39 : TotallySeparatedSpace (WithDiscreteTopology ℝ) := by
  have h75 : (ZeroDimensionalSpace (WithDiscreteTopology ℝ)) → (T0Space (WithDiscreteTopology ℝ)) → (TotallySeparatedSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : ZeroDimensionalSpace (WithDiscreteTopology ℝ) := h1
    let : T0Space (WithDiscreteTopology ℝ) := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace (WithDiscreteTopology ℝ))
  have h72 : TotallySeparatedSpace (WithDiscreteTopology ℝ) := propLogic11 (T0Space (WithDiscreteTopology ℝ)) (TotallySeparatedSpace (WithDiscreteTopology ℝ)) (ZeroDimensionalSpace (WithDiscreteTopology ℝ)) fact3 fact38 h75
  exact h72

private theorem fact40 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) := by
  have h76 : (TotallySeparatedSpace (WithDiscreteTopology ℝ)) → (TotallyDisconnectedSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TotallySeparatedSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (WithDiscreteTopology ℝ))
  have h71 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) := propLogic2 (TotallyDisconnectedSpace (WithDiscreteTopology ℝ)) (TotallySeparatedSpace (WithDiscreteTopology ℝ)) fact39 h76
  exact h71

private theorem fact41 : ¬(Subsingleton (WithDiscreteTopology ℝ)) := by
  have h79 : (Subsingleton (WithDiscreteTopology ℝ)) → (Countable (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : Subsingleton (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.countable.True» (X := X) : Countable (WithDiscreteTopology ℝ))
  have h78 : ¬(Subsingleton (WithDiscreteTopology ℝ)) := propLogic4 (Countable (WithDiscreteTopology ℝ)) (Subsingleton (WithDiscreteTopology ℝ)) fact7 h79
  exact h78

private theorem fact42 : Nontrivial (WithDiscreteTopology ℝ) := by
  have h80 : (¬(Subsingleton (WithDiscreteTopology ℝ))) → (Nontrivial (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    exact («conditional_rule.not-subsingleton-implies-nondegenerate» (X := X) (h1 := h1) : Nontrivial (WithDiscreteTopology ℝ))
  have h77 : Nontrivial (WithDiscreteTopology ℝ) := propLogic12 (Nontrivial (WithDiscreteTopology ℝ)) (Subsingleton (WithDiscreteTopology ℝ)) fact41 h80
  exact h77

private theorem fact43 : ¬(TopologyByExample.CountableHomeomorphismGroup (WithDiscreteTopology ℝ)) := by
  have h83 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (TopologyByExample.CountableHomeomorphismGroup (WithDiscreteTopology ℝ)) → (Finite (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    let : TopologyByExample.CountableHomeomorphismGroup (WithDiscreteTopology ℝ) := h2
    exact («conditional_rule.discrete-countable-homeo-implies-finite» (X := X) : Finite (WithDiscreteTopology ℝ))
  have h82 : ¬(TopologyByExample.CountableHomeomorphismGroup (WithDiscreteTopology ℝ)) := propLogic7 (TopologyByExample.CountableHomeomorphismGroup (WithDiscreteTopology ℝ)) (DiscreteTopology (WithDiscreteTopology ℝ)) (Finite (WithDiscreteTopology ℝ)) fact1 fact16 h83
  exact h82

private theorem fact44 : ¬(TopologyByExample.FiniteHomeomorphismGroup (WithDiscreteTopology ℝ)) := by
  have h84 : (TopologyByExample.FiniteHomeomorphismGroup (WithDiscreteTopology ℝ)) → (TopologyByExample.CountableHomeomorphismGroup (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.finite-homeo-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (WithDiscreteTopology ℝ))
  have h81 : ¬(TopologyByExample.FiniteHomeomorphismGroup (WithDiscreteTopology ℝ)) := propLogic4 (TopologyByExample.CountableHomeomorphismGroup (WithDiscreteTopology ℝ)) (TopologyByExample.FiniteHomeomorphismGroup (WithDiscreteTopology ℝ)) fact43 h84
  exact h81

private theorem fact45 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) := by
  have h87 : (SecondCountableTopology (WithDiscreteTopology ℝ)) → (TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ)) → (Countable (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : SecondCountableTopology (WithDiscreteTopology ℝ) := h1
    let : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) := h2
    exact («conditional_rule.scattered-second-countable-implies-countable» (X := X) : Countable (WithDiscreteTopology ℝ))
  have h86 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) := propLogic13 (Countable (WithDiscreteTopology ℝ)) (TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ)) (SecondCountableTopology (WithDiscreteTopology ℝ)) fact22 fact7 h87
  exact h86

private theorem fact46 : ¬(Finite (TopologicalSpace.Opens (WithDiscreteTopology ℝ))) := by
  have h88 : (Finite (TopologicalSpace.Opens (WithDiscreteTopology ℝ))) → (SecondCountableTopology (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    exact («conditional_rule.finitely-many-open-sets-implies-second-countable» (X := X) (h1 := h1) : SecondCountableTopology (WithDiscreteTopology ℝ))
  have h85 : ¬(Finite (TopologicalSpace.Opens (WithDiscreteTopology ℝ))) := propLogic5 (Finite (TopologicalSpace.Opens (WithDiscreteTopology ℝ))) (SecondCountableTopology (WithDiscreteTopology ℝ)) fact45 h88
  exact h85

private theorem fact47 : ¬(IndiscreteTopology (WithDiscreteTopology ℝ)) := by
  have h90 : (IndiscreteTopology (WithDiscreteTopology ℝ)) → (CompactSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : IndiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.indiscrete-implies-compact» (X := X) : CompactSpace (WithDiscreteTopology ℝ))
  have h89 : ¬(IndiscreteTopology (WithDiscreteTopology ℝ)) := propLogic4 (CompactSpace (WithDiscreteTopology ℝ)) (IndiscreteTopology (WithDiscreteTopology ℝ)) fact17 h90
  exact h89

private theorem fact48 : ¬(∀ s : Set (WithDiscreteTopology ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  have h92 : (∀ s : Set (WithDiscreteTopology ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    exact («conditional_rule.limit-point-compact-implies-countable-extent» (X := X) (h1 := h1) : ∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  have h91 : ¬(∀ s : Set (WithDiscreteTopology ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s)) := propLogic4 (∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (∀ s : Set (WithDiscreteTopology ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s)) fact8 h92
  exact h91

private theorem fact49 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) := by
  have h95 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (PreconnectedSpace (WithDiscreteTopology ℝ)) → (Subsingleton (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    let : PreconnectedSpace (WithDiscreteTopology ℝ) := h2
    exact («conditional_rule.discrete-connected-implies-subsingleton» (X := X) : Subsingleton (WithDiscreteTopology ℝ))
  have h94 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) := propLogic7 (PreconnectedSpace (WithDiscreteTopology ℝ)) (DiscreteTopology (WithDiscreteTopology ℝ)) (Subsingleton (WithDiscreteTopology ℝ)) fact1 fact41 h95
  exact h94

private theorem fact50 : ¬(TopologyByExample.StronglyConnectedSpace (WithDiscreteTopology ℝ)) := by
  have h96 : (TopologyByExample.StronglyConnectedSpace (WithDiscreteTopology ℝ)) → (PreconnectedSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (WithDiscreteTopology ℝ))
  have h93 : ¬(TopologyByExample.StronglyConnectedSpace (WithDiscreteTopology ℝ)) := propLogic4 (PreconnectedSpace (WithDiscreteTopology ℝ)) (TopologyByExample.StronglyConnectedSpace (WithDiscreteTopology ℝ)) fact49 h96
  exact h93

private theorem fact51 : TopologyByExample.CWComplexSpace (WithDiscreteTopology ℝ) := by
  have h98 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (TopologyByExample.CWComplexSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-cw-complex» (X := X) : TopologyByExample.CWComplexSpace (WithDiscreteTopology ℝ))
  have h97 : TopologyByExample.CWComplexSpace (WithDiscreteTopology ℝ) := propLogic2 (TopologyByExample.CWComplexSpace (WithDiscreteTopology ℝ)) (DiscreteTopology (WithDiscreteTopology ℝ)) fact1 h98
  exact h97

private theorem fact52 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) := by
  have h101 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-completely-metrizable» (X := X) : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ))
  have h100 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) := propLogic2 (TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ)) (DiscreteTopology (WithDiscreteTopology ℝ)) fact1 h101
  exact h100

private theorem fact53 : TopologyByExample.DieudonneCompleteSpace (WithDiscreteTopology ℝ) := by
  have h102 : (TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ)) → (TopologyByExample.DieudonneCompleteSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := X) : TopologyByExample.DieudonneCompleteSpace (WithDiscreteTopology ℝ))
  have h99 : TopologyByExample.DieudonneCompleteSpace (WithDiscreteTopology ℝ) := propLogic0 (TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ)) (TopologyByExample.DieudonneCompleteSpace (WithDiscreteTopology ℝ)) fact52 h102
  exact h99

private theorem fact54 : TopologyByExample.FiniteCantorBendixsonRankSpace (WithDiscreteTopology ℝ) := by
  have h104 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (TopologyByExample.FiniteCantorBendixsonRankSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := X) : TopologyByExample.FiniteCantorBendixsonRankSpace (WithDiscreteTopology ℝ))
  have h103 : TopologyByExample.FiniteCantorBendixsonRankSpace (WithDiscreteTopology ℝ) := propLogic0 (DiscreteTopology (WithDiscreteTopology ℝ)) (TopologyByExample.FiniteCantorBendixsonRankSpace (WithDiscreteTopology ℝ)) fact1 h104
  exact h103

private theorem fact55 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ) ∧ WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ)) := by
  have h106 : (SigmaCompactSpace (WithDiscreteTopology ℝ) ∧ WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ)) → (SigmaCompactSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    exact («conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := X) (h1 := h1) : SigmaCompactSpace (WithDiscreteTopology ℝ))
  have h105 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ) ∧ WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ)) := propLogic4 (SigmaCompactSpace (WithDiscreteTopology ℝ)) (SigmaCompactSpace (WithDiscreteTopology ℝ) ∧ WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ)) fact28 h106
  exact h105

private theorem fact56 : TopologyByExample.LocallyInjectivelyPathConnectedSpace (WithDiscreteTopology ℝ) := by
  have h110 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyInjectivelyPathConnectedSpace (WithDiscreteTopology ℝ))
  have h109 : TopologyByExample.LocallyInjectivelyPathConnectedSpace (WithDiscreteTopology ℝ) := propLogic0 (DiscreteTopology (WithDiscreteTopology ℝ)) (TopologyByExample.LocallyInjectivelyPathConnectedSpace (WithDiscreteTopology ℝ)) fact1 h110
  exact h109

private theorem fact57 : LocallyPathConnectedSpace (WithDiscreteTopology ℝ) := by
  have h111 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace (WithDiscreteTopology ℝ)) → (LocallyPathConnectedSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (WithDiscreteTopology ℝ))
  have h108 : LocallyPathConnectedSpace (WithDiscreteTopology ℝ) := propLogic0 (TopologyByExample.LocallyInjectivelyPathConnectedSpace (WithDiscreteTopology ℝ)) (LocallyPathConnectedSpace (WithDiscreteTopology ℝ)) fact56 h111
  exact h108

private theorem fact58 : TopologyByExample.LocalHomotopy.OpenPathComponents ((WithDiscreteTopology ℝ)) := by
  have h112 : (LocallyPathConnectedSpace (WithDiscreteTopology ℝ)) → (TopologyByExample.LocalHomotopy.OpenPathComponents ((WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : LocallyPathConnectedSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.locally-path-connected-implies-open-path-components» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents ((WithDiscreteTopology ℝ)))
  have h107 : TopologyByExample.LocalHomotopy.OpenPathComponents ((WithDiscreteTopology ℝ)) := propLogic0 (LocallyPathConnectedSpace (WithDiscreteTopology ℝ)) (TopologyByExample.LocalHomotopy.OpenPathComponents ((WithDiscreteTopology ℝ))) fact57 h112
  exact h107

private theorem fact59 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) := by
  have h114 : (TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) → (PreconnectedSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (WithDiscreteTopology ℝ))
  have h113 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) := propLogic4 (PreconnectedSpace (WithDiscreteTopology ℝ)) (TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) fact49 h114
  exact h113

private theorem fact60 : TopologyByExample.PartitionTopologySpace (WithDiscreteTopology ℝ) := by
  have h116 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (TopologyByExample.PartitionTopologySpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-partition-topology» (X := X) : TopologyByExample.PartitionTopologySpace (WithDiscreteTopology ℝ))
  have h115 : TopologyByExample.PartitionTopologySpace (WithDiscreteTopology ℝ) := propLogic0 (DiscreteTopology (WithDiscreteTopology ℝ)) (TopologyByExample.PartitionTopologySpace (WithDiscreteTopology ℝ)) fact1 h116
  exact h115

private theorem fact61 : TopologyByExample.SigmaLocallyFiniteBase (WithDiscreteTopology ℝ) := by
  have h119 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (TopologyByExample.SigmaLocallyFiniteBase (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-sigma-locally-finite-base» (X := X) : TopologyByExample.SigmaLocallyFiniteBase (WithDiscreteTopology ℝ))
  have h118 : TopologyByExample.SigmaLocallyFiniteBase (WithDiscreteTopology ℝ) := propLogic0 (DiscreteTopology (WithDiscreteTopology ℝ)) (TopologyByExample.SigmaLocallyFiniteBase (WithDiscreteTopology ℝ)) fact1 h119
  exact h118

private theorem fact62 : ¬(TopologyByExample.WeaklyLindelofSpace (WithDiscreteTopology ℝ)) := by
  have h120 : (TopologyByExample.WeaklyLindelofSpace (WithDiscreteTopology ℝ)) → (TopologyByExample.SigmaLocallyFiniteBase (WithDiscreteTopology ℝ)) → (SecondCountableTopology (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : TopologyByExample.WeaklyLindelofSpace (WithDiscreteTopology ℝ) := h1
    let : TopologyByExample.SigmaLocallyFiniteBase (WithDiscreteTopology ℝ) := h2
    exact («conditional_rule.weakly-lindelof-sigma-locally-finite-base-implies-second-countable» (X := X) : SecondCountableTopology (WithDiscreteTopology ℝ))
  have h117 : ¬(TopologyByExample.WeaklyLindelofSpace (WithDiscreteTopology ℝ)) := propLogic13 (SecondCountableTopology (WithDiscreteTopology ℝ)) (TopologyByExample.SigmaLocallyFiniteBase (WithDiscreteTopology ℝ)) (TopologyByExample.WeaklyLindelofSpace (WithDiscreteTopology ℝ)) fact61 fact45 h120
  exact h117

private theorem fact63 : PerfectlyNormalSpace (WithDiscreteTopology ℝ) := by
  have h122 : (TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ)) → (PerfectlyNormalSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (WithDiscreteTopology ℝ))
  have h121 : PerfectlyNormalSpace (WithDiscreteTopology ℝ) := propLogic0 (TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ)) (PerfectlyNormalSpace (WithDiscreteTopology ℝ)) fact19 h122
  exact h121

private theorem fact64 : ¬(TopologyByExample.CoverGames.SigmaRelative (WithDiscreteTopology ℝ)) := by
  have h124 : (TopologyByExample.CoverGames.SigmaRelative (WithDiscreteTopology ℝ)) → (TopologyByExample.CoverGames.Wins .point .fin .current (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologyByExample.CoverGames.SigmaRelative (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.sigma-relatively-compact-implies-markov-menger» (X := X) : TopologyByExample.CoverGames.Wins .point .fin .current (WithDiscreteTopology ℝ))
  have h123 : ¬(TopologyByExample.CoverGames.SigmaRelative (WithDiscreteTopology ℝ)) := propLogic4 (TopologyByExample.CoverGames.Wins .point .fin .current (WithDiscreteTopology ℝ)) (TopologyByExample.CoverGames.SigmaRelative (WithDiscreteTopology ℝ)) fact13 h124
  exact h123

private theorem fact65 : ¬(TopologyByExample.AbelianHomeomorphismGroup (WithDiscreteTopology ℝ)) := by
  have h126 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (TopologyByExample.AbelianHomeomorphismGroup (WithDiscreteTopology ℝ)) → (Finite (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (WithDiscreteTopology ℝ) := h2
    exact («conditional_rule.discrete-abelian-homeo-implies-finite» (X := X) : Finite (WithDiscreteTopology ℝ))
  have h125 : ¬(TopologyByExample.AbelianHomeomorphismGroup (WithDiscreteTopology ℝ)) := propLogic7 (TopologyByExample.AbelianHomeomorphismGroup (WithDiscreteTopology ℝ)) (DiscreteTopology (WithDiscreteTopology ℝ)) (Finite (WithDiscreteTopology ℝ)) fact1 fact16 h126
  exact h125

private theorem fact66 : ¬(CompactSpace (WithDiscreteTopology ℝ) ∧ T2Space (WithDiscreteTopology ℝ) ∧ PreconnectedSpace (WithDiscreteTopology ℝ)) := by
  have h128 : (CompactSpace (WithDiscreteTopology ℝ) ∧ T2Space (WithDiscreteTopology ℝ) ∧ PreconnectedSpace (WithDiscreteTopology ℝ)) → (CompactSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    exact («conditional_rule.continuum-space-implies-compact» (X := X) (h1 := h1) : CompactSpace (WithDiscreteTopology ℝ))
  have h127 : ¬(CompactSpace (WithDiscreteTopology ℝ) ∧ T2Space (WithDiscreteTopology ℝ) ∧ PreconnectedSpace (WithDiscreteTopology ℝ)) := propLogic4 (CompactSpace (WithDiscreteTopology ℝ)) (CompactSpace (WithDiscreteTopology ℝ) ∧ T2Space (WithDiscreteTopology ℝ) ∧ PreconnectedSpace (WithDiscreteTopology ℝ)) fact17 h128
  exact h127

private theorem fact67 : ¬(TopologyByExample.CountablePiWeight (WithDiscreteTopology ℝ)) := by
  have h130 : (TopologyByExample.CountablePiWeight (WithDiscreteTopology ℝ)) → (TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologyByExample.CountablePiWeight (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.countable-pi-weight-implies-separable» (X := X) : TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ))
  have h129 : ¬(TopologyByExample.CountablePiWeight (WithDiscreteTopology ℝ)) := propLogic5 (TopologyByExample.CountablePiWeight (WithDiscreteTopology ℝ)) (TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) fact31 h130
  exact h129

private theorem fact68 : TopologyByExample.GDeltaSpace (WithDiscreteTopology ℝ) := by
  have h132 : (PerfectlyNormalSpace (WithDiscreteTopology ℝ)) → (TopologyByExample.GDeltaSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : PerfectlyNormalSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.perfectly-normal-implies-gdelta-space» (X := X) : TopologyByExample.GDeltaSpace (WithDiscreteTopology ℝ))
  have h131 : TopologyByExample.GDeltaSpace (WithDiscreteTopology ℝ) := propLogic2 (TopologyByExample.GDeltaSpace (WithDiscreteTopology ℝ)) (PerfectlyNormalSpace (WithDiscreteTopology ℝ)) fact63 h132
  exact h131

private theorem fact69 : TopologyByExample.FSpace (WithDiscreteTopology ℝ) := by
  have h135 : (ExtremallyDisconnected (WithDiscreteTopology ℝ)) → (TopologyByExample.FSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : ExtremallyDisconnected (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.extremally-disconnected-implies-f-space» (X := X) : TopologyByExample.FSpace (WithDiscreteTopology ℝ))
  have h134 : TopologyByExample.FSpace (WithDiscreteTopology ℝ) := propLogic0 (ExtremallyDisconnected (WithDiscreteTopology ℝ)) (TopologyByExample.FSpace (WithDiscreteTopology ℝ)) fact5 h135
  exact h134

private theorem fact70 : CompletelyRegularSpace (WithDiscreteTopology ℝ) := by
  have h137 : (TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ)) → (CompletelyRegularSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (WithDiscreteTopology ℝ))
  have h136 : CompletelyRegularSpace (WithDiscreteTopology ℝ) := propLogic0 (TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ)) (CompletelyRegularSpace (WithDiscreteTopology ℝ)) fact0 h137
  exact h136

private theorem fact71 : ¬(TopologyByExample.HasNontrivialConvergentSequence (WithDiscreteTopology ℝ)) := by
  have h138 : (TopologyByExample.FSpace (WithDiscreteTopology ℝ)) → (CompletelyRegularSpace (WithDiscreteTopology ℝ)) → (T2Space (WithDiscreteTopology ℝ)) → (¬(TopologyByExample.HasNontrivialConvergentSequence (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2 h3
    let : TopologyByExample.FSpace (WithDiscreteTopology ℝ) := h1
    let : CompletelyRegularSpace (WithDiscreteTopology ℝ) := h2
    let : T2Space (WithDiscreteTopology ℝ) := h3
    exact («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := X) : ¬(TopologyByExample.HasNontrivialConvergentSequence (WithDiscreteTopology ℝ)))
  have h133 : ¬(TopologyByExample.HasNontrivialConvergentSequence (WithDiscreteTopology ℝ)) := propLogic14 (CompletelyRegularSpace (WithDiscreteTopology ℝ)) (TopologyByExample.FSpace (WithDiscreteTopology ℝ)) (TopologyByExample.HasNontrivialConvergentSequence (WithDiscreteTopology ℝ)) (T2Space (WithDiscreteTopology ℝ)) fact69 fact70 fact20 h138
  exact h133

private theorem fact72 : ¬(TopologyByExample.HereditarilySeparableSpace (WithDiscreteTopology ℝ)) := by
  have h140 : (TopologyByExample.HereditarilySeparableSpace (WithDiscreteTopology ℝ)) → (∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologyByExample.HereditarilySeparableSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.hereditarily-separable-implies-countable-extent» (X := X) : ∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  have h139 : ¬(TopologyByExample.HereditarilySeparableSpace (WithDiscreteTopology ℝ)) := propLogic4 (∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (TopologyByExample.HereditarilySeparableSpace (WithDiscreteTopology ℝ)) fact8 h140
  exact h139

private theorem fact73 : ∃ o : LinearOrder (WithDiscreteTopology ℝ), @OrderTopology (WithDiscreteTopology ℝ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h143 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (∃ o : LinearOrder (WithDiscreteTopology ℝ), @OrderTopology (WithDiscreteTopology ℝ) _ o.toPreorder) := by
      clear * -
      let X : Type _ := WithDiscreteTopology ℝ
      intro h1
      let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (WithDiscreteTopology ℝ), @OrderTopology (WithDiscreteTopology ℝ) _ o.toPreorder)
    have h142 : ∃ o : LinearOrder (WithDiscreteTopology ℝ), @OrderTopology (WithDiscreteTopology ℝ) _ o.toPreorder := propLogic0 (DiscreteTopology (WithDiscreteTopology ℝ)) (∃ o : LinearOrder (WithDiscreteTopology ℝ), @OrderTopology (WithDiscreteTopology ℝ) _ o.toPreorder) fact1 h143
    exact h142

private theorem fact74 : TopologyByExample.LocallyOrderableSpace (WithDiscreteTopology ℝ) := by
  first
  | infer_instance
  |
    have h144 : (∃ o : LinearOrder (WithDiscreteTopology ℝ), @OrderTopology (WithDiscreteTopology ℝ) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (WithDiscreteTopology ℝ)) := by
      clear * -
      let X : Type _ := WithDiscreteTopology ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (WithDiscreteTopology ℝ))
      | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (WithDiscreteTopology ℝ))
    have h141 : TopologyByExample.LocallyOrderableSpace (WithDiscreteTopology ℝ) := propLogic0 (∃ o : LinearOrder (WithDiscreteTopology ℝ), @OrderTopology (WithDiscreteTopology ℝ) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (WithDiscreteTopology ℝ)) fact73 h144
    exact h141

private theorem fact75 : ¬(TopologyByExample.RigidSpace (WithDiscreteTopology ℝ)) := by
  have h146 : (TopologyByExample.RigidSpace (WithDiscreteTopology ℝ)) → (TopologyByExample.AbelianHomeomorphismGroup (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologyByExample.RigidSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (WithDiscreteTopology ℝ))
  have h145 : ¬(TopologyByExample.RigidSpace (WithDiscreteTopology ℝ)) := propLogic4 (TopologyByExample.AbelianHomeomorphismGroup (WithDiscreteTopology ℝ)) (TopologyByExample.RigidSpace (WithDiscreteTopology ℝ)) fact65 h146
  exact h145

private theorem fact76 : CompactSpace TopologyByExample.MultiFan := TopologyByExample.MultiFan.instCompactSpace

private theorem fact77 : TopologyByExample.ScatteredSpace TopologyByExample.MultiFan := TopologyByExample.MediumCluster3MainClosures.multiFan_scatteredSpace

private theorem fact78 : T1Space TopologyByExample.MultiFan := TopologyByExample.MultiFan.instT1Space

private theorem fact79 : TotallyDisconnectedSpace TopologyByExample.MultiFan := by
  have h149 : (TopologyByExample.ScatteredSpace TopologyByExample.MultiFan) → (T1Space TopologyByExample.MultiFan) → (TotallyDisconnectedSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.MultiFan := h1
    let : T1Space TopologyByExample.MultiFan := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.MultiFan)
  have h148 : TotallyDisconnectedSpace TopologyByExample.MultiFan := propLogic15 (TopologyByExample.ScatteredSpace TopologyByExample.MultiFan) (T1Space TopologyByExample.MultiFan) (TotallyDisconnectedSpace TopologyByExample.MultiFan) fact77 fact78 h149
  exact h148

private theorem fact80 : ¬(TopologyByExample.CoherentSpace TopologyByExample.MultiFan) := TopologyByExample.MultiFan.not_coherentSpace

private theorem fact81 : ¬(TopologyByExample.KCSpace TopologyByExample.MultiFan) := by
  have h153 : (TopologyByExample.KCSpace TopologyByExample.MultiFan) → (TopologyByExample.CoherentSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : TopologyByExample.KCSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.kc-implies-coherent» (X := X) : TopologyByExample.CoherentSpace TopologyByExample.MultiFan)
  have h152 : ¬(TopologyByExample.KCSpace TopologyByExample.MultiFan) := propLogic4 (TopologyByExample.CoherentSpace TopologyByExample.MultiFan) (TopologyByExample.KCSpace TopologyByExample.MultiFan) fact80 h153
  exact h152

private theorem fact82 : ¬(T2Space TopologyByExample.MultiFan) := by
  have h154 : (T2Space TopologyByExample.MultiFan) → (TopologyByExample.KCSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : T2Space TopologyByExample.MultiFan := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace TopologyByExample.MultiFan)
  have h151 : ¬(T2Space TopologyByExample.MultiFan) := propLogic4 (TopologyByExample.KCSpace TopologyByExample.MultiFan) (T2Space TopologyByExample.MultiFan) fact81 h154
  exact h151

private theorem fact83 : ¬(TotallySeparatedSpace TopologyByExample.MultiFan) := by
  have h155 : (TotallySeparatedSpace TopologyByExample.MultiFan) → (T2Space TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : TotallySeparatedSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space TopologyByExample.MultiFan)
  have h150 : ¬(TotallySeparatedSpace TopologyByExample.MultiFan) := propLogic4 (T2Space TopologyByExample.MultiFan) (TotallySeparatedSpace TopologyByExample.MultiFan) fact82 h155
  exact h150

private theorem fact84 : ¬(TopologyByExample.ConnectedQuasicomponents TopologyByExample.MultiFan) := by
  have h156 : (TotallyDisconnectedSpace TopologyByExample.MultiFan) → (TopologyByExample.ConnectedQuasicomponents TopologyByExample.MultiFan) → (TotallySeparatedSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2
    let : TotallyDisconnectedSpace TopologyByExample.MultiFan := h1
    let : TopologyByExample.ConnectedQuasicomponents TopologyByExample.MultiFan := h2
    exact («conditional_rule.totally-disconnected-connected-quasicomponents-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.MultiFan)
  have h147 : ¬(TopologyByExample.ConnectedQuasicomponents TopologyByExample.MultiFan) := propLogic7 (TopologyByExample.ConnectedQuasicomponents TopologyByExample.MultiFan) (TotallyDisconnectedSpace TopologyByExample.MultiFan) (TotallySeparatedSpace TopologyByExample.MultiFan) fact79 fact83 h156
  exact h147

private theorem fact85 : Countable TopologyByExample.MultiFan := TopologyByExample.MultiFan.countable

private theorem fact86 : FirstCountableTopology TopologyByExample.MultiFan := TopologyByExample.MultiFan.instFirstCountableTopology

private theorem fact87 : TopologyByExample.Develop.Developable TopologyByExample.MultiFan := by
  have h158 : (Countable TopologyByExample.MultiFan) → (FirstCountableTopology TopologyByExample.MultiFan) → (T1Space TopologyByExample.MultiFan) → (TopologyByExample.Develop.Developable TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2 h3
    let : Countable TopologyByExample.MultiFan := h1
    let : FirstCountableTopology TopologyByExample.MultiFan := h2
    let : T1Space TopologyByExample.MultiFan := h3
    exact («conditional_rule.countable-first-countable-t1-implies-developable» (X := X) : TopologyByExample.Develop.Developable TopologyByExample.MultiFan)
  have h157 : TopologyByExample.Develop.Developable TopologyByExample.MultiFan := propLogic16 (Countable TopologyByExample.MultiFan) (TopologyByExample.Develop.Developable TopologyByExample.MultiFan) (FirstCountableTopology TopologyByExample.MultiFan) (T1Space TopologyByExample.MultiFan) fact85 fact86 fact78 h158
  exact h157

private theorem fact88 : T0Space TopologyByExample.MultiFan := by
  have h161 : (T1Space TopologyByExample.MultiFan) → (T0Space TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : T1Space TopologyByExample.MultiFan := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.MultiFan)
  have h160 : T0Space TopologyByExample.MultiFan := propLogic2 (T0Space TopologyByExample.MultiFan) (T1Space TopologyByExample.MultiFan) fact78 h161
  exact h160

private theorem fact89 : ¬(R1Space TopologyByExample.MultiFan) := by
  have h162 : (R1Space TopologyByExample.MultiFan) → (T0Space TopologyByExample.MultiFan) → (T2Space TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2
    let : R1Space TopologyByExample.MultiFan := h1
    let : T0Space TopologyByExample.MultiFan := h2
    exact («conditional_rule.r1-t0-implies-t2» (X := X) : T2Space TopologyByExample.MultiFan)
  have h159 : ¬(R1Space TopologyByExample.MultiFan) := propLogic17 (R1Space TopologyByExample.MultiFan) (T0Space TopologyByExample.MultiFan) (T2Space TopologyByExample.MultiFan) fact88 fact82 h162
  exact h159

private theorem fact90 : IsGδ (Set.diagonal TopologyByExample.MultiFan) := by
  have h164 : (Countable TopologyByExample.MultiFan) → (T1Space TopologyByExample.MultiFan) → (IsGδ (Set.diagonal TopologyByExample.MultiFan)) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2
    let : Countable TopologyByExample.MultiFan := h1
    let : T1Space TopologyByExample.MultiFan := h2
    exact («conditional_rule.countable-t1-implies-gdelta-diagonal» (X := X) : IsGδ (Set.diagonal TopologyByExample.MultiFan))
  have h163 : IsGδ (Set.diagonal TopologyByExample.MultiFan) := propLogic8 (Countable TopologyByExample.MultiFan) (IsGδ (Set.diagonal TopologyByExample.MultiFan)) (T1Space TopologyByExample.MultiFan) fact85 fact78 h164
  exact h163

private theorem fact91 : ∀ x : TopologyByExample.MultiFan, IsGδ ({x} : Set TopologyByExample.MultiFan) := by
  have h166 : (FirstCountableTopology TopologyByExample.MultiFan) → (T1Space TopologyByExample.MultiFan) → (∀ x : TopologyByExample.MultiFan, IsGδ ({x} : Set TopologyByExample.MultiFan)) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2
    let : FirstCountableTopology TopologyByExample.MultiFan := h1
    let : T1Space TopologyByExample.MultiFan := h2
    exact («conditional_rule.first-countable-t1-implies-gdelta-points» (X := X) : ∀ x : TopologyByExample.MultiFan, IsGδ ({x} : Set TopologyByExample.MultiFan))
  have h165 : ∀ x : TopologyByExample.MultiFan, IsGδ ({x} : Set TopologyByExample.MultiFan) := propLogic8 (FirstCountableTopology TopologyByExample.MultiFan) (∀ x : TopologyByExample.MultiFan, IsGδ ({x} : Set TopologyByExample.MultiFan)) (T1Space TopologyByExample.MultiFan) fact86 fact78 h166
  exact h165

private theorem fact92 : ¬(TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.MultiFan) := by
  have h168 : (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.MultiFan) → (TopologyByExample.KCSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.MultiFan := h1
    exact («conditional_rule.k1-hausdorff-implies-kc-space» (X := X) : TopologyByExample.KCSpace TopologyByExample.MultiFan)
  have h167 : ¬(TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.MultiFan) := propLogic5 (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.MultiFan) (TopologyByExample.KCSpace TopologyByExample.MultiFan) fact81 h168
  exact h167

private theorem fact93 : WeaklyLocallyCompactSpace TopologyByExample.MultiFan := by
  have h171 : (CompactSpace TopologyByExample.MultiFan) → (WeaklyLocallyCompactSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : CompactSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.MultiFan)
  have h170 : WeaklyLocallyCompactSpace TopologyByExample.MultiFan := propLogic0 (CompactSpace TopologyByExample.MultiFan) (WeaklyLocallyCompactSpace TopologyByExample.MultiFan) fact76 h171
  exact h170

private theorem fact94 : SigmaCompactSpace TopologyByExample.MultiFan := by
  have h173 : (CompactSpace TopologyByExample.MultiFan) → (SigmaCompactSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : CompactSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.compact-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.MultiFan)
  have h172 : SigmaCompactSpace TopologyByExample.MultiFan := propLogic0 (CompactSpace TopologyByExample.MultiFan) (SigmaCompactSpace TopologyByExample.MultiFan) fact76 h173
  exact h172

private theorem fact95 : TopologyByExample.CompactTests.Hemicompact TopologyByExample.MultiFan := by
  have h174 : (WeaklyLocallyCompactSpace TopologyByExample.MultiFan) → (SigmaCompactSpace TopologyByExample.MultiFan) → (TopologyByExample.CompactTests.Hemicompact TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2
    let : WeaklyLocallyCompactSpace TopologyByExample.MultiFan := h1
    let : SigmaCompactSpace TopologyByExample.MultiFan := h2
    exact («conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X := X) : TopologyByExample.CompactTests.Hemicompact TopologyByExample.MultiFan)
  have h169 : TopologyByExample.CompactTests.Hemicompact TopologyByExample.MultiFan := propLogic9 (TopologyByExample.CompactTests.Hemicompact TopologyByExample.MultiFan) (SigmaCompactSpace TopologyByExample.MultiFan) (WeaklyLocallyCompactSpace TopologyByExample.MultiFan) fact93 fact94 h174
  exact h169

private theorem fact96 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.MultiFan) := TopologyByExample.MediumCluster3MainClosures.multiFan_not_semiregularSpace

private theorem fact97 : ¬(RegularSpace TopologyByExample.MultiFan) := by
  have h178 : (RegularSpace TopologyByExample.MultiFan) → (TopologyByExample.SemiregularSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : RegularSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.regular-implies-semiregular» (X := X) : TopologyByExample.SemiregularSpace TopologyByExample.MultiFan)
  have h177 : ¬(RegularSpace TopologyByExample.MultiFan) := propLogic5 (RegularSpace TopologyByExample.MultiFan) (TopologyByExample.SemiregularSpace TopologyByExample.MultiFan) fact96 h178
  exact h177

private theorem fact98 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.MultiFan) := by
  have h179 : (T1Space TopologyByExample.MultiFan) → (TopologyByExample.PseudonormalSpace TopologyByExample.MultiFan) → (RegularSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2
    let : T1Space TopologyByExample.MultiFan := h1
    let : TopologyByExample.PseudonormalSpace TopologyByExample.MultiFan := h2
    exact («conditional_rule.t1-pseudonormal-implies-regular» (X := X) : RegularSpace TopologyByExample.MultiFan)
  have h176 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.MultiFan) := propLogic18 (TopologyByExample.PseudonormalSpace TopologyByExample.MultiFan) (RegularSpace TopologyByExample.MultiFan) (T1Space TopologyByExample.MultiFan) fact78 fact97 h179
  exact h176

private theorem fact99 : ¬(NormalSpace TopologyByExample.MultiFan) := by
  have h180 : (NormalSpace TopologyByExample.MultiFan) → (TopologyByExample.PseudonormalSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : NormalSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.normal-implies-pseudonormal» (X := X) : TopologyByExample.PseudonormalSpace TopologyByExample.MultiFan)
  have h175 : ¬(NormalSpace TopologyByExample.MultiFan) := propLogic5 (NormalSpace TopologyByExample.MultiFan) (TopologyByExample.PseudonormalSpace TopologyByExample.MultiFan) fact98 h180
  exact h175

private theorem fact100 : TopologyByExample.CompactTests.KOmega false TopologyByExample.MultiFan := by
  have h182 : (CompactSpace TopologyByExample.MultiFan) → (TopologyByExample.CompactTests.KOmega false TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : CompactSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.compact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false TopologyByExample.MultiFan)
  have h181 : TopologyByExample.CompactTests.KOmega false TopologyByExample.MultiFan := propLogic0 (CompactSpace TopologyByExample.MultiFan) (TopologyByExample.CompactTests.KOmega false TopologyByExample.MultiFan) fact76 h182
  exact h181

private theorem fact101 : ¬(TopologyByExample.ShrinkingSpace TopologyByExample.MultiFan) := by
  have h184 : (TopologyByExample.ShrinkingSpace TopologyByExample.MultiFan) → (NormalSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : TopologyByExample.ShrinkingSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.shrinking-implies-normal» (X := X) : NormalSpace TopologyByExample.MultiFan)
  have h183 : ¬(TopologyByExample.ShrinkingSpace TopologyByExample.MultiFan) := propLogic4 (NormalSpace TopologyByExample.MultiFan) (TopologyByExample.ShrinkingSpace TopologyByExample.MultiFan) fact99 h184
  exact h183

private theorem fact102 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MultiFan) := by
  have h186 : (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MultiFan) → (NormalSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.weakly-infinite-dimensional-implies-normal» (X := X) : NormalSpace TopologyByExample.MultiFan)
  have h185 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MultiFan) := propLogic4 (NormalSpace TopologyByExample.MultiFan) (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MultiFan) fact99 h186
  exact h185

private theorem fact103 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MultiFan) := by
  have h190 : (TopologicalSpace.MetrizableSpace TopologyByExample.MultiFan) → (RegularSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace TopologyByExample.MultiFan)
  have h189 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MultiFan) := propLogic5 (TopologicalSpace.MetrizableSpace TopologyByExample.MultiFan) (RegularSpace TopologyByExample.MultiFan) fact97 h190
  exact h189

private theorem fact104 : ¬(TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MultiFan) := by
  have h191 : (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MultiFan) → (T1Space TopologyByExample.MultiFan) → (TopologyByExample.Develop.Developable TopologyByExample.MultiFan) → (TopologicalSpace.MetrizableSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2 h3
    let : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MultiFan := h1
    let : T1Space TopologyByExample.MultiFan := h2
    let : TopologyByExample.Develop.Developable TopologyByExample.MultiFan := h3
    exact («conditional_rule.collectionwise-normal-t1-developable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.MultiFan)
  have h188 : ¬(TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MultiFan) := propLogic19 (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MultiFan) (TopologyByExample.Develop.Developable TopologyByExample.MultiFan) (TopologicalSpace.MetrizableSpace TopologyByExample.MultiFan) (T1Space TopologyByExample.MultiFan) fact78 fact87 fact103 h191
  exact h188

private theorem fact105 : ¬(TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.MultiFan) := by
  have h192 : (TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.MultiFan) → (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.strongly-collectionwise-normal-implies-collectionwise-normal» (X := X) : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MultiFan)
  have h187 : ¬(TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.MultiFan) := propLogic4 (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MultiFan) (TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.MultiFan) fact104 h192
  exact h187

private theorem fact106 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MultiFan := by
  have h194 : (Countable TopologyByExample.MultiFan) → (T1Space TopologyByExample.MultiFan) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2
    let : Countable TopologyByExample.MultiFan := h1
    let : T1Space TopologyByExample.MultiFan := h2
    exact («conditional_rule.countable-t1-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MultiFan)
  have h193 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MultiFan := propLogic15 (Countable TopologyByExample.MultiFan) (T1Space TopologyByExample.MultiFan) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MultiFan) fact85 fact78 h194
  exact h193

private theorem fact107 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MultiFan) := by
  have h196 : (FirstCountableTopology TopologyByExample.MultiFan) → (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MultiFan) → (T2Space TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2
    let : FirstCountableTopology TopologyByExample.MultiFan := h1
    let : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MultiFan := h2
    exact («conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := X) : T2Space TopologyByExample.MultiFan)
  have h195 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MultiFan) := propLogic20 (FirstCountableTopology TopologyByExample.MultiFan) (T2Space TopologyByExample.MultiFan) (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MultiFan) fact86 fact82 h196
  exact h195

private theorem fact108 : TopologyByExample.PunctiformSpace TopologyByExample.MultiFan := by
  have h198 : (TotallyDisconnectedSpace TopologyByExample.MultiFan) → (TopologyByExample.PunctiformSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.totally-disconnected-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace TopologyByExample.MultiFan)
  have h197 : TopologyByExample.PunctiformSpace TopologyByExample.MultiFan := propLogic2 (TopologyByExample.PunctiformSpace TopologyByExample.MultiFan) (TotallyDisconnectedSpace TopologyByExample.MultiFan) fact79 h198
  exact h197

private theorem fact109 : ¬(CompletelyNormalSpace TopologyByExample.MultiFan) := by
  have h200 : (CompletelyNormalSpace TopologyByExample.MultiFan) → (NormalSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : CompletelyNormalSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace TopologyByExample.MultiFan)
  have h199 : ¬(CompletelyNormalSpace TopologyByExample.MultiFan) := propLogic5 (CompletelyNormalSpace TopologyByExample.MultiFan) (NormalSpace TopologyByExample.MultiFan) fact99 h200
  exact h199

private theorem fact110 : R0Space TopologyByExample.MultiFan := by
  have h203 : (T1Space TopologyByExample.MultiFan) → (R0Space TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : T1Space TopologyByExample.MultiFan := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space TopologyByExample.MultiFan)
  have h202 : R0Space TopologyByExample.MultiFan := propLogic2 (R0Space TopologyByExample.MultiFan) (T1Space TopologyByExample.MultiFan) fact78 h203
  exact h202

private theorem fact111 : TopologyByExample.GDeltaSpace TopologyByExample.MultiFan := by
  have h204 : (Countable TopologyByExample.MultiFan) → (R0Space TopologyByExample.MultiFan) → (TopologyByExample.GDeltaSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2
    let : Countable TopologyByExample.MultiFan := h1
    let : R0Space TopologyByExample.MultiFan := h2
    exact («conditional_rule.countable-r0-implies-gdelta-space» (X := X) : TopologyByExample.GDeltaSpace TopologyByExample.MultiFan)
  have h201 : TopologyByExample.GDeltaSpace TopologyByExample.MultiFan := propLogic8 (Countable TopologyByExample.MultiFan) (TopologyByExample.GDeltaSpace TopologyByExample.MultiFan) (R0Space TopologyByExample.MultiFan) fact85 fact110 h204
  exact h201

private theorem fact112 : TopologyByExample.SoberSpace TopologyByExample.MultiFan := by
  have h207 : (T1Space TopologyByExample.MultiFan) → (TopologyByExample.ScatteredSpace TopologyByExample.MultiFan) → (TopologyByExample.SoberSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2
    let : T1Space TopologyByExample.MultiFan := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.MultiFan := h2
    exact («conditional_rule.t1-scattered-implies-sober» (X := X) : TopologyByExample.SoberSpace TopologyByExample.MultiFan)
  have h206 : TopologyByExample.SoberSpace TopologyByExample.MultiFan := propLogic11 (TopologyByExample.ScatteredSpace TopologyByExample.MultiFan) (TopologyByExample.SoberSpace TopologyByExample.MultiFan) (T1Space TopologyByExample.MultiFan) fact78 fact77 h207
  exact h206

private theorem fact113 : ¬(LocallyCompactSpace TopologyByExample.MultiFan) := TopologyByExample.MultiFan.not_locallyCompactSpace

private theorem fact114 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MultiFan) := by
  have h208 : (TopologyByExample.SoberSpace TopologyByExample.MultiFan) → (TopologyByExample.CoreCompactSpace TopologyByExample.MultiFan) → (LocallyCompactSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2
    let : TopologyByExample.SoberSpace TopologyByExample.MultiFan := h1
    let : TopologyByExample.CoreCompactSpace TopologyByExample.MultiFan := h2
    exact («conditional_rule.sober-core-compact-implies-locally-compact» (X := X) : LocallyCompactSpace TopologyByExample.MultiFan)
  have h205 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MultiFan) := propLogic18 (TopologyByExample.CoreCompactSpace TopologyByExample.MultiFan) (LocallyCompactSpace TopologyByExample.MultiFan) (TopologyByExample.SoberSpace TopologyByExample.MultiFan) fact112 fact113 h208
  exact h205

private theorem fact115 : SeqCompactSpace TopologyByExample.MultiFan := by
  have h210 : (CompactSpace TopologyByExample.MultiFan) → (TopologyByExample.ScatteredSpace TopologyByExample.MultiFan) → (SeqCompactSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2
    let : CompactSpace TopologyByExample.MultiFan := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.MultiFan := h2
    exact («conditional_rule.compact-scattered-implies-sequentially-compact» (X := X) : SeqCompactSpace TopologyByExample.MultiFan)
  have h209 : SeqCompactSpace TopologyByExample.MultiFan := propLogic15 (CompactSpace TopologyByExample.MultiFan) (TopologyByExample.ScatteredSpace TopologyByExample.MultiFan) (SeqCompactSpace TopologyByExample.MultiFan) fact76 fact77 h210
  exact h209

private theorem fact116 : ¬(TopologyByExample.CompactTests.KTwoHausdorff TopologyByExample.MultiFan) := by
  have h212 : (TopologyByExample.CompactTests.KTwoHausdorff TopologyByExample.MultiFan) → (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : TopologyByExample.CompactTests.KTwoHausdorff TopologyByExample.MultiFan := h1
    exact («conditional_rule.k2-hausdorff-implies-unique-sequential-limits» (X := X) : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MultiFan)
  have h211 : ¬(TopologyByExample.CompactTests.KTwoHausdorff TopologyByExample.MultiFan) := propLogic5 (TopologyByExample.CompactTests.KTwoHausdorff TopologyByExample.MultiFan) (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MultiFan) fact107 h212
  exact h211

private theorem fact117 : ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.MultiFan) := by
  have h215 : (TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.MultiFan) → (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.hereditarily-collectionwise-normal-implies-collectionwise-normal» (X := X) : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MultiFan)
  have h214 : ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.MultiFan) := propLogic4 (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MultiFan) (TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.MultiFan) fact104 h215
  exact h214

private theorem fact118 : ¬(TopologyByExample.MonotonicallyNormalSpace TopologyByExample.MultiFan) := by
  have h216 : (TopologyByExample.MonotonicallyNormalSpace TopologyByExample.MultiFan) → (TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : TopologyByExample.MonotonicallyNormalSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.monotonically-normal-implies-hereditarily-collectionwise-normal» (X := X) : TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.MultiFan)
  have h213 : ¬(TopologyByExample.MonotonicallyNormalSpace TopologyByExample.MultiFan) := propLogic4 (TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.MultiFan) (TopologyByExample.MonotonicallyNormalSpace TopologyByExample.MultiFan) fact117 h216
  exact h213

private theorem fact119 : TopologyByExample.Develop.Semi TopologyByExample.MultiFan := by
  have h219 : (TopologyByExample.Develop.Developable TopologyByExample.MultiFan) → (T1Space TopologyByExample.MultiFan) → (TopologyByExample.Develop.Semi TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2
    let : TopologyByExample.Develop.Developable TopologyByExample.MultiFan := h1
    let : T1Space TopologyByExample.MultiFan := h2
    exact («conditional_rule.developable-t1-implies-semimetrizable» (X := X) : TopologyByExample.Develop.Semi TopologyByExample.MultiFan)
  have h218 : TopologyByExample.Develop.Semi TopologyByExample.MultiFan := propLogic8 (TopologyByExample.Develop.Developable TopologyByExample.MultiFan) (TopologyByExample.Develop.Semi TopologyByExample.MultiFan) (T1Space TopologyByExample.MultiFan) fact87 fact78 h219
  exact h218

private theorem fact120 : TopologyByExample.Develop.Symmetrizable TopologyByExample.MultiFan := by
  have h220 : (TopologyByExample.Develop.Semi TopologyByExample.MultiFan) → (TopologyByExample.Develop.Symmetrizable TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : TopologyByExample.Develop.Semi TopologyByExample.MultiFan := h1
    exact («conditional_rule.semimetrizable-implies-symmetrizable» (X := X) : TopologyByExample.Develop.Symmetrizable TopologyByExample.MultiFan)
  have h217 : TopologyByExample.Develop.Symmetrizable TopologyByExample.MultiFan := propLogic0 (TopologyByExample.Develop.Semi TopologyByExample.MultiFan) (TopologyByExample.Develop.Symmetrizable TopologyByExample.MultiFan) fact119 h220
  exact h217

private theorem fact121 : ¬(PerfectlyNormalSpace TopologyByExample.MultiFan) := by
  have h222 : (PerfectlyNormalSpace TopologyByExample.MultiFan) → (CompletelyNormalSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.MultiFan)
  have h221 : ¬(PerfectlyNormalSpace TopologyByExample.MultiFan) := propLogic4 (CompletelyNormalSpace TopologyByExample.MultiFan) (PerfectlyNormalSpace TopologyByExample.MultiFan) fact109 h222
  exact h221

private theorem fact122 : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.MultiFan) := by
  have h224 : (TopologyByExample.StronglyKCSpace TopologyByExample.MultiFan) → (TopologyByExample.KCSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : TopologyByExample.StronglyKCSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.strongly-kc-implies-kc-space» (X := X) : TopologyByExample.KCSpace TopologyByExample.MultiFan)
  have h223 : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.MultiFan) := propLogic4 (TopologyByExample.KCSpace TopologyByExample.MultiFan) (TopologyByExample.StronglyKCSpace TopologyByExample.MultiFan) fact81 h224
  exact h223

private theorem fact123 : CountablyCompactSpace TopologyByExample.MultiFan := by
  have h227 : (CompactSpace TopologyByExample.MultiFan) → (CountablyCompactSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1
    let : CompactSpace TopologyByExample.MultiFan := h1
    exact («conditional_rule.compact-implies-countably-compact» (X := X) : CountablyCompactSpace TopologyByExample.MultiFan)
  have h226 : CountablyCompactSpace TopologyByExample.MultiFan := propLogic0 (CompactSpace TopologyByExample.MultiFan) (CountablyCompactSpace TopologyByExample.MultiFan) fact76 h227
  exact h226

private theorem fact124 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.MultiFan) := by
  have h228 : (TopologyByExample.SubmetrizableSpace TopologyByExample.MultiFan) → (CountablyCompactSpace TopologyByExample.MultiFan) → (TopologicalSpace.MetrizableSpace TopologyByExample.MultiFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MultiFan
    intro h1 h2
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.MultiFan := h1
    let : CountablyCompactSpace TopologyByExample.MultiFan := h2
    exact («conditional_rule.submetrizable-countably-compact-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.MultiFan)
  have h225 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.MultiFan) := propLogic21 (CountablyCompactSpace TopologyByExample.MultiFan) (TopologicalSpace.MetrizableSpace TopologyByExample.MultiFan) (TopologyByExample.SubmetrizableSpace TopologyByExample.MultiFan) fact123 fact103 h228
  exact h225

private theorem fact125 : TopologyByExample.ArtinianSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.artinian

private theorem fact126 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace

private theorem fact127 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) := by
  have h231 : (SigmaCompactSpace TopologyByExample.LeftRay) → (LindelofSpace TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1
    let : SigmaCompactSpace TopologyByExample.LeftRay := h1
    exact («conditional_rule.sigma-compact-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.LeftRay)
  have h230 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) := propLogic4 (LindelofSpace TopologyByExample.LeftRay) (SigmaCompactSpace TopologyByExample.LeftRay) fact126 h231
  exact h230

private theorem fact128 : ¬(SigmaCompactSpace TopologyByExample.LeftRay ∧ WeaklyLocallyCompactSpace TopologyByExample.LeftRay) := by
  have h232 : (SigmaCompactSpace TopologyByExample.LeftRay ∧ WeaklyLocallyCompactSpace TopologyByExample.LeftRay) → (SigmaCompactSpace TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1
    exact («conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := X) (h1 := h1) : SigmaCompactSpace TopologyByExample.LeftRay)
  have h229 : ¬(SigmaCompactSpace TopologyByExample.LeftRay ∧ WeaklyLocallyCompactSpace TopologyByExample.LeftRay) := propLogic4 (SigmaCompactSpace TopologyByExample.LeftRay) (SigmaCompactSpace TopologyByExample.LeftRay ∧ WeaklyLocallyCompactSpace TopologyByExample.LeftRay) fact127 h232
  exact h229

private theorem fact129 : Cardinal.mk TopologyByExample.LeftRay = Cardinal.aleph 1 := TopologyByExample.OrdinalCardinalities.leftRay

private theorem fact130 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space

private theorem fact131 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LeftRay) := by
  have h234 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LeftRay) → (T1Space TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LeftRay := h1
    exact («conditional_rule.totally-path-disconnected-implies-t1» (X := X) : T1Space TopologyByExample.LeftRay)
  have h233 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LeftRay) := propLogic4 (T1Space TopologyByExample.LeftRay) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LeftRay) fact130 h234
  exact h233

private theorem fact132 : TopologyByExample.RigidSpace TopologyByExample.LeftRay := TopologyByExample.leftRayOmegaOne_rigidSpace

private theorem fact133 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.LeftRay := by
  have h237 : (TopologyByExample.RigidSpace TopologyByExample.LeftRay) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.LeftRay := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.LeftRay)
  have h236 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.LeftRay := propLogic2 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.LeftRay) (TopologyByExample.RigidSpace TopologyByExample.LeftRay) fact132 h237
  exact h236

private theorem fact134 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.LeftRay := by
  have h238 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.LeftRay) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.LeftRay := h1
    exact («conditional_rule.finite-homeo-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.LeftRay)
  have h235 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.LeftRay := propLogic2 (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.LeftRay) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.LeftRay) fact133 h238
  exact h235

private theorem fact135 : PreirreducibleSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.preirreducibleSpace

private theorem fact136 : TopologyByExample.ScatteredSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.scatteredSpace

private theorem fact137 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace

private theorem condition138 : Nonempty TopologyByExample.LeftRay := by
  have h242 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  exact h242

private theorem fact139 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.LeftRay) := by
  have h243 : Nonempty TopologyByExample.LeftRay := condition138
  have h244 : (WeaklyLocallyCompactSpace TopologyByExample.LeftRay) → (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.LeftRay)) := by
    clear * - h243
    let X : Type _ := TopologyByExample.LeftRay
    let : Nonempty TopologyByExample.LeftRay := h243
    intro h1
    let : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := h1
    exact («conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := X) : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.LeftRay))
  have h241 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.LeftRay) := propLogic22 (TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.LeftRay) (WeaklyLocallyCompactSpace TopologyByExample.LeftRay) fact137 h244
  exact h241

private theorem fact140 : TopologyByExample.HasIsolatedPoint TopologyByExample.LeftRay := by
  have h245 : (TopologyByExample.ScatteredSpace TopologyByExample.LeftRay) → (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.LeftRay)) → (TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.LeftRay := h1
    exact («conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := X) (h2 := h2) : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.LeftRay)
  have h240 : TopologyByExample.HasIsolatedPoint TopologyByExample.LeftRay := propLogic23 (TopologyByExample.HasIsolatedPoint TopologyByExample.LeftRay) (TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.LeftRay) (TopologyByExample.ScatteredSpace TopologyByExample.LeftRay) fact136 fact139 h245
  exact h240

private theorem fact141 : TopologyByExample.HasGenericPoint TopologyByExample.LeftRay := by
  have h246 : (PreirreducibleSpace TopologyByExample.LeftRay) → (TopologyByExample.HasIsolatedPoint TopologyByExample.LeftRay) → (TopologyByExample.HasGenericPoint TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.LeftRay := h1
    let : TopologyByExample.HasIsolatedPoint TopologyByExample.LeftRay := h2
    exact («conditional_rule.hyperconnected-has-isolated-point-implies-has-generic-point» (X := X) : TopologyByExample.HasGenericPoint TopologyByExample.LeftRay)
  have h239 : TopologyByExample.HasGenericPoint TopologyByExample.LeftRay := propLogic9 (TopologyByExample.HasGenericPoint TopologyByExample.LeftRay) (TopologyByExample.HasIsolatedPoint TopologyByExample.LeftRay) (PreirreducibleSpace TopologyByExample.LeftRay) fact135 fact140 h246
  exact h239

private theorem fact142 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace

private theorem fact143 : TopologyByExample.HereditarilyConnectedSpace TopologyByExample.LeftRay := by
  have h248 : (PreirreducibleSpace TopologyByExample.LeftRay) → (CompletelyNormalSpace TopologyByExample.LeftRay) → (TopologyByExample.HereditarilyConnectedSpace TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.LeftRay := h1
    let : CompletelyNormalSpace TopologyByExample.LeftRay := h2
    exact («conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := X) : TopologyByExample.HereditarilyConnectedSpace TopologyByExample.LeftRay)
  have h247 : TopologyByExample.HereditarilyConnectedSpace TopologyByExample.LeftRay := propLogic11 (CompletelyNormalSpace TopologyByExample.LeftRay) (TopologyByExample.HereditarilyConnectedSpace TopologyByExample.LeftRay) (PreirreducibleSpace TopologyByExample.LeftRay) fact135 fact142 h248
  exact h247

private theorem fact144 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.LeftRay) := by
  have h251 : (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.LeftRay) → (LindelofSpace TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1
    exact («conditional_rule.menger-implies-lindelof» (X := X) (h1 := h1) : LindelofSpace TopologyByExample.LeftRay)
  have h250 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.LeftRay) := propLogic4 (LindelofSpace TopologyByExample.LeftRay) (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.LeftRay) fact126 h251
  exact h250

private theorem fact145 : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.LeftRay) := by
  have h252 : (TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.LeftRay) → (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1
    exact («conditional_rule.rothberger-implies-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.LeftRay)
  have h249 : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.LeftRay) := propLogic4 (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.LeftRay) (TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.LeftRay) fact144 h252
  exact h249

private theorem fact146 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.LeftRay := by
  have h254 : (TopologyByExample.ArtinianSpace TopologyByExample.LeftRay) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1
    let : TopologyByExample.ArtinianSpace TopologyByExample.LeftRay := h1
    exact («conditional_rule.artinian-implies-hereditarily-separable» (X := X) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.LeftRay)
  have h253 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.LeftRay := propLogic0 (TopologyByExample.ArtinianSpace TopologyByExample.LeftRay) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LeftRay) fact125 h254
  exact h253

private theorem fact147 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace

private theorem fact148 : CountablyCompactSpace TopologyByExample.LeftRay := by
  have h257 : (SeqCompactSpace TopologyByExample.LeftRay) → (CountablyCompactSpace TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1
    let : SeqCompactSpace TopologyByExample.LeftRay := h1
    exact («conditional_rule.sequentially-compact-implies-countably-compact» (X := X) : CountablyCompactSpace TopologyByExample.LeftRay)
  have h256 : CountablyCompactSpace TopologyByExample.LeftRay := propLogic2 (CountablyCompactSpace TopologyByExample.LeftRay) (SeqCompactSpace TopologyByExample.LeftRay) fact147 h257
  exact h256

private theorem fact149 : ¬(CompactSpace TopologyByExample.LeftRay) := by
  have h259 : (CompactSpace TopologyByExample.LeftRay) → (SigmaCompactSpace TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1
    let : CompactSpace TopologyByExample.LeftRay := h1
    exact («conditional_rule.compact-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.LeftRay)
  have h258 : ¬(CompactSpace TopologyByExample.LeftRay) := propLogic5 (CompactSpace TopologyByExample.LeftRay) (SigmaCompactSpace TopologyByExample.LeftRay) fact127 h259
  exact h258

private theorem fact150 : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.LeftRay) := by
  have h260 : (CountablyCompactSpace TopologyByExample.LeftRay) → (TopologyByExample.MetaLindelofSpace TopologyByExample.LeftRay) → (CompactSpace TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.LeftRay := h1
    let : TopologyByExample.MetaLindelofSpace TopologyByExample.LeftRay := h2
    exact («conditional_rule.countably-compact-meta-lindelof-implies-compact» (X := X) : CompactSpace TopologyByExample.LeftRay)
  have h255 : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.LeftRay) := propLogic24 (CompactSpace TopologyByExample.LeftRay) (CountablyCompactSpace TopologyByExample.LeftRay) (TopologyByExample.MetaLindelofSpace TopologyByExample.LeftRay) fact148 fact149 h260
  exact h255

private theorem fact151 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space

private theorem fact152 : TopologyByExample.SoberSpace TopologyByExample.LeftRay := by
  have h264 : (TopologyByExample.ScatteredSpace TopologyByExample.LeftRay) → (T0Space TopologyByExample.LeftRay) → (TopologyByExample.SoberSpace TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.LeftRay := h1
    let : T0Space TopologyByExample.LeftRay := h2
    exact («conditional_rule.scattered-t0-implies-sober» (X := X) : TopologyByExample.SoberSpace TopologyByExample.LeftRay)
  have h263 : TopologyByExample.SoberSpace TopologyByExample.LeftRay := propLogic8 (TopologyByExample.ScatteredSpace TopologyByExample.LeftRay) (TopologyByExample.SoberSpace TopologyByExample.LeftRay) (T0Space TopologyByExample.LeftRay) fact136 fact151 h264
  exact h263

private theorem fact153 : ContractibleSpace TopologyByExample.LeftRay := by
  have h265 : Nonempty TopologyByExample.LeftRay := condition138
  have h266 : (TopologyByExample.SoberSpace TopologyByExample.LeftRay) → (PreirreducibleSpace TopologyByExample.LeftRay) → (ContractibleSpace TopologyByExample.LeftRay) := by
    clear * - h265
    let X : Type _ := TopologyByExample.LeftRay
    let : Nonempty TopologyByExample.LeftRay := h265
    intro h1 h2
    let : TopologyByExample.SoberSpace TopologyByExample.LeftRay := h1
    let : PreirreducibleSpace TopologyByExample.LeftRay := h2
    exact («conditional_rule.sober-hyperconnected-nonempty-implies-contractible» (X := X) : ContractibleSpace TopologyByExample.LeftRay)
  have h262 : ContractibleSpace TopologyByExample.LeftRay := propLogic9 (ContractibleSpace TopologyByExample.LeftRay) (PreirreducibleSpace TopologyByExample.LeftRay) (TopologyByExample.SoberSpace TopologyByExample.LeftRay) fact152 fact135 h266
  exact h262

private theorem fact154 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.LeftRay) := by
  have h267 : (ContractibleSpace TopologyByExample.LeftRay) → (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.LeftRay)) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1
    let : ContractibleSpace TopologyByExample.LeftRay := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.LeftRay))
  have h261 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.LeftRay) := propLogic0 (ContractibleSpace TopologyByExample.LeftRay) (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.LeftRay)) fact153 h267
  exact h261

private theorem fact155 : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.LeftRay) := by
  have h269 : (ContractibleSpace TopologyByExample.LeftRay) → (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.LeftRay)) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1
    let : ContractibleSpace TopologyByExample.LeftRay := h1
    exact («conditional_rule.contractible-implies-weakly-locally-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.LeftRay))
  have h268 : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.LeftRay) := propLogic0 (ContractibleSpace TopologyByExample.LeftRay) (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.LeftRay)) fact153 h269
  exact h268

private theorem fact156 : NormalSpace TopologyByExample.LeftRay := by
  have h272 : (CompletelyNormalSpace TopologyByExample.LeftRay) → (NormalSpace TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1
    let : CompletelyNormalSpace TopologyByExample.LeftRay := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace TopologyByExample.LeftRay)
  have h271 : NormalSpace TopologyByExample.LeftRay := propLogic0 (CompletelyNormalSpace TopologyByExample.LeftRay) (NormalSpace TopologyByExample.LeftRay) fact142 h272
  exact h271

private theorem fact157 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay := by
  have h274 : (PreirreducibleSpace TopologyByExample.LeftRay) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1
    let : PreirreducibleSpace TopologyByExample.LeftRay := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay)
  have h273 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay := propLogic0 (PreirreducibleSpace TopologyByExample.LeftRay) (TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay) fact135 h274
  exact h273

private theorem fact158 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay := by
  have h275 : (NormalSpace TopologyByExample.LeftRay) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay) → (TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1 h2
    let : NormalSpace TopologyByExample.LeftRay := h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay := h2
    exact («conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay)
  have h270 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay := propLogic15 (NormalSpace TopologyByExample.LeftRay) (TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay) (TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay) fact156 fact157 h275
  exact h270

private theorem fact159 : ¬(TopologyByExample.ParaLindelofSpace TopologyByExample.LeftRay) := by
  have h277 : (TopologyByExample.ParaLindelofSpace TopologyByExample.LeftRay) → (TopologyByExample.MetaLindelofSpace TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1
    let : TopologyByExample.ParaLindelofSpace TopologyByExample.LeftRay := h1
    exact («conditional_rule.para-lindelof-implies-meta-lindelof» (X := X) : TopologyByExample.MetaLindelofSpace TopologyByExample.LeftRay)
  have h276 : ¬(TopologyByExample.ParaLindelofSpace TopologyByExample.LeftRay) := propLogic4 (TopologyByExample.MetaLindelofSpace TopologyByExample.LeftRay) (TopologyByExample.ParaLindelofSpace TopologyByExample.LeftRay) fact150 h277
  exact h276

private theorem fact160 : ¬(TopologyByExample.SubmetacompactSpace TopologyByExample.LeftRay) := by
  have h279 : (CountablyCompactSpace TopologyByExample.LeftRay) → (TopologyByExample.SubmetacompactSpace TopologyByExample.LeftRay) → (CompactSpace TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.LeftRay := h1
    let : TopologyByExample.SubmetacompactSpace TopologyByExample.LeftRay := h2
    exact («conditional_rule.countably-compact-submetacompact-implies-compact» (X := X) : CompactSpace TopologyByExample.LeftRay)
  have h278 : ¬(TopologyByExample.SubmetacompactSpace TopologyByExample.LeftRay) := propLogic24 (CompactSpace TopologyByExample.LeftRay) (CountablyCompactSpace TopologyByExample.LeftRay) (TopologyByExample.SubmetacompactSpace TopologyByExample.LeftRay) fact148 fact149 h279
  exact h278

private theorem fact161 : ¬(TopologyByExample.SubparacompactSpace TopologyByExample.LeftRay) := by
  have h281 : (TopologyByExample.SubparacompactSpace TopologyByExample.LeftRay) → (TopologyByExample.SubmetacompactSpace TopologyByExample.LeftRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    intro h1
    let : TopologyByExample.SubparacompactSpace TopologyByExample.LeftRay := h1
    exact («conditional_rule.subparacompact-implies-submetacompact» (X := X) : TopologyByExample.SubmetacompactSpace TopologyByExample.LeftRay)
  have h280 : ¬(TopologyByExample.SubparacompactSpace TopologyByExample.LeftRay) := propLogic4 (TopologyByExample.SubmetacompactSpace TopologyByExample.LeftRay) (TopologyByExample.SubparacompactSpace TopologyByExample.LeftRay) fact160 h281
  exact h280

private theorem fact162 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace

private theorem fact163 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace

private theorem fact164 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace

private theorem fact165 : T2Space TopologyByExample.Appert := by
  have h285 : (TotallySeparatedSpace TopologyByExample.Appert) → (T2Space TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1
    let : TotallySeparatedSpace TopologyByExample.Appert := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space TopologyByExample.Appert)
  have h284 : T2Space TopologyByExample.Appert := propLogic2 (T2Space TopologyByExample.Appert) (TotallySeparatedSpace TopologyByExample.Appert) fact164 h285
  exact h284

private theorem fact166 : T1Space TopologyByExample.Appert := by
  have h286 : (T2Space TopologyByExample.Appert) → (T1Space TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1
    let : T2Space TopologyByExample.Appert := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.Appert)
  have h283 : T1Space TopologyByExample.Appert := propLogic2 (T1Space TopologyByExample.Appert) (T2Space TopologyByExample.Appert) fact165 h286
  exact h283

private theorem fact167 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert := by
  have h287 : (TopologyByExample.AnticompactSpace TopologyByExample.Appert) → (T1Space TopologyByExample.Appert) → (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1 h2
    let : TopologyByExample.AnticompactSpace TopologyByExample.Appert := h1
    let : T1Space TopologyByExample.Appert := h2
    exact («conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := X) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert)
  have h282 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert := propLogic8 (TopologyByExample.AnticompactSpace TopologyByExample.Appert) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert) (T1Space TopologyByExample.Appert) fact163 fact166 h287
  exact h282

private theorem fact168 : Countable TopologyByExample.Appert := inferInstance

private theorem fact169 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected

private theorem fact170 : ¬(DiscreteTopology TopologyByExample.Appert) := by
  have h291 : (DiscreteTopology TopologyByExample.Appert) → (ExtremallyDisconnected TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1
    let : DiscreteTopology TopologyByExample.Appert := h1
    exact («conditional_rule.discrete-implies-extremally-disconnected» (X := X) : ExtremallyDisconnected TopologyByExample.Appert)
  have h290 : ¬(DiscreteTopology TopologyByExample.Appert) := propLogic5 (DiscreteTopology TopologyByExample.Appert) (ExtremallyDisconnected TopologyByExample.Appert) fact169 h291
  exact h290

private theorem fact171 : ¬(TopologyByExample.PSpace TopologyByExample.Appert) := by
  have h292 : (TopologyByExample.PSpace TopologyByExample.Appert) → (Countable TopologyByExample.Appert) → (T1Space TopologyByExample.Appert) → (DiscreteTopology TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1 h2 h3
    let : TopologyByExample.PSpace TopologyByExample.Appert := h1
    let : Countable TopologyByExample.Appert := h2
    let : T1Space TopologyByExample.Appert := h3
    exact («conditional_rule.p-space-countable-discrete» (X := X) : DiscreteTopology TopologyByExample.Appert)
  have h289 : ¬(TopologyByExample.PSpace TopologyByExample.Appert) := propLogic25 (Countable TopologyByExample.Appert) (DiscreteTopology TopologyByExample.Appert) (TopologyByExample.PSpace TopologyByExample.Appert) (T1Space TopologyByExample.Appert) fact168 fact166 fact170 h292
  exact h289

private theorem fact172 : ¬(TopologyByExample.RadialSpace TopologyByExample.Appert) := by
  have h293 : (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert) → (TopologyByExample.RadialSpace TopologyByExample.Appert) → (TopologyByExample.PSpace TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1 h2
    let : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert := h1
    let : TopologyByExample.RadialSpace TopologyByExample.Appert := h2
    exact («conditional_rule.sequentially-discrete-radial-implies-p-space» (X := X) : TopologyByExample.PSpace TopologyByExample.Appert)
  have h288 : ¬(TopologyByExample.RadialSpace TopologyByExample.Appert) := propLogic3 (TopologyByExample.PSpace TopologyByExample.Appert) (TopologyByExample.RadialSpace TopologyByExample.Appert) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert) fact167 fact171 h293
  exact h288

private theorem fact173 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) := by
  have h296 : (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert) → (FrechetUrysohnSpace TopologyByExample.Appert) → (DiscreteTopology TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1 h2
    let : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert := h1
    let : FrechetUrysohnSpace TopologyByExample.Appert := h2
    exact («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Appert)
  have h295 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) := propLogic3 (DiscreteTopology TopologyByExample.Appert) (FrechetUrysohnSpace TopologyByExample.Appert) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert) fact167 fact170 h296
  exact h295

private theorem fact174 : ¬(TopologyByExample.WSpace TopologyByExample.Appert) := by
  have h297 : (TopologyByExample.WSpace TopologyByExample.Appert) → (FrechetUrysohnSpace TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1
    let : TopologyByExample.WSpace TopologyByExample.Appert := h1
    exact («conditional_rule.w-space-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace TopologyByExample.Appert)
  have h294 : ¬(TopologyByExample.WSpace TopologyByExample.Appert) := propLogic4 (FrechetUrysohnSpace TopologyByExample.Appert) (TopologyByExample.WSpace TopologyByExample.Appert) fact173 h297
  exact h294

private theorem fact175 : CompletelyNormalSpace TopologyByExample.Appert := by
  have h304 : (TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert) → (CompletelyNormalSpace TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1
    let : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := h1
    exact («conditional_rule.almost-discrete-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.Appert)
  have h303 : CompletelyNormalSpace TopologyByExample.Appert := propLogic0 (TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert) (CompletelyNormalSpace TopologyByExample.Appert) fact162 h304
  exact h303

private theorem fact176 : NormalSpace TopologyByExample.Appert := by
  have h305 : (CompletelyNormalSpace TopologyByExample.Appert) → (NormalSpace TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1
    let : CompletelyNormalSpace TopologyByExample.Appert := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace TopologyByExample.Appert)
  have h302 : NormalSpace TopologyByExample.Appert := propLogic0 (CompletelyNormalSpace TopologyByExample.Appert) (NormalSpace TopologyByExample.Appert) fact175 h305
  exact h302

private theorem fact177 : TopologyByExample.PseudonormalSpace TopologyByExample.Appert := by
  have h306 : (NormalSpace TopologyByExample.Appert) → (TopologyByExample.PseudonormalSpace TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1
    let : NormalSpace TopologyByExample.Appert := h1
    exact («conditional_rule.normal-implies-pseudonormal» (X := X) : TopologyByExample.PseudonormalSpace TopologyByExample.Appert)
  have h301 : TopologyByExample.PseudonormalSpace TopologyByExample.Appert := propLogic0 (NormalSpace TopologyByExample.Appert) (TopologyByExample.PseudonormalSpace TopologyByExample.Appert) fact176 h306
  exact h301

private theorem fact178 : RegularSpace TopologyByExample.Appert := by
  have h307 : (T1Space TopologyByExample.Appert) → (TopologyByExample.PseudonormalSpace TopologyByExample.Appert) → (RegularSpace TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1 h2
    let : T1Space TopologyByExample.Appert := h1
    let : TopologyByExample.PseudonormalSpace TopologyByExample.Appert := h2
    exact («conditional_rule.t1-pseudonormal-implies-regular» (X := X) : RegularSpace TopologyByExample.Appert)
  have h300 : RegularSpace TopologyByExample.Appert := propLogic11 (TopologyByExample.PseudonormalSpace TopologyByExample.Appert) (RegularSpace TopologyByExample.Appert) (T1Space TopologyByExample.Appert) fact166 fact177 h307
  exact h300

private theorem fact179 : RegularSpace TopologyByExample.Appert ∧ T2Space TopologyByExample.Appert := by
  have h308 : (RegularSpace TopologyByExample.Appert) → (T2Space TopologyByExample.Appert) → (RegularSpace TopologyByExample.Appert ∧ T2Space TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1 h2
    let : RegularSpace TopologyByExample.Appert := h1
    let : T2Space TopologyByExample.Appert := h2
    exact («conditional_rule.conditions-imply-regular-hausdorff» (X := X) : RegularSpace TopologyByExample.Appert ∧ T2Space TopologyByExample.Appert)
  have h299 : RegularSpace TopologyByExample.Appert ∧ T2Space TopologyByExample.Appert := propLogic8 (RegularSpace TopologyByExample.Appert) (RegularSpace TopologyByExample.Appert ∧ T2Space TopologyByExample.Appert) (T2Space TopologyByExample.Appert) fact178 fact165 h308
  exact h299

private theorem fact180 : TopologyByExample.CountableNetwork TopologyByExample.Appert := by
  have h310 : (Countable TopologyByExample.Appert) → (TopologyByExample.CountableNetwork TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1
    let : Countable TopologyByExample.Appert := h1
    exact («conditional_rule.countable-implies-countable-network» (X := X) : TopologyByExample.CountableNetwork TopologyByExample.Appert)
  have h309 : TopologyByExample.CountableNetwork TopologyByExample.Appert := propLogic0 (Countable TopologyByExample.Appert) (TopologyByExample.CountableNetwork TopologyByExample.Appert) fact168 h310
  exact h309

private theorem fact181 : (RegularSpace TopologyByExample.Appert ∧ T2Space TopologyByExample.Appert) ∧ TopologyByExample.CountableNetwork TopologyByExample.Appert := by
  have h311 : (RegularSpace TopologyByExample.Appert ∧ T2Space TopologyByExample.Appert) → (TopologyByExample.CountableNetwork TopologyByExample.Appert) → ((RegularSpace TopologyByExample.Appert ∧ T2Space TopologyByExample.Appert) ∧ TopologyByExample.CountableNetwork TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1 h2
    let : TopologyByExample.CountableNetwork TopologyByExample.Appert := h2
    exact («conditional_rule.regular-hausdorff-countable-network-implies-cosmic» (X := X) (h1 := h1) : (RegularSpace TopologyByExample.Appert ∧ T2Space TopologyByExample.Appert) ∧ TopologyByExample.CountableNetwork TopologyByExample.Appert)
  have h298 : (RegularSpace TopologyByExample.Appert ∧ T2Space TopologyByExample.Appert) ∧ TopologyByExample.CountableNetwork TopologyByExample.Appert := propLogic9 ((RegularSpace TopologyByExample.Appert ∧ T2Space TopologyByExample.Appert) ∧ TopologyByExample.CountableNetwork TopologyByExample.Appert) (TopologyByExample.CountableNetwork TopologyByExample.Appert) (RegularSpace TopologyByExample.Appert ∧ T2Space TopologyByExample.Appert) fact179 fact180 h311
  exact h298

private theorem fact182 : ¬(SequentialSpace TopologyByExample.Appert) := by
  have h313 : (SequentialSpace TopologyByExample.Appert) → (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert) → (DiscreteTopology TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1 h2
    let : SequentialSpace TopologyByExample.Appert := h1
    let : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert := h2
    exact («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Appert)
  have h312 : ¬(SequentialSpace TopologyByExample.Appert) := propLogic10 (DiscreteTopology TopologyByExample.Appert) (SequentialSpace TopologyByExample.Appert) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert) fact167 fact170 h313
  exact h312

private theorem fact183 : TopologyByExample.LocallyCountableSpace TopologyByExample.Appert := by
  have h316 : (Countable TopologyByExample.Appert) → (TopologyByExample.LocallyCountableSpace TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1
    let : Countable TopologyByExample.Appert := h1
    exact («conditional_rule.countable-implies-locally-countable» (X := X) : TopologyByExample.LocallyCountableSpace TopologyByExample.Appert)
  have h315 : TopologyByExample.LocallyCountableSpace TopologyByExample.Appert := propLogic0 (Countable TopologyByExample.Appert) (TopologyByExample.LocallyCountableSpace TopologyByExample.Appert) fact168 h316
  exact h315

private theorem fact184 : ∀ x : TopologyByExample.Appert, IsGδ ({x} : Set TopologyByExample.Appert) := by
  have h317 : (TopologyByExample.LocallyCountableSpace TopologyByExample.Appert) → (T1Space TopologyByExample.Appert) → (∀ x : TopologyByExample.Appert, IsGδ ({x} : Set TopologyByExample.Appert)) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1 h2
    let : TopologyByExample.LocallyCountableSpace TopologyByExample.Appert := h1
    let : T1Space TopologyByExample.Appert := h2
    exact («conditional_rule.locally-countable-t1-implies-gdelta-points» (X := X) : ∀ x : TopologyByExample.Appert, IsGδ ({x} : Set TopologyByExample.Appert))
  have h314 : ∀ x : TopologyByExample.Appert, IsGδ ({x} : Set TopologyByExample.Appert) := propLogic1 (∀ x : TopologyByExample.Appert, IsGδ ({x} : Set TopologyByExample.Appert)) (TopologyByExample.LocallyCountableSpace TopologyByExample.Appert) (T1Space TopologyByExample.Appert) fact183 fact166 h317
  exact h314

private theorem fact185 : ¬(AlexandrovDiscrete TopologyByExample.Appert) := by
  have h321 : (AlexandrovDiscrete TopologyByExample.Appert) → (T1Space TopologyByExample.Appert) → (DiscreteTopology TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1 h2
    let : AlexandrovDiscrete TopologyByExample.Appert := h1
    let : T1Space TopologyByExample.Appert := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Appert)
  have h320 : ¬(AlexandrovDiscrete TopologyByExample.Appert) := propLogic26 (AlexandrovDiscrete TopologyByExample.Appert) (DiscreteTopology TopologyByExample.Appert) (T1Space TopologyByExample.Appert) fact166 fact170 h321
  exact h320

private theorem fact186 : ¬(Finite TopologyByExample.Appert) := by
  have h322 : (Finite TopologyByExample.Appert) → (AlexandrovDiscrete TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1
    let : Finite TopologyByExample.Appert := h1
    exact («conditional_rule.finite-implies-alexandrov» (X := X) : AlexandrovDiscrete TopologyByExample.Appert)
  have h319 : ¬(Finite TopologyByExample.Appert) := propLogic4 (AlexandrovDiscrete TopologyByExample.Appert) (Finite TopologyByExample.Appert) fact185 h322
  exact h319

private theorem fact187 : ¬(TopologyByExample.TorontoSpace TopologyByExample.Appert) := by
  have h323 : (TopologyByExample.TorontoSpace TopologyByExample.Appert) → (TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert) → (Finite TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1 h2
    let : TopologyByExample.TorontoSpace TopologyByExample.Appert := h1
    let : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := h2
    exact («conditional_rule.toronto-almost-discrete-implies-finite» (X := X) : Finite TopologyByExample.Appert)
  have h318 : ¬(TopologyByExample.TorontoSpace TopologyByExample.Appert) := propLogic21 (TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert) (Finite TopologyByExample.Appert) (TopologyByExample.TorontoSpace TopologyByExample.Appert) fact162 fact186 h323
  exact h318

private theorem fact188 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Appert := by
  have h328 : (TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1
    let : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := h1
    exact («conditional_rule.almost-discrete-implies-hereditarily-paracompact» (X := X) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Appert)
  have h327 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Appert := propLogic0 (TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Appert) fact162 h328
  exact h327

private theorem fact189 : ParacompactSpace TopologyByExample.Appert := by
  have h329 : (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Appert) → (ParacompactSpace TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Appert := h1
    exact («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.Appert)
  have h326 : ParacompactSpace TopologyByExample.Appert := propLogic0 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Appert) (ParacompactSpace TopologyByExample.Appert) fact188 h329
  exact h326

private theorem fact190 : TopologyByExample.ScatteredSpace TopologyByExample.Appert := by
  have h331 : (TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert) → (TopologyByExample.ScatteredSpace TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1
    let : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := h1
    exact («conditional_rule.almost-discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace TopologyByExample.Appert)
  have h330 : TopologyByExample.ScatteredSpace TopologyByExample.Appert := propLogic0 (TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert) (TopologyByExample.ScatteredSpace TopologyByExample.Appert) fact162 h331
  exact h330

private theorem fact191 : ZeroDimensionalSpace TopologyByExample.Appert := by
  have h332 : (ParacompactSpace TopologyByExample.Appert) → (T2Space TopologyByExample.Appert) → (TopologyByExample.ScatteredSpace TopologyByExample.Appert) → (ZeroDimensionalSpace TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1 h2 h3
    let : ParacompactSpace TopologyByExample.Appert := h1
    let : T2Space TopologyByExample.Appert := h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.Appert := h3
    exact («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.Appert)
  have h325 : ZeroDimensionalSpace TopologyByExample.Appert := propLogic27 (ParacompactSpace TopologyByExample.Appert) (TopologyByExample.ScatteredSpace TopologyByExample.Appert) (T2Space TopologyByExample.Appert) (ZeroDimensionalSpace TopologyByExample.Appert) fact189 fact165 fact190 h332
  exact h325

private theorem fact192 : LindelofSpace TopologyByExample.Appert := by
  have h334 : (Countable TopologyByExample.Appert) → (LindelofSpace TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1
    let : Countable TopologyByExample.Appert := h1
    exact («conditional_rule.countable-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.Appert)
  have h333 : LindelofSpace TopologyByExample.Appert := propLogic0 (Countable TopologyByExample.Appert) (LindelofSpace TopologyByExample.Appert) fact168 h334
  exact h333

private theorem fact193 : TopologyByExample.UltraparacompactSpace TopologyByExample.Appert := by
  have h335 : (ZeroDimensionalSpace TopologyByExample.Appert) → (LindelofSpace TopologyByExample.Appert) → (TopologyByExample.UltraparacompactSpace TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.Appert := h1
    let : LindelofSpace TopologyByExample.Appert := h2
    exact («conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := X) : TopologyByExample.UltraparacompactSpace TopologyByExample.Appert)
  have h324 : TopologyByExample.UltraparacompactSpace TopologyByExample.Appert := propLogic11 (LindelofSpace TopologyByExample.Appert) (TopologyByExample.UltraparacompactSpace TopologyByExample.Appert) (ZeroDimensionalSpace TopologyByExample.Appert) fact191 fact192 h335
  exact h324

private theorem fact194 : ¬(TopologyByExample.RadialMore.Weak TopologyByExample.Appert) := by
  have h337 : (TopologyByExample.RadialMore.Weak TopologyByExample.Appert) → (SequentialSpace TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1
    let : TopologyByExample.RadialMore.Weak TopologyByExample.Appert := h1
    exact («conditional_rule.weakly-first-countable-implies-sequential» (X := X) : SequentialSpace TopologyByExample.Appert)
  have h336 : ¬(TopologyByExample.RadialMore.Weak TopologyByExample.Appert) := propLogic4 (SequentialSpace TopologyByExample.Appert) (TopologyByExample.RadialMore.Weak TopologyByExample.Appert) fact182 h337
  exact h336

private theorem fact195 : ¬(CompactlyCoherentSpace TopologyByExample.Appert) := by
  have h339 : (CompactlyCoherentSpace TopologyByExample.Appert) → (TopologyByExample.AnticompactSpace TopologyByExample.Appert) → (T1Space TopologyByExample.Appert) → (DiscreteTopology TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1 h2 h3
    let : CompactlyCoherentSpace TopologyByExample.Appert := h1
    let : TopologyByExample.AnticompactSpace TopologyByExample.Appert := h2
    let : T1Space TopologyByExample.Appert := h3
    exact («conditional_rule.k1-space-anticompact-t1-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Appert)
  have h338 : ¬(CompactlyCoherentSpace TopologyByExample.Appert) := propLogic25 (TopologyByExample.AnticompactSpace TopologyByExample.Appert) (DiscreteTopology TopologyByExample.Appert) (CompactlyCoherentSpace TopologyByExample.Appert) (T1Space TopologyByExample.Appert) fact163 fact166 fact170 h339
  exact h338

private theorem fact196 : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.Appert := by
  have h341 : (TopologyByExample.CountableNetwork TopologyByExample.Appert) → (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.Appert) := by
    clear * -
    let X : Type _ := TopologyByExample.Appert
    intro h1
    let : TopologyByExample.CountableNetwork TopologyByExample.Appert := h1
    exact («conditional_rule.countable-network-implies-sigma-locally-finite-network» (X := X) : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.Appert)
  have h340 : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.Appert := propLogic0 (TopologyByExample.CountableNetwork TopologyByExample.Appert) (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.Appert) fact180 h341
  exact h340

private theorem fact197 : CompactSpace TopologyByExample.Helly.Space := inferInstance

private theorem fact198 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space := by
  have h344 : (CompactSpace TopologyByExample.Helly.Space) → (WeaklyLocallyCompactSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : CompactSpace TopologyByExample.Helly.Space := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space)
  have h343 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space := propLogic0 (CompactSpace TopologyByExample.Helly.Space) (WeaklyLocallyCompactSpace TopologyByExample.Helly.Space) fact197 h344
  exact h343

private theorem fact199 : T2Space TopologyByExample.Helly.Space := inferInstance

private theorem fact200 : TopologyByExample.CechCompleteSpace TopologyByExample.Helly.Space := by
  have h345 : (WeaklyLocallyCompactSpace TopologyByExample.Helly.Space) → (T2Space TopologyByExample.Helly.Space) → (TopologyByExample.CechCompleteSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1 h2
    let : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space := h1
    let : T2Space TopologyByExample.Helly.Space := h2
    exact («conditional_rule.weakly-locally-compact-t2-implies-cech-complete» (X := X) : TopologyByExample.CechCompleteSpace TopologyByExample.Helly.Space)
  have h342 : TopologyByExample.CechCompleteSpace TopologyByExample.Helly.Space := propLogic9 (TopologyByExample.CechCompleteSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (WeaklyLocallyCompactSpace TopologyByExample.Helly.Space) fact198 fact199 h345
  exact h342

private theorem fact201 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace

private theorem fact202 : ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Helly.Space) := by
  have h348 : (TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Helly.Space) → (CompletelyNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Helly.Space := h1
    exact («conditional_rule.hereditarily-collectionwise-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.Helly.Space)
  have h347 : ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Helly.Space) := propLogic4 (CompletelyNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Helly.Space) fact201 h348
  exact h347

private theorem fact203 : ¬(TopologyByExample.MonotonicallyNormalSpace TopologyByExample.Helly.Space) := by
  have h349 : (TopologyByExample.MonotonicallyNormalSpace TopologyByExample.Helly.Space) → (TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : TopologyByExample.MonotonicallyNormalSpace TopologyByExample.Helly.Space := h1
    exact («conditional_rule.monotonically-normal-implies-hereditarily-collectionwise-normal» (X := X) : TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Helly.Space)
  have h346 : ¬(TopologyByExample.MonotonicallyNormalSpace TopologyByExample.Helly.Space) := propLogic4 (TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.MonotonicallyNormalSpace TopologyByExample.Helly.Space) fact202 h349
  exact h346

private theorem fact204 : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.injectivelyPathConnectedSpace

private theorem fact205 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space := by
  have h353 : (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Helly.Space) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Helly.Space := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space)
  have h352 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space := propLogic0 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) fact204 h353
  exact h352

private theorem fact206 : PreconnectedSpace TopologyByExample.Helly.Space := by
  have h354 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) → (PreconnectedSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Helly.Space)
  have h351 : PreconnectedSpace TopologyByExample.Helly.Space := propLogic2 (PreconnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) fact205 h354
  exact h351

private theorem fact207 : CompactSpace TopologyByExample.Helly.Space ∧ T2Space TopologyByExample.Helly.Space ∧ PreconnectedSpace TopologyByExample.Helly.Space := by
  have h355 : (CompactSpace TopologyByExample.Helly.Space) → (T2Space TopologyByExample.Helly.Space) → (PreconnectedSpace TopologyByExample.Helly.Space) → (CompactSpace TopologyByExample.Helly.Space ∧ T2Space TopologyByExample.Helly.Space ∧ PreconnectedSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Helly.Space := h1
    let : T2Space TopologyByExample.Helly.Space := h2
    let : PreconnectedSpace TopologyByExample.Helly.Space := h3
    exact («conditional_rule.conditions-imply-continuum-space» (X := X) : CompactSpace TopologyByExample.Helly.Space ∧ T2Space TopologyByExample.Helly.Space ∧ PreconnectedSpace TopologyByExample.Helly.Space)
  have h350 : CompactSpace TopologyByExample.Helly.Space ∧ T2Space TopologyByExample.Helly.Space ∧ PreconnectedSpace TopologyByExample.Helly.Space := propLogic28 (CompactSpace TopologyByExample.Helly.Space) (PreconnectedSpace TopologyByExample.Helly.Space) (CompactSpace TopologyByExample.Helly.Space ∧ T2Space TopologyByExample.Helly.Space ∧ PreconnectedSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) fact197 fact199 fact206 h355
  exact h350

private theorem fact208 : NormalSpace TopologyByExample.Helly.Space := by
  have h361 : (CompactSpace TopologyByExample.Helly.Space) → (T2Space TopologyByExample.Helly.Space) → (NormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1 h2
    let : CompactSpace TopologyByExample.Helly.Space := h1
    let : T2Space TopologyByExample.Helly.Space := h2
    exact («conditional_rule.compact-t2-implies-normal» (X := X) : NormalSpace TopologyByExample.Helly.Space)
  have h360 : NormalSpace TopologyByExample.Helly.Space := propLogic8 (CompactSpace TopologyByExample.Helly.Space) (NormalSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) fact197 fact199 h361
  exact h360

private theorem fact209 : ParacompactSpace TopologyByExample.Helly.Space := by
  have h363 : (CompactSpace TopologyByExample.Helly.Space) → (ParacompactSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : CompactSpace TopologyByExample.Helly.Space := h1
    exact («conditional_rule.compact-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.Helly.Space)
  have h362 : ParacompactSpace TopologyByExample.Helly.Space := propLogic0 (CompactSpace TopologyByExample.Helly.Space) (ParacompactSpace TopologyByExample.Helly.Space) fact197 h363
  exact h362

private theorem fact210 : TopologyByExample.FullyT4Space TopologyByExample.Helly.Space := by
  have h364 : (NormalSpace TopologyByExample.Helly.Space) → (ParacompactSpace TopologyByExample.Helly.Space) → (TopologyByExample.FullyT4Space TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1 h2
    let : NormalSpace TopologyByExample.Helly.Space := h1
    let : ParacompactSpace TopologyByExample.Helly.Space := h2
    exact («conditional_rule.normal-paracompact-implies-fully-t4» (X := X) : TopologyByExample.FullyT4Space TopologyByExample.Helly.Space)
  have h359 : TopologyByExample.FullyT4Space TopologyByExample.Helly.Space := propLogic1 (TopologyByExample.FullyT4Space TopologyByExample.Helly.Space) (NormalSpace TopologyByExample.Helly.Space) (ParacompactSpace TopologyByExample.Helly.Space) fact208 fact209 h364
  exact h359

private theorem fact211 : TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.Helly.Space := by
  have h365 : (TopologyByExample.FullyT4Space TopologyByExample.Helly.Space) → (TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : TopologyByExample.FullyT4Space TopologyByExample.Helly.Space := h1
    exact («conditional_rule.fully-t4-implies-strongly-collectionwise-normal» (X := X) : TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.Helly.Space)
  have h358 : TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.Helly.Space := propLogic0 (TopologyByExample.FullyT4Space TopologyByExample.Helly.Space) (TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.Helly.Space) fact210 h365
  exact h358

private theorem fact212 : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Helly.Space := by
  have h366 : (TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.Helly.Space) → (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.Helly.Space := h1
    exact («conditional_rule.strongly-collectionwise-normal-implies-collectionwise-normal» (X := X) : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Helly.Space)
  have h357 : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Helly.Space := propLogic2 (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.Helly.Space) fact211 h366
  exact h357

private theorem fact213 : T1Space TopologyByExample.Helly.Space := by
  have h368 : (T2Space TopologyByExample.Helly.Space) → (T1Space TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : T2Space TopologyByExample.Helly.Space := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.Helly.Space)
  have h367 : T1Space TopologyByExample.Helly.Space := propLogic2 (T1Space TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) fact199 h368
  exact h367

private theorem fact214 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) := by
  have h371 : (PerfectlyNormalSpace TopologyByExample.Helly.Space) → (CompletelyNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.Helly.Space := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.Helly.Space)
  have h370 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) := propLogic4 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) fact201 h371
  exact h370

private theorem fact215 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) := by
  have h372 : (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) → (PerfectlyNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.Helly.Space)
  have h369 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) := propLogic5 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) fact214 h372
  exact h369

private theorem fact216 : ¬(TopologyByExample.Develop.Developable TopologyByExample.Helly.Space) := by
  have h373 : (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Helly.Space) → (T1Space TopologyByExample.Helly.Space) → (TopologyByExample.Develop.Developable TopologyByExample.Helly.Space) → (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1 h2 h3
    let : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Helly.Space := h1
    let : T1Space TopologyByExample.Helly.Space := h2
    let : TopologyByExample.Develop.Developable TopologyByExample.Helly.Space := h3
    exact («conditional_rule.collectionwise-normal-t1-developable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)
  have h356 : ¬(TopologyByExample.Develop.Developable TopologyByExample.Helly.Space) := propLogic29 (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.Develop.Developable TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (T1Space TopologyByExample.Helly.Space) fact212 fact213 fact215 h373
  exact h356

private theorem fact217 : T0Space TopologyByExample.Helly.Space := by
  have h376 : (T1Space TopologyByExample.Helly.Space) → (T0Space TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : T1Space TopologyByExample.Helly.Space := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.Helly.Space)
  have h375 : T0Space TopologyByExample.Helly.Space := propLogic2 (T0Space TopologyByExample.Helly.Space) (T1Space TopologyByExample.Helly.Space) fact213 h376
  exact h375

private theorem fact218 : SigmaCompactSpace TopologyByExample.Helly.Space := by
  have h380 : (CompactSpace TopologyByExample.Helly.Space) → (SigmaCompactSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : CompactSpace TopologyByExample.Helly.Space := h1
    exact («conditional_rule.compact-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.Helly.Space)
  have h379 : SigmaCompactSpace TopologyByExample.Helly.Space := propLogic0 (CompactSpace TopologyByExample.Helly.Space) (SigmaCompactSpace TopologyByExample.Helly.Space) fact197 h380
  exact h379

private theorem fact219 : LindelofSpace TopologyByExample.Helly.Space := by
  have h381 : (SigmaCompactSpace TopologyByExample.Helly.Space) → (LindelofSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : SigmaCompactSpace TopologyByExample.Helly.Space := h1
    exact («conditional_rule.sigma-compact-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.Helly.Space)
  have h378 : LindelofSpace TopologyByExample.Helly.Space := propLogic2 (LindelofSpace TopologyByExample.Helly.Space) (SigmaCompactSpace TopologyByExample.Helly.Space) fact218 h381
  exact h378

private theorem fact220 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance

private theorem fact221 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable

private theorem fact222 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) := by
  have h383 : (SecondCountableTopology TopologyByExample.Helly.Space) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : SecondCountableTopology TopologyByExample.Helly.Space := h1
    exact («conditional_rule.second-countable-implies-hereditarily-separable» (X := X) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)
  have h382 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) := propLogic4 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) fact221 h383
  exact h382

private theorem fact223 : ¬(TopologyByExample.LocallyMetrizableSpace TopologyByExample.Helly.Space) := by
  have h384 : (LindelofSpace TopologyByExample.Helly.Space) → (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) → (TopologyByExample.LocallyMetrizableSpace TopologyByExample.Helly.Space) → (SecondCountableTopology TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1 h2 h3
    let : LindelofSpace TopologyByExample.Helly.Space := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := h2
    let : TopologyByExample.LocallyMetrizableSpace TopologyByExample.Helly.Space := h3
    exact («conditional_rule.lindelof-separable-locally-metrizable-implies-second-countable» (X := X) : SecondCountableTopology TopologyByExample.Helly.Space)
  have h377 : ¬(TopologyByExample.LocallyMetrizableSpace TopologyByExample.Helly.Space) := propLogic29 (LindelofSpace TopologyByExample.Helly.Space) (TopologyByExample.LocallyMetrizableSpace TopologyByExample.Helly.Space) (SecondCountableTopology TopologyByExample.Helly.Space) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) fact219 fact220 fact222 h384
  exact h377

private theorem fact224 : ¬(TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.Helly.Space) := by
  have h385 : (TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.Helly.Space) → (T0Space TopologyByExample.Helly.Space) → (TopologyByExample.LocallyMetrizableSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1 h2
    let : TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.Helly.Space := h1
    let : T0Space TopologyByExample.Helly.Space := h2
    exact («conditional_rule.locally-pseudometrizable-t0-implies-locally-metrizable» (X := X) : TopologyByExample.LocallyMetrizableSpace TopologyByExample.Helly.Space)
  have h374 : ¬(TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.Helly.Space) := propLogic10 (TopologyByExample.LocallyMetrizableSpace TopologyByExample.Helly.Space) (TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.Helly.Space) (T0Space TopologyByExample.Helly.Space) fact217 fact223 h385
  exact h374

private theorem fact225 : TopologyByExample.CompactTests.KOmega false TopologyByExample.Helly.Space := by
  have h388 : (CompactSpace TopologyByExample.Helly.Space) → (TopologyByExample.CompactTests.KOmega false TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : CompactSpace TopologyByExample.Helly.Space := h1
    exact («conditional_rule.compact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false TopologyByExample.Helly.Space)
  have h387 : TopologyByExample.CompactTests.KOmega false TopologyByExample.Helly.Space := propLogic0 (CompactSpace TopologyByExample.Helly.Space) (TopologyByExample.CompactTests.KOmega false TopologyByExample.Helly.Space) fact197 h388
  exact h387

private theorem fact226 : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.Helly.Space := by
  have h390 : (T2Space TopologyByExample.Helly.Space) → (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : T2Space TopologyByExample.Helly.Space := h1
    exact («conditional_rule.t2-implies-k1-hausdorff» (X := X) : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.Helly.Space)
  have h389 : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.Helly.Space := propLogic2 (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) fact199 h390
  exact h389

private theorem fact227 : TopologyByExample.CompactTests.KOmega true TopologyByExample.Helly.Space := by
  have h391 : (TopologyByExample.CompactTests.KOmega false TopologyByExample.Helly.Space) → (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.Helly.Space) → (TopologyByExample.CompactTests.KOmega true TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1 h2
    let : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.Helly.Space := h2
    exact («conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» (X := X) (h1 := h1) : TopologyByExample.CompactTests.KOmega true TopologyByExample.Helly.Space)
  have h386 : TopologyByExample.CompactTests.KOmega true TopologyByExample.Helly.Space := propLogic8 (TopologyByExample.CompactTests.KOmega false TopologyByExample.Helly.Space) (TopologyByExample.CompactTests.KOmega true TopologyByExample.Helly.Space) (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.Helly.Space) fact225 fact226 h391
  exact h386

private theorem fact228 : CountablyCompactSpace TopologyByExample.Helly.Space := by
  have h395 : (CompactSpace TopologyByExample.Helly.Space) → (CountablyCompactSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : CompactSpace TopologyByExample.Helly.Space := h1
    exact («conditional_rule.compact-implies-countably-compact» (X := X) : CountablyCompactSpace TopologyByExample.Helly.Space)
  have h394 : CountablyCompactSpace TopologyByExample.Helly.Space := propLogic0 (CompactSpace TopologyByExample.Helly.Space) (CountablyCompactSpace TopologyByExample.Helly.Space) fact197 h395
  exact h394

private theorem fact229 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.Helly.Space) := by
  have h396 : (TopologyByExample.SubmetrizableSpace TopologyByExample.Helly.Space) → (CountablyCompactSpace TopologyByExample.Helly.Space) → (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1 h2
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.Helly.Space := h1
    let : CountablyCompactSpace TopologyByExample.Helly.Space := h2
    exact («conditional_rule.submetrizable-countably-compact-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)
  have h393 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.Helly.Space) := propLogic21 (CountablyCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (TopologyByExample.SubmetrizableSpace TopologyByExample.Helly.Space) fact228 fact215 h396
  exact h393

private theorem fact230 : ¬(TopologyByExample.SeparableCompression TopologyByExample.Helly.Space) := by
  have h397 : (TopologyByExample.SeparableCompression TopologyByExample.Helly.Space) → (TopologyByExample.SubmetrizableSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : TopologyByExample.SeparableCompression TopologyByExample.Helly.Space := h1
    exact («conditional_rule.separable-compression-implies-submetrizable» (X := X) : TopologyByExample.SubmetrizableSpace TopologyByExample.Helly.Space)
  have h392 : ¬(TopologyByExample.SeparableCompression TopologyByExample.Helly.Space) := propLogic5 (TopologyByExample.SeparableCompression TopologyByExample.Helly.Space) (TopologyByExample.SubmetrizableSpace TopologyByExample.Helly.Space) fact229 h397
  exact h392

private theorem fact231 : ¬(TopologyByExample.GDeltaSpace TopologyByExample.Helly.Space) := by
  have h399 : (NormalSpace TopologyByExample.Helly.Space) → (TopologyByExample.GDeltaSpace TopologyByExample.Helly.Space) → (PerfectlyNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1 h2
    let : NormalSpace TopologyByExample.Helly.Space := h1
    let : TopologyByExample.GDeltaSpace TopologyByExample.Helly.Space := h2
    exact («conditional_rule.normal-gdelta-space-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.Helly.Space)
  have h398 : ¬(TopologyByExample.GDeltaSpace TopologyByExample.Helly.Space) := propLogic7 (TopologyByExample.GDeltaSpace TopologyByExample.Helly.Space) (NormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) fact208 fact214 h399
  exact h398

private theorem fact232 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) := by
  have h401 : (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) → (T2Space TopologyByExample.Helly.Space) → (CompletelyNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1 h2
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space := h1
    let : T2Space TopologyByExample.Helly.Space := h2
    exact («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.Helly.Space)
  have h400 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) := propLogic10 (CompletelyNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) fact199 fact201 h401
  exact h400

private theorem fact233 : ¬(TopologyByExample.CountableNetwork TopologyByExample.Helly.Space) := by
  have h405 : (TopologyByExample.CountableNetwork TopologyByExample.Helly.Space) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : TopologyByExample.CountableNetwork TopologyByExample.Helly.Space := h1
    exact («conditional_rule.countable-network-implies-hereditarily-separable» (X := X) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)
  have h404 : ¬(TopologyByExample.CountableNetwork TopologyByExample.Helly.Space) := propLogic5 (TopologyByExample.CountableNetwork TopologyByExample.Helly.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) fact221 h405
  exact h404

private theorem fact234 : ¬(TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.Helly.Space) := by
  have h406 : (CountablyCompactSpace TopologyByExample.Helly.Space) → (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.Helly.Space) → (TopologyByExample.CountableNetwork TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.Helly.Space := h1
    let : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.Helly.Space := h2
    exact («conditional_rule.countably-compact-sigma-locally-finite-network-implies-countable-network» (X := X) : TopologyByExample.CountableNetwork TopologyByExample.Helly.Space)
  have h403 : ¬(TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.Helly.Space) := propLogic24 (TopologyByExample.CountableNetwork TopologyByExample.Helly.Space) (CountablyCompactSpace TopologyByExample.Helly.Space) (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.Helly.Space) fact228 fact233 h406
  exact h403

private theorem fact235 : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.Helly.Space) := by
  have h407 : (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.Helly.Space) → (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.Helly.Space := h1
    exact («conditional_rule.sigma-locally-finite-k-network-implies-sigma-locally-finite-network» (X := X) : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.Helly.Space)
  have h402 : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.Helly.Space) := propLogic5 (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.Helly.Space) (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.Helly.Space) fact234 h407
  exact h402

private theorem fact236 : ContractibleSpace TopologyByExample.Helly.Space := TopologyByExample.HomotopyMore.helly

private theorem fact237 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.Helly.Space) := by
  have h409 : (ContractibleSpace TopologyByExample.Helly.Space) → (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.Helly.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    let : ContractibleSpace TopologyByExample.Helly.Space := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.Helly.Space))
  have h408 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.Helly.Space) := propLogic0 (ContractibleSpace TopologyByExample.Helly.Space) (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.Helly.Space)) fact236 h409
  exact h408

private theorem fact238 : TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo ℝ) := by
  have h413 : TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (TopologyByExample.CoverGames.fortissimo))
  exact h413

private theorem fact239 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h415 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := TopologyByExample.OrdinalSpace.countable_Iio_omega0_add_one
  have h414 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_countable := h415
    exact (inferInstance))
  exact h414

private theorem fact240 : TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h416 : (((TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo ℝ)) → (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    exact («conditional_rule.strategically-rothberger-product-countable» (X := X) (Y := Y) : ((TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo ℝ)) → (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))))
  have h412 : TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic30 (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo ℝ)) (TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) fact238 fact239 h416
  exact h412

private theorem fact241 : TopologyByExample.CoverGames.Wins .point .one .sequence (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h417 : (TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (TopologyByExample.CoverGames.Wins .point .one .sequence (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    intro h1
    exact («conditional_rule.strategically-rothberger-implies-rothberger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .one .sequence (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h411 : TopologyByExample.CoverGames.Wins .point .one .sequence (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic2 (TopologyByExample.CoverGames.Wins .point .one .sequence (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) fact240 h417
  exact h411

private theorem fact242 : TopologyByExample.CoverGames.Wins .point .fin .sequence (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h418 : (TopologyByExample.CoverGames.Wins .point .one .sequence (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (TopologyByExample.CoverGames.Wins .point .fin .sequence (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    intro h1
    exact («conditional_rule.rothberger-implies-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .sequence (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h410 : TopologyByExample.CoverGames.Wins .point .fin .sequence (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic2 (TopologyByExample.CoverGames.Wins .point .fin .sequence (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TopologyByExample.CoverGames.Wins .point .one .sequence (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) fact241 h418
  exact h410

private theorem fact243 : TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo ℝ) := by
  have h421 : TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.anticompactSpace))
  exact h421

private theorem fact244 : ¬(Countable (TopologyByExample.Fortissimo ℝ)) := by
  have h423 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h423
  have h422 : ¬(Countable (TopologyByExample.Fortissimo ℝ)) := (by
    let X := ℝ
    let h_uncountable := h423
    exact (TopologyByExample.Fortissimo.not_countable))
  exact h422

private theorem fact245 : ¬(SigmaCompactSpace (TopologyByExample.Fortissimo ℝ)) := by
  have h424 : (TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo ℝ)) → (SigmaCompactSpace (TopologyByExample.Fortissimo ℝ)) → (Countable (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1 h2
    let : TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo ℝ) := h1
    let : SigmaCompactSpace (TopologyByExample.Fortissimo ℝ) := h2
    exact («conditional_rule.anticompact-sigma-compact-implies-countable» (X := X) : Countable (TopologyByExample.Fortissimo ℝ))
  have h420 : ¬(SigmaCompactSpace (TopologyByExample.Fortissimo ℝ)) := propLogic20 (TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo ℝ)) (Countable (TopologyByExample.Fortissimo ℝ)) (SigmaCompactSpace (TopologyByExample.Fortissimo ℝ)) fact243 fact244 h424
  exact h420

private theorem condition246 : Nonempty (TopologyByExample.Fortissimo ℝ) := by
  have h425 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  exact h425

private theorem condition247 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h428 : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
  have h427 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_above_omega := h428
    exact (⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩))
  exact h427

private theorem fact248 : ¬(SigmaCompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h426 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition246
  have h429 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := condition247
  have h430 : ((SigmaCompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ↔ (SigmaCompactSpace (TopologyByExample.Fortissimo ℝ)) ∧ (SigmaCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))) := by
    clear * - h426 h429
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    let : Nonempty (TopologyByExample.Fortissimo ℝ) := h426
    let : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h429
    exact («conditional_rule.product-sigma-compact» (X := X) (Y := Y) : (SigmaCompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) ↔ (SigmaCompactSpace (TopologyByExample.Fortissimo ℝ)) ∧ (SigmaCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))))
  have h419 : ¬(SigmaCompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic31 (SigmaCompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (SigmaCompactSpace (TopologyByExample.Fortissimo ℝ)) (SigmaCompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) fact245 h430
  exact h419

private theorem fact249 : ¬(CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := TopologyByExample.DieudonnePlank.not_completelyNormalSpace

private theorem fact250 : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) := by
  have h433 : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.zeroDimensionalSpace))
  exact h433

private theorem fact251 : TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h435 : TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    exact (TopologyByExample.OrdinalSpace.scatteredSpace))
  exact h435

private theorem fact252 : TopologyByExample.EmbeddableInRealLine (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := TopologyByExample.PolishSpaces.countableSuccessorOrdinal_embeddableInRealLine

private theorem fact253 : TopologicalSpace.MetrizableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h437 : (TopologyByExample.EmbeddableInRealLine (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TopologicalSpace.MetrizableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1
    let : TopologyByExample.EmbeddableInRealLine (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    exact («conditional_rule.embeddable-in-real-line-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h436 : TopologicalSpace.MetrizableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic0 (TopologyByExample.EmbeddableInRealLine (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologicalSpace.MetrizableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) fact252 h437
  exact h436

private theorem fact254 : ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h438 : (TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TopologicalSpace.MetrizableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    let : TopologicalSpace.MetrizableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h434 : ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic6 (TopologicalSpace.MetrizableSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) fact251 fact253 h438
  exact h434

private theorem fact255 : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h439 : (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ)) → (ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) := h1
    let : ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-zero-dimensional.forward» (X := X) (Y := Y) : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h432 : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic6 (ZeroDimensionalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ)) (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) fact250 fact254 h439
  exact h432

private theorem fact256 : LindelofSpace (TopologyByExample.Fortissimo ℝ) := by
  have h441 : LindelofSpace (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.lindelofSpace))
  exact h441

private theorem fact257 : CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h443 : ¬Order.IsSuccLimit ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.not_isSuccLimit_omega0_add_one
  have h442 : CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_successor := h443
    exact (TopologyByExample.OrdinalSpace.compactSpace h_successor))
  exact h442

private theorem fact258 : LindelofSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h444 : (((LindelofSpace (TopologyByExample.Fortissimo ℝ)) → (CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (LindelofSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ ((CompactSpace (TopologyByExample.Fortissimo ℝ)) → (LindelofSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (LindelofSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    exact («conditional_rule.product-lindelof-compact-factor» (X := X) (Y := Y) : ((LindelofSpace (TopologyByExample.Fortissimo ℝ)) → (CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (LindelofSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) ∧ ((CompactSpace (TopologyByExample.Fortissimo ℝ)) → (LindelofSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (LindelofSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))))
  have h440 : LindelofSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic32 (CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (CompactSpace (TopologyByExample.Fortissimo ℝ)) (LindelofSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (LindelofSpace (TopologyByExample.Fortissimo ℝ)) (LindelofSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) fact256 fact257 h444
  exact h440

private theorem fact259 : TopologyByExample.UltraparacompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h445 : (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (LindelofSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (TopologyByExample.UltraparacompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    intro h1 h2
    let : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := h1
    let : LindelofSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := h2
    exact («conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := X) : TopologyByExample.UltraparacompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h431 : TopologyByExample.UltraparacompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic11 (LindelofSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TopologyByExample.UltraparacompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) fact255 fact258 h445
  exact h431

private theorem fact260 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ) := by
  have h453 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h453
  have h452 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    let h_uncountable := h453
    exact (TopologyByExample.Fortissimo.almostDiscreteSpace))
  exact h452

private theorem fact261 : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ) := by
  have h454 : (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ)) → (TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.almost-discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ))
  have h451 : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ) := propLogic0 (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ)) (TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ)) fact260 h454
  exact h451

private theorem fact262 : T0Space (TopologyByExample.Fortissimo ℝ) := by
  have h455 : (TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ)) → (T0Space (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space (TopologyByExample.Fortissimo ℝ))
  have h450 : T0Space (TopologyByExample.Fortissimo ℝ) := propLogic0 (TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ)) (T0Space (TopologyByExample.Fortissimo ℝ)) fact261 h455
  exact h450

private theorem fact263 : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ) := by
  have h458 : (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ)) → (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ))
  have h457 : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ) := propLogic2 (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ)) (ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ)) fact250 h458
  exact h457

private theorem fact264 : RegularSpace (TopologyByExample.Fortissimo ℝ) := by
  have h459 : (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ)) → (RegularSpace (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (TopologyByExample.Fortissimo ℝ))
  have h456 : RegularSpace (TopologyByExample.Fortissimo ℝ) := propLogic0 (CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ)) (RegularSpace (TopologyByExample.Fortissimo ℝ)) fact263 h459
  exact h456

private theorem fact265 : T25Space (TopologyByExample.Fortissimo ℝ) := by
  have h460 : (T0Space (TopologyByExample.Fortissimo ℝ)) → (RegularSpace (TopologyByExample.Fortissimo ℝ)) → (T25Space (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1 h2
    let : T0Space (TopologyByExample.Fortissimo ℝ) := h1
    let : RegularSpace (TopologyByExample.Fortissimo ℝ) := h2
    exact («conditional_rule.t0-regular-implies-urysohn» (X := X) : T25Space (TopologyByExample.Fortissimo ℝ))
  have h449 : T25Space (TopologyByExample.Fortissimo ℝ) := propLogic6 (RegularSpace (TopologyByExample.Fortissimo ℝ)) (T0Space (TopologyByExample.Fortissimo ℝ)) (T25Space (TopologyByExample.Fortissimo ℝ)) fact262 fact264 h460
  exact h449

private theorem fact266 : T2Space (TopologyByExample.Fortissimo ℝ) := by
  have h461 : (T25Space (TopologyByExample.Fortissimo ℝ)) → (T2Space (TopologyByExample.Fortissimo ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    intro h1
    let : T25Space (TopologyByExample.Fortissimo ℝ) := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space (TopologyByExample.Fortissimo ℝ))
  have h448 : T2Space (TopologyByExample.Fortissimo ℝ) := propLogic2 (T2Space (TopologyByExample.Fortissimo ℝ)) (T25Space (TopologyByExample.Fortissimo ℝ)) fact265 h461
  exact h448

private theorem fact267 : ∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), @OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h463 : ∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), @OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) _ o.toPreorder := (by
      let α := (Ordinal.omega0 + 1 : Ordinal.{0})
      exact (TopologyByExample.OrdinalSpace.linearlyOrderable))
    exact h463

private theorem fact268 : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  first
  | infer_instance
  |
    have h464 : (∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), @OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) _ o.toPreorder) → (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
      clear * -
      let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
    have h462 : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic0 (∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), @OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) _ o.toPreorder) (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) fact267 h464
    exact h462

private theorem fact269 : T2Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h465 : (T2Space (TopologyByExample.Fortissimo ℝ)) → (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T2Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : T2Space (TopologyByExample.Fortissimo ℝ) := h1
    let : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-t2.forward» (X := X) (Y := Y) : T2Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h447 : T2Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic6 (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T2Space (TopologyByExample.Fortissimo ℝ)) (T2Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) fact266 fact268 h465
  exact h447

private theorem fact270 : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h466 : (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (T2Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    intro h1 h2
    let : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := h1
    let : T2Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := h2
    exact («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := X) : CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h446 : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic10 (CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (T2Space (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) fact269 fact249 h466
  exact h446

private theorem fact271 : TopologyByExample.CoverGames.Wins .point .fin .history (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h468 : (TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (TopologyByExample.CoverGames.Wins .point .fin .history (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    intro h1
    exact («conditional_rule.strategically-rothberger-implies-strategically-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .history (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h467 : TopologyByExample.CoverGames.Wins .point .fin .history (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic2 (TopologyByExample.CoverGames.Wins .point .fin .history (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) fact240 h468
  exact h467

private theorem fact272 : TopologyByExample.ContainsBetaNat TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.containsBetaNat

private theorem fact273 : TotallyDisconnectedSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.Theorems.MediumCluster9MainClosures.doubleUltrafilter_totallyDisconnectedSpace

private theorem fact274 : TopologyByExample.PunctiformSpace TopologyByExample.DoubleUltrafilter.Space := by
  have h470 : (TotallyDisconnectedSpace TopologyByExample.DoubleUltrafilter.Space) → (TopologyByExample.PunctiformSpace TopologyByExample.DoubleUltrafilter.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubleUltrafilter.Space
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.DoubleUltrafilter.Space := h1
    exact («conditional_rule.totally-disconnected-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace TopologyByExample.DoubleUltrafilter.Space)
  have h469 : TopologyByExample.PunctiformSpace TopologyByExample.DoubleUltrafilter.Space := propLogic2 (TopologyByExample.PunctiformSpace TopologyByExample.DoubleUltrafilter.Space) (TotallyDisconnectedSpace TopologyByExample.DoubleUltrafilter.Space) fact273 h470
  exact h469

private theorem fact275 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.sequentiallyDiscreteSpace

private theorem fact276 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleUltrafilter.Space := by
  have h472 : (TotallyDisconnectedSpace TopologyByExample.DoubleUltrafilter.Space) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleUltrafilter.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubleUltrafilter.Space
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.DoubleUltrafilter.Space := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleUltrafilter.Space)
  have h471 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleUltrafilter.Space := propLogic0 (TotallyDisconnectedSpace TopologyByExample.DoubleUltrafilter.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleUltrafilter.Space) fact273 h472
  exact h471

private theorem fact277 : ¬(TopologyByExample.CoherentSpace TopologyByExample.DoubleUltrafilter.Space) := TopologyByExample.DoubleUltrafilter.not_coherentSpace

private theorem fact278 : ¬(TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space) := by
  have h475 : (TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space) → (TopologyByExample.CoherentSpace TopologyByExample.DoubleUltrafilter.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubleUltrafilter.Space
    intro h1
    let : TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space := h1
    exact («conditional_rule.kc-implies-coherent» (X := X) : TopologyByExample.CoherentSpace TopologyByExample.DoubleUltrafilter.Space)
  have h474 : ¬(TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space) := propLogic4 (TopologyByExample.CoherentSpace TopologyByExample.DoubleUltrafilter.Space) (TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space) fact277 h475
  exact h474

private theorem fact279 : ¬(TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.DoubleUltrafilter.Space) := by
  have h476 : (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.DoubleUltrafilter.Space) → (TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubleUltrafilter.Space
    intro h1
    let : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.DoubleUltrafilter.Space := h1
    exact («conditional_rule.k1-hausdorff-implies-kc-space» (X := X) : TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space)
  have h473 : ¬(TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.DoubleUltrafilter.Space) := propLogic5 (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.DoubleUltrafilter.Space) (TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space) fact278 h476
  exact h473

private theorem fact280 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace

private theorem fact281 : PrespectralSpace TopologyByExample.SpecRealSpace := by
  have h478 : (TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace) → (PrespectralSpace TopologyByExample.SpecRealSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.SpecRealSpace
    intro h1
    let : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := h1
    exact («conditional_rule.noetherian-implies-compact-open-basis» (X := X) : PrespectralSpace TopologyByExample.SpecRealSpace)
  have h477 : PrespectralSpace TopologyByExample.SpecRealSpace := propLogic2 (PrespectralSpace TopologyByExample.SpecRealSpace) (TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace) fact280 h478
  exact h477

private theorem fact282 : ¬(NormalSpace TopologyByExample.SpecRealSpace) := TopologyByExample.specRealSpace_not_normalSpace

private theorem fact283 : ¬(TopologyByExample.UltranormalSpace TopologyByExample.SpecRealSpace) := by
  have h480 : (TopologyByExample.UltranormalSpace TopologyByExample.SpecRealSpace) → (NormalSpace TopologyByExample.SpecRealSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.SpecRealSpace
    intro h1
    let : TopologyByExample.UltranormalSpace TopologyByExample.SpecRealSpace := h1
    exact («conditional_rule.ultranormal-implies-normal» (X := X) : NormalSpace TopologyByExample.SpecRealSpace)
  have h479 : ¬(TopologyByExample.UltranormalSpace TopologyByExample.SpecRealSpace) := propLogic4 (NormalSpace TopologyByExample.SpecRealSpace) (TopologyByExample.UltranormalSpace TopologyByExample.SpecRealSpace) fact282 h480
  exact h479

private theorem fact284 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace

private theorem fact285 : QuasiSober TopologyByExample.SpecRealSpace := by
  have h483 : (TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace) → (QuasiSober TopologyByExample.SpecRealSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.SpecRealSpace
    intro h1
    let : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := h1
    exact («conditional_rule.sober-implies-quasi-sober» (X := X) : QuasiSober TopologyByExample.SpecRealSpace)
  have h482 : QuasiSober TopologyByExample.SpecRealSpace := propLogic2 (QuasiSober TopologyByExample.SpecRealSpace) (TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace) fact284 h483
  exact h482

private theorem fact286 : PreirreducibleSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.preirreducibleSpace

private theorem condition287 : Nonempty TopologyByExample.SpecRealSpace := by
  have h484 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h484

private theorem fact288 : TopologyByExample.HasGenericPoint TopologyByExample.SpecRealSpace := by
  have h485 : Nonempty TopologyByExample.SpecRealSpace := condition287
  have h486 : (QuasiSober TopologyByExample.SpecRealSpace) → (PreirreducibleSpace TopologyByExample.SpecRealSpace) → (TopologyByExample.HasGenericPoint TopologyByExample.SpecRealSpace) := by
    clear * - h485
    let X : Type _ := TopologyByExample.SpecRealSpace
    let : Nonempty TopologyByExample.SpecRealSpace := h485
    intro h1 h2
    let : QuasiSober TopologyByExample.SpecRealSpace := h1
    let : PreirreducibleSpace TopologyByExample.SpecRealSpace := h2
    exact («conditional_rule.quasi-sober-hyperconnected-implies-has-generic-point» (X := X) : TopologyByExample.HasGenericPoint TopologyByExample.SpecRealSpace)
  have h481 : TopologyByExample.HasGenericPoint TopologyByExample.SpecRealSpace := propLogic9 (TopologyByExample.HasGenericPoint TopologyByExample.SpecRealSpace) (PreirreducibleSpace TopologyByExample.SpecRealSpace) (QuasiSober TopologyByExample.SpecRealSpace) fact285 fact286 h486
  exact h481

private theorem fact289 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_ultraconnectedSpace

private theorem fact290 : FrechetUrysohnSpace TopologyByExample.SpecRealSpace := TopologyByExample.specRealSpace_frechetUrysohnSpace

private theorem fact291 : SequentialSpace TopologyByExample.SpecRealSpace := by
  have h490 : (FrechetUrysohnSpace TopologyByExample.SpecRealSpace) → (SequentialSpace TopologyByExample.SpecRealSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.SpecRealSpace
    intro h1
    let : FrechetUrysohnSpace TopologyByExample.SpecRealSpace := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace TopologyByExample.SpecRealSpace)
  have h489 : SequentialSpace TopologyByExample.SpecRealSpace := propLogic0 (FrechetUrysohnSpace TopologyByExample.SpecRealSpace) (SequentialSpace TopologyByExample.SpecRealSpace) fact290 h490
  exact h489

private theorem fact292 : TopologyByExample.CountablyTightSpace TopologyByExample.SpecRealSpace := by
  have h491 : (SequentialSpace TopologyByExample.SpecRealSpace) → (TopologyByExample.CountablyTightSpace TopologyByExample.SpecRealSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.SpecRealSpace
    intro h1
    let : SequentialSpace TopologyByExample.SpecRealSpace := h1
    exact («conditional_rule.sequential-implies-countable-tightness» (X := X) : TopologyByExample.CountablyTightSpace TopologyByExample.SpecRealSpace)
  have h488 : TopologyByExample.CountablyTightSpace TopologyByExample.SpecRealSpace := propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.SpecRealSpace) (SequentialSpace TopologyByExample.SpecRealSpace) fact291 h491
  exact h488

private theorem fact293 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology

private theorem fact294 : ¬(TopologyByExample.RadialMore.WellBased TopologyByExample.SpecRealSpace) := by
  have h492 : (TopologyByExample.RadialMore.WellBased TopologyByExample.SpecRealSpace) → (TopologyByExample.CountablyTightSpace TopologyByExample.SpecRealSpace) → (FirstCountableTopology TopologyByExample.SpecRealSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.SpecRealSpace
    intro h1 h2
    let : TopologyByExample.RadialMore.WellBased TopologyByExample.SpecRealSpace := h1
    let : TopologyByExample.CountablyTightSpace TopologyByExample.SpecRealSpace := h2
    exact («conditional_rule.well-based-countable-tightness-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.SpecRealSpace)
  have h487 : ¬(TopologyByExample.RadialMore.WellBased TopologyByExample.SpecRealSpace) := propLogic21 (TopologyByExample.CountablyTightSpace TopologyByExample.SpecRealSpace) (FirstCountableTopology TopologyByExample.SpecRealSpace) (TopologyByExample.RadialMore.WellBased TopologyByExample.SpecRealSpace) fact292 fact293 h492
  exact h487

private theorem fact295 : ContractibleSpace TopologyByExample.SpecRealSpace := by
  have h495 : Nonempty TopologyByExample.SpecRealSpace := condition287
  have h496 : (TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace) → (PreirreducibleSpace TopologyByExample.SpecRealSpace) → (ContractibleSpace TopologyByExample.SpecRealSpace) := by
    clear * - h495
    let X : Type _ := TopologyByExample.SpecRealSpace
    let : Nonempty TopologyByExample.SpecRealSpace := h495
    intro h1 h2
    let : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := h1
    let : PreirreducibleSpace TopologyByExample.SpecRealSpace := h2
    exact («conditional_rule.sober-hyperconnected-nonempty-implies-contractible» (X := X) : ContractibleSpace TopologyByExample.SpecRealSpace)
  have h494 : ContractibleSpace TopologyByExample.SpecRealSpace := propLogic9 (ContractibleSpace TopologyByExample.SpecRealSpace) (PreirreducibleSpace TopologyByExample.SpecRealSpace) (TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace) fact284 fact286 h496
  exact h494

private theorem fact296 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.SpecRealSpace) := by
  have h497 : (ContractibleSpace TopologyByExample.SpecRealSpace) → (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.SpecRealSpace)) := by
    clear * -
    let X : Type _ := TopologyByExample.SpecRealSpace
    intro h1
    let : ContractibleSpace TopologyByExample.SpecRealSpace := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.SpecRealSpace))
  have h493 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.SpecRealSpace) := propLogic0 (ContractibleSpace TopologyByExample.SpecRealSpace) (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.SpecRealSpace)) fact295 h497
  exact h493

private theorem fact297 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.NestedRectangles := TopologyByExample.NestedRectangles.isCompletelyMetrizableSpace

private theorem fact298 : TopologicalSpace.MetrizableSpace TopologyByExample.NestedRectangles := by
  have h502 : (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.NestedRectangles) → (TopologicalSpace.MetrizableSpace TopologyByExample.NestedRectangles) := by
    clear * -
    let X : Type _ := TopologyByExample.NestedRectangles
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.NestedRectangles := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.NestedRectangles)
  have h501 : TopologicalSpace.MetrizableSpace TopologyByExample.NestedRectangles := propLogic0 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.NestedRectangles) (TopologicalSpace.MetrizableSpace TopologyByExample.NestedRectangles) fact297 h502
  exact h501

private theorem fact299 : PerfectlyNormalSpace TopologyByExample.NestedRectangles := by
  have h503 : (TopologicalSpace.MetrizableSpace TopologyByExample.NestedRectangles) → (PerfectlyNormalSpace TopologyByExample.NestedRectangles) := by
    clear * -
    let X : Type _ := TopologyByExample.NestedRectangles
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.NestedRectangles := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.NestedRectangles)
  have h500 : PerfectlyNormalSpace TopologyByExample.NestedRectangles := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.NestedRectangles) (PerfectlyNormalSpace TopologyByExample.NestedRectangles) fact298 h503
  exact h500

private theorem fact300 : CompletelyNormalSpace TopologyByExample.NestedRectangles := by
  have h504 : (PerfectlyNormalSpace TopologyByExample.NestedRectangles) → (CompletelyNormalSpace TopologyByExample.NestedRectangles) := by
    clear * -
    let X : Type _ := TopologyByExample.NestedRectangles
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.NestedRectangles := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.NestedRectangles)
  have h499 : CompletelyNormalSpace TopologyByExample.NestedRectangles := propLogic2 (CompletelyNormalSpace TopologyByExample.NestedRectangles) (PerfectlyNormalSpace TopologyByExample.NestedRectangles) fact299 h504
  exact h499

private theorem fact301 : T2Space TopologyByExample.NestedRectangles := by
  have h506 : (TopologicalSpace.MetrizableSpace TopologyByExample.NestedRectangles) → (T2Space TopologyByExample.NestedRectangles) := by
    clear * -
    let X : Type _ := TopologyByExample.NestedRectangles
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.NestedRectangles := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.NestedRectangles)
  have h505 : T2Space TopologyByExample.NestedRectangles := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.NestedRectangles) (T2Space TopologyByExample.NestedRectangles) fact298 h506
  exact h505

private theorem fact302 : CompletelyNormalSpace TopologyByExample.NestedRectangles ∧ T2Space TopologyByExample.NestedRectangles := by
  have h507 : (CompletelyNormalSpace TopologyByExample.NestedRectangles) → (T2Space TopologyByExample.NestedRectangles) → (CompletelyNormalSpace TopologyByExample.NestedRectangles ∧ T2Space TopologyByExample.NestedRectangles) := by
    clear * -
    let X : Type _ := TopologyByExample.NestedRectangles
    intro h1 h2
    let : CompletelyNormalSpace TopologyByExample.NestedRectangles := h1
    let : T2Space TopologyByExample.NestedRectangles := h2
    exact («conditional_rule.conditions-imply-completely-normal-hausdorff» (X := X) : CompletelyNormalSpace TopologyByExample.NestedRectangles ∧ T2Space TopologyByExample.NestedRectangles)
  have h498 : CompletelyNormalSpace TopologyByExample.NestedRectangles ∧ T2Space TopologyByExample.NestedRectangles := propLogic8 (CompletelyNormalSpace TopologyByExample.NestedRectangles) (CompletelyNormalSpace TopologyByExample.NestedRectangles ∧ T2Space TopologyByExample.NestedRectangles) (T2Space TopologyByExample.NestedRectangles) fact300 fact301 h507
  exact h498

private theorem fact303 : ¬(TopologyByExample.ConnectedQuasicomponents TopologyByExample.NestedRectangles) := TopologyByExample.NestedRectangles.not_connectedQuasicomponents

private theorem fact304 : ParacompactSpace TopologyByExample.NestedRectangles := by
  have h512 : (TopologicalSpace.MetrizableSpace TopologyByExample.NestedRectangles) → (ParacompactSpace TopologyByExample.NestedRectangles) := by
    clear * -
    let X : Type _ := TopologyByExample.NestedRectangles
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.NestedRectangles := h1
    exact («conditional_rule.metrizable-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.NestedRectangles)
  have h511 : ParacompactSpace TopologyByExample.NestedRectangles := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.NestedRectangles) (ParacompactSpace TopologyByExample.NestedRectangles) fact298 h512
  exact h511

private theorem fact305 : NormalSpace TopologyByExample.NestedRectangles := by
  have h513 : (ParacompactSpace TopologyByExample.NestedRectangles) → (T2Space TopologyByExample.NestedRectangles) → (NormalSpace TopologyByExample.NestedRectangles) := by
    clear * -
    let X : Type _ := TopologyByExample.NestedRectangles
    intro h1 h2
    let : ParacompactSpace TopologyByExample.NestedRectangles := h1
    let : T2Space TopologyByExample.NestedRectangles := h2
    exact («conditional_rule.paracompact-t2-implies-normal» (X := X) : NormalSpace TopologyByExample.NestedRectangles)
  have h510 : NormalSpace TopologyByExample.NestedRectangles := propLogic1 (NormalSpace TopologyByExample.NestedRectangles) (ParacompactSpace TopologyByExample.NestedRectangles) (T2Space TopologyByExample.NestedRectangles) fact304 fact301 h513
  exact h510

private theorem fact306 : TopologyByExample.FullyT4Space TopologyByExample.NestedRectangles := by
  have h514 : (NormalSpace TopologyByExample.NestedRectangles) → (ParacompactSpace TopologyByExample.NestedRectangles) → (TopologyByExample.FullyT4Space TopologyByExample.NestedRectangles) := by
    clear * -
    let X : Type _ := TopologyByExample.NestedRectangles
    intro h1 h2
    let : NormalSpace TopologyByExample.NestedRectangles := h1
    let : ParacompactSpace TopologyByExample.NestedRectangles := h2
    exact («conditional_rule.normal-paracompact-implies-fully-t4» (X := X) : TopologyByExample.FullyT4Space TopologyByExample.NestedRectangles)
  have h509 : TopologyByExample.FullyT4Space TopologyByExample.NestedRectangles := propLogic1 (TopologyByExample.FullyT4Space TopologyByExample.NestedRectangles) (NormalSpace TopologyByExample.NestedRectangles) (ParacompactSpace TopologyByExample.NestedRectangles) fact305 fact304 h514
  exact h509

private theorem fact307 : T1Space TopologyByExample.NestedRectangles := by
  have h516 : (T2Space TopologyByExample.NestedRectangles) → (T1Space TopologyByExample.NestedRectangles) := by
    clear * -
    let X : Type _ := TopologyByExample.NestedRectangles
    intro h1
    let : T2Space TopologyByExample.NestedRectangles := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.NestedRectangles)
  have h515 : T1Space TopologyByExample.NestedRectangles := propLogic2 (T1Space TopologyByExample.NestedRectangles) (T2Space TopologyByExample.NestedRectangles) fact301 h516
  exact h515

private theorem fact308 : TopologyByExample.FullyT4Space TopologyByExample.NestedRectangles ∧ T1Space TopologyByExample.NestedRectangles := by
  have h517 : (TopologyByExample.FullyT4Space TopologyByExample.NestedRectangles) → (T1Space TopologyByExample.NestedRectangles) → (TopologyByExample.FullyT4Space TopologyByExample.NestedRectangles ∧ T1Space TopologyByExample.NestedRectangles) := by
    clear * -
    let X : Type _ := TopologyByExample.NestedRectangles
    intro h1 h2
    let : TopologyByExample.FullyT4Space TopologyByExample.NestedRectangles := h1
    let : T1Space TopologyByExample.NestedRectangles := h2
    exact («conditional_rule.fully-t4-t1-implies-fully-normal» (X := X) : TopologyByExample.FullyT4Space TopologyByExample.NestedRectangles ∧ T1Space TopologyByExample.NestedRectangles)
  have h508 : TopologyByExample.FullyT4Space TopologyByExample.NestedRectangles ∧ T1Space TopologyByExample.NestedRectangles := propLogic1 (TopologyByExample.FullyT4Space TopologyByExample.NestedRectangles ∧ T1Space TopologyByExample.NestedRectangles) (TopologyByExample.FullyT4Space TopologyByExample.NestedRectangles) (T1Space TopologyByExample.NestedRectangles) fact306 fact307 h517
  exact h508

private theorem fact309 : ¬(TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_collectionwiseHausdorff

private theorem fact310 : ZeroDimensionalSpace TopologyByExample.BingExampleG.Space := inferInstance

private theorem fact311 : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleG.Space := inferInstance

private theorem fact312 : T0Space TopologyByExample.BingExampleG.Space := by
  have h522 : (TopologyByExample.ScatteredSpace TopologyByExample.BingExampleG.Space) → (T0Space TopologyByExample.BingExampleG.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BingExampleG.Space
    intro h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleG.Space := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space TopologyByExample.BingExampleG.Space)
  have h521 : T0Space TopologyByExample.BingExampleG.Space := propLogic0 (TopologyByExample.ScatteredSpace TopologyByExample.BingExampleG.Space) (T0Space TopologyByExample.BingExampleG.Space) fact311 h522
  exact h521

private theorem fact313 : TotallySeparatedSpace TopologyByExample.BingExampleG.Space := by
  have h523 : (ZeroDimensionalSpace TopologyByExample.BingExampleG.Space) → (T0Space TopologyByExample.BingExampleG.Space) → (TotallySeparatedSpace TopologyByExample.BingExampleG.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BingExampleG.Space
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.BingExampleG.Space := h1
    let : T0Space TopologyByExample.BingExampleG.Space := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.BingExampleG.Space)
  have h520 : TotallySeparatedSpace TopologyByExample.BingExampleG.Space := propLogic11 (T0Space TopologyByExample.BingExampleG.Space) (TotallySeparatedSpace TopologyByExample.BingExampleG.Space) (ZeroDimensionalSpace TopologyByExample.BingExampleG.Space) fact310 fact312 h523
  exact h520

private theorem fact314 : TotallyDisconnectedSpace TopologyByExample.BingExampleG.Space := by
  have h524 : (TotallySeparatedSpace TopologyByExample.BingExampleG.Space) → (TotallyDisconnectedSpace TopologyByExample.BingExampleG.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BingExampleG.Space
    intro h1
    let : TotallySeparatedSpace TopologyByExample.BingExampleG.Space := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.BingExampleG.Space)
  have h519 : TotallyDisconnectedSpace TopologyByExample.BingExampleG.Space := propLogic2 (TotallyDisconnectedSpace TopologyByExample.BingExampleG.Space) (TotallySeparatedSpace TopologyByExample.BingExampleG.Space) fact313 h524
  exact h519

private theorem fact315 : TopologyByExample.PunctiformSpace TopologyByExample.BingExampleG.Space := by
  have h525 : (TotallyDisconnectedSpace TopologyByExample.BingExampleG.Space) → (TopologyByExample.PunctiformSpace TopologyByExample.BingExampleG.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BingExampleG.Space
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.BingExampleG.Space := h1
    exact («conditional_rule.totally-disconnected-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace TopologyByExample.BingExampleG.Space)
  have h518 : TopologyByExample.PunctiformSpace TopologyByExample.BingExampleG.Space := propLogic2 (TopologyByExample.PunctiformSpace TopologyByExample.BingExampleG.Space) (TotallyDisconnectedSpace TopologyByExample.BingExampleG.Space) fact314 h525
  exact h518

private theorem fact316 : ¬(3 ≤ Cardinal.mk Bool) := TopologyByExample.SmallCardinalities.not_three Cardinal.mk_bool

private theorem fact317 : DiscreteTopology Bool := by
  have h528 : DiscreteTopology Bool := (by
    let X := Bool
    exact (inferInstance))
  exact h528

private theorem fact318 : ¬(Subsingleton Bool) := by
  have h530 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h530
  have h529 : ¬(Subsingleton Bool) := (by
    let X := Bool
    let h_nontrivial := h530
    exact (not_subsingleton X))
  exact h529

private theorem fact319 : ¬(PreconnectedSpace Bool) := by
  have h531 : (DiscreteTopology Bool) → (PreconnectedSpace Bool) → (Subsingleton Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1 h2
    let : DiscreteTopology Bool := h1
    let : PreconnectedSpace Bool := h2
    exact («conditional_rule.discrete-connected-implies-subsingleton» (X := X) : Subsingleton Bool)
  have h527 : ¬(PreconnectedSpace Bool) := propLogic7 (PreconnectedSpace Bool) (DiscreteTopology Bool) (Subsingleton Bool) fact317 fact318 h531
  exact h527

private theorem fact320 : ¬(TopologyByExample.StronglyConnectedSpace Bool) := by
  have h532 : (TopologyByExample.StronglyConnectedSpace Bool) → (PreconnectedSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.StronglyConnectedSpace Bool := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace Bool)
  have h526 : ¬(TopologyByExample.StronglyConnectedSpace Bool) := propLogic4 (PreconnectedSpace Bool) (TopologyByExample.StronglyConnectedSpace Bool) fact319 h532
  exact h526

private theorem fact321 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure

private theorem fact322 : TopologyByExample.BihomogeneousSpace Bool := by
  have h536 : (TopologyByExample.AdmitsTopologicalGroupStructure Bool) → (TopologyByExample.BihomogeneousSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure Bool := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace Bool)
  have h535 : TopologyByExample.BihomogeneousSpace Bool := propLogic0 (TopologyByExample.AdmitsTopologicalGroupStructure Bool) (TopologyByExample.BihomogeneousSpace Bool) fact321 h536
  exact h535

private theorem fact323 : TopologyByExample.HomogeneousSpace Bool := by
  have h537 : (TopologyByExample.BihomogeneousSpace Bool) → (TopologyByExample.HomogeneousSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.BihomogeneousSpace Bool := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace Bool)
  have h534 : TopologyByExample.HomogeneousSpace Bool := propLogic0 (TopologyByExample.BihomogeneousSpace Bool) (TopologyByExample.HomogeneousSpace Bool) fact322 h537
  exact h534

private theorem fact324 : TopologyByExample.AbelianHomeomorphismGroup Bool := TopologyByExample.HomeoGroups.bool_abelian

private theorem fact325 : TopologyByExample.UniquelyHomogeneousSpace Bool := by
  have h538 : (TopologyByExample.HomogeneousSpace Bool) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.UniquelyHomogeneousSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace Bool := h1
    let : TopologyByExample.AbelianHomeomorphismGroup Bool := h2
    exact («conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := X) : TopologyByExample.UniquelyHomogeneousSpace Bool)
  have h533 : TopologyByExample.UniquelyHomogeneousSpace Bool := propLogic6 (TopologyByExample.AbelianHomeomorphismGroup Bool) (TopologyByExample.HomogeneousSpace Bool) (TopologyByExample.UniquelyHomogeneousSpace Bool) fact323 fact324 h538
  exact h533

private theorem fact326 : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.ArcExampleCoverage.radialPlane_arc

private theorem fact327 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.submetrizableSpace

private theorem fact328 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane := by
  have h543 : (TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialPlane
    intro h1
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := h1
    exact («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane)
  have h542 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane := propLogic2 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane) (TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane) fact327 h543
  exact h542

private theorem fact329 : T25Space TopologyByExample.RadialPlane := by
  have h544 : (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane) → (T25Space TopologyByExample.RadialPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialPlane
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space TopologyByExample.RadialPlane)
  have h541 : T25Space TopologyByExample.RadialPlane := propLogic0 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane) (T25Space TopologyByExample.RadialPlane) fact328 h544
  exact h541

private theorem fact330 : T2Space TopologyByExample.RadialPlane := by
  have h545 : (T25Space TopologyByExample.RadialPlane) → (T2Space TopologyByExample.RadialPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialPlane
    intro h1
    let : T25Space TopologyByExample.RadialPlane := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space TopologyByExample.RadialPlane)
  have h540 : T2Space TopologyByExample.RadialPlane := propLogic2 (T2Space TopologyByExample.RadialPlane) (T25Space TopologyByExample.RadialPlane) fact329 h545
  exact h540

private theorem fact331 : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := by
  have h546 : (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.RadialPlane) → (T2Space TopologyByExample.RadialPlane) → (TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialPlane
    intro h1 h2
    let : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.RadialPlane := h1
    let : T2Space TopologyByExample.RadialPlane := h2
    exact («conditional_rule.arc-connected-t2-implies-embedded-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane)
  have h539 : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := propLogic8 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.RadialPlane) (TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane) (T2Space TopologyByExample.RadialPlane) fact326 fact330 h546
  exact h539

private theorem fact332 : SequentialSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.sequential

private theorem fact333 : TopologyByExample.CountablyTightSpace TopologyByExample.RadialPlane := by
  have h549 : (SequentialSpace TopologyByExample.RadialPlane) → (TopologyByExample.CountablyTightSpace TopologyByExample.RadialPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialPlane
    intro h1
    let : SequentialSpace TopologyByExample.RadialPlane := h1
    exact («conditional_rule.sequential-implies-countable-tightness» (X := X) : TopologyByExample.CountablyTightSpace TopologyByExample.RadialPlane)
  have h548 : TopologyByExample.CountablyTightSpace TopologyByExample.RadialPlane := propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.RadialPlane) (SequentialSpace TopologyByExample.RadialPlane) fact332 h549
  exact h548

private theorem fact334 : ¬(FrechetUrysohnSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_frechetUrysohnSpace

private theorem fact335 : ¬(TopologyByExample.RadialSpace TopologyByExample.RadialPlane) := by
  have h550 : (TopologyByExample.RadialSpace TopologyByExample.RadialPlane) → (TopologyByExample.CountablyTightSpace TopologyByExample.RadialPlane) → (FrechetUrysohnSpace TopologyByExample.RadialPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialPlane
    intro h1 h2
    let : TopologyByExample.RadialSpace TopologyByExample.RadialPlane := h1
    let : TopologyByExample.CountablyTightSpace TopologyByExample.RadialPlane := h2
    exact («conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace TopologyByExample.RadialPlane)
  have h547 : ¬(TopologyByExample.RadialSpace TopologyByExample.RadialPlane) := propLogic21 (TopologyByExample.CountablyTightSpace TopologyByExample.RadialPlane) (FrechetUrysohnSpace TopologyByExample.RadialPlane) (TopologyByExample.RadialSpace TopologyByExample.RadialPlane) fact333 fact334 h550
  exact h547

private theorem fact336 : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.locallyInjectivelyPathConnectedSpace

private theorem fact337 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := by
  have h552 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.RadialPlane) → (T2Space TopologyByExample.RadialPlane) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialPlane
    intro h1 h2
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.RadialPlane := h1
    let : T2Space TopologyByExample.RadialPlane := h2
    exact («conditional_rule.locally-arc-connected-t2-implies-locally-embedded-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane)
  have h551 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := propLogic8 (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.RadialPlane) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane) (T2Space TopologyByExample.RadialPlane) fact336 fact330 h552
  exact h551

private theorem fact338 : TopologyByExample.EmbedsInWGroup TopologyByExample.ThomasPlank := TopologyByExample.PointGames.thomas

private theorem fact339 : FrechetUrysohnSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.frechetUrysohnSpace

private theorem fact340 : SequentialSpace TopologyByExample.ThomasPlank := by
  have h556 : (FrechetUrysohnSpace TopologyByExample.ThomasPlank) → (SequentialSpace TopologyByExample.ThomasPlank) := by
    clear * -
    let X : Type _ := TopologyByExample.ThomasPlank
    intro h1
    let : FrechetUrysohnSpace TopologyByExample.ThomasPlank := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace TopologyByExample.ThomasPlank)
  have h555 : SequentialSpace TopologyByExample.ThomasPlank := propLogic0 (FrechetUrysohnSpace TopologyByExample.ThomasPlank) (SequentialSpace TopologyByExample.ThomasPlank) fact339 h556
  exact h555

private theorem fact341 : TopologyByExample.CountablyTightSpace TopologyByExample.ThomasPlank := by
  have h557 : (SequentialSpace TopologyByExample.ThomasPlank) → (TopologyByExample.CountablyTightSpace TopologyByExample.ThomasPlank) := by
    clear * -
    let X : Type _ := TopologyByExample.ThomasPlank
    intro h1
    let : SequentialSpace TopologyByExample.ThomasPlank := h1
    exact («conditional_rule.sequential-implies-countable-tightness» (X := X) : TopologyByExample.CountablyTightSpace TopologyByExample.ThomasPlank)
  have h554 : TopologyByExample.CountablyTightSpace TopologyByExample.ThomasPlank := propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.ThomasPlank) (SequentialSpace TopologyByExample.ThomasPlank) fact340 h557
  exact h554

private theorem fact342 : ¬(FirstCountableTopology TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_firstCountableTopology

private theorem fact343 : ¬(TopologyByExample.RadialMore.WellBased TopologyByExample.ThomasPlank) := by
  have h558 : (TopologyByExample.RadialMore.WellBased TopologyByExample.ThomasPlank) → (TopologyByExample.CountablyTightSpace TopologyByExample.ThomasPlank) → (FirstCountableTopology TopologyByExample.ThomasPlank) := by
    clear * -
    let X : Type _ := TopologyByExample.ThomasPlank
    intro h1 h2
    let : TopologyByExample.RadialMore.WellBased TopologyByExample.ThomasPlank := h1
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ThomasPlank := h2
    exact («conditional_rule.well-based-countable-tightness-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.ThomasPlank)
  have h553 : ¬(TopologyByExample.RadialMore.WellBased TopologyByExample.ThomasPlank) := propLogic21 (TopologyByExample.CountablyTightSpace TopologyByExample.ThomasPlank) (FirstCountableTopology TopologyByExample.ThomasPlank) (TopologyByExample.RadialMore.WellBased TopologyByExample.ThomasPlank) fact341 fact342 h558
  exact h553

private theorem fact344 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_pseudonormal

private theorem fact345 : CompletelyRegularSpace TopologyByExample.ThomasPlank := by
  have h561 : (TopologyByExample.EmbedsInWGroup TopologyByExample.ThomasPlank) → (CompletelyRegularSpace TopologyByExample.ThomasPlank) := by
    clear * -
    let X : Type _ := TopologyByExample.ThomasPlank
    intro h1
    let : TopologyByExample.EmbedsInWGroup TopologyByExample.ThomasPlank := h1
    exact («conditional_rule.embeds-in-w-group-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.ThomasPlank)
  have h560 : CompletelyRegularSpace TopologyByExample.ThomasPlank := propLogic2 (CompletelyRegularSpace TopologyByExample.ThomasPlank) (TopologyByExample.EmbedsInWGroup TopologyByExample.ThomasPlank) fact338 h561
  exact h560

private theorem fact346 : RegularSpace TopologyByExample.ThomasPlank := by
  have h562 : (CompletelyRegularSpace TopologyByExample.ThomasPlank) → (RegularSpace TopologyByExample.ThomasPlank) := by
    clear * -
    let X : Type _ := TopologyByExample.ThomasPlank
    intro h1
    let : CompletelyRegularSpace TopologyByExample.ThomasPlank := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace TopologyByExample.ThomasPlank)
  have h559 : RegularSpace TopologyByExample.ThomasPlank := propLogic0 (CompletelyRegularSpace TopologyByExample.ThomasPlank) (RegularSpace TopologyByExample.ThomasPlank) fact345 h562
  exact h559

private theorem fact347 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) := TopologyByExample.Spaces.Incidence.Periodic.System.many TopologyByExample.Spaces.Incidence.Periodic.spectrum

private theorem fact348 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.System.orbits TopologyByExample.Spaces.Incidence.Periodic.spectrum

private theorem fact349 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Spaces.DeletedFortCube.Space) := TopologyByExample.Spaces.DeletedFortCube.not_dimAtMostOneSpace

private theorem fact350 : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.DeletedFortCube.Space := TopologyByExample.ScatteredGaps.fort

private theorem fact351 : TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension ℕ) := by
  have h564 : TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension ℕ) := (by
    let X := ℕ
    exact (TopologyByExample.OpenExtension.hasDispersionPoint_iff.mpr inferInstance))
  exact h564

private theorem fact352 : TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension ℕ) := by
  have h565 : (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension ℕ)) → (TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ℕ
    intro h1
    let : TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension ℕ) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension ℕ))
  have h563 : TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension ℕ) := propLogic2 (TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension ℕ)) (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension ℕ)) fact351 h565
  exact h563

private theorem fact353 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension ℕ) := by
  have h568 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h568
  have h569 : Nonempty ℕ := (by
    let X := ℕ
    let h_nontrivial := h568
    exact (inferInstance))
  let : Nonempty ℕ := h569
  have h567 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension ℕ) := (by
    let X := ℕ
    let h_nontrivial := h568
    let h_nonempty := h569
    exact (inferInstance))
  exact h567

private theorem fact354 : ¬(Finite (TopologyByExample.OpenExtension ℕ)) := by
  have h571 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h571
  have h570 : ¬(Finite (TopologyByExample.OpenExtension ℕ)) := (by
    let X := ℕ
    let h_infinite := h571
    exact (TopologyByExample.openExtension_not_finite))
  exact h570

private theorem fact355 : ¬(TopologyByExample.TorontoSpace (TopologyByExample.OpenExtension ℕ)) := by
  have h572 : (TopologyByExample.TorontoSpace (TopologyByExample.OpenExtension ℕ)) → (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension ℕ)) → (Finite (TopologyByExample.OpenExtension ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenExtension ℕ
    intro h1 h2
    let : TopologyByExample.TorontoSpace (TopologyByExample.OpenExtension ℕ) := h1
    let : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension ℕ) := h2
    exact («conditional_rule.toronto-almost-discrete-implies-finite» (X := X) : Finite (TopologyByExample.OpenExtension ℕ))
  have h566 : ¬(TopologyByExample.TorontoSpace (TopologyByExample.OpenExtension ℕ)) := propLogic21 (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension ℕ)) (Finite (TopologyByExample.OpenExtension ℕ)) (TopologyByExample.TorontoSpace (TopologyByExample.OpenExtension ℕ)) fact353 fact354 h572
  exact h566

private theorem fact356 : PreconnectedSpace TopologyByExample.LongLexicographicRay := TopologyByExample.LongLexicographicRayProfile.preconnectedSpace

private theorem fact357 : ¬(PerfectlyNormalSpace TopologyByExample.LongLexicographicRay) := TopologyByExample.LongLexicographicRayProfile.not_perfectlyNormalSpace

private theorem fact358 : ¬(Subsingleton TopologyByExample.LongLexicographicRay) := by
  have h575 : (Subsingleton TopologyByExample.LongLexicographicRay) → (PerfectlyNormalSpace TopologyByExample.LongLexicographicRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLexicographicRay
    intro h1
    let : Subsingleton TopologyByExample.LongLexicographicRay := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.perfectly-normal.True» (X := X) : PerfectlyNormalSpace TopologyByExample.LongLexicographicRay)
  have h574 : ¬(Subsingleton TopologyByExample.LongLexicographicRay) := propLogic4 (PerfectlyNormalSpace TopologyByExample.LongLexicographicRay) (Subsingleton TopologyByExample.LongLexicographicRay) fact357 h575
  exact h574

private theorem fact359 : ∃ o : LinearOrder TopologyByExample.LongLexicographicRay, @OrderTopology TopologyByExample.LongLexicographicRay _ o.toPreorder := TopologyByExample.LongLexicographicRayProfile.linearlyOrderable

private theorem fact360 : TopologyByExample.HasCutPoint TopologyByExample.LongLexicographicRay := by
  first
  | infer_instance
  |
    have h576 : (PreconnectedSpace TopologyByExample.LongLexicographicRay) → (¬(Subsingleton TopologyByExample.LongLexicographicRay)) → (∃ o : LinearOrder TopologyByExample.LongLexicographicRay, @OrderTopology TopologyByExample.LongLexicographicRay _ o.toPreorder) → (TopologyByExample.HasCutPoint TopologyByExample.LongLexicographicRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLexicographicRay
      intro h1 h2 h3
      let : PreconnectedSpace TopologyByExample.LongLexicographicRay := h1
      first
      | exact («conditional_rule.connected-linearly-orderable-has-cut-point» (X := X) (h2 := h2) (h3 := h3) : TopologyByExample.HasCutPoint TopologyByExample.LongLexicographicRay)
      | exact («conditional_rule.connected-linearly-orderable-has-cut-point» (X := X) (h2 := h2) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologyByExample.HasCutPoint TopologyByExample.LongLexicographicRay)
    have h573 : TopologyByExample.HasCutPoint TopologyByExample.LongLexicographicRay := propLogic33 (PreconnectedSpace TopologyByExample.LongLexicographicRay) (TopologyByExample.HasCutPoint TopologyByExample.LongLexicographicRay) (∃ o : LinearOrder TopologyByExample.LongLexicographicRay, @OrderTopology TopologyByExample.LongLexicographicRay _ o.toPreorder) (Subsingleton TopologyByExample.LongLexicographicRay) fact356 fact358 fact359 h576
    exact h573

private theorem fact361 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLexicographicRay := TopologyByExample.LongLexicographicRayProfile.totallyPathDisconnectedSpace

private theorem fact362 : TopologyByExample.CoverGames.SigmaRelative TopologyByExample.PointedIrrationalExtension := TopologyByExample.CoverGames.pointed_irrational

private theorem fact363 : TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.PointedIrrationalExtension := by
  have h578 : (TopologyByExample.CoverGames.SigmaRelative TopologyByExample.PointedIrrationalExtension) → (TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.PointedIrrationalExtension) := by
    clear * -
    let X : Type _ := TopologyByExample.PointedIrrationalExtension
    intro h1
    let : TopologyByExample.CoverGames.SigmaRelative TopologyByExample.PointedIrrationalExtension := h1
    exact («conditional_rule.sigma-relatively-compact-implies-markov-menger» (X := X) : TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.PointedIrrationalExtension)
  have h577 : TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.PointedIrrationalExtension := propLogic2 (TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.PointedIrrationalExtension) (TopologyByExample.CoverGames.SigmaRelative TopologyByExample.PointedIrrationalExtension) fact362 h578
  exact h577

private theorem fact364 : ¬(SigmaCompactSpace TopologyByExample.PointedIrrationalExtension) := TopologyByExample.PointedIrrationalExtension.not_sigmaCompactSpace

private theorem fact365 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine

private theorem fact366 : SecondCountableTopology ℝ := by
  have h581 : (TopologyByExample.EmbeddableInRealLine ℝ) → (SecondCountableTopology ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.EmbeddableInRealLine ℝ := h1
    exact («conditional_rule.embeddable-in-real-line-implies-second-countable» (X := X) : SecondCountableTopology ℝ)
  have h580 : SecondCountableTopology ℝ := propLogic0 (TopologyByExample.EmbeddableInRealLine ℝ) (SecondCountableTopology ℝ) fact365 h581
  exact h580

private theorem fact367 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace

private theorem fact368 : T2Space ℝ := by
  have h585 : (TopologyByExample.CWComplexSpace ℝ) → (T2Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.CWComplexSpace ℝ := h1
    exact («conditional_rule.cw-complex-implies-t2» (X := X) : T2Space ℝ)
  have h584 : T2Space ℝ := propLogic0 (TopologyByExample.CWComplexSpace ℝ) (T2Space ℝ) fact367 h585
  exact h584

private theorem fact369 : T1Space ℝ := by
  have h586 : (T2Space ℝ) → (T1Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : T2Space ℝ := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space ℝ)
  have h583 : T1Space ℝ := propLogic2 (T1Space ℝ) (T2Space ℝ) fact368 h586
  exact h583

private theorem fact370 : T0Space ℝ := by
  have h587 : (T1Space ℝ) → (T0Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : T1Space ℝ := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space ℝ)
  have h582 : T0Space ℝ := propLogic2 (T0Space ℝ) (T1Space ℝ) fact369 h587
  exact h582

private theorem fact371 : TopologyByExample.InjectivelyPathConnectedSpace ℝ := TopologyByExample.injectivelyPathConnectedSpace_of_real_vector_space

private theorem fact372 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace

private theorem fact373 : ¬(Subsingleton ℝ) := by
  have h590 : (Subsingleton ℝ) → (CompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : Subsingleton ℝ := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.compact.True» (X := X) : CompactSpace ℝ)
  have h589 : ¬(Subsingleton ℝ) := propLogic4 (CompactSpace ℝ) (Subsingleton ℝ) fact372 h590
  exact h589

private theorem fact374 : ¬(Cardinal.mk ℝ < Cardinal.continuum) := by
  have h591 : (TopologyByExample.InjectivelyPathConnectedSpace ℝ) → (Cardinal.mk ℝ < Cardinal.continuum) → (Subsingleton ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.InjectivelyPathConnectedSpace ℝ := h1
    exact («conditional_rule.arc-connected-less-than-continuum-implies-subsingleton» (X := X) (h2 := h2) : Subsingleton ℝ)
  have h588 : ¬(Cardinal.mk ℝ < Cardinal.continuum) := propLogic34 (TopologyByExample.InjectivelyPathConnectedSpace ℝ) (Cardinal.mk ℝ < Cardinal.continuum) (Subsingleton ℝ) fact371 fact373 h591
  exact h588

private theorem fact375 : Cardinal.mk ℝ = Cardinal.continuum := by
  have h592 : (SecondCountableTopology ℝ) → (T0Space ℝ) → (¬(Cardinal.mk ℝ < Cardinal.continuum)) → (Cardinal.mk ℝ = Cardinal.continuum) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2 h3
    let : SecondCountableTopology ℝ := h1
    let : T0Space ℝ := h2
    exact («conditional_rule.second-countable-t0-not-smaller-than-continuum-implies-cardinality-c» (X := X) (h3 := h3) : Cardinal.mk ℝ = Cardinal.continuum)
  have h579 : Cardinal.mk ℝ = Cardinal.continuum := propLogic35 (Cardinal.mk ℝ = Cardinal.continuum) (Cardinal.mk ℝ < Cardinal.continuum) (SecondCountableTopology ℝ) (T0Space ℝ) fact366 fact370 fact374 h592
  exact h579

private theorem fact376 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace

private theorem fact377 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) := by
  have h594 : (TopologyByExample.TotallyPathDisconnectedSpace ℝ) → (TopologyByExample.PathPreconnectedSpace ℝ) → (Subsingleton ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace ℝ := h1
    let : TopologyByExample.PathPreconnectedSpace ℝ := h2
    exact («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := X) : Subsingleton ℝ)
  have h593 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) := propLogic21 (TopologyByExample.PathPreconnectedSpace ℝ) (Subsingleton ℝ) (TopologyByExample.TotallyPathDisconnectedSpace ℝ) fact376 fact373 h594
  exact h593

private theorem fact378 : TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ)) := TopologyByExample.LocalModels.interval

private theorem fact379 : TopologyByExample.LocalModels.Fixed true unitInterval := by
  have h598 : (TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ))) → (TopologyByExample.LocalModels.Fixed true unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    exact («conditional_rule.locally-half-line-implies-locally-n-euclidean-half-space» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Fixed true unitInterval)
  have h597 : TopologyByExample.LocalModels.Fixed true unitInterval := propLogic0 (TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ))) (TopologyByExample.LocalModels.Fixed true unitInterval) fact378 h598
  exact h597

private theorem fact380 : TopologyByExample.LocalModels.Variable true unitInterval := by
  have h599 : (TopologyByExample.LocalModels.Fixed true unitInterval) → (TopologyByExample.LocalModels.Variable true unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    exact («conditional_rule.locally-n-euclidean-half-space-implies-locally-euclidean-half-space» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Variable true unitInterval)
  have h596 : TopologyByExample.LocalModels.Variable true unitInterval := propLogic2 (TopologyByExample.LocalModels.Variable true unitInterval) (TopologyByExample.LocalModels.Fixed true unitInterval) fact379 h599
  exact h596

private theorem fact381 : TopologyByExample.LocalModels.Variable true (unitInterval ⊕ unitInterval) := by
  have h600 : (((TopologyByExample.LocalModels.Variable true unitInterval) → (TopologyByExample.LocalModels.Variable true unitInterval) → (TopologyByExample.LocalModels.Variable true (unitInterval ⊕ unitInterval)))) := by
    clear * -
    let X : Type _ := unitInterval
    let Y : Type _ := unitInterval
    exact («conditional_rule.sum-locally-euclidean-half-space» (X := X) (Y := Y) : ((TopologyByExample.LocalModels.Variable true unitInterval) → (TopologyByExample.LocalModels.Variable true unitInterval) → (TopologyByExample.LocalModels.Variable true (unitInterval ⊕ unitInterval))))
  have h595 : TopologyByExample.LocalModels.Variable true (unitInterval ⊕ unitInterval) := propLogic36 (TopologyByExample.LocalModels.Variable true unitInterval) (TopologyByExample.LocalModels.Variable true (unitInterval ⊕ unitInterval)) fact380 fact380 h600
  exact h595

private theorem condition382 : Nonempty unitInterval := by
  have h602 : Nonempty unitInterval := inferInstance
  exact h602

private theorem fact383 : ¬(TopologyByExample.PathPreconnectedSpace (unitInterval ⊕ unitInterval)) := by
  have h603 : Nonempty unitInterval := condition382
  have h604 : Nonempty unitInterval := condition382
  have h605 : (((TopologyByExample.PathPreconnectedSpace (unitInterval ⊕ unitInterval)) → False)) := by
    clear * - h603 h604
    let X : Type _ := unitInterval
    let Y : Type _ := unitInterval
    let : Nonempty unitInterval := h603
    let : Nonempty unitInterval := h604
    exact («conditional_rule.sum-not-path-connected» (X := X) (Y := Y) : ((TopologyByExample.PathPreconnectedSpace (unitInterval ⊕ unitInterval)) → False))
  have h601 : ¬(TopologyByExample.PathPreconnectedSpace (unitInterval ⊕ unitInterval)) := propLogic37 (TopologyByExample.PathPreconnectedSpace (unitInterval ⊕ unitInterval)) h605
  exact h601

/-- `discrete-reals` realizes `admits-topological-group-structure alexandrov`. -/
theorem face0011 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧ (AlexandrovDiscrete X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact0, fact4⟩
assert_standard_axioms face0011

/-- `discrete-reals` realizes `admits-topological-group-structure basically-disconnected`. -/
theorem face0012 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧ (TopologyByExample.BasicallyDisconnectedSpace X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact0, fact6⟩
assert_standard_axioms face0012

/-- `discrete-reals` realizes `alexandrov ~markov-menger`. -/
theorem face0039 : ∃ (X : Type) (_ : TopologicalSpace X), (AlexandrovDiscrete X) ∧ (¬(TopologyByExample.CoverGames.Wins .point .fin .current X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact4, fact13⟩
assert_standard_axioms face0039

/-- `discrete-reals` realizes `alexandrov ~pseudocompact`. -/
theorem face0040 : ∃ (X : Type) (_ : TopologicalSpace X), (AlexandrovDiscrete X) ∧ (¬(TopologyByExample.PseudocompactSpace X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact4, fact18⟩
assert_standard_axioms face0040

/-- `discrete-reals` realizes `anticompact cardinality-c`. -/
theorem face0061 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (Cardinal.mk X = Cardinal.continuum) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact23, fact14⟩
assert_standard_axioms face0061

/-- `discrete-reals` realizes `anticompact ~countable-spread`. -/
theorem face0074 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (¬(TopologyByExample.CountableSpread X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact23, fact25⟩
assert_standard_axioms face0074

/-- `discrete-reals` realizes `anticompact ~hereditarily-lindelof`. -/
theorem face0076 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (¬(HereditarilyLindelofSpace X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact23, fact26⟩
assert_standard_axioms face0076

/-- `discrete-reals` realizes `anticompact ~k-menger`. -/
theorem face0077 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence (WithDiscreteTopology ℝ)) := (fun hx ↦ (@k11_1 (WithDiscreteTopology ℝ) inferInstance fact27 hx fact29))
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact23, d0⟩
assert_standard_axioms face0077

/-- `discrete-reals` realizes `anticompact ~k-rothberger`. -/
theorem face0078 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .compact .one .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence (WithDiscreteTopology ℝ)) := (fun hx ↦ (@k11_1 (WithDiscreteTopology ℝ) inferInstance fact27 hx fact29))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .compact .one .sequence (WithDiscreteTopology ℝ)) := (fun hx ↦ d0 (@imp0091 (WithDiscreteTopology ℝ) inferInstance hx))
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact23, d1⟩
assert_standard_axioms face0078

/-- `discrete-reals` realizes `anticompact ~omega-rothberger`. -/
theorem face0080 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence (WithDiscreteTopology ℝ)) := (fun hx ↦ (@k13_4 (WithDiscreteTopology ℝ) inferInstance hx fact30))
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact23, d0⟩
assert_standard_axioms face0080

/-- `discrete-reals` realizes `anticompact ~separable`. -/
theorem face0081 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (¬(TopologicalSpace.SeparableSpace X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact23, fact31⟩
assert_standard_axioms face0081

/-- `discrete-reals` realizes `cardinality-c locally-countable`. -/
theorem face0213 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.continuum) ∧ (TopologyByExample.LocallyCountableSpace X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact14, fact33⟩
assert_standard_axioms face0213

/-- `discrete-reals` realizes `closed-discrete-continuum countable-sets-closed`. -/
theorem face0239 : ∃ (X : Type) (_ : TopologicalSpace X), (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ∧ (TopologyByExample.CountableSetsClosed X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact34, fact37⟩
assert_standard_axioms face0239

/-- `discrete-reals` realizes `closed-discrete-continuum totally-disconnected`. -/
theorem face0242 : ∃ (X : Type) (_ : TopologicalSpace X), (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact34, fact40⟩
assert_standard_axioms face0242

/-- `discrete-reals` realizes `countable-sets-closed nondegenerate`. -/
theorem face0364 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (Nontrivial X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact37, fact42⟩
assert_standard_axioms face0364

/-- `discrete-reals` realizes `countable-sets-closed ~finite-homeomorphism-group`. -/
theorem face0376 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact37, fact44⟩
assert_standard_axioms face0376

/-- `discrete-reals` realizes `countable-sets-closed ~finitely-many-open-sets`. -/
theorem face0377 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(Finite (TopologicalSpace.Opens X))) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact37, fact46⟩
assert_standard_axioms face0377

/-- `discrete-reals` realizes `countable-sets-closed ~indiscrete`. -/
theorem face0383 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(IndiscreteTopology X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact37, fact47⟩
assert_standard_axioms face0383

/-- `discrete-reals` realizes `countable-sets-closed ~limit-point-compact`. -/
theorem face0385 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact37, fact48⟩
assert_standard_axioms face0385

/-- `discrete-reals` realizes `countable-sets-closed ~lindelof`. -/
theorem face0386 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(LindelofSpace X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact37, fact9⟩
assert_standard_axioms face0386

/-- `discrete-reals` realizes `countable-sets-closed ~markov-menger`. -/
theorem face0389 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.CoverGames.Wins .point .fin .current X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact37, fact13⟩
assert_standard_axioms face0389

/-- `discrete-reals` realizes `countable-sets-closed ~omega-lindelof`. -/
theorem face0391 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega (WithDiscreteTopology ℝ)) := (fun hx ↦ (@k2_2 (WithDiscreteTopology ℝ) inferInstance hx fact9))
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact37, d0⟩
assert_standard_axioms face0391

/-- `discrete-reals` realizes `countable-sets-closed ~strategically-menger`. -/
theorem face0395 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.CoverGames.Wins .point .fin .history X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact37, fact11⟩
assert_standard_axioms face0395

/-- `discrete-reals` realizes `countable-sets-closed ~strongly-connected`. -/
theorem face0396 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.StronglyConnectedSpace X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact37, fact50⟩
assert_standard_axioms face0396

/-- `discrete-reals` realizes `cw-complex ~hemicompact`. -/
theorem face0424 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CWComplexSpace X) ∧ (¬(TopologyByExample.CompactTests.Hemicompact X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact51, fact29⟩
assert_standard_axioms face0424

/-- `discrete-reals` realizes `dieudonne-complete ~k-lindelof`. -/
theorem face0435 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DieudonneCompleteSpace X) ∧ (¬(TopologyByExample.CoverGames.CountableSubcover .compact X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact (WithDiscreteTopology ℝ)) := (fun hx ↦ (@k2_1 (WithDiscreteTopology ℝ) inferInstance hx fact9))
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact53, d0⟩
assert_standard_axioms face0435

/-- `discrete-reals` realizes `discrete ~k-menger`. -/
theorem face0444 : ∃ (X : Type) (_ : TopologicalSpace X), (DiscreteTopology X) ∧ (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence (WithDiscreteTopology ℝ)) := (fun hx ↦ (@k11_1 (WithDiscreteTopology ℝ) inferInstance fact27 hx fact29))
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact1, d0⟩
assert_standard_axioms face0444

/-- `discrete-reals` realizes `discrete ~omega-lindelof`. -/
theorem face0445 : ∃ (X : Type) (_ : TopologicalSpace X), (DiscreteTopology X) ∧ (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega (WithDiscreteTopology ℝ)) := (fun hx ↦ (@k2_2 (WithDiscreteTopology ℝ) inferInstance hx fact9))
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact1, d0⟩
assert_standard_axioms face0445

/-- `discrete-reals` realizes `finite-cantor-bendixson-rank ~omega-lindelof`. -/
theorem face0510 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FiniteCantorBendixsonRankSpace X) ∧ (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega (WithDiscreteTopology ℝ)) := (fun hx ↦ (@k2_2 (WithDiscreteTopology ℝ) inferInstance hx fact9))
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact54, d0⟩
assert_standard_axioms face0510

/-- `discrete-reals` realizes `finite-cantor-bendixson-rank ~strongly-connected`. -/
theorem face0511 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FiniteCantorBendixsonRankSpace X) ∧ (¬(TopologyByExample.StronglyConnectedSpace X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact54, fact50⟩
assert_standard_axioms face0511

/-- `discrete-reals` realizes `locally-finite ~sigma-locally-compact`. -/
theorem face0777 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyFiniteSpace X) ∧ (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact32, fact55⟩
assert_standard_axioms face0777

/-- `discrete-reals` realizes `metrizable ~sigma-compact`. -/
theorem face0848 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.MetrizableSpace X) ∧ (¬(SigmaCompactSpace X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact19, fact28⟩
assert_standard_axioms face0848

/-- `discrete-reals` realizes `open-path-components ~path-connected`. -/
theorem face0893 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (¬(TopologyByExample.PathPreconnectedSpace X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact58, fact59⟩
assert_standard_axioms face0893

/-- `discrete-reals` realizes `partition-topology ~weakly-lindelof`. -/
theorem face0907 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.PartitionTopologySpace X) ∧ (¬(TopologyByExample.WeaklyLindelofSpace X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact60, fact62⟩
assert_standard_axioms face0907

/-- `discrete-reals` realizes `perfectly-normal ~sigma-compact`. -/
theorem face0908 : ∃ (X : Type) (_ : TopologicalSpace X), (PerfectlyNormalSpace X) ∧ (¬(SigmaCompactSpace X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact63, fact28⟩
assert_standard_axioms face0908

/-- `discrete-reals` realizes `pseudometrizable ~second-countable`. -/
theorem face0924 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.PseudoMetrizableSpace X) ∧ (¬(SecondCountableTopology X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact27, fact45⟩
assert_standard_axioms face0924

/-- `discrete-reals` realizes `pseudometrizable ~sigma-relatively-compact`. -/
theorem face0925 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.PseudoMetrizableSpace X) ∧ (¬(TopologyByExample.CoverGames.SigmaRelative X)) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact27, fact64⟩
assert_standard_axioms face0925

/-- `discrete-reals` realizes `~2-markov-menger countable-sets-closed`. -/
theorem face1054 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .point .fin .two X)) ∧ (TopologyByExample.CountableSetsClosed X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact12, fact37⟩
assert_standard_axioms face1054

/-- `discrete-reals` realizes `~abelian-homeomorphism-group countable-sets-closed`. -/
theorem face1061 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AbelianHomeomorphismGroup X)) ∧ (TopologyByExample.CountableSetsClosed X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact65, fact37⟩
assert_standard_axioms face1061

/-- `discrete-reals` realizes `~continuum-space sequentially-discrete`. -/
theorem face1225 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact66, fact21⟩
assert_standard_axioms face1225

/-- `discrete-reals` realizes `~countable-chain-condition extremally-disconnected`. -/
theorem face1243 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (ExtremallyDisconnected X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact24, fact5⟩
assert_standard_axioms face1243

/-- `discrete-reals` realizes `~countable-chain-condition sequentially-discrete`. -/
theorem face1245 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact24, fact21⟩
assert_standard_axioms face1245

/-- `discrete-reals` realizes `~countable-extent sequentially-discrete`. -/
theorem face1258 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact8, fact21⟩
assert_standard_axioms face1258

/-- `discrete-reals` realizes `~countable-extent zero-dimensional`. -/
theorem face1260 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact8, fact3⟩
assert_standard_axioms face1260

/-- `discrete-reals` realizes `~countable-pi-weight locally-finite`. -/
theorem face1267 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablePiWeight X)) ∧ (TopologyByExample.LocallyFiniteSpace X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact67, fact32⟩
assert_standard_axioms face1267

/-- `discrete-reals` realizes `~countable-pi-weight sigma-locally-finite-base`. -/
theorem face1269 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablePiWeight X)) ∧ (TopologyByExample.SigmaLocallyFiniteBase X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact67, fact61⟩
assert_standard_axioms face1269

/-- `discrete-reals` realizes `~countable-spread gdelta-space`. -/
theorem face1270 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableSpread X)) ∧ (TopologyByExample.GDeltaSpace X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact25, fact68⟩
assert_standard_axioms face1270

/-- `discrete-reals` realizes `~countable-spread locally-finite`. -/
theorem face1274 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableSpread X)) ∧ (TopologyByExample.LocallyFiniteSpace X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact25, fact32⟩
assert_standard_axioms face1274

/-- `discrete-reals` realizes `~finitely-many-open-sets partition-topology`. -/
theorem face1362 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Finite (TopologicalSpace.Opens X))) ∧ (TopologyByExample.PartitionTopologySpace X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact46, fact60⟩
assert_standard_axioms face1362

/-- `discrete-reals` realizes `~has-nontrivial-convergent-sequence ~k-menger`. -/
theorem face1408 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HasNontrivialConvergentSequence X)) ∧ (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence (WithDiscreteTopology ℝ)) := (fun hx ↦ (@k11_1 (WithDiscreteTopology ℝ) inferInstance fact27 hx fact29))
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact71, d0⟩
assert_standard_axioms face1408

/-- `discrete-reals` realizes `~has-nontrivial-convergent-sequence ~omega-lindelof`. -/
theorem face1409 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HasNontrivialConvergentSequence X)) ∧ (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega (WithDiscreteTopology ℝ)) := (fun hx ↦ (@k2_2 (WithDiscreteTopology ℝ) inferInstance hx fact9))
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact71, d0⟩
assert_standard_axioms face1409

/-- `discrete-reals` realizes `~hereditarily-separable pseudometrizable`. -/
theorem face1428 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HereditarilySeparableSpace X)) ∧ (TopologicalSpace.PseudoMetrizableSpace X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact72, fact27⟩
assert_standard_axioms face1428

/-- `discrete-reals` realizes `~k-lindelof pseudometrizable`. -/
theorem face1440 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.CountableSubcover .compact X)) ∧ (TopologicalSpace.PseudoMetrizableSpace X) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact (WithDiscreteTopology ℝ)) := (fun hx ↦ (@k2_1 (WithDiscreteTopology ℝ) inferInstance hx fact9))
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, d0, fact27⟩
assert_standard_axioms face1440

/-- `discrete-reals` realizes `~k-lindelof sigma-locally-finite-base`. -/
theorem face1441 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.CountableSubcover .compact X)) ∧ (TopologyByExample.SigmaLocallyFiniteBase X) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact (WithDiscreteTopology ℝ)) := (fun hx ↦ (@k2_1 (WithDiscreteTopology ℝ) inferInstance hx fact9))
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, d0, fact61⟩
assert_standard_axioms face1441

/-- `discrete-reals` realizes `~k-menger partition-topology`. -/
theorem face1445 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) ∧ (TopologyByExample.PartitionTopologySpace X) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence (WithDiscreteTopology ℝ)) := (fun hx ↦ (@k11_1 (WithDiscreteTopology ℝ) inferInstance fact27 hx fact29))
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, d0, fact60⟩
assert_standard_axioms face1445

/-- `discrete-reals` realizes `~lindelof van-douwen-d-space`. -/
theorem face1485 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(LindelofSpace X)) ∧ (TopologyByExample.VanDouwenDSpace X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact9, discrete_reals_d⟩
assert_standard_axioms face1485

/-- `discrete-reals` realizes `~path-connected semilocally-contractible`. -/
theorem face1566 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.PathPreconnectedSpace X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible ((WithDiscreteTopology ℝ)) := Classical.byContradiction (fun hx ↦ (@a5_1 (WithDiscreteTopology ℝ) inferInstance fact74 fact57 hx))
  have d1 : LocallyContractibleSpace ((WithDiscreteTopology ℝ)) := (@imp0392 (WithDiscreteTopology ℝ) inferInstance d0)
  have d2 : TopologyByExample.LocalHomotopy.SemiContractible ((WithDiscreteTopology ℝ)) := (@imp0605 (WithDiscreteTopology ℝ) inferInstance d1)
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact59, d2⟩
assert_standard_axioms face1566

/-- `discrete-reals` realizes `~rigid sequentially-discrete`. -/
theorem face1596 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.RigidSpace X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(WithDiscreteTopology ℝ), inferInstance, fact75, fact21⟩
assert_standard_axioms face1596

/-- `multi-fan` realizes `compact ~connected-quasicomponents`. -/
theorem face0251 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactSpace X) ∧ (¬(TopologyByExample.ConnectedQuasicomponents X)) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact76, fact84⟩
assert_standard_axioms face0251

/-- `multi-fan` realizes `developable ~r1`. -/
theorem face0430 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.Develop.Developable X) ∧ (¬(R1Space X)) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact87, fact89⟩
assert_standard_axioms face0430

/-- `multi-fan` realizes `gdelta-diagonal ~kc-space`. -/
theorem face0542 : ∃ (X : Type) (_ : TopologicalSpace X), (IsGδ (Set.diagonal X)) ∧ (¬(TopologyByExample.KCSpace X)) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact90, fact81⟩
assert_standard_axioms face0542

/-- `multi-fan` realizes `gdelta-points ~k1-hausdorff`. -/
theorem face0545 : ∃ (X : Type) (_ : TopologicalSpace X), (∀ x : X, IsGδ ({x} : Set X)) ∧ (¬(TopologyByExample.CompactTests.KOneHausdorff X)) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact91, fact92⟩
assert_standard_axioms face0545

/-- `multi-fan` realizes `k-menger ~normal`. -/
theorem face0622 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) ∧ (¬(NormalSpace X)) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current TopologyByExample.MultiFan := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.MultiFan) inferInstance fact95 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current TopologyByExample.MultiFan := (@imp0521 (TopologyByExample.MultiFan) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .fin .history TopologyByExample.MultiFan := (@imp0119 (TopologyByExample.MultiFan) inferInstance d1)
  have d3 : TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.MultiFan := (@imp0120 (TopologyByExample.MultiFan) inferInstance d2)
  exact ⟨(TopologyByExample.MultiFan), inferInstance, d3, fact99⟩
assert_standard_axioms face0622

/-- `multi-fan` realizes `k-omega-1-space ~pseudonormal`. -/
theorem face0638 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(TopologyByExample.PseudonormalSpace X)) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact100, fact98⟩
assert_standard_axioms face0638

/-- `multi-fan` realizes `k-omega-1-space ~shrinking`. -/
theorem face0643 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(TopologyByExample.ShrinkingSpace X)) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact100, fact101⟩
assert_standard_axioms face0643

/-- `multi-fan` realizes `k-omega-1-space ~weakly-infinite-dimensional`. -/
theorem face0649 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact100, fact102⟩
assert_standard_axioms face0649

/-- `multi-fan` realizes `k-rothberger ~strongly-collectionwise-normal`. -/
theorem face0696 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .one .sequence X) ∧ (¬(TopologyByExample.StronglyCollectionwiseNormalSpace X)) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current TopologyByExample.MultiFan := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.MultiFan) inferInstance fact95 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .one .history TopologyByExample.MultiFan := (@imp0089 (TopologyByExample.MultiFan) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .one .sequence TopologyByExample.MultiFan := (@imp0090 (TopologyByExample.MultiFan) inferInstance d1)
  exact ⟨(TopologyByExample.MultiFan), inferInstance, d2, fact105⟩
assert_standard_axioms face0696

/-- `multi-fan` realizes `markov-k-menger ~strongly-collectionwise-normal`. -/
theorem face0824 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .fin .current X) ∧ (¬(TopologyByExample.StronglyCollectionwiseNormalSpace X)) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current TopologyByExample.MultiFan := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.MultiFan) inferInstance fact95 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current TopologyByExample.MultiFan := (@imp0521 (TopologyByExample.MultiFan) inferInstance d0)
  exact ⟨(TopologyByExample.MultiFan), inferInstance, d1, fact105⟩
assert_standard_axioms face0824

/-- `multi-fan` realizes `totally-path-disconnected ~unique-sequential-limits`. -/
theorem face1030 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.TotallyPathDisconnectedSpace X) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace X)) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact106, fact107⟩
assert_standard_axioms face1030

/-- `multi-fan` realizes `~coherent punctiform`. -/
theorem face1171 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoherentSpace X)) ∧ (TopologyByExample.PunctiformSpace X) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact80, fact108⟩
assert_standard_axioms face1171

/-- `multi-fan` realizes `~coherent totally-disconnected`. -/
theorem face1173 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoherentSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact80, fact79⟩
assert_standard_axioms face1173

/-- `multi-fan` realizes `~collectionwise-normal strategically-k-rothberger`. -/
theorem face1186 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CollectionwiseNormalSpace X)) ∧ (TopologyByExample.CoverGames.Wins .compact .one .history X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current TopologyByExample.MultiFan := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.MultiFan) inferInstance fact95 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .one .history TopologyByExample.MultiFan := (@imp0089 (TopologyByExample.MultiFan) inferInstance d0)
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact104, d1⟩
assert_standard_axioms face1186

/-- `multi-fan` realizes `~completely-normal gdelta-space`. -/
theorem face1212 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompletelyNormalSpace X)) ∧ (TopologyByExample.GDeltaSpace X) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact109, fact111⟩
assert_standard_axioms face1212

/-- `multi-fan` realizes `~core-compact sequentially-compact`. -/
theorem face1230 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoreCompactSpace X)) ∧ (SeqCompactSpace X) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact114, fact115⟩
assert_standard_axioms face1230

/-- `multi-fan` realizes `~k2-hausdorff totally-path-disconnected`. -/
theorem face1463 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.KTwoHausdorff X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact116, fact106⟩
assert_standard_axioms face1463

/-- `multi-fan` realizes `~kc-space totally-path-disconnected`. -/
theorem face1474 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.KCSpace X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact81, fact106⟩
assert_standard_axioms face1474

/-- `multi-fan` realizes `~monotonically-normal symmetrizable`. -/
theorem face1534 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.MonotonicallyNormalSpace X)) ∧ (TopologyByExample.Develop.Symmetrizable X) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact118, fact120⟩
assert_standard_axioms face1534

/-- `multi-fan` realizes `~normal sequentially-compact`. -/
theorem face1535 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(NormalSpace X)) ∧ (SeqCompactSpace X) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact99, fact115⟩
assert_standard_axioms face1535

/-- `multi-fan` realizes `~perfectly-normal symmetrizable`. -/
theorem face1568 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(PerfectlyNormalSpace X)) ∧ (TopologyByExample.Develop.Symmetrizable X) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact121, fact120⟩
assert_standard_axioms face1568

/-- `multi-fan` realizes `~strongly-kc totally-disconnected`. -/
theorem face1638 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.StronglyKCSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact122, fact79⟩
assert_standard_axioms face1638

/-- `multi-fan` realizes `~submetrizable symmetrizable`. -/
theorem face1649 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SubmetrizableSpace X)) ∧ (TopologyByExample.Develop.Symmetrizable X) := by
  exact ⟨(TopologyByExample.MultiFan), inferInstance, fact124, fact120⟩
assert_standard_axioms face1649

/-- `left-ray-omega-one` realizes `artinian ~sigma-locally-compact`. -/
theorem face0092 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArtinianSpace X) ∧ (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)) := by
  exact ⟨(TopologyByExample.LeftRay), inferInstance, fact125, fact128⟩
assert_standard_axioms face0092

/-- `left-ray-omega-one` realizes `cardinality-aleph-one ~totally-path-disconnected`. -/
theorem face0209 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  exact ⟨(TopologyByExample.LeftRay), inferInstance, fact129, fact131⟩
assert_standard_axioms face0209

/-- `left-ray-omega-one` realizes `countable-homeomorphism-group ~omega-lindelof`. -/
theorem face0341 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableHomeomorphismGroup X) ∧ (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.LeftRay) := (fun hx ↦ (@k2_2 (TopologyByExample.LeftRay) inferInstance hx fact126))
  exact ⟨(TopologyByExample.LeftRay), inferInstance, fact134, d0⟩
assert_standard_axioms face0341

/-- `left-ray-omega-one` realizes `has-generic-point ~k-lindelof`. -/
theorem face0581 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasGenericPoint X) ∧ (¬(TopologyByExample.CoverGames.CountableSubcover .compact X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.LeftRay) := (fun hx ↦ (@k2_1 (TopologyByExample.LeftRay) inferInstance hx fact126))
  exact ⟨(TopologyByExample.LeftRay), inferInstance, fact141, d0⟩
assert_standard_axioms face0581

/-- `left-ray-omega-one` realizes `has-generic-point ~omega-lindelof`. -/
theorem face0582 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasGenericPoint X) ∧ (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.LeftRay) := (fun hx ↦ (@k2_2 (TopologyByExample.LeftRay) inferInstance hx fact126))
  exact ⟨(TopologyByExample.LeftRay), inferInstance, fact141, d0⟩
assert_standard_axioms face0582

/-- `left-ray-omega-one` realizes `hereditarily-connected ~omega-rothberger`. -/
theorem face0597 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HereditarilyConnectedSpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.LeftRay) := (fun hx ↦ (@k13_4 (TopologyByExample.LeftRay) inferInstance hx fact145))
  exact ⟨(TopologyByExample.LeftRay), inferInstance, fact143, d0⟩
assert_standard_axioms face0597

/-- `left-ray-omega-one` realizes `hereditarily-connected ~strategically-k-menger`. -/
theorem face0598 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HereditarilyConnectedSpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .compact .fin .history X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.LeftRay) := (fun hx ↦ (@k2_1 (TopologyByExample.LeftRay) inferInstance hx fact126))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.LeftRay) := (fun hx ↦ d0 (@imp0121 (TopologyByExample.LeftRay) inferInstance hx))
  have d2 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .history TopologyByExample.LeftRay) := (fun hx ↦ d1 (@imp0120 (TopologyByExample.LeftRay) inferInstance hx))
  exact ⟨(TopologyByExample.LeftRay), inferInstance, fact143, d2⟩
assert_standard_axioms face0598

/-- `left-ray-omega-one` realizes `hereditarily-separable ~lindelof`. -/
theorem face0606 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HereditarilySeparableSpace X) ∧ (¬(LindelofSpace X)) := by
  exact ⟨(TopologyByExample.LeftRay), inferInstance, fact146, fact126⟩
assert_standard_axioms face0606

/-- `left-ray-omega-one` realizes `~meta-lindelof weakly-contractible`. -/
theorem face1528 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.MetaLindelofSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.LeftRay), inferInstance, fact150, fact154⟩
assert_standard_axioms face1528

/-- `left-ray-omega-one` realizes `~meta-lindelof weakly-locally-contractible`. -/
theorem face1529 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.MetaLindelofSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(TopologyByExample.LeftRay), inferInstance, fact150, fact155⟩
assert_standard_axioms face1529

/-- `left-ray-omega-one` realizes `~omega-lindelof ultraconnected`. -/
theorem face1545 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) ∧ (TopologyByExample.UltraconnectedSpace X) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.LeftRay) := (fun hx ↦ (@k2_2 (TopologyByExample.LeftRay) inferInstance hx fact126))
  exact ⟨(TopologyByExample.LeftRay), inferInstance, d0, fact158⟩
assert_standard_axioms face1545

/-- `left-ray-omega-one` realizes `~para-lindelof weakly-contractible`. -/
theorem face1561 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ParaLindelofSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.LeftRay), inferInstance, fact159, fact154⟩
assert_standard_axioms face1561

/-- `left-ray-omega-one` realizes `~submetacompact weakly-contractible`. -/
theorem face1647 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SubmetacompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.LeftRay), inferInstance, fact160, fact154⟩
assert_standard_axioms face1647

/-- `left-ray-omega-one` realizes `~submetacompact weakly-locally-contractible`. -/
theorem face1648 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SubmetacompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(TopologyByExample.LeftRay), inferInstance, fact160, fact155⟩
assert_standard_axioms face1648

/-- `left-ray-omega-one` realizes `~subparacompact weakly-contractible`. -/
theorem face1652 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SubparacompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.LeftRay), inferInstance, fact161, fact154⟩
assert_standard_axioms face1652

/-- `appert-space` realizes `almost-discrete sequentially-discrete`. -/
theorem face0050 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.Appert), inferInstance, fact162, fact167⟩
assert_standard_axioms face0050

/-- `appert-space` realizes `almost-discrete ~radial`. -/
theorem face0058 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (¬(TopologyByExample.RadialSpace X)) := by
  exact ⟨(TopologyByExample.Appert), inferInstance, fact162, fact172⟩
assert_standard_axioms face0058

/-- `appert-space` realizes `almost-discrete ~w-space`. -/
theorem face0060 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (¬(TopologyByExample.WSpace X)) := by
  exact ⟨(TopologyByExample.Appert), inferInstance, fact162, fact174⟩
assert_standard_axioms face0060

/-- `appert-space` realizes `cosmic ~sequential`. -/
theorem face0317 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∧ (¬(SequentialSpace X)) := by
  exact ⟨(TopologyByExample.Appert), inferInstance, fact181, fact182⟩
assert_standard_axioms face0317

/-- `appert-space` realizes `countable ~sequential`. -/
theorem face0322 : ∃ (X : Type) (_ : TopologicalSpace X), (Countable X) ∧ (¬(SequentialSpace X)) := by
  exact ⟨(TopologyByExample.Appert), inferInstance, fact168, fact182⟩
assert_standard_axioms face0322

/-- `appert-space` realizes `gdelta-points ~sequential`. -/
theorem face0546 : ∃ (X : Type) (_ : TopologicalSpace X), (∀ x : X, IsGδ ({x} : Set X)) ∧ (¬(SequentialSpace X)) := by
  exact ⟨(TopologyByExample.Appert), inferInstance, fact184, fact182⟩
assert_standard_axioms face0546

/-- `appert-space` realizes `sequentially-discrete ~toronto`. -/
theorem face0983 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.SequentiallyDiscreteSpace X) ∧ (¬(TopologyByExample.TorontoSpace X)) := by
  exact ⟨(TopologyByExample.Appert), inferInstance, fact167, fact187⟩
assert_standard_axioms face0983

/-- `appert-space` realizes `ultraparacompact ~weakly-first-countable`. -/
theorem face1041 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.UltraparacompactSpace X) ∧ (¬(TopologyByExample.RadialMore.Weak X)) := by
  exact ⟨(TopologyByExample.Appert), inferInstance, fact193, fact194⟩
assert_standard_axioms face1041

/-- `appert-space` realizes `~k1-space ultraparacompact`. -/
theorem face1461 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactlyCoherentSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(TopologyByExample.Appert), inferInstance, fact195, fact193⟩
assert_standard_axioms face1461

/-- `appert-space` realizes `~sequential sigma-locally-finite-network`. -/
theorem face1615 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(SequentialSpace X)) ∧ (TopologyByExample.SigmaLocallyFiniteNetwork X) := by
  exact ⟨(TopologyByExample.Appert), inferInstance, fact182, fact196⟩
assert_standard_axioms face1615

/-- `helly-space` realizes `cech-complete ~monotonically-normal`. -/
theorem face0225 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CechCompleteSpace X) ∧ (¬(TopologyByExample.MonotonicallyNormalSpace X)) := by
  exact ⟨(TopologyByExample.Helly.Space), inferInstance, fact200, fact203⟩
assert_standard_axioms face0225

/-- `helly-space` realizes `continuum-space ~developable`. -/
theorem face0296 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ∧ (¬(TopologyByExample.Develop.Developable X)) := by
  exact ⟨(TopologyByExample.Helly.Space), inferInstance, fact207, fact216⟩
assert_standard_axioms face0296

/-- `helly-space` realizes `continuum-space ~locally-pseudometrizable`. -/
theorem face0297 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ∧ (¬(TopologyByExample.LocallyPseudoMetrizableSpace X)) := by
  exact ⟨(TopologyByExample.Helly.Space), inferInstance, fact207, fact224⟩
assert_standard_axioms face0297

/-- `helly-space` realizes `k-omega-3-space ~separable-compression`. -/
theorem face0678 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(TopologyByExample.SeparableCompression X)) := by
  exact ⟨(TopologyByExample.Helly.Space), inferInstance, fact227, fact230⟩
assert_standard_axioms face0678

/-- `helly-space` realizes `~gdelta-space k-omega-3-space`. -/
theorem face1389 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.GDeltaSpace X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(TopologyByExample.Helly.Space), inferInstance, fact231, fact227⟩
assert_standard_axioms face1389

/-- `helly-space` realizes `~hereditarily-collectionwise-normal k-omega-3-space`. -/
theorem face1415 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(TopologyByExample.Helly.Space), inferInstance, fact202, fact227⟩
assert_standard_axioms face1415

/-- `helly-space` realizes `~hereditarily-paracompact k-omega-3-space`. -/
theorem face1417 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HereditarilyParacompactSpace X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(TopologyByExample.Helly.Space), inferInstance, fact232, fact227⟩
assert_standard_axioms face1417

/-- `helly-space` realizes `~sigma-locally-finite-k-network weakly-contractible`. -/
theorem face1624 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SigmaLocallyFiniteKNetwork X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.Helly.Space), inferInstance, fact235, fact237⟩
assert_standard_axioms face1624

/-- `dieudonne-plank` realizes `menger ~sigma-compact`. -/
theorem face0844 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .fin .sequence X) ∧ (¬(SigmaCompactSpace X)) := by
  let smallEquiv := (equivShrink.{0} (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))).symm
  let := smallEquiv.topologicalSpace
  exact ⟨Shrink.{0} (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})), inferInstance, (TopologyByExample.CoverGames.wins_iff smallEquiv.homeomorph).mpr fact242, (not_congr (TopologyByExample.Homeomorph.sigmaCompactSpace_iff smallEquiv.homeomorph)).mpr fact248⟩
assert_standard_axioms face0844

/-- `dieudonne-plank` realizes `~completely-normal ultraparacompact`. -/
theorem face1214 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompletelyNormalSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  let smallEquiv := (equivShrink.{0} (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))).symm
  let := smallEquiv.topologicalSpace
  exact ⟨Shrink.{0} (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})), inferInstance, (not_congr (TopologyByExample.Homeomorph.completelyNormalSpace_iff smallEquiv.homeomorph)).mpr fact249, (TopologyByExample.Homeomorph.ultra_iff smallEquiv.homeomorph).mpr fact259⟩
assert_standard_axioms face1214

/-- `dieudonne-plank` realizes `~hereditarily-paracompact ultraparacompact`. -/
theorem face1422 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HereditarilyParacompactSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  let smallEquiv := (equivShrink.{0} (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))).symm
  let := smallEquiv.topologicalSpace
  exact ⟨Shrink.{0} (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})), inferInstance, (not_congr (TopologyByExample.Homeomorph.hereditarilyParacompactSpace_iff smallEquiv.homeomorph)).mpr fact270, (TopologyByExample.Homeomorph.ultra_iff smallEquiv.homeomorph).mpr fact259⟩
assert_standard_axioms face1422

/-- `dieudonne-plank` realizes `~sigma-compact strategically-menger`. -/
theorem face1618 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(SigmaCompactSpace X)) ∧ (TopologyByExample.CoverGames.Wins .point .fin .history X) := by
  let smallEquiv := (equivShrink.{0} (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))).symm
  let := smallEquiv.topologicalSpace
  exact ⟨Shrink.{0} (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})), inferInstance, (not_congr (TopologyByExample.Homeomorph.sigmaCompactSpace_iff smallEquiv.homeomorph)).mpr fact248, (TopologyByExample.CoverGames.wins_iff smallEquiv.homeomorph).mpr fact271⟩
assert_standard_axioms face1618

/-- `dieudonne-plank` realizes `~sigma-compact strategically-rothberger`. -/
theorem face1619 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(SigmaCompactSpace X)) ∧ (TopologyByExample.CoverGames.Wins .point .one .history X) := by
  let smallEquiv := (equivShrink.{0} (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))).symm
  let := smallEquiv.topologicalSpace
  exact ⟨Shrink.{0} (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})), inferInstance, (not_congr (TopologyByExample.Homeomorph.sigmaCompactSpace_iff smallEquiv.homeomorph)).mpr fact248, (TopologyByExample.CoverGames.wins_iff smallEquiv.homeomorph).mpr fact240⟩
assert_standard_axioms face1619

/-- `double-ultrafilter` realizes `contains-beta-nat punctiform`. -/
theorem face0287 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ContainsBetaNat X) ∧ (TopologyByExample.PunctiformSpace X) := by
  exact ⟨(TopologyByExample.DoubleUltrafilter.Space), inferInstance, fact272, fact274⟩
assert_standard_axioms face0287

/-- `double-ultrafilter` realizes `contains-beta-nat sequentially-discrete`. -/
theorem face0288 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ContainsBetaNat X) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.DoubleUltrafilter.Space), inferInstance, fact272, fact275⟩
assert_standard_axioms face0288

/-- `double-ultrafilter` realizes `contains-beta-nat totally-path-disconnected`. -/
theorem face0289 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ContainsBetaNat X) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.DoubleUltrafilter.Space), inferInstance, fact272, fact276⟩
assert_standard_axioms face0289

/-- `double-ultrafilter` realizes `~k1-hausdorff sequentially-discrete`. -/
theorem face1459 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.KOneHausdorff X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.DoubleUltrafilter.Space), inferInstance, fact279, fact275⟩
assert_standard_axioms face1459

/-- `spec-reals` realizes `compact-open-basis ~ultranormal`. -/
theorem face0258 : ∃ (X : Type) (_ : TopologicalSpace X), (PrespectralSpace X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(TopologyByExample.SpecRealSpace), inferInstance, fact281, fact283⟩
assert_standard_axioms face0258

/-- `spec-reals` realizes `has-generic-point ~ultraconnected`. -/
theorem face0583 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasGenericPoint X) ∧ (¬(TopologyByExample.UltraconnectedSpace X)) := by
  exact ⟨(TopologyByExample.SpecRealSpace), inferInstance, fact288, fact289⟩
assert_standard_axioms face0583

/-- `spec-reals` realizes `noetherian ~well-based`. -/
theorem face0856 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.NoetherianSpace X) ∧ (¬(TopologyByExample.RadialMore.WellBased X)) := by
  exact ⟨(TopologyByExample.SpecRealSpace), inferInstance, fact280, fact294⟩
assert_standard_axioms face0856

/-- `spec-reals` realizes `weakly-contractible ~well-based`. -/
theorem face1047 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.WeakContractible (X)) ∧ (¬(TopologyByExample.RadialMore.WellBased X)) := by
  exact ⟨(TopologyByExample.SpecRealSpace), inferInstance, fact296, fact294⟩
assert_standard_axioms face1047

/-- `nested-rectangles` realizes `completely-normal-hausdorff ~connected-quasicomponents`. -/
theorem face0275 : ∃ (X : Type) (_ : TopologicalSpace X), (CompletelyNormalSpace X ∧ T2Space X) ∧ (¬(TopologyByExample.ConnectedQuasicomponents X)) := by
  exact ⟨(TopologyByExample.NestedRectangles), inferInstance, fact302, fact303⟩
assert_standard_axioms face0275

/-- `nested-rectangles` realizes `~connected-quasicomponents fully-normal`. -/
theorem face1221 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ConnectedQuasicomponents X)) ∧ (TopologyByExample.FullyT4Space X ∧ T1Space X) := by
  exact ⟨(TopologyByExample.NestedRectangles), inferInstance, fact303, fact308⟩
assert_standard_axioms face1221

/-- `nested-rectangles` realizes `~connected-quasicomponents perfectly-normal`. -/
theorem face1223 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ConnectedQuasicomponents X)) ∧ (PerfectlyNormalSpace X) := by
  exact ⟨(TopologyByExample.NestedRectangles), inferInstance, fact303, fact299⟩
assert_standard_axioms face1223

/-- `bing-example-g` realizes `~collectionwise-hausdorff punctiform`. -/
theorem face1177 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CollectionwiseHausdorffSpace X)) ∧ (TopologyByExample.PunctiformSpace X) := by
  exact ⟨(TopologyByExample.BingExampleG.Space), inferInstance, fact309, fact315⟩
assert_standard_axioms face1177

/-- `bing-example-g` realizes `~collectionwise-hausdorff totally-separated`. -/
theorem face1180 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CollectionwiseHausdorffSpace X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.BingExampleG.Space), inferInstance, fact309, fact313⟩
assert_standard_axioms face1180

/-- `finite-discrete` realizes `~at-least-three-points ~strongly-connected`. -/
theorem face1111 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(3 ≤ Cardinal.mk X)) ∧ (¬(TopologyByExample.StronglyConnectedSpace X)) := by
  exact ⟨(Bool), inferInstance, fact316, fact320⟩
assert_standard_axioms face1111

/-- `finite-discrete` realizes `~connected uniquely-homogeneous`. -/
theorem face1219 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(PreconnectedSpace X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace X) := by
  exact ⟨(Bool), inferInstance, fact319, fact325⟩
assert_standard_axioms face1219

/-- `radial-plane` realizes `embedded-arc-connected ~radial`. -/
theorem face0485 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArcConnectedSpace X) ∧ (¬(TopologyByExample.RadialSpace X)) := by
  exact ⟨(TopologyByExample.RadialPlane), inferInstance, fact331, fact335⟩
assert_standard_axioms face0485

/-- `radial-plane` realizes `locally-embedded-arc-connected ~radial`. -/
theorem face0752 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyArcConnectedSpace X) ∧ (¬(TopologyByExample.RadialSpace X)) := by
  exact ⟨(TopologyByExample.RadialPlane), inferInstance, fact337, fact335⟩
assert_standard_axioms face0752

/-- `thomas-plank` realizes `embeds-in-w-group ~well-based`. -/
theorem face0490 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EmbedsInWGroup X) ∧ (¬(TopologyByExample.RadialMore.WellBased X)) := by
  exact ⟨(TopologyByExample.ThomasPlank), inferInstance, fact338, fact343⟩
assert_standard_axioms face0490

/-- `thomas-plank` realizes `~pseudonormal regular`. -/
theorem face1573 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.PseudonormalSpace X)) ∧ (RegularSpace X) := by
  exact ⟨(TopologyByExample.ThomasPlank), inferInstance, fact344, fact346⟩
assert_standard_axioms face1573

/-- `boolean-incidence-sum` realizes `~finitely-many-orbits open-orbits`. -/
theorem face1365 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FinitelyManyOrbitsSpace X)) ∧ (TopologyByExample.OpenOrbitsSpace X) := by
  exact ⟨(TopologyByExample.Spaces.Incidence.Periodic.spectrum.total), inferInstance, fact347, fact348⟩
assert_standard_axioms face1365

/-- `deleted-fort-cube` realizes `~dim-at-most-one scattered`. -/
theorem face1311 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.DimAtMostOneSpace X)) ∧ (TopologyByExample.ScatteredSpace X) := by
  exact ⟨(TopologyByExample.Spaces.DeletedFortCube.Space), inferInstance, fact349, fact350⟩
assert_standard_axioms face1311

/-- `excluded-point-naturals` realizes `biconnected ~toronto`. -/
theorem face0168 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.TorontoSpace X)) := by
  exact ⟨(TopologyByExample.OpenExtension ℕ), inferInstance, fact352, fact355⟩
assert_standard_axioms face0168

/-- `long-lexicographic-ray` realizes `has-cut-point totally-path-disconnected`. -/
theorem face0565 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasCutPoint X) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.LongLexicographicRay), inferInstance, fact360, fact361⟩
assert_standard_axioms face0565

/-- `pointed-irrational-extension` realizes `markov-menger ~sigma-compact`. -/
theorem face0832 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .fin .current X) ∧ (¬(SigmaCompactSpace X)) := by
  exact ⟨(TopologyByExample.PointedIrrationalExtension), inferInstance, fact363, fact364⟩
assert_standard_axioms face0832

/-- `real-line@ch` realizes `cardinality-aleph-one t2 ~totally-path-disconnected`. -/
theorem T666_example (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (T2Space X) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  exact ⟨(ℝ), inferInstance, (aleph_one_of_ch (ℝ) hch fact375), fact368, fact377⟩
assert_standard_axioms T666_example

/-- `two-closed-intervals` realizes `locally-euclidean-half-space ~path-connected`. -/
theorem face0772 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable true X) ∧ (¬(TopologyByExample.PathPreconnectedSpace X)) := by
  exact ⟨(unitInterval ⊕ unitInterval), inferInstance, fact381, fact383⟩
assert_standard_axioms face0772

end TopologyByExample.ForbiddenTriples
