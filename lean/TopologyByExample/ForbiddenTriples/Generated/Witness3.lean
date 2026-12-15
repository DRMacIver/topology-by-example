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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubleOriginPlane
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.HeCompact
public import TopologyByExample.Spaces.HeDcpo
public import TopologyByExample.Spaces.HeOrder
public import TopologyByExample.Spaces.KannanHausdorff
public import TopologyByExample.Spaces.KannanPropagation
public import TopologyByExample.Spaces.KannanSpace
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RadialMetric
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Spaces.RudinBoxHomeomorphisms
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import TopologyByExample.Spaces.VanMill.Construction
public import TopologyByExample.Spaces.VanMill.Main
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWSphereObstruction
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
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitCounts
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
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CountableScottSobriety
public import TopologyByExample.Theorems.CountablyInfinite
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.DoubleOriginPlaneArcs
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
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullParacompact
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomogeneousMore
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
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricSigmaBasis
public import TopologyByExample.Theorems.MiscMore
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleOriginArcs
public import TopologyByExample.Theorems.NagataSmirnov
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NoetherianParacompact
public import TopologyByExample.Theorems.NormalArcObstruction
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.OnePointDispersion
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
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
public import TopologyByExample.Theorems.PolishSpacesCompactDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PropertyCombinations
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.PseudocompactCovers
public import TopologyByExample.Theorems.PunctiformActions
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealCardinalities
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SharpOrbits
public import TopologyByExample.Theorems.SigmaCompactZeroDimensional
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.T1BiconnectedBingMainClosures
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

private theorem «construction_induced.subsingleton-characterisation.has-countable-dispersion-set.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HasCountableDispersionSet X := by
  have s1 : TopologyByExample.HasCountableDispersionSet Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologyByExample.HasCountableDispersionSet Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet : TopologyByExample.HasCountableDispersionSet Empty)
    have v_has_countable_dispersion_set : TopologyByExample.HasCountableDispersionSet Empty := (i_1 v_embeddable_in_real_line)
    exact v_has_countable_dispersion_set
  have s2 : TopologyByExample.HasCountableDispersionSet Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologyByExample.HasCountableDispersionSet Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet : TopologyByExample.HasCountableDispersionSet Unit)
    have v_has_countable_dispersion_set : TopologyByExample.HasCountableDispersionSet Unit := (i_1 v_embeddable_in_real_line)
    exact v_has_countable_dispersion_set
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.weakly-locally-compact.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → WeaklyLocallyCompactSpace Unit := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Unit)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Unit := (i_2 v_compact)
    exact v_weakly_locally_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.weaklyLocallyCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.weaklyLocallyCompactSpace_iff h.some).2 s2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.2-markov-menger-implies-strategically-menger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .two X) ↦ (TopologyByExample.CoverGames.Wins.history h1 : TopologyByExample.CoverGames.Wins .point .fin .history X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.acyclic-implies-finitely-generated-homology» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] ↦ (TopologyByExample.CWComplexes.acyclic_finitelyGeneratedHomology : TopologyByExample.FinitelyGeneratedHomologySpace X)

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
private abbrev «conditional_rule.alexandrov-implies-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] ↦ (inferInstance : LocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.alpha-1-5-implies-alpha-2» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .half X) ↦ (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.alpha-1-implies-alpha-1-5» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .one X) ↦ (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.alpha-2-implies-alpha-3» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .two X) ↦ (TopologyByExample.Alpha.two_three h1 : TopologyByExample.Alpha.Space .three X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.alpha-3-implies-alpha-4» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .three X) ↦ (TopologyByExample.Alpha.three_four h1 : TopologyByExample.Alpha.Space .four X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.anticompact-sigma-compact-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SigmaCompactSpace X] ↦ (TopologyByExample.AnticompactSpace.countable : Countable X)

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
private abbrev «conditional_rule.baire-nonempty-implies-second-category» :=
  fun (X : Type _) [TopologicalSpace X] [BaireSpace X] [Nonempty X] ↦ (TopologyByExample.not_isMeagre_univ_of_baireSpace : ¬ IsMeagre (Set.univ : Set X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.basically-disconnected-implies-zero-set-f-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] ↦ (TopologyByExample.basicallyDisconnected_zeroSetF : TopologyByExample.ZeroSetFSpace X)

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
private abbrev «conditional_rule.c-space-d-space-implies-sober» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CSpace X] [TopologyByExample.DSpace X] ↦ (TopologyByExample.soberSpace_of_cSpace_of_dSpace : TopologyByExample.SoberSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.c-space-implies-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CSpace X] ↦ (TopologyByExample.locallyCompactSpace_of_cSpace : LocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-at-most-c-implies-cardinality-at-most-2-to-c» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) ↦ (TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_le_two_to_c h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) ↦ (TopologyByExample.cardinalityContinuum_not_less h1 : ¬(Cardinal.mk X < Cardinal.continuum))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-2-to-c» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) ↦ (TopologyByExample.cardinalityLessThanContinuum_atMost h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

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
private abbrev «conditional_rule.collectionwise-normal-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] ↦ (inferInstance : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-implies-k-omega-1-space» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] ↦ (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false X)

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
private abbrev «conditional_rule.compact-open-basis-implies-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [PrespectralSpace X] ↦ (inferInstance : LocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-sober-coherent-compact-open-basis-implies-spectral» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.SoberSpace X] [TopologyByExample.CoherentSpace X] [PrespectralSpace X] ↦ (TopologyByExample.Spectral.of_coherent : SpectralSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-t2-countable-implies-scattered» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] ↦ (TopologyByExample.CompactHausdorff.compact_t2_countable_scattered : TopologyByExample.ScatteredSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.completely-metrizable-countable-implies-scattered» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [Countable X] ↦ (TopologyByExample.PolishSpaces.completelyMetrizable_countable_scattered : TopologyByExample.ScatteredSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.completely-metrizable-implies-cech-complete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] ↦ (TopologyByExample.CechCompleteSpace.of_completelyMetrizable : TopologyByExample.CechCompleteSpace X)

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
private abbrev «conditional_rule.conditions-imply-normal-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] [T2Space X] ↦ (TopologyByExample.PropertyCombinations.NormalHausdorff.intro : NormalSpace X ∧ T2Space X)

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
private abbrev «conditional_rule.connected-rothberger-implies-strongly-connected» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .sequence X) ↦ (TopologyByExample.CoverGames.strongly_connected h2 : TopologyByExample.StronglyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.has-countable-dispersion-set.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.has-countable-dispersion-set.True» : TopologyByExample.HasCountableDispersionSet X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.weakly-locally-compact.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.weakly-locally-compact.True» : WeaklyLocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] ↦ (TopologyByExample.CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum : ¬(Cardinal.mk X ≤ Cardinal.continuum))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.contains-beta-nat-implies-not-countable-tightness» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] ↦ (TopologyByExample.CompactHausdorff.containsBetaNat_not_countablyTight : ¬(TopologyByExample.CountablyTightSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.contractible-implies-acyclic» :=
  fun (X : Type _) [TopologicalSpace X] [ContractibleSpace X] ↦ (TopologyByExample.CWComplexes.contractible_acyclic : TopologyByExample.AcyclicSpace X)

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
private abbrev «conditional_rule.countable-completely-regular-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [CompletelyRegularSpace X] ↦ (inferInstance : ZeroDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] [CompletelyNormalSpace X] [TopologyByExample.CountableDimensionalSpace X] ↦ (TopologyByExample.PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-endomorphisms-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] ↦ (TopologyByExample.countable_of_countableEndomorphisms : Countable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] ↦ (TopologyByExample.countableHomeos_of_countableEndomorphisms : TopologyByExample.CountableHomeomorphismGroup X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-first-countable-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] ↦ (inferInstance : SecondCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-first-countable-scott-implies-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] [TopologyByExample.ScottTopologySpace X] ↦ (TopologyByExample.CountableScott.locallyCompactSpace_of_firstCountable : LocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-cardinality-less-than-c» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.countable_cardinalityLessThanContinuum : Cardinal.mk X < Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-countable-dispersion-set» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (inferInstance : TopologyByExample.HasCountableDispersionSet X)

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
private abbrev «conditional_rule.countable-implies-hereditarily-separable» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.CompactHausdorff.countable_hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace X)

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
private abbrev «conditional_rule.countable-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (inferInstance : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-sigma-compact» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.sigmaCompactSpace_of_countable : SigmaCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-infinite-implies-countably-infinite» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] (h2 : ¬(Finite X)) ↦ (TopologyByExample.cardinalityAleph0_of_countable_not_finite h2 : Cardinal.mk X = Cardinal.aleph0)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-not-discrete-not-cdh» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] (h2 : ¬(DiscreteTopology X)) ↦ (TopologyByExample.HomeoGroups.countable_not_discrete_not_cdh h2 : ¬(TopologyByExample.CountableDenseHomogeneousSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-t1-second-category-implies-isolated-point» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [T1Space X] (h3 : ¬ IsMeagre (Set.univ : Set X)) ↦ (TopologyByExample.hasIsolatedPoint_of_countable_of_not_isMeagre_univ h3 : TopologyByExample.HasIsolatedPoint X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-t2-baire-countable-homeo-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [T2Space X] [BaireSpace X] [TopologyByExample.CountableHomeomorphismGroup X] ↦ (TopologyByExample.HomeoGroups.countable_baire_countableHomeo_finite : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.d-space-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.DSpace X] ↦ (TopologyByExample.t0Space_of_dSpace : T0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.developable-t1-implies-semimetrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] [T1Space X] ↦ (TopologyByExample.Develop.semi : TopologyByExample.Develop.Semi X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.dieudonne-complete-implies-completely-regular» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] ↦ (TopologyByExample.completelyRegular_of_dieudonneComplete : CompletelyRegularSpace X)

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
private abbrev «conditional_rule.dispersion-point-implies-biconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] ↦ (inferInstance : TopologyByExample.BiconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.embeddable-in-real-line-implies-embeddable-in-euclidean-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] ↦ (TopologyByExample.EuclideanEmbeddable.of_real_line : TopologyByExample.EuclideanEmbeddable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] ↦ (TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet : TopologyByExample.HasCountableDispersionSet X)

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
private abbrev «conditional_rule.finite-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (Finite.compactSpace : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-implies-compact-open-homeo-group» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (TopologyByExample.finite_compactOpenHomeoGroup : TopologyByExample.CompactOpenHomeoGroup X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-hemicompact-implies-weakly-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.CompactTests.Hemicompact X] ↦ (TopologyByExample.CompactTests.first_hemi : WeaklyLocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-implies-frechet-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] ↦ (inferInstance : FrechetUrysohnSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-alexandrov» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) ↦ (TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov h2 : AlexandrovDiscrete X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.fixed-point-property-implies-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] ↦ (TopologyByExample.PolishSpaces.fixedPointProperty_preconnected : PreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.frechet-urysohn-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [FrechetUrysohnSpace X] ↦ (inferInstance : SequentialSpace X)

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
private abbrev «conditional_rule.functionally-hausdorff-cardinality-less-than-c-implies-totally-separated» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) ↦ (TopologyByExample.totallySeparatedSpace_of_mk_lt_continuum h2 : TotallySeparatedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] [LocallyPathConnectedSpace X] ↦ (TopologyByExample.locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected : TopologyByExample.LocallyInjectivelyPathConnectedSpace X)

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
private abbrev «conditional_rule.hereditarily-collectionwise-normal-implies-completely-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] ↦ (TopologyByExample.completelyNormal_of_hereditaryCollectionwise : CompletelyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-lindelof-tychonoff-space-implies-hereditarily-realcompact» :=
  fun (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] (h2 : CompletelyRegularSpace X ∧ T2Space X) ↦ (TopologyByExample.hereditarilyRealcompact_of_lindelof h2 : TopologyByExample.HereditarilyRealcompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-paracompact-hyperconnected-implies-noetherian» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [PreirreducibleSpace X] ↦ (TopologyByExample.noetherianSpace_of_hereditarilyParacompactSpace_of_preirreducibleSpace : TopologicalSpace.NoetherianSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.homogeneous-implies-finitely-many-orbits» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] ↦ (TopologyByExample.HomeoGroups.homogeneous_finitelyManyOrbits : TopologyByExample.FinitelyManyOrbitsSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] (h2 : ¬(WeaklyLocallyCompactSpace X)) ↦ (TopologyByExample.homogeneous_not_weaklyLocallyCompact_nowhereLocallyCompact h2 : TopologyByExample.NowhereLocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [SigmaCompactSpace X] [T2Space X] [BaireSpace X] ↦ (TopologyByExample.PolishSpaces.homogeneous_sigmaCompact_t2_baire_locallyCompact : LocallyCompactSpace X)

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
private abbrev «conditional_rule.indiscrete-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (inferInstance : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.infinite-implies-at-least-four-points» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ¬(Finite X)) ↦ (TopologyByExample.SmallCardinalities.four_of_not_finite h1 : 4 ≤ Cardinal.mk X)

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
private abbrev «conditional_rule.k2-space-weak-hausdorff-implies-cgwh» :=
  fun (X : Type _) [TopologicalSpace X] [CompactlyGeneratedSpace X] [TopologyByExample.WeakHausdorffSpace X] ↦ (TopologyByExample.cgwh_of_compactlyGenerated_weakHausdorff : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.kc-implies-coherent» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] ↦ (TopologyByExample.coherentSpace_of_kcSpace : TopologyByExample.CoherentSpace X)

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
private abbrev «conditional_rule.lc-one-implies-locally-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) ↦ (TopologyByExample.LocalHomotopy.local_of_one h1 : LocallyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.lindelof-countably-compact-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [LindelofSpace X] [CountablyCompactSpace X] ↦ (LindelofSpace.compactSpace : CompactSpace X)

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
private abbrev «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) ↦ (TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_cardinalityLessThanContinuum h2 : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-arc-connected-t2-implies-locally-embedded-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] [T2Space X] ↦ (TopologyByExample.EmbeddedArcs.of_local_arc : TopologyByExample.LocallyArcConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-compact-implies-weakly-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [LocallyCompactSpace X] ↦ (TopologyByExample.weaklyLocallyCompactSpace_of_locallyCompactSpace : WeaklyLocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-connected-implies-open-components» :=
  fun (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] ↦ (TopologyByExample.LocalHomotopy.components_of_local : TopologyByExample.LocalHomotopy.OpenComponents (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» :=
  fun (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] ↦ (TopologyByExample.alexandrovDiscrete_of_locallyConnectedSpace : AlexandrovDiscrete X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-contractible-implies-locally-simply-connected» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) ↦ (TopologyByExample.LocalHomotopy.simple_of_local h1 : TopologyByExample.LocalHomotopy.LocalSimple (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-countable-locally-metrizable-implies-locally-orderable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [TopologyByExample.LocallyMetrizableSpace X] ↦ (TopologyByExample.LocallyOrderableSpace.of_countable_metrizable : TopologyByExample.LocallyOrderableSpace X)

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
private abbrev «conditional_rule.markov-rothberger-implies-strategically-rothberger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) ↦ (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .point .one .history X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metacompact-implies-countably-metacompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] ↦ (inferInstance : TopologyByExample.CountablyMetacompactSpace X)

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
private abbrev «conditional_rule.monotonically-normal-implies-hereditarily-collectionwise-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] ↦ (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace X)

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
private abbrev «conditional_rule.normal-hausdorff-not-countably-paracompact-implies-dowker» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) (h2 : ¬(TopologyByExample.CountablyParacompactSpace X)) ↦ (TopologyByExample.DowkerSpace.of_normal h1 h2 : TopologyByExample.DowkerSpace (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] [T2Space X] [SigmaCompactSpace X] [TotallyDisconnectedSpace X] ↦ (TopologyByExample.SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace : ZeroDimensionalSpace X)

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
private abbrev «conditional_rule.one-point-compactification-abelian-homeomorphism-group» :=
  fun (X : Type _) [TopologicalSpace X] ↦ ((TopologyByExample.HomeoGroups.onePointExtension X).abelian : ((TopologyByExample.AbelianHomeomorphismGroup (OnePoint X)) → (TopologyByExample.AbelianHomeomorphismGroup X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-countable-homeomorphism-group» :=
  fun (X : Type _) [TopologicalSpace X] ↦ ((TopologyByExample.HomeoGroups.onePointExtension X).countableGroup : ((TopologyByExample.CountableHomeomorphismGroup (OnePoint X)) → (TopologyByExample.CountableHomeomorphismGroup X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-dispersion-point» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (fun _ _ ↦ TopologyByExample.hasDispersionPoint_onePoint : ((PreconnectedSpace (OnePoint X)) → (TotallyDisconnectedSpace X) → (TopologyByExample.HasDispersionPoint (OnePoint X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-domain-transfers» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (⟨fun h ↦ @TopologyByExample.OnePoint.soberSpace_of_t2 X _ h, fun h ↦ @TopologyByExample.OnePoint.wellFilteredSpace_of_t2 X _ h, fun h ↦ @TopologyByExample.OnePoint.coherentSpace_of_t2 X _ h, fun h₁ h₂ ↦ @TopologyByExample.OnePoint.kcSpace_of_t2_of_firstCountable X _ h₁ h₂, fun h ↦ @TopologyByExample.OnePoint.locallyCompactSpace_of_onePoint X _ h, fun h ↦ @TopologyByExample.OnePoint.baireSpace_of_onePoint X _ h⟩ : ((T2Space X) → (TopologyByExample.SoberSpace (OnePoint X))) ∧ ((T2Space X) → (TopologyByExample.WellFilteredSpace (OnePoint X))) ∧ ((T2Space X) → (TopologyByExample.CoherentSpace (OnePoint X))) ∧ ((T2Space X) → (FirstCountableTopology X) → (TopologyByExample.KCSpace (OnePoint X))) ∧ ((LocallyCompactSpace (OnePoint X)) → (LocallyCompactSpace X)) ∧ ((BaireSpace (OnePoint X)) → (BaireSpace X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-normal» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (⟨fun _ h ↦ (TopologyByExample.normalSpace_onePoint_iff.1 h).1, fun _ h ↦ (TopologyByExample.normalSpace_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.normalSpace_onePoint_iff.2 ⟨h₁, h₂⟩⟩ : ((T1Space X) → (NormalSpace (OnePoint X)) → (T2Space X)) ∧ ((T1Space X) → (NormalSpace (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (NormalSpace (OnePoint X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-t1» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.t1Space_onePoint_iff : (T1Space (OnePoint X)) ↔ (T1Space X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-torsion-homeomorphism-group» :=
  fun (X : Type _) [TopologicalSpace X] ↦ ((TopologyByExample.HomeoGroups.onePointExtension X).torsion : ((TopologyByExample.TorsionHomeomorphismGroup (OnePoint X)) → (TopologyByExample.TorsionHomeomorphismGroup X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-totally-path-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.CoreOnePointTransfers.totallyPathDisconnectedSpace_onePoint_iff : (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint X)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.open-sets-meet-locally-connected» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] ↦ (TopologyByExample.locallyConnectedSpace_of_preirreducibleSpace : LocallyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.p-space-implies-basically-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] ↦ (TopologyByExample.pSpace_basicallyDisconnected : TopologyByExample.BasicallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.p-space-sequentially-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] ↦ (TopologyByExample.PSpace.sequentiallyDiscreteSpace : TopologyByExample.SequentiallyDiscreteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.paracompact-hyperconnected-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [PreirreducibleSpace X] ↦ (TopologyByExample.compactSpace_of_paracompact_hyperconnected : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.paracompact-implies-metacompact» :=
  fun (X : Type _) [TopologicalSpace X] [ParacompactSpace X] ↦ (inferInstance : TopologyByExample.MetacompactSpace X)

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
private abbrev «conditional_rule.polish-implies-completely-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ↦ (TopologyByExample.PropertyCombinations.Polish.toCompletelyMetrizable h1 : TopologicalSpace.IsCompletelyMetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.pseudocompact-countably-paracompact-countably-compact» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.PseudocompactSpace X] [TopologyByExample.CountablyParacompactSpace X] ↦ (TopologyByExample.countablyCompactSpace_of_pseudocompact_of_countablyParacompact : CountablyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.punctiform-implies-totally-path-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] ↦ (TopologyByExample.PolishSpaces.punctiform_totallyPathDisconnected : TopologyByExample.TotallyPathDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.r1-t0-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [R1Space X] [T0Space X] ↦ (TopologyByExample.t2_of_r1_t0 : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.radial-compact-t2-implies-sequentially-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] ↦ (TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact : SeqCompactSpace X)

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
private abbrev «conditional_rule.regular-hausdorff-developable-implies-moore-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.Develop.Developable X] ↦ (TopologyByExample.Develop.moore h1 : TopologyByExample.Develop.Moore X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-hausdorff-sigma-locally-finite-k-network-implies-aleph-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.SigmaLocallyFiniteKNetwork X] ↦ (TopologyByExample.Networks.Aleph.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-lindelof-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] ↦ (inferInstance : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-sigma-locally-finite-base-implies-pseudometrizable» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] ↦ (TopologyByExample.pseudoMetrizableSpace_of_sigmaLocallyFiniteBase : TopologicalSpace.PseudoMetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.rothberger-implies-menger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) ↦ (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-implies-baire» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.baireSpace_of_scatteredSpace : BaireSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-no-isolated-implies-not-group» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) ↦ (TopologyByExample.PolishSpaces.scattered_no_isolated_not_admitsTopologicalGroupStructure h2 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-second-countable-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.PolishSpaces.scattered_secondCountable_countable : Countable X)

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
private abbrev «conditional_rule.second-countable-implies-sigma-locally-finite-base» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (inferInstance : TopologyByExample.SigmaLocallyFiniteBase X)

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
private abbrev «conditional_rule.separable-omega-bounded-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∀ s : Set X, s.Countable → IsCompact (closure s)) ↦ (TopologyByExample.compactSpace_of_separableSpace_of_omegaBounded h2 : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.separable-t2-implies-cardinality-at-most-2-to-c» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [T2Space X] ↦ (TopologyByExample.cardinalityAtMostTwoToContinuum_of_separable_t2 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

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
private abbrev «conditional_rule.sigma-compact-implies-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] ↦ (inferInstance : LindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sigma-compact-implies-sigma-relatively-compact» :=
  fun (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] ↦ (TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact : TopologyByExample.CoverGames.SigmaRelative X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] [RegularSpace X] [T1Space X] [TopologyByExample.PunctiformSpace X] ↦ (TopologyByExample.PolishSpaces.sigmaCompact_regular_t1_punctiform_zeroDimensional : ZeroDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sigma-compact-weakly-locally-compact-implies-sigma-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] [WeaklyLocallyCompactSpace X] ↦ (TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)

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
private abbrev «conditional_rule.sigma-relatively-compact-implies-markov-menger» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CoverGames.SigmaRelative X] ↦ (TopologyByExample.CoverGames.markov_of_sigmaRelative : TopologyByExample.CoverGames.Wins .point .fin .current X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.simply-connected-implies-nonempty» :=
  fun (X : Type _) [TopologicalSpace X] [SimplyConnectedSpace X] ↦ (TopologyByExample.not_isEmpty_of_simplyConnectedSpace : ¬(IsEmpty X))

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
private abbrev «conditional_rule.strategically-menger-implies-menger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .history X) ↦ (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strategically-rothberger-implies-rothberger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .history X) ↦ (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-choquet-implies-baire» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyChoquetSpace X] ↦ (TopologyByExample.StronglyChoquetSpace.baire : BaireSpace X)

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
private abbrev «conditional_rule.strongly-connected-implies-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] ↦ (inferInstance : PreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-connected-implies-f-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] ↦ (TopologyByExample.stronglyConnected_fSpace : TopologyByExample.FSpace X)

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
private abbrev «conditional_rule.submetrizable-completely-regular-cardinality-at-most-2-to-c-implies-realcompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [CompletelyRegularSpace X] (h3 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ↦ (TopologyByExample.realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum h3 : TopologyByExample.RealcompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.submetrizable-implies-functionally-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] ↦ (TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace : TopologyByExample.FunctionallyHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.submetrizable-implies-gdelta-diagonal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] ↦ (TopologyByExample.gdeltaDiagonal_of_submetrizable : IsGδ (Set.diagonal X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.submetrizable-separable-implies-separable-compression» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [TopologicalSpace.SeparableSpace X] ↦ (TopologyByExample.SeparableCompression.of_separable : TopologyByExample.SeparableCompression X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t1-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] ↦ (inferInstance : T0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoherentSpace X] [LocallyCompactSpace X] ↦ (TopologyByExample.t2Space_of_t1_of_wellFiltered_of_coherent_of_locallyCompact : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t2-cardinality-less-than-c-implies-totally-path-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] (h2 : Cardinal.mk X < Cardinal.continuum) ↦ (TopologyByExample.totallyPathDisconnectedSpace_of_mk_lt_continuum h2 : TopologyByExample.TotallyPathDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t2-implies-closed-retracts» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] ↦ (TopologyByExample.closedRetracts_of_t2 : TopologyByExample.ClosedRetracts X)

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
private abbrev «conditional_rule.t2-implies-r1» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] ↦ (inferInstance : R1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t2-implies-semi-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] ↦ (TopologyByExample.SemiHausdorffSpace.of_t2 : TopologyByExample.SemiHausdorffSpace X)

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
private abbrev «conditional_rule.ultraconnected-implies-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] ↦ (inferInstance : TopologyByExample.PathPreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.ultraconnected-metacompact-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.MetacompactSpace X] ↦ (TopologyByExample.compactSpace_of_ultraconnectedSpace_of_metacompactSpace : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.unique-path-class-implies-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : IsEmpty X ∨ SimplyConnectedSpace X) ↦ (TopologyByExample.pathPreconnectedSpace_of_uniquePathClass h1 : TopologyByExample.PathPreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] (h2 : ¬(PreconnectedSpace X)) ↦ (TopologyByExample.HomeoGroups.uniquelyHomogeneous_disconnected_discrete h2 : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-first-countable-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialMore.Weak X] ↦ (TopologyByExample.RadialMore.sequential : SequentialSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-lindelof-paracompact-implies-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.WeaklyLindelofSpace X] [ParacompactSpace X] ↦ (TopologyByExample.WeaklyLindelofSpace.lindelof : LindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» :=
  fun (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [SigmaCompactSpace X] ↦ (TopologyByExample.CompactTests.weak_sigma_hemi : TopologyByExample.CompactTests.Hemicompact X)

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
private abbrev «conditional_rule.zero-dimensional-implies-completely-regular» :=
  fun (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] ↦ (inferInstance : CompletelyRegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.zero-dimensional-implies-countable-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] ↦ (TopologyByExample.PolishSpaces.zeroDimensional_countableDimensional : TopologyByExample.CountableDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» :=
  fun (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] ↦ (TopologyByExample.ultra_of_zero_lindelof : TopologyByExample.UltraparacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» :=
  fun (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] ↦ (TopologyByExample.PolishSpaces.zeroDimensional_secondCountable_t1_embeddableInRealLine : TopologyByExample.EmbeddableInRealLine X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» :=
  fun (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] ↦ (TopologyByExample.PolishSpaces.zeroDimensional_secondCountable_t1_linearlyOrderable : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)


private theorem propLogic0 (P1 P2 : Prop) : (P1) → ((P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic1 (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic2 (P1 P2 P3 : Prop) : (P2) → (P3) → ((P2) → (P3) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic3 (P1 P2 : Prop) : (¬(P2)) → ((P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic4 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic5 (P1 P2 : Prop) : (P2) → ((P2) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic6 (P1 P2 P3 : Prop) : (P1) → (P2) → ((P1) → (P2) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic7 (P1 P2 P3 : Prop) : (P3) → (P2) → ((P3) → (P2) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic8 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic9 (P1 P2 P3 : Prop) : (¬(P2)) → (P1) → ((P3) → (¬(P2)) → (¬(P1))) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic10 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic11 (P1 P2 : Prop) : (¬(P1)) → ((P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic12 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (¬(P3)) → (P1)) → (P3) := by
  classical
  tauto

private theorem propLogic13 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P3) → ((P2) → (P1) → (P4) → (¬(P3))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic14 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic15 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P2)) → ((P1) → (P4) → (P3) → (P2)) → (¬(P4)) := by
  classical
  tauto

private theorem propLogic16 (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic17 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic18 (P1 P2 P3 P4 : Prop) : (P4) → (P2) → (P3) → ((P4) → (P2) → (P3) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic19 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (¬(P3)) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic20 (P1 P2 P3 P4 : Prop) : (P4) → (P2) → (P1) → ((P4) → (P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic21 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P4) → (P5) → (¬(P3)) → ((P2) → (P4) → (P5) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic22 (P1 P2 P3 P4 : Prop) : (P1) → (P2) → (¬(P3)) → ((P1) → (P2) → (P4) → (P3)) → (¬(P4)) := by
  classical
  tauto

private theorem propLogic23 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (¬(P3)) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic24 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic25 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic26 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P2)) → ((P1) → (P4) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic27 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic28 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P2) → ((P1) → (P4) → (P2) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic29 (P1 P2 : Prop) : (P1) → ((P1) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic30 (P1 P2 : Prop) : (P2) → ((P2) → (¬(P1))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic31 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P3)) → ((P2) → (P1) → (P4) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic32 (P1 P2 : Prop) : (¬(P2)) → ((¬(P2)) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic33 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic34 (P1 P2 P3 : Prop) : (P1) → (P3) → ((((P1) → (P3) → (P2)))) → (P2) := by
  classical
  tauto

private theorem propLogic35 (P1 P2 : Prop) : (¬(P2)) → ((((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic36 (P1 P2 P3 P4 : Prop) : (P2) → (¬(P4)) → ((((P2) → (P1) → (P3)) ∧ ((P2) → (P1) → (P4)) ∧ ((P3) → (P4) → (P1)))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic37 (P1 P2 : Prop) : (P2) → (((P1) ↔ (P2))) → (P1) := by
  classical
  tauto

private theorem propLogic38 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 : Prop) : (P9) → (P4) → ((((P9) → (P8)) ∧ ((P9) → (P10)) ∧ ((P9) → (P3)) ∧ ((P9) → (P4) → (P5)) ∧ ((P6) → (P7)) ∧ ((P1) → (P2)))) → (P5) := by
  classical
  tauto

private theorem propLogic39 (P1 P2 P3 P4 : Prop) : (P3) → (P1) → (¬(P4)) → ((P3) → (P1) → (P2) → (P4)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic40 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P3) → (P4) → (¬(P5)) → ((P1) → (P3) → (P2) → (P4) → (P5)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic41 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (¬(P1)) → ((P4) → (P2) → (P3) → (P1)) → (¬(P4)) := by
  classical
  tauto

private theorem propLogic42 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic43 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P5) → (P3) → (¬(P4)) → ((P2) → (P5) → (P1) → (P3) → (P4)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic44 (P1 P2 P3 P4 : Prop) : (P4) → (P2) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic45 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (¬(P1)) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic46 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (¬(P1)) → (P2)) → (P1) := by
  classical
  tauto

private theorem propLogic47 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic48 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P4) → (P1) → (¬(P5)) → ((P3) → (P2) → (P4) → (P1) → (P5)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic49 (P1 P2 P3 P4 P5 : Prop) : (P3) → (P1) → (P2) → (¬(P4)) → ((P3) → (P5) → (P1) → (P2) → (P4)) → (¬(P5)) := by
  classical
  tauto

private theorem propLogic50 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P4) → (P1) → (P3) → ((P2) → (P4) → (P1) → (P3) → (P5)) → (P5) := by
  classical
  tauto



private theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup

private theorem fact1 : Countable ℚ := inferInstance

private theorem fact2 : TopologicalSpace.MetrizableSpace ℚ := inferInstance

private theorem fact3 : RegularSpace ℚ := by
  have h4 : (TopologicalSpace.MetrizableSpace ℚ) → (RegularSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℚ := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace ℚ)
  have h3 : RegularSpace ℚ := propLogic0 (TopologicalSpace.MetrizableSpace ℚ) (RegularSpace ℚ) fact2 h4
  exact h3

private theorem fact4 : T2Space ℚ := by
  have h6 : (TopologicalSpace.MetrizableSpace ℚ) → (T2Space ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℚ := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space ℚ)
  have h5 : T2Space ℚ := propLogic0 (TopologicalSpace.MetrizableSpace ℚ) (T2Space ℚ) fact2 h6
  exact h5

private theorem fact5 : RegularSpace ℚ ∧ T2Space ℚ := by
  have h7 : (RegularSpace ℚ) → (T2Space ℚ) → (RegularSpace ℚ ∧ T2Space ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : RegularSpace ℚ := h1
    let : T2Space ℚ := h2
    exact («conditional_rule.conditions-imply-regular-hausdorff» (X := X) : RegularSpace ℚ ∧ T2Space ℚ)
  have h2 : RegularSpace ℚ ∧ T2Space ℚ := propLogic1 (RegularSpace ℚ) (RegularSpace ℚ ∧ T2Space ℚ) (T2Space ℚ) fact3 fact4 h7
  exact h2

private theorem fact6 : TopologyByExample.SigmaLocallyFiniteBase ℚ := by
  have h10 : (TopologicalSpace.MetrizableSpace ℚ) → (TopologyByExample.SigmaLocallyFiniteBase ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℚ := h1
    exact («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := X) : TopologyByExample.SigmaLocallyFiniteBase ℚ)
  have h9 : TopologyByExample.SigmaLocallyFiniteBase ℚ := propLogic0 (TopologicalSpace.MetrizableSpace ℚ) (TopologyByExample.SigmaLocallyFiniteBase ℚ) fact2 h10
  exact h9

private theorem fact7 : TopologyByExample.SigmaLocallyFiniteKNetwork ℚ := by
  have h11 : (TopologyByExample.SigmaLocallyFiniteBase ℚ) → (TopologyByExample.SigmaLocallyFiniteKNetwork ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteBase ℚ := h1
    exact («conditional_rule.sigma-locally-finite-base-implies-sigma-locally-finite-k-network» (X := X) : TopologyByExample.SigmaLocallyFiniteKNetwork ℚ)
  have h8 : TopologyByExample.SigmaLocallyFiniteKNetwork ℚ := propLogic0 (TopologyByExample.SigmaLocallyFiniteBase ℚ) (TopologyByExample.SigmaLocallyFiniteKNetwork ℚ) fact6 h11
  exact h8

private theorem fact8 : (RegularSpace ℚ ∧ T2Space ℚ) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork ℚ := by
  have h12 : (RegularSpace ℚ ∧ T2Space ℚ) → (TopologyByExample.SigmaLocallyFiniteKNetwork ℚ) → ((RegularSpace ℚ ∧ T2Space ℚ) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologyByExample.SigmaLocallyFiniteKNetwork ℚ := h2
    exact («conditional_rule.regular-hausdorff-sigma-locally-finite-k-network-implies-aleph-space» (X := X) (h1 := h1) : (RegularSpace ℚ ∧ T2Space ℚ) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork ℚ)
  have h1 : (RegularSpace ℚ ∧ T2Space ℚ) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork ℚ := propLogic2 ((RegularSpace ℚ ∧ T2Space ℚ) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork ℚ) (RegularSpace ℚ ∧ T2Space ℚ) (TopologyByExample.SigmaLocallyFiniteKNetwork ℚ) fact5 fact7 h12
  exact h1

private theorem fact9 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace

private theorem fact10 : ¬(Subsingleton ℚ) := by
  have h15 : (Subsingleton ℚ) → (WeaklyLocallyCompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : Subsingleton ℚ := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.weakly-locally-compact.True» (X := X) : WeaklyLocallyCompactSpace ℚ)
  have h14 : ¬(Subsingleton ℚ) := propLogic3 (Subsingleton ℚ) (WeaklyLocallyCompactSpace ℚ) fact9 h15
  exact h14

private theorem fact11 : ¬(TopologyByExample.InjectivelyPathConnectedSpace ℚ) := by
  have h16 : (Countable ℚ) → (TopologyByExample.InjectivelyPathConnectedSpace ℚ) → (Subsingleton ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : Countable ℚ := h1
    let : TopologyByExample.InjectivelyPathConnectedSpace ℚ := h2
    exact («conditional_rule.countable-arc-connected-implies-subsingleton» (X := X) : Subsingleton ℚ)
  have h13 : ¬(TopologyByExample.InjectivelyPathConnectedSpace ℚ) := propLogic4 (TopologyByExample.InjectivelyPathConnectedSpace ℚ) (Countable ℚ) (Subsingleton ℚ) fact1 fact10 h16
  exact h13

private theorem fact12 : FirstCountableTopology ℚ := by
  have h21 : (TopologicalSpace.MetrizableSpace ℚ) → (FirstCountableTopology ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℚ := h1
    exact («conditional_rule.metrizable-implies-first-countable» (X := X) : FirstCountableTopology ℚ)
  have h20 : FirstCountableTopology ℚ := propLogic5 (FirstCountableTopology ℚ) (TopologicalSpace.MetrizableSpace ℚ) fact2 h21
  exact h20

private theorem fact13 : SecondCountableTopology ℚ := by
  have h22 : (Countable ℚ) → (FirstCountableTopology ℚ) → (SecondCountableTopology ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : Countable ℚ := h1
    let : FirstCountableTopology ℚ := h2
    exact («conditional_rule.countable-first-countable-implies-second-countable» (X := X) : SecondCountableTopology ℚ)
  have h19 : SecondCountableTopology ℚ := propLogic6 (Countable ℚ) (FirstCountableTopology ℚ) (SecondCountableTopology ℚ) fact1 fact12 h22
  exact h19

private theorem fact14 : TopologyByExample.CountableKNetwork ℚ := by
  have h23 : (SecondCountableTopology ℚ) → (TopologyByExample.CountableKNetwork ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : SecondCountableTopology ℚ := h1
    exact («conditional_rule.second-countable-implies-countable-k-network» (X := X) : TopologyByExample.CountableKNetwork ℚ)
  have h18 : TopologyByExample.CountableKNetwork ℚ := propLogic5 (TopologyByExample.CountableKNetwork ℚ) (SecondCountableTopology ℚ) fact13 h23
  exact h18

private theorem fact15 : (RegularSpace ℚ ∧ T2Space ℚ) ∧ TopologyByExample.CountableKNetwork ℚ := by
  have h24 : (RegularSpace ℚ ∧ T2Space ℚ) → (TopologyByExample.CountableKNetwork ℚ) → ((RegularSpace ℚ ∧ T2Space ℚ) ∧ TopologyByExample.CountableKNetwork ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologyByExample.CountableKNetwork ℚ := h2
    exact («conditional_rule.regular-hausdorff-countable-k-network-implies-aleph-zero-space» (X := X) (h1 := h1) : (RegularSpace ℚ ∧ T2Space ℚ) ∧ TopologyByExample.CountableKNetwork ℚ)
  have h17 : (RegularSpace ℚ ∧ T2Space ℚ) ∧ TopologyByExample.CountableKNetwork ℚ := propLogic7 ((RegularSpace ℚ ∧ T2Space ℚ) ∧ TopologyByExample.CountableKNetwork ℚ) (TopologyByExample.CountableKNetwork ℚ) (RegularSpace ℚ ∧ T2Space ℚ) fact5 fact14 h24
  exact h17

private theorem fact16 : Cardinal.mk ℚ < Cardinal.continuum := by
  have h27 : (Countable ℚ) → (Cardinal.mk ℚ < Cardinal.continuum) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : Countable ℚ := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk ℚ < Cardinal.continuum)
  have h26 : Cardinal.mk ℚ < Cardinal.continuum := propLogic5 (Cardinal.mk ℚ < Cardinal.continuum) (Countable ℚ) fact1 h27
  exact h26

private theorem fact17 : ¬(DiscreteTopology ℚ) := by
  have h29 : (DiscreteTopology ℚ) → (WeaklyLocallyCompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : DiscreteTopology ℚ := h1
    exact («conditional_rule.discrete-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace ℚ)
  have h28 : ¬(DiscreteTopology ℚ) := propLogic3 (DiscreteTopology ℚ) (WeaklyLocallyCompactSpace ℚ) fact9 h29
  exact h28

private theorem fact18 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace ℚ) := by
  have h30 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace ℚ) → (Cardinal.mk ℚ < Cardinal.continuum) → (DiscreteTopology ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace ℚ := h1
    exact («conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology ℚ)
  have h25 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace ℚ) := propLogic8 (Cardinal.mk ℚ < Cardinal.continuum) (DiscreteTopology ℚ) (TopologyByExample.LocallyInjectivelyPathConnectedSpace ℚ) fact16 fact17 h30
  exact h25

private theorem fact19 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint

private theorem fact20 : ¬(TopologyByExample.ScatteredSpace ℚ) := by
  have h34 : (TopologyByExample.ScatteredSpace ℚ) → (¬(TopologyByExample.HasIsolatedPoint ℚ)) → (¬(TopologyByExample.AdmitsTopologicalGroupStructure ℚ)) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologyByExample.ScatteredSpace ℚ := h1
    exact («conditional_rule.scattered-no-isolated-implies-not-group» (X := X) (h2 := h2) : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ℚ))
  have h33 : ¬(TopologyByExample.ScatteredSpace ℚ) := propLogic9 (TopologyByExample.AdmitsTopologicalGroupStructure ℚ) (TopologyByExample.HasIsolatedPoint ℚ) (TopologyByExample.ScatteredSpace ℚ) fact19 fact0 h34
  exact h33

private theorem fact21 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ℚ) := by
  have h35 : (TopologicalSpace.IsCompletelyMetrizableSpace ℚ) → (Countable ℚ) → (TopologyByExample.ScatteredSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologicalSpace.IsCompletelyMetrizableSpace ℚ := h1
    let : Countable ℚ := h2
    exact («conditional_rule.completely-metrizable-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace ℚ)
  have h32 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ℚ) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace ℚ) (Countable ℚ) (TopologyByExample.ScatteredSpace ℚ) fact1 fact20 h35
  exact h32

private theorem fact22 : ¬(TopologicalSpace.SeparableSpace ℚ ∧ TopologicalSpace.IsCompletelyMetrizableSpace ℚ) := by
  have h36 : (TopologicalSpace.SeparableSpace ℚ ∧ TopologicalSpace.IsCompletelyMetrizableSpace ℚ) → (TopologicalSpace.IsCompletelyMetrizableSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    exact («conditional_rule.polish-implies-completely-metrizable» (X := X) (h1 := h1) : TopologicalSpace.IsCompletelyMetrizableSpace ℚ)
  have h31 : ¬(TopologicalSpace.SeparableSpace ℚ ∧ TopologicalSpace.IsCompletelyMetrizableSpace ℚ) := propLogic11 (TopologicalSpace.IsCompletelyMetrizableSpace ℚ) (TopologicalSpace.SeparableSpace ℚ ∧ TopologicalSpace.IsCompletelyMetrizableSpace ℚ) fact21 h36
  exact h31

private theorem fact23 : CompletelyRegularSpace ℚ := by
  have h39 : (TopologyByExample.AdmitsTopologicalGroupStructure ℚ) → (CompletelyRegularSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace ℚ)
  have h38 : CompletelyRegularSpace ℚ := propLogic0 (TopologyByExample.AdmitsTopologicalGroupStructure ℚ) (CompletelyRegularSpace ℚ) fact0 h39
  exact h38

private theorem fact24 : ¬(LocallyCompactSpace ℚ) := by
  have h43 : (LocallyCompactSpace ℚ) → (WeaklyLocallyCompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : LocallyCompactSpace ℚ := h1
    exact («conditional_rule.locally-compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace ℚ)
  have h42 : ¬(LocallyCompactSpace ℚ) := propLogic3 (LocallyCompactSpace ℚ) (WeaklyLocallyCompactSpace ℚ) fact9 h43
  exact h42

private theorem fact25 : ¬(AlexandrovDiscrete ℚ) := by
  have h44 : (AlexandrovDiscrete ℚ) → (LocallyCompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : AlexandrovDiscrete ℚ := h1
    exact («conditional_rule.alexandrov-implies-locally-compact» (X := X) : LocallyCompactSpace ℚ)
  have h41 : ¬(AlexandrovDiscrete ℚ) := propLogic3 (AlexandrovDiscrete ℚ) (LocallyCompactSpace ℚ) fact24 h44
  exact h41

private theorem fact26 : TopologyByExample.HasNontrivialConvergentSequence ℚ := by
  have h45 : (FirstCountableTopology ℚ) → (¬(TopologyByExample.HasNontrivialConvergentSequence ℚ)) → (AlexandrovDiscrete ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : FirstCountableTopology ℚ := h1
    exact («conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-alexandrov» (X := X) (h2 := h2) : AlexandrovDiscrete ℚ)
  have h40 : TopologyByExample.HasNontrivialConvergentSequence ℚ := propLogic12 (AlexandrovDiscrete ℚ) (FirstCountableTopology ℚ) (TopologyByExample.HasNontrivialConvergentSequence ℚ) fact12 fact25 h45
  exact h40

private theorem fact27 : ¬(TopologyByExample.FSpace ℚ) := by
  have h46 : (TopologyByExample.FSpace ℚ) → (CompletelyRegularSpace ℚ) → (T2Space ℚ) → (¬(TopologyByExample.HasNontrivialConvergentSequence ℚ)) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2 h3
    let : TopologyByExample.FSpace ℚ := h1
    let : CompletelyRegularSpace ℚ := h2
    let : T2Space ℚ := h3
    exact («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := X) : ¬(TopologyByExample.HasNontrivialConvergentSequence ℚ))
  have h37 : ¬(TopologyByExample.FSpace ℚ) := propLogic13 (CompletelyRegularSpace ℚ) (TopologyByExample.FSpace ℚ) (TopologyByExample.HasNontrivialConvergentSequence ℚ) (T2Space ℚ) fact23 fact4 fact26 h46
  exact h37

private theorem fact28 : PerfectlyNormalSpace ℚ := by
  have h50 : (TopologicalSpace.MetrizableSpace ℚ) → (PerfectlyNormalSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℚ := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace ℚ)
  have h49 : PerfectlyNormalSpace ℚ := propLogic0 (TopologicalSpace.MetrizableSpace ℚ) (PerfectlyNormalSpace ℚ) fact2 h50
  exact h49

private theorem fact29 : TopologyByExample.CountablyParacompactSpace ℚ := by
  have h51 : (PerfectlyNormalSpace ℚ) → (TopologyByExample.CountablyParacompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : PerfectlyNormalSpace ℚ := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace ℚ)
  have h48 : TopologyByExample.CountablyParacompactSpace ℚ := propLogic5 (TopologyByExample.CountablyParacompactSpace ℚ) (PerfectlyNormalSpace ℚ) fact28 h51
  exact h48

private theorem fact30 : LindelofSpace ℚ := by
  have h54 : (Countable ℚ) → (LindelofSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : Countable ℚ := h1
    exact («conditional_rule.countable-implies-lindelof» (X := X) : LindelofSpace ℚ)
  have h53 : LindelofSpace ℚ := propLogic0 (Countable ℚ) (LindelofSpace ℚ) fact1 h54
  exact h53

private theorem fact31 : ¬(CompactSpace ℚ) := by
  have h56 : (CompactSpace ℚ) → (WeaklyLocallyCompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : CompactSpace ℚ := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace ℚ)
  have h55 : ¬(CompactSpace ℚ) := propLogic3 (CompactSpace ℚ) (WeaklyLocallyCompactSpace ℚ) fact9 h56
  exact h55

private theorem fact32 : ¬(CountablyCompactSpace ℚ) := by
  have h57 : (LindelofSpace ℚ) → (CountablyCompactSpace ℚ) → (CompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : LindelofSpace ℚ := h1
    let : CountablyCompactSpace ℚ := h2
    exact («conditional_rule.lindelof-countably-compact-implies-compact» (X := X) : CompactSpace ℚ)
  have h52 : ¬(CountablyCompactSpace ℚ) := propLogic14 (CompactSpace ℚ) (CountablyCompactSpace ℚ) (LindelofSpace ℚ) fact30 fact31 h57
  exact h52

private theorem fact33 : ¬(TopologyByExample.PseudocompactSpace ℚ) := by
  have h58 : (CompletelyRegularSpace ℚ) → (TopologyByExample.PseudocompactSpace ℚ) → (TopologyByExample.CountablyParacompactSpace ℚ) → (CountablyCompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2 h3
    let : CompletelyRegularSpace ℚ := h1
    let : TopologyByExample.PseudocompactSpace ℚ := h2
    let : TopologyByExample.CountablyParacompactSpace ℚ := h3
    exact («conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := X) : CountablyCompactSpace ℚ)
  have h47 : ¬(TopologyByExample.PseudocompactSpace ℚ) := propLogic15 (CompletelyRegularSpace ℚ) (CountablyCompactSpace ℚ) (TopologyByExample.CountablyParacompactSpace ℚ) (TopologyByExample.PseudocompactSpace ℚ) fact23 fact29 fact32 h58
  exact h47

private theorem fact34 : FrechetUrysohnSpace ℚ := by
  have h63 : (FirstCountableTopology ℚ) → (FrechetUrysohnSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : FirstCountableTopology ℚ := h1
    exact («conditional_rule.first-countable-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace ℚ)
  have h62 : FrechetUrysohnSpace ℚ := propLogic0 (FirstCountableTopology ℚ) (FrechetUrysohnSpace ℚ) fact12 h63
  exact h62

private theorem fact35 : SequentialSpace ℚ := by
  have h64 : (FrechetUrysohnSpace ℚ) → (SequentialSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : FrechetUrysohnSpace ℚ := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace ℚ)
  have h61 : SequentialSpace ℚ := propLogic0 (FrechetUrysohnSpace ℚ) (SequentialSpace ℚ) fact34 h64
  exact h61

private theorem fact36 : CompactlyGeneratedSpace ℚ := by
  have h65 : (SequentialSpace ℚ) → (CompactlyGeneratedSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : SequentialSpace ℚ := h1
    exact («conditional_rule.sequential-implies-k2-space» (X := X) : CompactlyGeneratedSpace ℚ)
  have h60 : CompactlyGeneratedSpace ℚ := propLogic5 (CompactlyGeneratedSpace ℚ) (SequentialSpace ℚ) fact35 h65
  exact h60

private theorem fact37 : TopologyByExample.KCSpace ℚ := by
  have h68 : (T2Space ℚ) → (TopologyByExample.KCSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : T2Space ℚ := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace ℚ)
  have h67 : TopologyByExample.KCSpace ℚ := propLogic5 (TopologyByExample.KCSpace ℚ) (T2Space ℚ) fact4 h68
  exact h67

private theorem fact38 : TopologyByExample.WeakHausdorffSpace ℚ := by
  have h69 : (TopologyByExample.KCSpace ℚ) → (TopologyByExample.WeakHausdorffSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.KCSpace ℚ := h1
    exact («conditional_rule.kc-space-implies-weak-hausdorff» (X := X) : TopologyByExample.WeakHausdorffSpace ℚ)
  have h66 : TopologyByExample.WeakHausdorffSpace ℚ := propLogic0 (TopologyByExample.KCSpace ℚ) (TopologyByExample.WeakHausdorffSpace ℚ) fact37 h69
  exact h66

private theorem fact39 : CompactlyGeneratedSpace ℚ ∧ TopologyByExample.WeakHausdorffSpace ℚ := by
  have h70 : (CompactlyGeneratedSpace ℚ) → (TopologyByExample.WeakHausdorffSpace ℚ) → (CompactlyGeneratedSpace ℚ ∧ TopologyByExample.WeakHausdorffSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : CompactlyGeneratedSpace ℚ := h1
    let : TopologyByExample.WeakHausdorffSpace ℚ := h2
    exact («conditional_rule.k2-space-weak-hausdorff-implies-cgwh» (X := X) : CompactlyGeneratedSpace ℚ ∧ TopologyByExample.WeakHausdorffSpace ℚ)
  have h59 : CompactlyGeneratedSpace ℚ ∧ TopologyByExample.WeakHausdorffSpace ℚ := propLogic2 (CompactlyGeneratedSpace ℚ ∧ TopologyByExample.WeakHausdorffSpace ℚ) (CompactlyGeneratedSpace ℚ) (TopologyByExample.WeakHausdorffSpace ℚ) fact36 fact38 h70
  exact h59

private theorem fact40 : ZeroDimensionalSpace ℚ := by
  have h73 : (Countable ℚ) → (CompletelyRegularSpace ℚ) → (ZeroDimensionalSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : Countable ℚ := h1
    let : CompletelyRegularSpace ℚ := h2
    exact («conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace ℚ)
  have h72 : ZeroDimensionalSpace ℚ := propLogic16 (CompletelyRegularSpace ℚ) (Countable ℚ) (ZeroDimensionalSpace ℚ) fact1 fact23 h73
  exact h72

private theorem fact41 : TopologyByExample.UltraparacompactSpace ℚ := by
  have h74 : (ZeroDimensionalSpace ℚ) → (LindelofSpace ℚ) → (TopologyByExample.UltraparacompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : ZeroDimensionalSpace ℚ := h1
    let : LindelofSpace ℚ := h2
    exact («conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := X) : TopologyByExample.UltraparacompactSpace ℚ)
  have h71 : TopologyByExample.UltraparacompactSpace ℚ := propLogic17 (LindelofSpace ℚ) (TopologyByExample.UltraparacompactSpace ℚ) (ZeroDimensionalSpace ℚ) fact40 fact30 h74
  exact h71

private theorem fact42 : TopologyByExample.ClosedRetracts ℚ := by
  have h76 : (T2Space ℚ) → (TopologyByExample.ClosedRetracts ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : T2Space ℚ := h1
    exact («conditional_rule.t2-implies-closed-retracts» (X := X) : TopologyByExample.ClosedRetracts ℚ)
  have h75 : TopologyByExample.ClosedRetracts ℚ := propLogic5 (TopologyByExample.ClosedRetracts ℚ) (T2Space ℚ) fact4 h76
  exact h75

private theorem fact43 : TopologyByExample.RadialMore.Pseudo ℚ := by
  have h78 : (SequentialSpace ℚ) → (TopologyByExample.RadialMore.Pseudo ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : SequentialSpace ℚ := h1
    exact («conditional_rule.sequential-implies-pseudoradial» (X := X) : TopologyByExample.RadialMore.Pseudo ℚ)
  have h77 : TopologyByExample.RadialMore.Pseudo ℚ := propLogic5 (TopologyByExample.RadialMore.Pseudo ℚ) (SequentialSpace ℚ) fact35 h78
  exact h77

private theorem fact44 : T1Space ℚ := by
  have h81 : (T2Space ℚ) → (T1Space ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : T2Space ℚ := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space ℚ)
  have h80 : T1Space ℚ := propLogic5 (T1Space ℚ) (T2Space ℚ) fact4 h81
  exact h80

private theorem fact45 : ∃ o : LinearOrder ℚ, @OrderTopology ℚ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h82 : (ZeroDimensionalSpace ℚ) → (SecondCountableTopology ℚ) → (T1Space ℚ) → (∃ o : LinearOrder ℚ, @OrderTopology ℚ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℚ
      intro h1 h2 h3
      let : ZeroDimensionalSpace ℚ := h1
      let : SecondCountableTopology ℚ := h2
      let : T1Space ℚ := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℚ, @OrderTopology ℚ _ o.toPreorder)
    have h79 : ∃ o : LinearOrder ℚ, @OrderTopology ℚ _ o.toPreorder := propLogic18 (∃ o : LinearOrder ℚ, @OrderTopology ℚ _ o.toPreorder) (SecondCountableTopology ℚ) (T1Space ℚ) (ZeroDimensionalSpace ℚ) fact40 fact13 fact44 h82
    exact h79

private theorem fact46 : TopologyByExample.CountableNetwork ℚ := by
  have h84 : (Countable ℚ) → (TopologyByExample.CountableNetwork ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : Countable ℚ := h1
    exact («conditional_rule.countable-implies-countable-network» (X := X) : TopologyByExample.CountableNetwork ℚ)
  have h83 : TopologyByExample.CountableNetwork ℚ := propLogic0 (Countable ℚ) (TopologyByExample.CountableNetwork ℚ) fact1 h84
  exact h83

private theorem fact47 : TopologyByExample.SubmetrizableSpace ℚ := by
  have h89 : (TopologicalSpace.MetrizableSpace ℚ) → (TopologyByExample.SubmetrizableSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℚ := h1
    exact («conditional_rule.metrizable-implies-submetrizable» (X := X) : TopologyByExample.SubmetrizableSpace ℚ)
  have h88 : TopologyByExample.SubmetrizableSpace ℚ := propLogic0 (TopologicalSpace.MetrizableSpace ℚ) (TopologyByExample.SubmetrizableSpace ℚ) fact2 h89
  exact h88

private theorem fact48 : TopologyByExample.FunctionallyHausdorffSpace ℚ := by
  have h90 : (TopologyByExample.SubmetrizableSpace ℚ) → (TopologyByExample.FunctionallyHausdorffSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.SubmetrizableSpace ℚ := h1
    exact («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace ℚ)
  have h87 : TopologyByExample.FunctionallyHausdorffSpace ℚ := propLogic5 (TopologyByExample.FunctionallyHausdorffSpace ℚ) (TopologyByExample.SubmetrizableSpace ℚ) fact47 h90
  exact h87

private theorem fact49 : TotallySeparatedSpace ℚ := by
  have h91 : (TopologyByExample.FunctionallyHausdorffSpace ℚ) → (Cardinal.mk ℚ < Cardinal.continuum) → (TotallySeparatedSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologyByExample.FunctionallyHausdorffSpace ℚ := h1
    exact («conditional_rule.functionally-hausdorff-cardinality-less-than-c-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace ℚ)
  have h86 : TotallySeparatedSpace ℚ := propLogic16 (Cardinal.mk ℚ < Cardinal.continuum) (TopologyByExample.FunctionallyHausdorffSpace ℚ) (TotallySeparatedSpace ℚ) fact48 fact16 h91
  exact h86

private theorem fact50 : TotallyDisconnectedSpace ℚ := by
  have h92 : (TotallySeparatedSpace ℚ) → (TotallyDisconnectedSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TotallySeparatedSpace ℚ := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace ℚ)
  have h85 : TotallyDisconnectedSpace ℚ := propLogic5 (TotallyDisconnectedSpace ℚ) (TotallySeparatedSpace ℚ) fact49 h92
  exact h85

private theorem fact51 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup

private theorem fact52 : ¬(Finite ℚ) := by
  have h95 : (Finite ℚ) → (TopologyByExample.CompactOpenHomeoGroup ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : Finite ℚ := h1
    exact («conditional_rule.finite-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup ℚ)
  have h94 : ¬(Finite ℚ) := propLogic11 (TopologyByExample.CompactOpenHomeoGroup ℚ) (Finite ℚ) fact51 h95
  exact h94

private theorem fact53 : Cardinal.mk ℚ = Cardinal.aleph0 := by
  have h96 : (Countable ℚ) → (¬(Finite ℚ)) → (Cardinal.mk ℚ = Cardinal.aleph0) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : Countable ℚ := h1
    exact («conditional_rule.countable-infinite-implies-countably-infinite» (X := X) (h2 := h2) : Cardinal.mk ℚ = Cardinal.aleph0)
  have h93 : Cardinal.mk ℚ = Cardinal.aleph0 := propLogic19 (Countable ℚ) (Cardinal.mk ℚ = Cardinal.aleph0) (Finite ℚ) fact1 fact52 h96
  exact h93

private theorem fact54 : TopologyByExample.LocallyHausdorffSpace ℚ := by
  have h98 : (T2Space ℚ) → (TopologyByExample.LocallyHausdorffSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : T2Space ℚ := h1
    exact («conditional_rule.t2-implies-locally-hausdorff» (X := X) : TopologyByExample.LocallyHausdorffSpace ℚ)
  have h97 : TopologyByExample.LocallyHausdorffSpace ℚ := propLogic5 (TopologyByExample.LocallyHausdorffSpace ℚ) (T2Space ℚ) fact4 h98
  exact h97

private theorem fact55 : TopologyByExample.PunctiformSpace ℚ := by
  have h100 : (TotallyDisconnectedSpace ℚ) → (TopologyByExample.PunctiformSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TotallyDisconnectedSpace ℚ := h1
    exact («conditional_rule.totally-disconnected-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace ℚ)
  have h99 : TopologyByExample.PunctiformSpace ℚ := propLogic5 (TopologyByExample.PunctiformSpace ℚ) (TotallyDisconnectedSpace ℚ) fact50 h100
  exact h99

private theorem fact56 : ¬(IndiscreteTopology ℚ) := by
  have h103 : (IndiscreteTopology ℚ) → (CompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : IndiscreteTopology ℚ := h1
    exact («conditional_rule.indiscrete-implies-compact» (X := X) : CompactSpace ℚ)
  have h102 : ¬(IndiscreteTopology ℚ) := propLogic11 (CompactSpace ℚ) (IndiscreteTopology ℚ) fact31 h103
  exact h102

private theorem fact57 : ¬(TopologyByExample.StronglyConnectedSpace ℚ) := by
  have h104 : (TopologyByExample.StronglyConnectedSpace ℚ) → (CompletelyRegularSpace ℚ) → (IndiscreteTopology ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace ℚ := h1
    let : CompletelyRegularSpace ℚ := h2
    exact («conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := X) : IndiscreteTopology ℚ)
  have h101 : ¬(TopologyByExample.StronglyConnectedSpace ℚ) := propLogic8 (CompletelyRegularSpace ℚ) (IndiscreteTopology ℚ) (TopologyByExample.StronglyConnectedSpace ℚ) fact23 fact56 h104
  exact h101

private theorem fact58 : Cardinal.mk ℚ ≤ 2 ^ Cardinal.continuum := by
  have h108 : (Cardinal.mk ℚ < Cardinal.continuum) → (Cardinal.mk ℚ ≤ 2 ^ Cardinal.continuum) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    exact («conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-2-to-c» (X := X) (h1 := h1) : Cardinal.mk ℚ ≤ 2 ^ Cardinal.continuum)
  have h107 : Cardinal.mk ℚ ≤ 2 ^ Cardinal.continuum := propLogic5 (Cardinal.mk ℚ ≤ 2 ^ Cardinal.continuum) (Cardinal.mk ℚ < Cardinal.continuum) fact16 h108
  exact h107

private theorem fact59 : TopologyByExample.RealcompactSpace ℚ := by
  have h109 : (TopologyByExample.SubmetrizableSpace ℚ) → (CompletelyRegularSpace ℚ) → (Cardinal.mk ℚ ≤ 2 ^ Cardinal.continuum) → (TopologyByExample.RealcompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2 h3
    let : TopologyByExample.SubmetrizableSpace ℚ := h1
    let : CompletelyRegularSpace ℚ := h2
    exact («conditional_rule.submetrizable-completely-regular-cardinality-at-most-2-to-c-implies-realcompact» (X := X) (h3 := h3) : TopologyByExample.RealcompactSpace ℚ)
  have h106 : TopologyByExample.RealcompactSpace ℚ := propLogic20 (Cardinal.mk ℚ ≤ 2 ^ Cardinal.continuum) (CompletelyRegularSpace ℚ) (TopologyByExample.RealcompactSpace ℚ) (TopologyByExample.SubmetrizableSpace ℚ) fact47 fact23 fact58 h109
  exact h106

private theorem fact60 : TopologyByExample.DieudonneCompleteSpace ℚ := by
  have h110 : (TopologyByExample.RealcompactSpace ℚ) → (TopologyByExample.DieudonneCompleteSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.RealcompactSpace ℚ := h1
    exact («conditional_rule.realcompact-implies-dieudonne-complete» (X := X) : TopologyByExample.DieudonneCompleteSpace ℚ)
  have h105 : TopologyByExample.DieudonneCompleteSpace ℚ := propLogic5 (TopologyByExample.DieudonneCompleteSpace ℚ) (TopologyByExample.RealcompactSpace ℚ) fact59 h110
  exact h105

private theorem fact61 : ¬(TopologyByExample.LocallyRelativelyCompactSpace ℚ) := by
  have h112 : (TopologyByExample.LocallyRelativelyCompactSpace ℚ) → (WeaklyLocallyCompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.LocallyRelativelyCompactSpace ℚ := h1
    exact («conditional_rule.locally-relatively-compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace ℚ)
  have h111 : ¬(TopologyByExample.LocallyRelativelyCompactSpace ℚ) := propLogic3 (TopologyByExample.LocallyRelativelyCompactSpace ℚ) (WeaklyLocallyCompactSpace ℚ) fact9 h112
  exact h111

private theorem fact62 : ¬(LocallyPathConnectedSpace ℚ) := by
  have h116 : (T2Space ℚ) → (LocallyPathConnectedSpace ℚ) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : T2Space ℚ := h1
    let : LocallyPathConnectedSpace ℚ := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyInjectivelyPathConnectedSpace ℚ)
  have h115 : ¬(LocallyPathConnectedSpace ℚ) := propLogic14 (TopologyByExample.LocallyInjectivelyPathConnectedSpace ℚ) (LocallyPathConnectedSpace ℚ) (T2Space ℚ) fact4 fact18 h116
  exact h115

private theorem fact63 : ¬(TopologyByExample.LocalHomotopy.LCOne (ℚ)) := by
  have h117 : (TopologyByExample.LocalHomotopy.LCOne (ℚ)) → (LocallyPathConnectedSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    exact («conditional_rule.lc-one-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace ℚ)
  have h114 : ¬(TopologyByExample.LocalHomotopy.LCOne (ℚ)) := propLogic3 (TopologyByExample.LocalHomotopy.LCOne (ℚ)) (LocallyPathConnectedSpace ℚ) fact62 h117
  exact h114

private theorem fact64 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (ℚ)) := by
  have h118 : (TopologyByExample.LocalHomotopy.LocalSimple (ℚ)) → (TopologyByExample.LocalHomotopy.LCOne (ℚ)) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    exact («conditional_rule.locally-simply-connected-implies-lc-one» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LCOne (ℚ))
  have h113 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (ℚ)) := propLogic11 (TopologyByExample.LocalHomotopy.LCOne (ℚ)) (TopologyByExample.LocalHomotopy.LocalSimple (ℚ)) fact63 h118
  exact h113

private theorem fact65 : TopologicalSpace.SeparableSpace ℚ := by
  have h121 : (Countable ℚ) → (TopologicalSpace.SeparableSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : Countable ℚ := h1
    exact («conditional_rule.countable-implies-separable» (X := X) : TopologicalSpace.SeparableSpace ℚ)
  have h120 : TopologicalSpace.SeparableSpace ℚ := propLogic0 (Countable ℚ) (TopologicalSpace.SeparableSpace ℚ) fact1 h121
  exact h120

private theorem fact66 : ¬(∀ s : Set ℚ, s.Countable → IsCompact (closure s)) := by
  have h122 : (TopologicalSpace.SeparableSpace ℚ) → (∀ s : Set ℚ, s.Countable → IsCompact (closure s)) → (CompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologicalSpace.SeparableSpace ℚ := h1
    exact («conditional_rule.separable-omega-bounded-implies-compact» (X := X) (h2 := h2) : CompactSpace ℚ)
  have h119 : ¬(∀ s : Set ℚ, s.Countable → IsCompact (closure s)) := propLogic14 (CompactSpace ℚ) (∀ s : Set ℚ, s.Countable → IsCompact (closure s)) (TopologicalSpace.SeparableSpace ℚ) fact65 fact31 h122
  exact h119

private theorem fact67 : TopologyByExample.EmbeddableInRealLine ℚ := by
  have h125 : (ZeroDimensionalSpace ℚ) → (SecondCountableTopology ℚ) → (T1Space ℚ) → (TopologyByExample.EmbeddableInRealLine ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2 h3
    let : ZeroDimensionalSpace ℚ := h1
    let : SecondCountableTopology ℚ := h2
    let : T1Space ℚ := h3
    exact («conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := X) : TopologyByExample.EmbeddableInRealLine ℚ)
  have h124 : TopologyByExample.EmbeddableInRealLine ℚ := propLogic18 (TopologyByExample.EmbeddableInRealLine ℚ) (SecondCountableTopology ℚ) (T1Space ℚ) (ZeroDimensionalSpace ℚ) fact40 fact13 fact44 h125
  exact h124

private theorem fact68 : TopologyByExample.EuclideanEmbeddable ℚ := by
  have h126 : (TopologyByExample.EmbeddableInRealLine ℚ) → (TopologyByExample.EuclideanEmbeddable ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.EmbeddableInRealLine ℚ := h1
    exact («conditional_rule.embeddable-in-real-line-implies-embeddable-in-euclidean-space» (X := X) : TopologyByExample.EuclideanEmbeddable ℚ)
  have h123 : TopologyByExample.EuclideanEmbeddable ℚ := propLogic5 (TopologyByExample.EuclideanEmbeddable ℚ) (TopologyByExample.EmbeddableInRealLine ℚ) fact67 h126
  exact h123

private theorem fact69 : TopologyByExample.CoverGames.Wins .point .one .current ℚ := by
  have h128 : (Countable ℚ) → (TopologyByExample.CoverGames.Wins .point .one .current ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : Countable ℚ := h1
    exact («conditional_rule.countable-implies-markov-rothberger» (X := X) : TopologyByExample.CoverGames.Wins .point .one .current ℚ)
  have h127 : TopologyByExample.CoverGames.Wins .point .one .current ℚ := propLogic0 (Countable ℚ) (TopologyByExample.CoverGames.Wins .point .one .current ℚ) fact1 h128
  exact h127

private theorem fact70 : ¬(SigmaCompactSpace ℚ ∧ WeaklyLocallyCompactSpace ℚ) := by
  have h130 : (SigmaCompactSpace ℚ ∧ WeaklyLocallyCompactSpace ℚ) → (WeaklyLocallyCompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    exact («conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := X) (h1 := h1) : WeaklyLocallyCompactSpace ℚ)
  have h129 : ¬(SigmaCompactSpace ℚ ∧ WeaklyLocallyCompactSpace ℚ) := propLogic3 (SigmaCompactSpace ℚ ∧ WeaklyLocallyCompactSpace ℚ) (WeaklyLocallyCompactSpace ℚ) fact9 h130
  exact h129

private theorem fact71 : TopologyByExample.BihomogeneousSpace ℚ := by
  have h134 : (TopologyByExample.AdmitsTopologicalGroupStructure ℚ) → (TopologyByExample.BihomogeneousSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace ℚ)
  have h133 : TopologyByExample.BihomogeneousSpace ℚ := propLogic0 (TopologyByExample.AdmitsTopologicalGroupStructure ℚ) (TopologyByExample.BihomogeneousSpace ℚ) fact0 h134
  exact h133

private theorem fact72 : TopologyByExample.HomogeneousSpace ℚ := by
  have h135 : (TopologyByExample.BihomogeneousSpace ℚ) → (TopologyByExample.HomogeneousSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.BihomogeneousSpace ℚ := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace ℚ)
  have h132 : TopologyByExample.HomogeneousSpace ℚ := propLogic0 (TopologyByExample.BihomogeneousSpace ℚ) (TopologyByExample.HomogeneousSpace ℚ) fact71 h135
  exact h132

private theorem fact73 : TopologyByExample.NowhereLocallyCompactSpace ℚ := by
  have h136 : (TopologyByExample.HomogeneousSpace ℚ) → (¬(WeaklyLocallyCompactSpace ℚ)) → (TopologyByExample.NowhereLocallyCompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace ℚ := h1
    exact («conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := X) (h2 := h2) : TopologyByExample.NowhereLocallyCompactSpace ℚ)
  have h131 : TopologyByExample.NowhereLocallyCompactSpace ℚ := propLogic19 (TopologyByExample.HomogeneousSpace ℚ) (TopologyByExample.NowhereLocallyCompactSpace ℚ) (WeaklyLocallyCompactSpace ℚ) fact72 fact9 h136
  exact h131

private theorem fact74 : TopologyByExample.FinitelyManyOrbitsSpace ℚ := by
  have h138 : (TopologyByExample.HomogeneousSpace ℚ) → (TopologyByExample.FinitelyManyOrbitsSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.HomogeneousSpace ℚ := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace ℚ)
  have h137 : TopologyByExample.FinitelyManyOrbitsSpace ℚ := propLogic5 (TopologyByExample.FinitelyManyOrbitsSpace ℚ) (TopologyByExample.HomogeneousSpace ℚ) fact72 h138
  exact h137

private theorem fact75 : ParacompactSpace ℚ := by
  have h143 : (TopologicalSpace.MetrizableSpace ℚ) → (ParacompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℚ := h1
    exact («conditional_rule.metrizable-implies-paracompact» (X := X) : ParacompactSpace ℚ)
  have h142 : ParacompactSpace ℚ := propLogic0 (TopologicalSpace.MetrizableSpace ℚ) (ParacompactSpace ℚ) fact2 h143
  exact h142

private theorem fact76 : NormalSpace ℚ := by
  have h144 : (ParacompactSpace ℚ) → (T2Space ℚ) → (NormalSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : ParacompactSpace ℚ := h1
    let : T2Space ℚ := h2
    exact («conditional_rule.paracompact-t2-implies-normal» (X := X) : NormalSpace ℚ)
  have h141 : NormalSpace ℚ := propLogic2 (NormalSpace ℚ) (ParacompactSpace ℚ) (T2Space ℚ) fact75 fact4 h144
  exact h141

private theorem fact77 : TopologyByExample.FullyT4Space ℚ := by
  have h145 : (NormalSpace ℚ) → (ParacompactSpace ℚ) → (TopologyByExample.FullyT4Space ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : NormalSpace ℚ := h1
    let : ParacompactSpace ℚ := h2
    exact («conditional_rule.normal-paracompact-implies-fully-t4» (X := X) : TopologyByExample.FullyT4Space ℚ)
  have h140 : TopologyByExample.FullyT4Space ℚ := propLogic2 (TopologyByExample.FullyT4Space ℚ) (NormalSpace ℚ) (ParacompactSpace ℚ) fact76 fact75 h145
  exact h140

private theorem fact78 : TopologyByExample.FullyT4Space ℚ ∧ T1Space ℚ := by
  have h146 : (TopologyByExample.FullyT4Space ℚ) → (T1Space ℚ) → (TopologyByExample.FullyT4Space ℚ ∧ T1Space ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologyByExample.FullyT4Space ℚ := h1
    let : T1Space ℚ := h2
    exact («conditional_rule.fully-t4-t1-implies-fully-normal» (X := X) : TopologyByExample.FullyT4Space ℚ ∧ T1Space ℚ)
  have h139 : TopologyByExample.FullyT4Space ℚ ∧ T1Space ℚ := propLogic2 (TopologyByExample.FullyT4Space ℚ ∧ T1Space ℚ) (TopologyByExample.FullyT4Space ℚ) (T1Space ℚ) fact77 fact44 h146
  exact h139

private theorem fact79 : IsGδ (Set.diagonal ℚ) := by
  have h148 : (TopologyByExample.SubmetrizableSpace ℚ) → (IsGδ (Set.diagonal ℚ)) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.SubmetrizableSpace ℚ := h1
    exact («conditional_rule.submetrizable-implies-gdelta-diagonal» (X := X) : IsGδ (Set.diagonal ℚ))
  have h147 : IsGδ (Set.diagonal ℚ) := propLogic5 (IsGδ (Set.diagonal ℚ)) (TopologyByExample.SubmetrizableSpace ℚ) fact47 h148
  exact h147

private theorem fact80 : ∀ x : ℚ, IsGδ ({x} : Set ℚ) := by
  have h150 : (PerfectlyNormalSpace ℚ) → (T1Space ℚ) → (∀ x : ℚ, IsGδ ({x} : Set ℚ)) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : PerfectlyNormalSpace ℚ := h1
    let : T1Space ℚ := h2
    exact («conditional_rule.perfectly-normal-t1-implies-gdelta-points» (X := X) : ∀ x : ℚ, IsGδ ({x} : Set ℚ))
  have h149 : ∀ x : ℚ, IsGδ ({x} : Set ℚ) := propLogic2 (∀ x : ℚ, IsGδ ({x} : Set ℚ)) (PerfectlyNormalSpace ℚ) (T1Space ℚ) fact28 fact44 h150
  exact h149

private theorem fact81 : TopologyByExample.CoverGames.Wins .point .one .history ℚ := by
  have h152 : (TopologyByExample.CoverGames.Wins .point .one .current ℚ) → (TopologyByExample.CoverGames.Wins .point .one .history ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    exact («conditional_rule.markov-rothberger-implies-strategically-rothberger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .one .history ℚ)
  have h151 : TopologyByExample.CoverGames.Wins .point .one .history ℚ := propLogic0 (TopologyByExample.CoverGames.Wins .point .one .current ℚ) (TopologyByExample.CoverGames.Wins .point .one .history ℚ) fact69 h152
  exact h151

private theorem fact82 : TopologyByExample.GDeltaSpace ℚ := by
  have h154 : (PerfectlyNormalSpace ℚ) → (TopologyByExample.GDeltaSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : PerfectlyNormalSpace ℚ := h1
    exact («conditional_rule.perfectly-normal-implies-gdelta-space» (X := X) : TopologyByExample.GDeltaSpace ℚ)
  have h153 : TopologyByExample.GDeltaSpace ℚ := propLogic5 (TopologyByExample.GDeltaSpace ℚ) (PerfectlyNormalSpace ℚ) fact28 h154
  exact h153

private theorem fact83 : TopologyByExample.MonotonicallyNormalSpace ℚ := by
  have h157 : (TopologicalSpace.MetrizableSpace ℚ) → (TopologyByExample.MonotonicallyNormalSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℚ := h1
    exact («conditional_rule.metrizable-implies-monotonically-normal» (X := X) : TopologyByExample.MonotonicallyNormalSpace ℚ)
  have h156 : TopologyByExample.MonotonicallyNormalSpace ℚ := propLogic0 (TopologicalSpace.MetrizableSpace ℚ) (TopologyByExample.MonotonicallyNormalSpace ℚ) fact2 h157
  exact h156

private theorem fact84 : TopologyByExample.HereditarilyCollectionwiseNormalSpace ℚ := by
  have h158 : (TopologyByExample.MonotonicallyNormalSpace ℚ) → (TopologyByExample.HereditarilyCollectionwiseNormalSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.MonotonicallyNormalSpace ℚ := h1
    exact («conditional_rule.monotonically-normal-implies-hereditarily-collectionwise-normal» (X := X) : TopologyByExample.HereditarilyCollectionwiseNormalSpace ℚ)
  have h155 : TopologyByExample.HereditarilyCollectionwiseNormalSpace ℚ := propLogic5 (TopologyByExample.HereditarilyCollectionwiseNormalSpace ℚ) (TopologyByExample.MonotonicallyNormalSpace ℚ) fact83 h158
  exact h155

private theorem fact85 : ¬(TopologyByExample.LocalHomotopy.LocalContractible (ℚ)) := by
  have h160 : (TopologyByExample.LocalHomotopy.LocalContractible (ℚ)) → (TopologyByExample.LocalHomotopy.LocalSimple (ℚ)) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    exact («conditional_rule.locally-contractible-implies-locally-simply-connected» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LocalSimple (ℚ))
  have h159 : ¬(TopologyByExample.LocalHomotopy.LocalContractible (ℚ)) := propLogic3 (TopologyByExample.LocalHomotopy.LocalContractible (ℚ)) (TopologyByExample.LocalHomotopy.LocalSimple (ℚ)) fact64 h160
  exact h159

private theorem fact86 : TopologyByExample.HereditarilySeparableSpace ℚ := by
  have h162 : (Countable ℚ) → (TopologyByExample.HereditarilySeparableSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : Countable ℚ := h1
    exact («conditional_rule.countable-implies-hereditarily-separable» (X := X) : TopologyByExample.HereditarilySeparableSpace ℚ)
  have h161 : TopologyByExample.HereditarilySeparableSpace ℚ := propLogic0 (Countable ℚ) (TopologyByExample.HereditarilySeparableSpace ℚ) fact1 h162
  exact h161

private theorem fact87 : TopologyByExample.CompactTests.KOneHausdorff ℚ := by
  have h164 : (T2Space ℚ) → (TopologyByExample.CompactTests.KOneHausdorff ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : T2Space ℚ := h1
    exact («conditional_rule.t2-implies-k1-hausdorff» (X := X) : TopologyByExample.CompactTests.KOneHausdorff ℚ)
  have h163 : TopologyByExample.CompactTests.KOneHausdorff ℚ := propLogic5 (TopologyByExample.CompactTests.KOneHausdorff ℚ) (T2Space ℚ) fact4 h164
  exact h163

private theorem fact88 : SigmaCompactSpace ℚ := by
  have h168 : (Countable ℚ) → (SigmaCompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : Countable ℚ := h1
    exact («conditional_rule.countable-implies-sigma-compact» (X := X) : SigmaCompactSpace ℚ)
  have h167 : SigmaCompactSpace ℚ := propLogic0 (Countable ℚ) (SigmaCompactSpace ℚ) fact1 h168
  exact h167

private theorem fact89 : ¬(BaireSpace ℚ) := by
  have h169 : (TopologyByExample.HomogeneousSpace ℚ) → (SigmaCompactSpace ℚ) → (T2Space ℚ) → (BaireSpace ℚ) → (LocallyCompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2 h3 h4
    let : TopologyByExample.HomogeneousSpace ℚ := h1
    let : SigmaCompactSpace ℚ := h2
    let : T2Space ℚ := h3
    let : BaireSpace ℚ := h4
    exact («conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» (X := X) : LocallyCompactSpace ℚ)
  have h166 : ¬(BaireSpace ℚ) := propLogic21 (BaireSpace ℚ) (TopologyByExample.HomogeneousSpace ℚ) (LocallyCompactSpace ℚ) (SigmaCompactSpace ℚ) (T2Space ℚ) fact72 fact88 fact4 fact24 h169
  exact h166

private theorem fact90 : ¬(TopologyByExample.StronglyChoquetSpace ℚ) := by
  have h170 : (TopologyByExample.StronglyChoquetSpace ℚ) → (BaireSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.StronglyChoquetSpace ℚ := h1
    exact («conditional_rule.strongly-choquet-implies-baire» (X := X) : BaireSpace ℚ)
  have h165 : ¬(TopologyByExample.StronglyChoquetSpace ℚ) := propLogic11 (BaireSpace ℚ) (TopologyByExample.StronglyChoquetSpace ℚ) fact89 h170
  exact h165

private theorem fact91 : TopologyByExample.LocallyMetrizableSpace ℚ := by
  have h172 : (TopologicalSpace.MetrizableSpace ℚ) → (TopologyByExample.LocallyMetrizableSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℚ := h1
    exact («conditional_rule.metrizable-implies-locally-metrizable» (X := X) : TopologyByExample.LocallyMetrizableSpace ℚ)
  have h171 : TopologyByExample.LocallyMetrizableSpace ℚ := propLogic5 (TopologyByExample.LocallyMetrizableSpace ℚ) (TopologicalSpace.MetrizableSpace ℚ) fact2 h172
  exact h171

private theorem fact92 : TopologyByExample.LocallyCountableSpace ℚ := by
  have h175 : (Countable ℚ) → (TopologyByExample.LocallyCountableSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : Countable ℚ := h1
    exact («conditional_rule.countable-implies-locally-countable» (X := X) : TopologyByExample.LocallyCountableSpace ℚ)
  have h174 : TopologyByExample.LocallyCountableSpace ℚ := propLogic0 (Countable ℚ) (TopologyByExample.LocallyCountableSpace ℚ) fact1 h175
  exact h174

private theorem fact93 : TopologyByExample.LocallyOrderableSpace ℚ := by
  have h176 : (TopologyByExample.LocallyCountableSpace ℚ) → (TopologyByExample.LocallyMetrizableSpace ℚ) → (TopologyByExample.LocallyOrderableSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologyByExample.LocallyCountableSpace ℚ := h1
    let : TopologyByExample.LocallyMetrizableSpace ℚ := h2
    exact («conditional_rule.locally-countable-locally-metrizable-implies-locally-orderable» (X := X) : TopologyByExample.LocallyOrderableSpace ℚ)
  have h173 : TopologyByExample.LocallyOrderableSpace ℚ := propLogic6 (TopologyByExample.LocallyCountableSpace ℚ) (TopologyByExample.LocallyMetrizableSpace ℚ) (TopologyByExample.LocallyOrderableSpace ℚ) fact92 fact91 h176
  exact h173

private theorem fact94 : TopologicalSpace.PseudoMetrizableSpace ℚ := by
  have h178 : (TopologicalSpace.MetrizableSpace ℚ) → (TopologicalSpace.PseudoMetrizableSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℚ := h1
    exact («conditional_rule.metrizable-implies-pseudometrizable» (X := X) : TopologicalSpace.PseudoMetrizableSpace ℚ)
  have h177 : TopologicalSpace.PseudoMetrizableSpace ℚ := propLogic0 (TopologicalSpace.MetrizableSpace ℚ) (TopologicalSpace.PseudoMetrizableSpace ℚ) fact2 h178
  exact h177

private theorem fact95 : TopologyByExample.CoverGames.Wins .point .one .sequence ℚ := by
  have h181 : (TopologyByExample.CoverGames.Wins .point .one .history ℚ) → (TopologyByExample.CoverGames.Wins .point .one .sequence ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    exact («conditional_rule.strategically-rothberger-implies-rothberger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .one .sequence ℚ)
  have h180 : TopologyByExample.CoverGames.Wins .point .one .sequence ℚ := propLogic5 (TopologyByExample.CoverGames.Wins .point .one .sequence ℚ) (TopologyByExample.CoverGames.Wins .point .one .history ℚ) fact81 h181
  exact h180

private theorem fact96 : TopologyByExample.CoverGames.Wins .point .fin .sequence ℚ := by
  have h182 : (TopologyByExample.CoverGames.Wins .point .one .sequence ℚ) → (TopologyByExample.CoverGames.Wins .point .fin .sequence ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    exact («conditional_rule.rothberger-implies-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .sequence ℚ)
  have h179 : TopologyByExample.CoverGames.Wins .point .fin .sequence ℚ := propLogic5 (TopologyByExample.CoverGames.Wins .point .fin .sequence ℚ) (TopologyByExample.CoverGames.Wins .point .one .sequence ℚ) fact95 h182
  exact h179

private theorem fact97 : TopologyByExample.Develop.Developable ℚ := by
  have h185 : (TopologicalSpace.MetrizableSpace ℚ) → (TopologyByExample.Develop.Developable ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℚ := h1
    exact («conditional_rule.metrizable-implies-developable» (X := X) : TopologyByExample.Develop.Developable ℚ)
  have h184 : TopologyByExample.Develop.Developable ℚ := propLogic5 (TopologyByExample.Develop.Developable ℚ) (TopologicalSpace.MetrizableSpace ℚ) fact2 h185
  exact h184

private theorem fact98 : TopologyByExample.Develop.Moore ℚ := by
  have h186 : (RegularSpace ℚ ∧ T2Space ℚ) → (TopologyByExample.Develop.Developable ℚ) → (TopologyByExample.Develop.Moore ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologyByExample.Develop.Developable ℚ := h2
    exact («conditional_rule.regular-hausdorff-developable-implies-moore-space» (X := X) (h1 := h1) : TopologyByExample.Develop.Moore ℚ)
  have h183 : TopologyByExample.Develop.Moore ℚ := propLogic17 (TopologyByExample.Develop.Developable ℚ) (TopologyByExample.Develop.Moore ℚ) (RegularSpace ℚ ∧ T2Space ℚ) fact5 fact97 h186
  exact h183

private theorem fact99 : TopologyByExample.SeparableCompression ℚ := by
  have h188 : (TopologyByExample.SubmetrizableSpace ℚ) → (TopologicalSpace.SeparableSpace ℚ) → (TopologyByExample.SeparableCompression ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologyByExample.SubmetrizableSpace ℚ := h1
    let : TopologicalSpace.SeparableSpace ℚ := h2
    exact («conditional_rule.submetrizable-separable-implies-separable-compression» (X := X) : TopologyByExample.SeparableCompression ℚ)
  have h187 : TopologyByExample.SeparableCompression ℚ := propLogic17 (TopologicalSpace.SeparableSpace ℚ) (TopologyByExample.SeparableCompression ℚ) (TopologyByExample.SubmetrizableSpace ℚ) fact47 fact65 h188
  exact h187

private theorem fact100 : ¬(TopologyByExample.ScottTopologySpace ℚ) := by
  have h190 : (Countable ℚ) → (FirstCountableTopology ℚ) → (TopologyByExample.ScottTopologySpace ℚ) → (LocallyCompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2 h3
    let : Countable ℚ := h1
    let : FirstCountableTopology ℚ := h2
    let : TopologyByExample.ScottTopologySpace ℚ := h3
    exact («conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := X) : LocallyCompactSpace ℚ)
  have h189 : ¬(TopologyByExample.ScottTopologySpace ℚ) := propLogic22 (Countable ℚ) (FirstCountableTopology ℚ) (LocallyCompactSpace ℚ) (TopologyByExample.ScottTopologySpace ℚ) fact1 fact12 fact24 h190
  exact h189

private theorem fact101 : R1Space ℚ := by
  have h192 : (T2Space ℚ) → (R1Space ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : T2Space ℚ := h1
    exact («conditional_rule.t2-implies-r1» (X := X) : R1Space ℚ)
  have h191 : R1Space ℚ := propLogic5 (R1Space ℚ) (T2Space ℚ) fact4 h192
  exact h191

private theorem fact102 : TopologyByExample.SemiHausdorffSpace ℚ := by
  have h194 : (T2Space ℚ) → (TopologyByExample.SemiHausdorffSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : T2Space ℚ := h1
    exact («conditional_rule.t2-implies-semi-hausdorff» (X := X) : TopologyByExample.SemiHausdorffSpace ℚ)
  have h193 : TopologyByExample.SemiHausdorffSpace ℚ := propLogic5 (TopologyByExample.SemiHausdorffSpace ℚ) (T2Space ℚ) fact4 h194
  exact h193

private theorem fact103 : TopologyByExample.Develop.Semi ℚ := by
  have h196 : (TopologyByExample.Develop.Developable ℚ) → (T1Space ℚ) → (TopologyByExample.Develop.Semi ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologyByExample.Develop.Developable ℚ := h1
    let : T1Space ℚ := h2
    exact («conditional_rule.developable-t1-implies-semimetrizable» (X := X) : TopologyByExample.Develop.Semi ℚ)
  have h195 : TopologyByExample.Develop.Semi ℚ := propLogic1 (TopologyByExample.Develop.Developable ℚ) (TopologyByExample.Develop.Semi ℚ) (T1Space ℚ) fact97 fact44 h196
  exact h195

private theorem fact104 : TopologyByExample.StronglyTwoHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_stronglyTwoHomogeneous

private theorem fact105 : TopologyByExample.TotallyPathDisconnectedSpace ℚ := by
  have h198 : (T2Space ℚ) → (Cardinal.mk ℚ < Cardinal.continuum) → (TopologyByExample.TotallyPathDisconnectedSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : T2Space ℚ := h1
    exact («conditional_rule.t2-cardinality-less-than-c-implies-totally-path-disconnected» (X := X) (h2 := h2) : TopologyByExample.TotallyPathDisconnectedSpace ℚ)
  have h197 : TopologyByExample.TotallyPathDisconnectedSpace ℚ := propLogic16 (Cardinal.mk ℚ < Cardinal.continuum) (T2Space ℚ) (TopologyByExample.TotallyPathDisconnectedSpace ℚ) fact4 fact16 h198
  exact h197

private theorem fact106 : TopologyByExample.UniqueSequentialLimitsSpace ℚ := by
  have h200 : (TopologyByExample.KCSpace ℚ) → (TopologyByExample.UniqueSequentialLimitsSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.KCSpace ℚ := h1
    exact («conditional_rule.kc-implies-unique-sequential-limits» (X := X) : TopologyByExample.UniqueSequentialLimitsSpace ℚ)
  have h199 : TopologyByExample.UniqueSequentialLimitsSpace ℚ := propLogic0 (TopologyByExample.KCSpace ℚ) (TopologyByExample.UniqueSequentialLimitsSpace ℚ) fact37 h200
  exact h199

private theorem fact107 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) := by
  have h203 : (T2Space ℚ) → (TopologyByExample.PathPreconnectedSpace ℚ) → (TopologyByExample.InjectivelyPathConnectedSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : T2Space ℚ := h1
    let : TopologyByExample.PathPreconnectedSpace ℚ := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace ℚ)
  have h202 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) := propLogic14 (TopologyByExample.InjectivelyPathConnectedSpace ℚ) (TopologyByExample.PathPreconnectedSpace ℚ) (T2Space ℚ) fact4 fact11 h203
  exact h202

private theorem fact108 : ¬(IsEmpty ℚ ∨ SimplyConnectedSpace ℚ) := by
  have h204 : (IsEmpty ℚ ∨ SimplyConnectedSpace ℚ) → (TopologyByExample.PathPreconnectedSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    exact («conditional_rule.unique-path-class-implies-path-connected» (X := X) (h1 := h1) : TopologyByExample.PathPreconnectedSpace ℚ)
  have h201 : ¬(IsEmpty ℚ ∨ SimplyConnectedSpace ℚ) := propLogic11 (TopologyByExample.PathPreconnectedSpace ℚ) (IsEmpty ℚ ∨ SimplyConnectedSpace ℚ) fact107 h204
  exact h201

private theorem fact109 : HereditarilyLindelofSpace ℚ := by
  have h207 : (Countable ℚ) → (HereditarilyLindelofSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : Countable ℚ := h1
    exact («conditional_rule.countable-implies-hereditarily-lindelof» (X := X) : HereditarilyLindelofSpace ℚ)
  have h206 : HereditarilyLindelofSpace ℚ := propLogic0 (Countable ℚ) (HereditarilyLindelofSpace ℚ) fact1 h207
  exact h206

private theorem fact110 : CompletelyRegularSpace ℚ ∧ T2Space ℚ := by
  have h209 : (CompletelyRegularSpace ℚ) → (T2Space ℚ) → (CompletelyRegularSpace ℚ ∧ T2Space ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : CompletelyRegularSpace ℚ := h1
    let : T2Space ℚ := h2
    exact («conditional_rule.conditions-imply-tychonoff» (X := X) : CompletelyRegularSpace ℚ ∧ T2Space ℚ)
  have h208 : CompletelyRegularSpace ℚ ∧ T2Space ℚ := propLogic6 (CompletelyRegularSpace ℚ) (T2Space ℚ) (CompletelyRegularSpace ℚ ∧ T2Space ℚ) fact23 fact4 h209
  exact h208

private theorem fact111 : TopologyByExample.HereditarilyRealcompactSpace ℚ := by
  have h210 : (HereditarilyLindelofSpace ℚ) → (CompletelyRegularSpace ℚ ∧ T2Space ℚ) → (TopologyByExample.HereditarilyRealcompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : HereditarilyLindelofSpace ℚ := h1
    exact («conditional_rule.hereditarily-lindelof-tychonoff-space-implies-hereditarily-realcompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyRealcompactSpace ℚ)
  have h205 : TopologyByExample.HereditarilyRealcompactSpace ℚ := propLogic1 (HereditarilyLindelofSpace ℚ) (TopologyByExample.HereditarilyRealcompactSpace ℚ) (CompletelyRegularSpace ℚ ∧ T2Space ℚ) fact109 fact110 h210
  exact h205

private theorem fact112 : ¬(TopologyByExample.CSpace ℚ) := by
  have h213 : (TopologyByExample.CSpace ℚ) → (LocallyCompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.CSpace ℚ := h1
    exact («conditional_rule.c-space-implies-locally-compact» (X := X) : LocallyCompactSpace ℚ)
  have h212 : ¬(TopologyByExample.CSpace ℚ) := propLogic3 (TopologyByExample.CSpace ℚ) (LocallyCompactSpace ℚ) fact24 h213
  exact h212

private theorem fact113 : ¬(TopologyByExample.BSpace ℚ) := by
  have h214 : (TopologyByExample.BSpace ℚ) → (TopologyByExample.CSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.BSpace ℚ := h1
    exact («conditional_rule.b-space-implies-c-space» (X := X) : TopologyByExample.CSpace ℚ)
  have h211 : ¬(TopologyByExample.BSpace ℚ) := propLogic3 (TopologyByExample.BSpace ℚ) (TopologyByExample.CSpace ℚ) fact112 h214
  exact h211

private theorem fact114 : ¬(PrespectralSpace ℚ) := by
  have h216 : (PrespectralSpace ℚ) → (LocallyCompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : PrespectralSpace ℚ := h1
    exact («conditional_rule.compact-open-basis-implies-locally-compact» (X := X) : LocallyCompactSpace ℚ)
  have h215 : ¬(PrespectralSpace ℚ) := propLogic3 (PrespectralSpace ℚ) (LocallyCompactSpace ℚ) fact24 h216
  exact h215

private theorem fact115 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ) := by
  have h218 : (Countable ℚ) → (¬(DiscreteTopology ℚ)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ)) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : Countable ℚ := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ))
  have h217 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ) := propLogic23 (Countable ℚ) (TopologyByExample.CountableDenseHomogeneousSpace ℚ) (DiscreteTopology ℚ) fact1 fact17 h218
  exact h217

private theorem fact116 : ¬(TopologyByExample.CountableHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_countableHomeo

private theorem fact117 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℚ) := by
  have h220 : (TopologyByExample.FiniteHomeomorphismGroup ℚ) → (TopologyByExample.CountableHomeomorphismGroup ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup ℚ := h1
    exact («conditional_rule.finite-homeo-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup ℚ)
  have h219 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℚ) := propLogic11 (TopologyByExample.CountableHomeomorphismGroup ℚ) (TopologyByExample.FiniteHomeomorphismGroup ℚ) fact116 h220
  exact h219

private theorem fact118 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace ℚ) := by
  have h222 : (TopologyByExample.TotallyPathDisconnectedSpace ℚ) → (TopologyByExample.FinitelyGeneratedHomologySpace ℚ) → (Finite ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace ℚ := h1
    let : TopologyByExample.FinitelyGeneratedHomologySpace ℚ := h2
    exact («conditional_rule.totally-path-disconnected-finitely-generated-homology-implies-finite» (X := X) : Finite ℚ)
  have h221 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace ℚ) := propLogic14 (Finite ℚ) (TopologyByExample.FinitelyGeneratedHomologySpace ℚ) (TopologyByExample.TotallyPathDisconnectedSpace ℚ) fact105 fact52 h222
  exact h221

private theorem fact119 : ¬(TopologyByExample.CompactTests.Hemicompact ℚ) := by
  have h224 : (FirstCountableTopology ℚ) → (TopologyByExample.CompactTests.Hemicompact ℚ) → (WeaklyLocallyCompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : FirstCountableTopology ℚ := h1
    let : TopologyByExample.CompactTests.Hemicompact ℚ := h2
    exact («conditional_rule.first-countable-hemicompact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace ℚ)
  have h223 : ¬(TopologyByExample.CompactTests.Hemicompact ℚ) := propLogic24 (FirstCountableTopology ℚ) (TopologyByExample.CompactTests.Hemicompact ℚ) (WeaklyLocallyCompactSpace ℚ) fact12 fact9 h224
  exact h223

private theorem fact120 : ¬(LocallyConnectedSpace ℚ) := by
  have h226 : (LocallyConnectedSpace ℚ) → (ZeroDimensionalSpace ℚ) → (AlexandrovDiscrete ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : LocallyConnectedSpace ℚ := h1
    let : ZeroDimensionalSpace ℚ := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := X) : AlexandrovDiscrete ℚ)
  have h225 : ¬(LocallyConnectedSpace ℚ) := propLogic25 (AlexandrovDiscrete ℚ) (LocallyConnectedSpace ℚ) (ZeroDimensionalSpace ℚ) fact40 fact25 h226
  exact h225

private theorem fact121 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) := by
  have h228 : (Countable ℚ) → (T1Space ℚ) → (¬ IsMeagre (Set.univ : Set ℚ)) → (TopologyByExample.HasIsolatedPoint ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2 h3
    let : Countable ℚ := h1
    let : T1Space ℚ := h2
    exact («conditional_rule.countable-t1-second-category-implies-isolated-point» (X := X) (h3 := h3) : TopologyByExample.HasIsolatedPoint ℚ)
  have h227 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) := propLogic26 (Countable ℚ) (TopologyByExample.HasIsolatedPoint ℚ) (¬ IsMeagre (Set.univ : Set ℚ)) (T1Space ℚ) fact1 fact44 fact19 h228
  exact h227

private theorem fact122 : TopologyByExample.CoverGames.SigmaRelative ℚ := by
  have h230 : (SigmaCompactSpace ℚ) → (TopologyByExample.CoverGames.SigmaRelative ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : SigmaCompactSpace ℚ := h1
    exact («conditional_rule.sigma-compact-implies-sigma-relatively-compact» (X := X) : TopologyByExample.CoverGames.SigmaRelative ℚ)
  have h229 : TopologyByExample.CoverGames.SigmaRelative ℚ := propLogic0 (SigmaCompactSpace ℚ) (TopologyByExample.CoverGames.SigmaRelative ℚ) fact88 h230
  exact h229

private theorem fact123 : TopologyByExample.MetacompactSpace ℚ := by
  have h233 : (ParacompactSpace ℚ) → (TopologyByExample.MetacompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1
    let : ParacompactSpace ℚ := h1
    exact («conditional_rule.paracompact-implies-metacompact» (X := X) : TopologyByExample.MetacompactSpace ℚ)
  have h232 : TopologyByExample.MetacompactSpace ℚ := propLogic5 (TopologyByExample.MetacompactSpace ℚ) (ParacompactSpace ℚ) fact75 h233
  exact h232

private theorem fact124 : ¬(TopologyByExample.UltraconnectedSpace ℚ) := by
  have h234 : (TopologyByExample.UltraconnectedSpace ℚ) → (TopologyByExample.MetacompactSpace ℚ) → (CompactSpace ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologyByExample.UltraconnectedSpace ℚ := h1
    let : TopologyByExample.MetacompactSpace ℚ := h2
    exact («conditional_rule.ultraconnected-metacompact-implies-compact» (X := X) : CompactSpace ℚ)
  have h231 : ¬(TopologyByExample.UltraconnectedSpace ℚ) := propLogic27 (CompactSpace ℚ) (TopologyByExample.MetacompactSpace ℚ) (TopologyByExample.UltraconnectedSpace ℚ) fact123 fact31 h234
  exact h231

private theorem fact125 : Cardinal.mk TopologyByExample.ContinuumCube = 2 ^ Cardinal.continuum := TopologyByExample.ContinuumCube.cardinality

private theorem fact126 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace

private theorem fact127 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space

private theorem fact128 : TopologyByExample.FixedPointProperty TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.fixedPointProperty

private theorem fact129 : PreconnectedSpace TopologyByExample.ContinuumCube := by
  have h237 : (TopologyByExample.FixedPointProperty TopologyByExample.ContinuumCube) → (PreconnectedSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : TopologyByExample.FixedPointProperty TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.fixed-point-property-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.ContinuumCube)
  have h236 : PreconnectedSpace TopologyByExample.ContinuumCube := propLogic5 (PreconnectedSpace TopologyByExample.ContinuumCube) (TopologyByExample.FixedPointProperty TopologyByExample.ContinuumCube) fact128 h237
  exact h236

private theorem fact130 : CompactSpace TopologyByExample.ContinuumCube ∧ T2Space TopologyByExample.ContinuumCube ∧ PreconnectedSpace TopologyByExample.ContinuumCube := by
  have h238 : (CompactSpace TopologyByExample.ContinuumCube) → (T2Space TopologyByExample.ContinuumCube) → (PreconnectedSpace TopologyByExample.ContinuumCube) → (CompactSpace TopologyByExample.ContinuumCube ∧ T2Space TopologyByExample.ContinuumCube ∧ PreconnectedSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ContinuumCube := h1
    let : T2Space TopologyByExample.ContinuumCube := h2
    let : PreconnectedSpace TopologyByExample.ContinuumCube := h3
    exact («conditional_rule.conditions-imply-continuum-space» (X := X) : CompactSpace TopologyByExample.ContinuumCube ∧ T2Space TopologyByExample.ContinuumCube ∧ PreconnectedSpace TopologyByExample.ContinuumCube)
  have h235 : CompactSpace TopologyByExample.ContinuumCube ∧ T2Space TopologyByExample.ContinuumCube ∧ PreconnectedSpace TopologyByExample.ContinuumCube := propLogic28 (CompactSpace TopologyByExample.ContinuumCube) (PreconnectedSpace TopologyByExample.ContinuumCube) (CompactSpace TopologyByExample.ContinuumCube ∧ T2Space TopologyByExample.ContinuumCube ∧ PreconnectedSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) fact126 fact127 fact129 h238
  exact h235

private theorem fact131 : TopologyByExample.HomogeneousSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.homogeneous

private theorem fact132 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ContinuumCube := by
  have h240 : (TopologyByExample.HomogeneousSpace TopologyByExample.ContinuumCube) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ContinuumCube)
  have h239 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ContinuumCube := propLogic5 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ContinuumCube) (TopologyByExample.HomogeneousSpace TopologyByExample.ContinuumCube) fact131 h240
  exact h239

private theorem fact133 : TopologyByExample.CompactTests.KOmega false TopologyByExample.ContinuumCube := by
  have h243 : (CompactSpace TopologyByExample.ContinuumCube) → (TopologyByExample.CompactTests.KOmega false TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : CompactSpace TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.compact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false TopologyByExample.ContinuumCube)
  have h242 : TopologyByExample.CompactTests.KOmega false TopologyByExample.ContinuumCube := propLogic0 (CompactSpace TopologyByExample.ContinuumCube) (TopologyByExample.CompactTests.KOmega false TopologyByExample.ContinuumCube) fact126 h243
  exact h242

private theorem fact134 : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.ContinuumCube := by
  have h245 : (T2Space TopologyByExample.ContinuumCube) → (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : T2Space TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.t2-implies-k1-hausdorff» (X := X) : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.ContinuumCube)
  have h244 : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.ContinuumCube := propLogic5 (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) fact127 h245
  exact h244

private theorem fact135 : TopologyByExample.CompactTests.KOmega true TopologyByExample.ContinuumCube := by
  have h246 : (TopologyByExample.CompactTests.KOmega false TopologyByExample.ContinuumCube) → (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.ContinuumCube) → (TopologyByExample.CompactTests.KOmega true TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1 h2
    let : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.ContinuumCube := h2
    exact («conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» (X := X) (h1 := h1) : TopologyByExample.CompactTests.KOmega true TopologyByExample.ContinuumCube)
  have h241 : TopologyByExample.CompactTests.KOmega true TopologyByExample.ContinuumCube := propLogic1 (TopologyByExample.CompactTests.KOmega false TopologyByExample.ContinuumCube) (TopologyByExample.CompactTests.KOmega true TopologyByExample.ContinuumCube) (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.ContinuumCube) fact133 fact134 h246
  exact h241

private theorem fact136 : SigmaCompactSpace TopologyByExample.ContinuumCube := by
  have h253 : (CompactSpace TopologyByExample.ContinuumCube) → (SigmaCompactSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : CompactSpace TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.compact-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.ContinuumCube)
  have h252 : SigmaCompactSpace TopologyByExample.ContinuumCube := propLogic0 (CompactSpace TopologyByExample.ContinuumCube) (SigmaCompactSpace TopologyByExample.ContinuumCube) fact126 h253
  exact h252

private theorem fact137 : TopologyByExample.CoverGames.SigmaRelative TopologyByExample.ContinuumCube := by
  have h254 : (SigmaCompactSpace TopologyByExample.ContinuumCube) → (TopologyByExample.CoverGames.SigmaRelative TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : SigmaCompactSpace TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.sigma-compact-implies-sigma-relatively-compact» (X := X) : TopologyByExample.CoverGames.SigmaRelative TopologyByExample.ContinuumCube)
  have h251 : TopologyByExample.CoverGames.SigmaRelative TopologyByExample.ContinuumCube := propLogic0 (SigmaCompactSpace TopologyByExample.ContinuumCube) (TopologyByExample.CoverGames.SigmaRelative TopologyByExample.ContinuumCube) fact136 h254
  exact h251

private theorem fact138 : TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.ContinuumCube := by
  have h255 : (TopologyByExample.CoverGames.SigmaRelative TopologyByExample.ContinuumCube) → (TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : TopologyByExample.CoverGames.SigmaRelative TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.sigma-relatively-compact-implies-markov-menger» (X := X) : TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.ContinuumCube)
  have h250 : TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.ContinuumCube := propLogic5 (TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.ContinuumCube) (TopologyByExample.CoverGames.SigmaRelative TopologyByExample.ContinuumCube) fact137 h255
  exact h250

private theorem fact139 : TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.ContinuumCube := by
  have h256 : (TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.ContinuumCube) → (TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    exact («conditional_rule.markov-menger-implies-2-markov-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.ContinuumCube)
  have h249 : TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.ContinuumCube := propLogic5 (TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.ContinuumCube) (TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.ContinuumCube) fact138 h256
  exact h249

private theorem fact140 : TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.ContinuumCube := by
  have h257 : (TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.ContinuumCube) → (TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    exact («conditional_rule.2-markov-menger-implies-strategically-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.ContinuumCube)
  have h248 : TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.ContinuumCube := propLogic0 (TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.ContinuumCube) (TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.ContinuumCube) fact139 h257
  exact h248

private theorem fact141 : TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.ContinuumCube := by
  have h258 : (TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.ContinuumCube) → (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    exact («conditional_rule.strategically-menger-implies-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.ContinuumCube)
  have h247 : TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.ContinuumCube := propLogic5 (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.ContinuumCube) (TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.ContinuumCube) fact140 h258
  exact h247

private theorem fact142 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube := by
  have h261 : (CompactSpace TopologyByExample.ContinuumCube) → (WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : CompactSpace TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube)
  have h260 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube := propLogic0 (CompactSpace TopologyByExample.ContinuumCube) (WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube) fact126 h261
  exact h260

private theorem fact143 : SigmaCompactSpace TopologyByExample.ContinuumCube ∧ WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube := by
  have h262 : (SigmaCompactSpace TopologyByExample.ContinuumCube) → (WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube) → (SigmaCompactSpace TopologyByExample.ContinuumCube ∧ WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1 h2
    let : SigmaCompactSpace TopologyByExample.ContinuumCube := h1
    let : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube := h2
    exact («conditional_rule.sigma-compact-weakly-locally-compact-implies-sigma-locally-compact» (X := X) : SigmaCompactSpace TopologyByExample.ContinuumCube ∧ WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube)
  have h259 : SigmaCompactSpace TopologyByExample.ContinuumCube ∧ WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube := propLogic1 (SigmaCompactSpace TopologyByExample.ContinuumCube) (SigmaCompactSpace TopologyByExample.ContinuumCube ∧ WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube) (WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube) fact136 fact142 h262
  exact h259

private theorem fact144 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat

private theorem fact145 : ContractibleSpace TopologyByExample.ContinuumCube := TopologyByExample.HomotopyMore.cube

private theorem fact146 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ContinuumCube) := by
  have h264 : (ContractibleSpace TopologyByExample.ContinuumCube) → (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ContinuumCube)) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : ContractibleSpace TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ContinuumCube))
  have h263 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ContinuumCube) := propLogic0 (ContractibleSpace TopologyByExample.ContinuumCube) (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ContinuumCube)) fact145 h264
  exact h263

private theorem fact147 : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ContinuumCube) := by
  have h266 : (ContractibleSpace TopologyByExample.ContinuumCube) → (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ContinuumCube)) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : ContractibleSpace TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.contractible-implies-weakly-locally-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ContinuumCube))
  have h265 : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ContinuumCube) := propLogic0 (ContractibleSpace TopologyByExample.ContinuumCube) (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ContinuumCube)) fact145 h266
  exact h265

private theorem fact148 : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyInjectivelyPathConnectedSpace

private theorem fact149 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := by
  have h268 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.ContinuumCube) → (T2Space TopologyByExample.ContinuumCube) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1 h2
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.ContinuumCube := h1
    let : T2Space TopologyByExample.ContinuumCube := h2
    exact («conditional_rule.locally-arc-connected-t2-implies-locally-embedded-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube)
  have h267 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := propLogic1 (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.ContinuumCube) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) fact148 fact127 h268
  exact h267

private theorem fact150 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) := by
  have h272 : (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) → (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube)) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := X) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube))
  have h271 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) := propLogic29 (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) (TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) fact144 h272
  exact h271

private theorem fact151 : ¬(SequentialSpace TopologyByExample.ContinuumCube) := by
  have h273 : (SequentialSpace TopologyByExample.ContinuumCube) → (TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : SequentialSpace TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.sequential-implies-countable-tightness» (X := X) : TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube)
  have h270 : ¬(SequentialSpace TopologyByExample.ContinuumCube) := propLogic11 (TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) (SequentialSpace TopologyByExample.ContinuumCube) fact150 h273
  exact h270

private theorem fact152 : ¬(TopologyByExample.RadialMore.Weak TopologyByExample.ContinuumCube) := by
  have h274 : (TopologyByExample.RadialMore.Weak TopologyByExample.ContinuumCube) → (SequentialSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : TopologyByExample.RadialMore.Weak TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.weakly-first-countable-implies-sequential» (X := X) : SequentialSpace TopologyByExample.ContinuumCube)
  have h269 : ¬(TopologyByExample.RadialMore.Weak TopologyByExample.ContinuumCube) := propLogic11 (SequentialSpace TopologyByExample.ContinuumCube) (TopologyByExample.RadialMore.Weak TopologyByExample.ContinuumCube) fact151 h274
  exact h269

private theorem fact153 : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.ContinuumCube) := TopologyByExample.Alpha.continuumCube

private theorem fact154 : ¬(TopologyByExample.Alpha.Space .three TopologyByExample.ContinuumCube) := by
  have h279 : (TopologyByExample.Alpha.Space .three TopologyByExample.ContinuumCube) → (TopologyByExample.Alpha.Space .four TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    exact («conditional_rule.alpha-3-implies-alpha-4» (X := X) (h1 := h1) : TopologyByExample.Alpha.Space .four TopologyByExample.ContinuumCube)
  have h278 : ¬(TopologyByExample.Alpha.Space .three TopologyByExample.ContinuumCube) := propLogic3 (TopologyByExample.Alpha.Space .three TopologyByExample.ContinuumCube) (TopologyByExample.Alpha.Space .four TopologyByExample.ContinuumCube) fact153 h279
  exact h278

private theorem fact155 : ¬(TopologyByExample.Alpha.Space .two TopologyByExample.ContinuumCube) := by
  have h280 : (TopologyByExample.Alpha.Space .two TopologyByExample.ContinuumCube) → (TopologyByExample.Alpha.Space .three TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    exact («conditional_rule.alpha-2-implies-alpha-3» (X := X) (h1 := h1) : TopologyByExample.Alpha.Space .three TopologyByExample.ContinuumCube)
  have h277 : ¬(TopologyByExample.Alpha.Space .two TopologyByExample.ContinuumCube) := propLogic3 (TopologyByExample.Alpha.Space .two TopologyByExample.ContinuumCube) (TopologyByExample.Alpha.Space .three TopologyByExample.ContinuumCube) fact154 h280
  exact h277

private theorem fact156 : ¬(TopologyByExample.Alpha.Space .half TopologyByExample.ContinuumCube) := by
  have h281 : (TopologyByExample.Alpha.Space .half TopologyByExample.ContinuumCube) → (TopologyByExample.Alpha.Space .two TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    exact («conditional_rule.alpha-1-5-implies-alpha-2» (X := X) (h1 := h1) : TopologyByExample.Alpha.Space .two TopologyByExample.ContinuumCube)
  have h276 : ¬(TopologyByExample.Alpha.Space .half TopologyByExample.ContinuumCube) := propLogic3 (TopologyByExample.Alpha.Space .half TopologyByExample.ContinuumCube) (TopologyByExample.Alpha.Space .two TopologyByExample.ContinuumCube) fact155 h281
  exact h276

private theorem fact157 : ¬(TopologyByExample.Alpha.Space .one TopologyByExample.ContinuumCube) := by
  have h282 : (TopologyByExample.Alpha.Space .one TopologyByExample.ContinuumCube) → (TopologyByExample.Alpha.Space .half TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    exact («conditional_rule.alpha-1-implies-alpha-1-5» (X := X) (h1 := h1) : TopologyByExample.Alpha.Space .half TopologyByExample.ContinuumCube)
  have h275 : ¬(TopologyByExample.Alpha.Space .one TopologyByExample.ContinuumCube) := propLogic3 (TopologyByExample.Alpha.Space .one TopologyByExample.ContinuumCube) (TopologyByExample.Alpha.Space .half TopologyByExample.ContinuumCube) fact156 h282
  exact h275

private theorem fact158 : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.ContinuumCube) := by
  have h284 : (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ContinuumCube)) → (TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.ContinuumCube)) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    exact («conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.ContinuumCube))
  have h283 : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.ContinuumCube) := propLogic5 (TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.ContinuumCube)) (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ContinuumCube)) fact147 h284
  exact h283

private theorem fact159 : SimplyConnectedSpace TopologyByExample.ContinuumCube := by
  have h287 : (ContractibleSpace TopologyByExample.ContinuumCube) → (SimplyConnectedSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : ContractibleSpace TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.contractible-implies-simply-connected» (X := X) : SimplyConnectedSpace TopologyByExample.ContinuumCube)
  have h286 : SimplyConnectedSpace TopologyByExample.ContinuumCube := propLogic0 (ContractibleSpace TopologyByExample.ContinuumCube) (SimplyConnectedSpace TopologyByExample.ContinuumCube) fact145 h287
  exact h286

private theorem fact160 : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.ContinuumCube) := by
  have h288 : (SimplyConnectedSpace TopologyByExample.ContinuumCube) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.ContinuumCube)) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : SimplyConnectedSpace TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.simply-connected-implies-weakly-locally-simply-connected» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.ContinuumCube))
  have h285 : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.ContinuumCube) := propLogic0 (SimplyConnectedSpace TopologyByExample.ContinuumCube) (TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.ContinuumCube)) fact159 h288
  exact h285

private theorem fact161 : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.injectivelyPathConnectedSpace

private theorem fact162 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := by
  have h290 : (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ContinuumCube) → (T2Space TopologyByExample.ContinuumCube) → (TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1 h2
    let : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ContinuumCube := h1
    let : T2Space TopologyByExample.ContinuumCube := h2
    exact («conditional_rule.arc-connected-t2-implies-embedded-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube)
  have h289 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := propLogic1 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ContinuumCube) (TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) fact161 fact127 h290
  exact h289

private theorem fact163 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube := by
  have h293 : (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ContinuumCube) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube)
  have h292 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube := propLogic0 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ContinuumCube) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube) fact161 h293
  exact h292

private theorem fact164 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.ContinuumCube) := by
  have h294 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube) → (TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.ContinuumCube)) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.path-connected-implies-open-path-components» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.ContinuumCube))
  have h291 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.ContinuumCube) := propLogic5 (TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.ContinuumCube)) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube) fact163 h294
  exact h291

private theorem fact165 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) := by
  have h296 : (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) → (¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := X) : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum))
  have h295 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) := propLogic30 (Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) fact144 h296
  exact h295

private theorem fact166 : TopologyByExample.AcyclicSpace TopologyByExample.ContinuumCube := by
  have h299 : (ContractibleSpace TopologyByExample.ContinuumCube) → (TopologyByExample.AcyclicSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : ContractibleSpace TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.contractible-implies-acyclic» (X := X) : TopologyByExample.AcyclicSpace TopologyByExample.ContinuumCube)
  have h298 : TopologyByExample.AcyclicSpace TopologyByExample.ContinuumCube := propLogic5 (TopologyByExample.AcyclicSpace TopologyByExample.ContinuumCube) (ContractibleSpace TopologyByExample.ContinuumCube) fact145 h299
  exact h298

private theorem fact167 : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.ContinuumCube := by
  have h300 : (TopologyByExample.AcyclicSpace TopologyByExample.ContinuumCube) → (TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    let : TopologyByExample.AcyclicSpace TopologyByExample.ContinuumCube := h1
    exact («conditional_rule.acyclic-implies-finitely-generated-homology» (X := X) : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.ContinuumCube)
  have h297 : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.ContinuumCube := propLogic0 (TopologyByExample.AcyclicSpace TopologyByExample.ContinuumCube) (TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.ContinuumCube) fact166 h300
  exact h297

private theorem fact168 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace

private theorem fact169 : ¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) := by
  have h302 : (TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) → (CompactSpace TopologyByExample.ContinuumCube) → (T2Space TopologyByExample.ContinuumCube) → (SeqCompactSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1 h2 h3
    let : TopologyByExample.RadialSpace TopologyByExample.ContinuumCube := h1
    let : CompactSpace TopologyByExample.ContinuumCube := h2
    let : T2Space TopologyByExample.ContinuumCube := h3
    exact («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := X) : SeqCompactSpace TopologyByExample.ContinuumCube)
  have h301 : ¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) := propLogic31 (CompactSpace TopologyByExample.ContinuumCube) (TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) (SeqCompactSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) fact126 fact127 fact168 h302
  exact h301

private theorem fact170 : ¬(CompactSpace TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_compactSpace

private theorem fact171 : ¬(Finite TopologyByExample.HeDcpo) := by
  have h306 : (Finite TopologyByExample.HeDcpo) → (CompactSpace TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : Finite TopologyByExample.HeDcpo := h1
    exact («conditional_rule.finite-implies-compact» (X := X) : CompactSpace TopologyByExample.HeDcpo)
  have h305 : ¬(Finite TopologyByExample.HeDcpo) := propLogic11 (CompactSpace TopologyByExample.HeDcpo) (Finite TopologyByExample.HeDcpo) fact170 h306
  exact h305

private theorem fact172 : 4 ≤ Cardinal.mk TopologyByExample.HeDcpo := by
  have h307 : (¬(Finite TopologyByExample.HeDcpo)) → (4 ≤ Cardinal.mk TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    exact («conditional_rule.infinite-implies-at-least-four-points» (X := X) (h1 := h1) : 4 ≤ Cardinal.mk TopologyByExample.HeDcpo)
  have h304 : 4 ≤ Cardinal.mk TopologyByExample.HeDcpo := propLogic32 (4 ≤ Cardinal.mk TopologyByExample.HeDcpo) (Finite TopologyByExample.HeDcpo) fact171 h307
  exact h304

private theorem fact173 : 3 ≤ Cardinal.mk TopologyByExample.HeDcpo := by
  have h308 : (4 ≤ Cardinal.mk TopologyByExample.HeDcpo) → (3 ≤ Cardinal.mk TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    exact («conditional_rule.at-least-four-points-implies-at-least-three-points» (X := X) (h1 := h1) : 3 ≤ Cardinal.mk TopologyByExample.HeDcpo)
  have h303 : 3 ≤ Cardinal.mk TopologyByExample.HeDcpo := propLogic0 (4 ≤ Cardinal.mk TopologyByExample.HeDcpo) (3 ≤ Cardinal.mk TopologyByExample.HeDcpo) fact172 h308
  exact h303

private theorem fact174 : PreirreducibleSpace TopologyByExample.HeDcpo := inferInstance

private theorem fact175 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HeDcpo := by
  have h310 : (PreirreducibleSpace TopologyByExample.HeDcpo) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : PreirreducibleSpace TopologyByExample.HeDcpo := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace TopologyByExample.HeDcpo)
  have h309 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HeDcpo := propLogic0 (PreirreducibleSpace TopologyByExample.HeDcpo) (TopologyByExample.StronglyConnectedSpace TopologyByExample.HeDcpo) fact174 h310
  exact h309

private theorem fact176 : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.HeDcpo := by
  have h312 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.HeDcpo) → (TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.HeDcpo := h1
    exact («conditional_rule.strongly-connected-implies-basically-disconnected» (X := X) : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.HeDcpo)
  have h311 : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.HeDcpo := propLogic5 (TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.HeDcpo) (TopologyByExample.StronglyConnectedSpace TopologyByExample.HeDcpo) fact175 h312
  exact h311

private theorem fact177 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_hasCountableDispersionSet

private theorem fact178 : TopologicalSpace.SeparableSpace TopologyByExample.HeDcpo := TopologyByExample.HeDcpo.separableSpace

private theorem fact179 : TopologyByExample.Cardinals.density TopologyByExample.HeDcpo ≤ Cardinal.continuum := by
  have h314 : (TopologicalSpace.SeparableSpace TopologyByExample.HeDcpo) → (TopologyByExample.Cardinals.density TopologyByExample.HeDcpo ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.HeDcpo := h1
    exact («conditional_rule.separable-implies-density-at-most-c» (X := X) : TopologyByExample.Cardinals.density TopologyByExample.HeDcpo ≤ Cardinal.continuum)
  have h313 : TopologyByExample.Cardinals.density TopologyByExample.HeDcpo ≤ Cardinal.continuum := propLogic5 (TopologyByExample.Cardinals.density TopologyByExample.HeDcpo ≤ Cardinal.continuum) (TopologicalSpace.SeparableSpace TopologyByExample.HeDcpo) fact178 h314
  exact h313

private theorem fact180 : TopologyByExample.DSpace TopologyByExample.HeDcpo := inferInstance

private theorem fact181 : T0Space TopologyByExample.HeDcpo := by
  have h317 : (TopologyByExample.DSpace TopologyByExample.HeDcpo) → (T0Space TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : TopologyByExample.DSpace TopologyByExample.HeDcpo := h1
    exact («conditional_rule.d-space-implies-t0» (X := X) : T0Space TopologyByExample.HeDcpo)
  have h316 : T0Space TopologyByExample.HeDcpo := propLogic0 (TopologyByExample.DSpace TopologyByExample.HeDcpo) (T0Space TopologyByExample.HeDcpo) fact180 h317
  exact h316

private theorem fact182 : ¬(Cardinal.mk TopologyByExample.HeDcpo ≤ 2 ^ Cardinal.continuum) := TopologyByExample.HeDcpo.not_cardinalityAtMostPowerContinuum

private theorem fact183 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.HeDcpo) := by
  have h318 : (T0Space TopologyByExample.HeDcpo) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.HeDcpo) → (Cardinal.mk TopologyByExample.HeDcpo ≤ 2 ^ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1 h2
    let : T0Space TopologyByExample.HeDcpo := h1
    let : TopologyByExample.WeightAtMostContinuum TopologyByExample.HeDcpo := h2
    exact («conditional_rule.weight-at-most-c-t0-implies-cardinality-at-most-2-to-c» (X := X) : Cardinal.mk TopologyByExample.HeDcpo ≤ 2 ^ Cardinal.continuum)
  have h315 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.HeDcpo) := propLogic33 (Cardinal.mk TopologyByExample.HeDcpo ≤ 2 ^ Cardinal.continuum) (T0Space TopologyByExample.HeDcpo) (TopologyByExample.WeightAtMostContinuum TopologyByExample.HeDcpo) fact181 fact182 h318
  exact h315

private theorem fact184 : TopologyByExample.FSpace TopologyByExample.HeDcpo := by
  have h320 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.HeDcpo) → (TopologyByExample.FSpace TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.HeDcpo := h1
    exact («conditional_rule.strongly-connected-implies-f-space» (X := X) : TopologyByExample.FSpace TopologyByExample.HeDcpo)
  have h319 : TopologyByExample.FSpace TopologyByExample.HeDcpo := propLogic5 (TopologyByExample.FSpace TopologyByExample.HeDcpo) (TopologyByExample.StronglyConnectedSpace TopologyByExample.HeDcpo) fact175 h320
  exact h319

private theorem fact185 : LocallyCompactSpace TopologyByExample.HeDcpo := inferInstance

private theorem fact186 : WeaklyLocallyCompactSpace TopologyByExample.HeDcpo := by
  have h323 : (LocallyCompactSpace TopologyByExample.HeDcpo) → (WeaklyLocallyCompactSpace TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : LocallyCompactSpace TopologyByExample.HeDcpo := h1
    exact («conditional_rule.locally-compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.HeDcpo)
  have h322 : WeaklyLocallyCompactSpace TopologyByExample.HeDcpo := propLogic0 (LocallyCompactSpace TopologyByExample.HeDcpo) (WeaklyLocallyCompactSpace TopologyByExample.HeDcpo) fact185 h323
  exact h322

private theorem fact187 : SigmaCompactSpace TopologyByExample.HeDcpo := TopologyByExample.HeDcpo.sigmaCompactSpace

private theorem fact188 : TopologyByExample.CompactTests.Hemicompact TopologyByExample.HeDcpo := by
  have h324 : (WeaklyLocallyCompactSpace TopologyByExample.HeDcpo) → (SigmaCompactSpace TopologyByExample.HeDcpo) → (TopologyByExample.CompactTests.Hemicompact TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1 h2
    let : WeaklyLocallyCompactSpace TopologyByExample.HeDcpo := h1
    let : SigmaCompactSpace TopologyByExample.HeDcpo := h2
    exact («conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X := X) : TopologyByExample.CompactTests.Hemicompact TopologyByExample.HeDcpo)
  have h321 : TopologyByExample.CompactTests.Hemicompact TopologyByExample.HeDcpo := propLogic7 (TopologyByExample.CompactTests.Hemicompact TopologyByExample.HeDcpo) (SigmaCompactSpace TopologyByExample.HeDcpo) (WeaklyLocallyCompactSpace TopologyByExample.HeDcpo) fact186 fact187 h324
  exact h321

private theorem fact189 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_countablyMetacompactSpace

private theorem fact190 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HeDcpo) := by
  have h326 : (TopologyByExample.MetacompactSpace TopologyByExample.HeDcpo) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : TopologyByExample.MetacompactSpace TopologyByExample.HeDcpo := h1
    exact («conditional_rule.metacompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HeDcpo)
  have h325 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HeDcpo) := propLogic11 (TopologyByExample.CountablyMetacompactSpace TopologyByExample.HeDcpo) (TopologyByExample.MetacompactSpace TopologyByExample.HeDcpo) fact189 h326
  exact h325

private theorem fact191 : LindelofSpace TopologyByExample.HeDcpo := by
  have h328 : (SigmaCompactSpace TopologyByExample.HeDcpo) → (LindelofSpace TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : SigmaCompactSpace TopologyByExample.HeDcpo := h1
    exact («conditional_rule.sigma-compact-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.HeDcpo)
  have h327 : LindelofSpace TopologyByExample.HeDcpo := propLogic5 (LindelofSpace TopologyByExample.HeDcpo) (SigmaCompactSpace TopologyByExample.HeDcpo) fact187 h328
  exact h327

private theorem fact192 : ¬(ParacompactSpace TopologyByExample.HeDcpo) := by
  have h331 : (ParacompactSpace TopologyByExample.HeDcpo) → (PreirreducibleSpace TopologyByExample.HeDcpo) → (CompactSpace TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1 h2
    let : ParacompactSpace TopologyByExample.HeDcpo := h1
    let : PreirreducibleSpace TopologyByExample.HeDcpo := h2
    exact («conditional_rule.paracompact-hyperconnected-implies-compact» (X := X) : CompactSpace TopologyByExample.HeDcpo)
  have h330 : ¬(ParacompactSpace TopologyByExample.HeDcpo) := propLogic27 (CompactSpace TopologyByExample.HeDcpo) (PreirreducibleSpace TopologyByExample.HeDcpo) (ParacompactSpace TopologyByExample.HeDcpo) fact174 fact170 h331
  exact h330

private theorem fact193 : ¬(TopologyByExample.StronglyParacompactSpace TopologyByExample.HeDcpo) := by
  have h332 : (TopologyByExample.StronglyParacompactSpace TopologyByExample.HeDcpo) → (ParacompactSpace TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : TopologyByExample.StronglyParacompactSpace TopologyByExample.HeDcpo := h1
    exact («conditional_rule.strongly-paracompact-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.HeDcpo)
  have h329 : ¬(TopologyByExample.StronglyParacompactSpace TopologyByExample.HeDcpo) := propLogic11 (ParacompactSpace TopologyByExample.HeDcpo) (TopologyByExample.StronglyParacompactSpace TopologyByExample.HeDcpo) fact192 h332
  exact h329

private theorem fact194 : LocallyConnectedSpace TopologyByExample.HeDcpo := by
  have h334 : (PreirreducibleSpace TopologyByExample.HeDcpo) → (LocallyConnectedSpace TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : PreirreducibleSpace TopologyByExample.HeDcpo := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.HeDcpo)
  have h333 : LocallyConnectedSpace TopologyByExample.HeDcpo := propLogic0 (PreirreducibleSpace TopologyByExample.HeDcpo) (LocallyConnectedSpace TopologyByExample.HeDcpo) fact174 h334
  exact h333

private theorem fact195 : ¬(FirstCountableTopology TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_firstCountableTopology

private theorem fact196 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.HeDcpo) := by
  have h336 : (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.HeDcpo) → (FirstCountableTopology TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.HeDcpo := h1
    exact («conditional_rule.sigma-locally-finite-base-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.HeDcpo)
  have h335 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.HeDcpo) := propLogic11 (FirstCountableTopology TopologyByExample.HeDcpo) (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.HeDcpo) fact195 h336
  exact h335

private theorem fact197 : ¬(BaireSpace TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_baireSpace

private theorem fact198 : TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.HeDcpo) := by
  have h338 : (LocallyConnectedSpace TopologyByExample.HeDcpo) → (TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.HeDcpo)) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : LocallyConnectedSpace TopologyByExample.HeDcpo := h1
    exact («conditional_rule.locally-connected-implies-open-components» (X := X) : TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.HeDcpo))
  have h337 : TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.HeDcpo) := propLogic0 (LocallyConnectedSpace TopologyByExample.HeDcpo) (TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.HeDcpo)) fact194 h338
  exact h337

private theorem fact199 : ¬(Cardinal.mk TopologyByExample.HeDcpo ≤ Cardinal.continuum) := by
  have h340 : (Cardinal.mk TopologyByExample.HeDcpo ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.HeDcpo ≤ 2 ^ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    exact («conditional_rule.cardinality-at-most-c-implies-cardinality-at-most-2-to-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.HeDcpo ≤ 2 ^ Cardinal.continuum)
  have h339 : ¬(Cardinal.mk TopologyByExample.HeDcpo ≤ Cardinal.continuum) := propLogic11 (Cardinal.mk TopologyByExample.HeDcpo ≤ 2 ^ Cardinal.continuum) (Cardinal.mk TopologyByExample.HeDcpo ≤ Cardinal.continuum) fact182 h340
  exact h339

private theorem fact200 : ¬(Countable TopologyByExample.HeDcpo) := by
  have h342 : (Countable TopologyByExample.HeDcpo) → (TopologyByExample.HasCountableDispersionSet TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : Countable TopologyByExample.HeDcpo := h1
    exact («conditional_rule.countable-implies-countable-dispersion-set» (X := X) : TopologyByExample.HasCountableDispersionSet TopologyByExample.HeDcpo)
  have h341 : ¬(Countable TopologyByExample.HeDcpo) := propLogic3 (Countable TopologyByExample.HeDcpo) (TopologyByExample.HasCountableDispersionSet TopologyByExample.HeDcpo) fact177 h342
  exact h341

private theorem fact201 : ¬(TopologyByExample.FullyT4Space TopologyByExample.HeDcpo) := by
  have h344 : (TopologyByExample.FullyT4Space TopologyByExample.HeDcpo) → (ParacompactSpace TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : TopologyByExample.FullyT4Space TopologyByExample.HeDcpo := h1
    exact («conditional_rule.fully-t4-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.HeDcpo)
  have h343 : ¬(TopologyByExample.FullyT4Space TopologyByExample.HeDcpo) := propLogic3 (TopologyByExample.FullyT4Space TopologyByExample.HeDcpo) (ParacompactSpace TopologyByExample.HeDcpo) fact192 h344
  exact h343

private theorem fact202 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.HeDcpo) := by
  have h346 : (PreirreducibleSpace TopologyByExample.HeDcpo) → (TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.HeDcpo) → (CompactSpace TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.HeDcpo := h1
    let : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.HeDcpo := h2
    exact («conditional_rule.hyperconnected-locally-relatively-compact-implies-compact» (X := X) : CompactSpace TopologyByExample.HeDcpo)
  have h345 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.HeDcpo) := propLogic33 (CompactSpace TopologyByExample.HeDcpo) (PreirreducibleSpace TopologyByExample.HeDcpo) (TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.HeDcpo) fact174 fact170 h346
  exact h345

private theorem fact203 : TopologyByExample.PseudocompactSpace TopologyByExample.HeDcpo := by
  have h348 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.HeDcpo) → (TopologyByExample.PseudocompactSpace TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.HeDcpo := h1
    exact («conditional_rule.strongly-connected-implies-pseudocompact» (X := X) : TopologyByExample.PseudocompactSpace TopologyByExample.HeDcpo)
  have h347 : TopologyByExample.PseudocompactSpace TopologyByExample.HeDcpo := propLogic5 (TopologyByExample.PseudocompactSpace TopologyByExample.HeDcpo) (TopologyByExample.StronglyConnectedSpace TopologyByExample.HeDcpo) fact175 h348
  exact h347

private theorem fact204 : ¬(∀ s : Set TopologyByExample.HeDcpo, s.Countable → IsCompact (closure s)) := by
  have h350 : (TopologicalSpace.SeparableSpace TopologyByExample.HeDcpo) → (∀ s : Set TopologyByExample.HeDcpo, s.Countable → IsCompact (closure s)) → (CompactSpace TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1 h2
    let : TopologicalSpace.SeparableSpace TopologyByExample.HeDcpo := h1
    exact («conditional_rule.separable-omega-bounded-implies-compact» (X := X) (h2 := h2) : CompactSpace TopologyByExample.HeDcpo)
  have h349 : ¬(∀ s : Set TopologyByExample.HeDcpo, s.Countable → IsCompact (closure s)) := propLogic14 (CompactSpace TopologyByExample.HeDcpo) (∀ s : Set TopologyByExample.HeDcpo, s.Countable → IsCompact (closure s)) (TopologicalSpace.SeparableSpace TopologyByExample.HeDcpo) fact178 fact170 h350
  exact h349

private theorem fact205 : ¬(SecondCountableTopology TopologyByExample.HeDcpo) := by
  have h352 : (SecondCountableTopology TopologyByExample.HeDcpo) → (FirstCountableTopology TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : SecondCountableTopology TopologyByExample.HeDcpo := h1
    exact («conditional_rule.second-countable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.HeDcpo)
  have h351 : ¬(SecondCountableTopology TopologyByExample.HeDcpo) := propLogic11 (FirstCountableTopology TopologyByExample.HeDcpo) (SecondCountableTopology TopologyByExample.HeDcpo) fact195 h352
  exact h351

private theorem fact206 : TopologyByExample.WeaklyLindelofSpace TopologyByExample.HeDcpo := by
  have h354 : (LindelofSpace TopologyByExample.HeDcpo) → (TopologyByExample.WeaklyLindelofSpace TopologyByExample.HeDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.HeDcpo
    intro h1
    let : LindelofSpace TopologyByExample.HeDcpo := h1
    exact («conditional_rule.lindelof-implies-weakly-lindelof» (X := X) : TopologyByExample.WeaklyLindelofSpace TopologyByExample.HeDcpo)
  have h353 : TopologyByExample.WeaklyLindelofSpace TopologyByExample.HeDcpo := propLogic0 (LindelofSpace TopologyByExample.HeDcpo) (TopologyByExample.WeaklyLindelofSpace TopologyByExample.HeDcpo) fact191 h354
  exact h353

private theorem fact207 : TopologyByExample.StronglyConnectedSpace (OnePoint ℚ) := TopologyByExample.OpcRationals.stronglyConnectedSpace

private theorem fact208 : PreconnectedSpace (OnePoint ℚ) := by
  have h358 : (TopologyByExample.StronglyConnectedSpace (OnePoint ℚ)) → (PreconnectedSpace (OnePoint ℚ)) := by
    clear * -
    let X : Type _ := OnePoint ℚ
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (OnePoint ℚ) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (OnePoint ℚ))
  have h357 : PreconnectedSpace (OnePoint ℚ) := propLogic5 (PreconnectedSpace (OnePoint ℚ)) (TopologyByExample.StronglyConnectedSpace (OnePoint ℚ)) fact207 h358
  exact h357

private theorem fact209 : TopologyByExample.HasDispersionPoint (OnePoint ℚ) := by
  have h359 : (((PreconnectedSpace (OnePoint ℚ)) → (TotallyDisconnectedSpace ℚ) → (TopologyByExample.HasDispersionPoint (OnePoint ℚ)))) := by
    clear * -
    let X : Type _ := ℚ
    exact («conditional_rule.one-point-compactification-dispersion-point» (X := X) : ((PreconnectedSpace (OnePoint ℚ)) → (TotallyDisconnectedSpace ℚ) → (TopologyByExample.HasDispersionPoint (OnePoint ℚ))))
  have h356 : TopologyByExample.HasDispersionPoint (OnePoint ℚ) := propLogic34 (PreconnectedSpace (OnePoint ℚ)) (TopologyByExample.HasDispersionPoint (OnePoint ℚ)) (TotallyDisconnectedSpace ℚ) fact208 fact50 h359
  exact h356

private theorem fact210 : TopologyByExample.BiconnectedSpace (OnePoint ℚ) := by
  have h360 : (TopologyByExample.HasDispersionPoint (OnePoint ℚ)) → (TopologyByExample.BiconnectedSpace (OnePoint ℚ)) := by
    clear * -
    let X : Type _ := OnePoint ℚ
    intro h1
    let : TopologyByExample.HasDispersionPoint (OnePoint ℚ) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (OnePoint ℚ))
  have h355 : TopologyByExample.BiconnectedSpace (OnePoint ℚ) := propLogic5 (TopologyByExample.BiconnectedSpace (OnePoint ℚ)) (TopologyByExample.HasDispersionPoint (OnePoint ℚ)) fact209 h360
  exact h355

private theorem fact211 : ¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℚ)) := by
  have h362 : (((TopologyByExample.CountableHomeomorphismGroup (OnePoint ℚ)) → (TopologyByExample.CountableHomeomorphismGroup ℚ))) := by
    clear * -
    let X : Type _ := ℚ
    exact («conditional_rule.one-point-compactification-countable-homeomorphism-group» (X := X) : ((TopologyByExample.CountableHomeomorphismGroup (OnePoint ℚ)) → (TopologyByExample.CountableHomeomorphismGroup ℚ)))
  have h361 : ¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℚ)) := propLogic35 (TopologyByExample.CountableHomeomorphismGroup (OnePoint ℚ)) (TopologyByExample.CountableHomeomorphismGroup ℚ) fact116 h362
  exact h361

private theorem fact212 : ¬(NormalSpace (OnePoint ℚ)) := by
  have h366 : (((T1Space ℚ) → (NormalSpace (OnePoint ℚ)) → (T2Space ℚ)) ∧ ((T1Space ℚ) → (NormalSpace (OnePoint ℚ)) → (WeaklyLocallyCompactSpace ℚ)) ∧ ((T2Space ℚ) → (WeaklyLocallyCompactSpace ℚ) → (NormalSpace (OnePoint ℚ)))) := by
    clear * -
    let X : Type _ := ℚ
    exact («conditional_rule.one-point-compactification-normal» (X := X) : ((T1Space ℚ) → (NormalSpace (OnePoint ℚ)) → (T2Space ℚ)) ∧ ((T1Space ℚ) → (NormalSpace (OnePoint ℚ)) → (WeaklyLocallyCompactSpace ℚ)) ∧ ((T2Space ℚ) → (WeaklyLocallyCompactSpace ℚ) → (NormalSpace (OnePoint ℚ))))
  have h365 : ¬(NormalSpace (OnePoint ℚ)) := propLogic36 (NormalSpace (OnePoint ℚ)) (T1Space ℚ) (T2Space ℚ) (WeaklyLocallyCompactSpace ℚ) fact44 fact9 h366
  exact h365

private theorem fact213 : ¬(CompletelyNormalSpace (OnePoint ℚ)) := by
  have h367 : (CompletelyNormalSpace (OnePoint ℚ)) → (NormalSpace (OnePoint ℚ)) := by
    clear * -
    let X : Type _ := OnePoint ℚ
    intro h1
    let : CompletelyNormalSpace (OnePoint ℚ) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (OnePoint ℚ))
  have h364 : ¬(CompletelyNormalSpace (OnePoint ℚ)) := propLogic3 (CompletelyNormalSpace (OnePoint ℚ)) (NormalSpace (OnePoint ℚ)) fact212 h367
  exact h364

private theorem fact214 : ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace (OnePoint ℚ)) := by
  have h368 : (TopologyByExample.HereditarilyCollectionwiseNormalSpace (OnePoint ℚ)) → (CompletelyNormalSpace (OnePoint ℚ)) := by
    clear * -
    let X : Type _ := OnePoint ℚ
    intro h1
    let : TopologyByExample.HereditarilyCollectionwiseNormalSpace (OnePoint ℚ) := h1
    exact («conditional_rule.hereditarily-collectionwise-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (OnePoint ℚ))
  have h363 : ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace (OnePoint ℚ)) := propLogic11 (CompletelyNormalSpace (OnePoint ℚ)) (TopologyByExample.HereditarilyCollectionwiseNormalSpace (OnePoint ℚ)) fact213 h368
  exact h363

private theorem fact215 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_torsion

private theorem fact216 : ¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℚ)) := by
  have h370 : (((TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℚ)) → (TopologyByExample.TorsionHomeomorphismGroup ℚ))) := by
    clear * -
    let X : Type _ := ℚ
    exact («conditional_rule.one-point-compactification-torsion-homeomorphism-group» (X := X) : ((TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℚ)) → (TopologyByExample.TorsionHomeomorphismGroup ℚ)))
  have h369 : ¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℚ)) := propLogic35 (TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℚ)) (TopologyByExample.TorsionHomeomorphismGroup ℚ) fact215 h370
  exact h369

private theorem fact217 : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable

private theorem fact218 : T1Space (OnePoint ℚ) := by
  have h373 : ((T1Space (OnePoint ℚ)) ↔ (T1Space ℚ)) := by
    clear * -
    let X : Type _ := ℚ
    exact («conditional_rule.one-point-compactification-t1» (X := X) : (T1Space (OnePoint ℚ)) ↔ (T1Space ℚ))
  have h372 : T1Space (OnePoint ℚ) := propLogic37 (T1Space (OnePoint ℚ)) (T1Space ℚ) fact44 h373
  exact h372

private theorem fact219 : ¬(TopologyByExample.HasIsolatedPoint (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_hasIsolatedPoint

private theorem fact220 : ¬(¬ IsMeagre (Set.univ : Set (OnePoint ℚ))) := by
  have h374 : (Countable (OnePoint ℚ)) → (T1Space (OnePoint ℚ)) → (¬ IsMeagre (Set.univ : Set (OnePoint ℚ))) → (TopologyByExample.HasIsolatedPoint (OnePoint ℚ)) := by
    clear * -
    let X : Type _ := OnePoint ℚ
    intro h1 h2 h3
    let : Countable (OnePoint ℚ) := h1
    let : T1Space (OnePoint ℚ) := h2
    exact («conditional_rule.countable-t1-second-category-implies-isolated-point» (X := X) (h3 := h3) : TopologyByExample.HasIsolatedPoint (OnePoint ℚ))
  have h371 : ¬(¬ IsMeagre (Set.univ : Set (OnePoint ℚ))) := propLogic26 (Countable (OnePoint ℚ)) (TopologyByExample.HasIsolatedPoint (OnePoint ℚ)) (¬ IsMeagre (Set.univ : Set (OnePoint ℚ))) (T1Space (OnePoint ℚ)) fact217 fact218 fact219 h374
  exact h371

private theorem fact221 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℚ) := by
  have h377 : (TopologyByExample.BihomogeneousSpace ℚ) → (TopologyByExample.AbelianHomeomorphismGroup ℚ) → (TopologyByExample.TorsionHomeomorphismGroup ℚ) := by
    clear * -
    let X : Type _ := ℚ
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace ℚ := h1
    let : TopologyByExample.AbelianHomeomorphismGroup ℚ := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup ℚ)
  have h376 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℚ) := propLogic4 (TopologyByExample.AbelianHomeomorphismGroup ℚ) (TopologyByExample.BihomogeneousSpace ℚ) (TopologyByExample.TorsionHomeomorphismGroup ℚ) fact71 fact215 h377
  exact h376

private theorem fact222 : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℚ)) := by
  have h378 : (((TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℚ)) → (TopologyByExample.AbelianHomeomorphismGroup ℚ))) := by
    clear * -
    let X : Type _ := ℚ
    exact («conditional_rule.one-point-compactification-abelian-homeomorphism-group» (X := X) : ((TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℚ)) → (TopologyByExample.AbelianHomeomorphismGroup ℚ)))
  have h375 : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℚ)) := propLogic35 (TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℚ)) (TopologyByExample.AbelianHomeomorphismGroup ℚ) fact221 h378
  exact h375

private theorem fact223 : ¬(TopologyByExample.Alpha.Space .four (OnePoint ℚ)) := TopologyByExample.Alpha.opcRationals

private theorem fact224 : ¬(TopologyByExample.Alpha.Space .three (OnePoint ℚ)) := by
  have h382 : (TopologyByExample.Alpha.Space .three (OnePoint ℚ)) → (TopologyByExample.Alpha.Space .four (OnePoint ℚ)) := by
    clear * -
    let X : Type _ := OnePoint ℚ
    intro h1
    exact («conditional_rule.alpha-3-implies-alpha-4» (X := X) (h1 := h1) : TopologyByExample.Alpha.Space .four (OnePoint ℚ))
  have h381 : ¬(TopologyByExample.Alpha.Space .three (OnePoint ℚ)) := propLogic3 (TopologyByExample.Alpha.Space .three (OnePoint ℚ)) (TopologyByExample.Alpha.Space .four (OnePoint ℚ)) fact223 h382
  exact h381

private theorem fact225 : ¬(TopologyByExample.Alpha.Space .two (OnePoint ℚ)) := by
  have h383 : (TopologyByExample.Alpha.Space .two (OnePoint ℚ)) → (TopologyByExample.Alpha.Space .three (OnePoint ℚ)) := by
    clear * -
    let X : Type _ := OnePoint ℚ
    intro h1
    exact («conditional_rule.alpha-2-implies-alpha-3» (X := X) (h1 := h1) : TopologyByExample.Alpha.Space .three (OnePoint ℚ))
  have h380 : ¬(TopologyByExample.Alpha.Space .two (OnePoint ℚ)) := propLogic3 (TopologyByExample.Alpha.Space .two (OnePoint ℚ)) (TopologyByExample.Alpha.Space .three (OnePoint ℚ)) fact224 h383
  exact h380

private theorem fact226 : ¬(TopologyByExample.Alpha.Space .half (OnePoint ℚ)) := by
  have h384 : (TopologyByExample.Alpha.Space .half (OnePoint ℚ)) → (TopologyByExample.Alpha.Space .two (OnePoint ℚ)) := by
    clear * -
    let X : Type _ := OnePoint ℚ
    intro h1
    exact («conditional_rule.alpha-1-5-implies-alpha-2» (X := X) (h1 := h1) : TopologyByExample.Alpha.Space .two (OnePoint ℚ))
  have h379 : ¬(TopologyByExample.Alpha.Space .half (OnePoint ℚ)) := propLogic3 (TopologyByExample.Alpha.Space .half (OnePoint ℚ)) (TopologyByExample.Alpha.Space .two (OnePoint ℚ)) fact225 h384
  exact h379

private theorem fact227 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℚ) := by
  have h386 : ((TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℚ)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace ℚ)) := by
    clear * -
    let X : Type _ := ℚ
    exact («conditional_rule.one-point-compactification-totally-path-disconnected» (X := X) : (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℚ)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace ℚ))
  have h385 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℚ) := propLogic37 (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℚ)) (TopologyByExample.TotallyPathDisconnectedSpace ℚ) fact105 h386
  exact h385

private theorem fact228 : TopologyByExample.BasicallyDisconnectedSpace (OnePoint ℚ) := by
  have h389 : (TopologyByExample.StronglyConnectedSpace (OnePoint ℚ)) → (TopologyByExample.BasicallyDisconnectedSpace (OnePoint ℚ)) := by
    clear * -
    let X : Type _ := OnePoint ℚ
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (OnePoint ℚ) := h1
    exact («conditional_rule.strongly-connected-implies-basically-disconnected» (X := X) : TopologyByExample.BasicallyDisconnectedSpace (OnePoint ℚ))
  have h388 : TopologyByExample.BasicallyDisconnectedSpace (OnePoint ℚ) := propLogic5 (TopologyByExample.BasicallyDisconnectedSpace (OnePoint ℚ)) (TopologyByExample.StronglyConnectedSpace (OnePoint ℚ)) fact207 h389
  exact h388

private theorem fact229 : TopologyByExample.ZeroSetFSpace (OnePoint ℚ) := by
  have h390 : (TopologyByExample.BasicallyDisconnectedSpace (OnePoint ℚ)) → (TopologyByExample.ZeroSetFSpace (OnePoint ℚ)) := by
    clear * -
    let X : Type _ := OnePoint ℚ
    intro h1
    let : TopologyByExample.BasicallyDisconnectedSpace (OnePoint ℚ) := h1
    exact («conditional_rule.basically-disconnected-implies-zero-set-f-space» (X := X) : TopologyByExample.ZeroSetFSpace (OnePoint ℚ))
  have h387 : TopologyByExample.ZeroSetFSpace (OnePoint ℚ) := propLogic0 (TopologyByExample.BasicallyDisconnectedSpace (OnePoint ℚ)) (TopologyByExample.ZeroSetFSpace (OnePoint ℚ)) fact228 h390
  exact h387

private theorem fact230 : ¬(TopologyByExample.SemiHausdorffSpace (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_semiHausdorff

private theorem fact231 : TopologyByExample.KCSpace (OnePoint ℚ) := by
  have h393 : (((T2Space ℚ) → (TopologyByExample.SoberSpace (OnePoint ℚ))) ∧ ((T2Space ℚ) → (TopologyByExample.WellFilteredSpace (OnePoint ℚ))) ∧ ((T2Space ℚ) → (TopologyByExample.CoherentSpace (OnePoint ℚ))) ∧ ((T2Space ℚ) → (FirstCountableTopology ℚ) → (TopologyByExample.KCSpace (OnePoint ℚ))) ∧ ((LocallyCompactSpace (OnePoint ℚ)) → (LocallyCompactSpace ℚ)) ∧ ((BaireSpace (OnePoint ℚ)) → (BaireSpace ℚ))) := by
    clear * -
    let X : Type _ := ℚ
    exact («conditional_rule.one-point-compactification-domain-transfers» (X := X) : ((T2Space ℚ) → (TopologyByExample.SoberSpace (OnePoint ℚ))) ∧ ((T2Space ℚ) → (TopologyByExample.WellFilteredSpace (OnePoint ℚ))) ∧ ((T2Space ℚ) → (TopologyByExample.CoherentSpace (OnePoint ℚ))) ∧ ((T2Space ℚ) → (FirstCountableTopology ℚ) → (TopologyByExample.KCSpace (OnePoint ℚ))) ∧ ((LocallyCompactSpace (OnePoint ℚ)) → (LocallyCompactSpace ℚ)) ∧ ((BaireSpace (OnePoint ℚ)) → (BaireSpace ℚ)))
  have h392 : TopologyByExample.KCSpace (OnePoint ℚ) := propLogic38 (BaireSpace (OnePoint ℚ)) (BaireSpace ℚ) (TopologyByExample.CoherentSpace (OnePoint ℚ)) (FirstCountableTopology ℚ) (TopologyByExample.KCSpace (OnePoint ℚ)) (LocallyCompactSpace (OnePoint ℚ)) (LocallyCompactSpace ℚ) (TopologyByExample.SoberSpace (OnePoint ℚ)) (T2Space ℚ) (TopologyByExample.WellFilteredSpace (OnePoint ℚ)) fact4 fact12 h393
  exact h392

private theorem fact232 : TopologyByExample.WeakHausdorffSpace (OnePoint ℚ) := by
  have h394 : (TopologyByExample.KCSpace (OnePoint ℚ)) → (TopologyByExample.WeakHausdorffSpace (OnePoint ℚ)) := by
    clear * -
    let X : Type _ := OnePoint ℚ
    intro h1
    let : TopologyByExample.KCSpace (OnePoint ℚ) := h1
    exact («conditional_rule.kc-space-implies-weak-hausdorff» (X := X) : TopologyByExample.WeakHausdorffSpace (OnePoint ℚ))
  have h391 : TopologyByExample.WeakHausdorffSpace (OnePoint ℚ) := propLogic0 (TopologyByExample.KCSpace (OnePoint ℚ)) (TopologyByExample.WeakHausdorffSpace (OnePoint ℚ)) fact231 h394
  exact h391

private theorem fact233 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable

private theorem fact234 : TopologyByExample.CechCompleteSpace TopologyByExample.RSWSpace := by
  have h396 : (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace) → (TopologyByExample.CechCompleteSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := h1
    exact («conditional_rule.completely-metrizable-implies-cech-complete» (X := X) : TopologyByExample.CechCompleteSpace TopologyByExample.RSWSpace)
  have h395 : TopologyByExample.CechCompleteSpace TopologyByExample.RSWSpace := propLogic5 (TopologyByExample.CechCompleteSpace TopologyByExample.RSWSpace) (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace) fact233 h396
  exact h395

private theorem fact235 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace := by
  have h401 : (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace) → (TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace)
  have h400 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace := propLogic0 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace) (TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace) fact233 h401
  exact h400

private theorem fact236 : ParacompactSpace TopologyByExample.RSWSpace := by
  have h402 : (TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace) → (ParacompactSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace := h1
    exact («conditional_rule.metrizable-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.RSWSpace)
  have h399 : ParacompactSpace TopologyByExample.RSWSpace := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace) (ParacompactSpace TopologyByExample.RSWSpace) fact235 h402
  exact h399

private theorem fact237 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated

private theorem fact238 : T2Space TopologyByExample.RSWSpace := by
  have h404 : (TotallySeparatedSpace TopologyByExample.RSWSpace) → (T2Space TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1
    let : TotallySeparatedSpace TopologyByExample.RSWSpace := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space TopologyByExample.RSWSpace)
  have h403 : T2Space TopologyByExample.RSWSpace := propLogic5 (T2Space TopologyByExample.RSWSpace) (TotallySeparatedSpace TopologyByExample.RSWSpace) fact237 h404
  exact h403

private theorem fact239 : NormalSpace TopologyByExample.RSWSpace := by
  have h405 : (ParacompactSpace TopologyByExample.RSWSpace) → (T2Space TopologyByExample.RSWSpace) → (NormalSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2
    let : ParacompactSpace TopologyByExample.RSWSpace := h1
    let : T2Space TopologyByExample.RSWSpace := h2
    exact («conditional_rule.paracompact-t2-implies-normal» (X := X) : NormalSpace TopologyByExample.RSWSpace)
  have h398 : NormalSpace TopologyByExample.RSWSpace := propLogic2 (NormalSpace TopologyByExample.RSWSpace) (ParacompactSpace TopologyByExample.RSWSpace) (T2Space TopologyByExample.RSWSpace) fact236 fact238 h405
  exact h398

private theorem fact240 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional

private theorem fact241 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) := by
  have h406 : (NormalSpace TopologyByExample.RSWSpace) → (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) → (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2
    let : NormalSpace TopologyByExample.RSWSpace := h1
    let : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace := h2
    exact («conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := X) : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace)
  have h397 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) := propLogic4 (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) (NormalSpace TopologyByExample.RSWSpace) (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) fact239 fact240 h406
  exact h397

private theorem fact242 : PerfectlyNormalSpace TopologyByExample.RSWSpace := by
  have h410 : (TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace) → (PerfectlyNormalSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.RSWSpace)
  have h409 : PerfectlyNormalSpace TopologyByExample.RSWSpace := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace) (PerfectlyNormalSpace TopologyByExample.RSWSpace) fact235 h410
  exact h409

private theorem fact243 : CompletelyNormalSpace TopologyByExample.RSWSpace := by
  have h411 : (PerfectlyNormalSpace TopologyByExample.RSWSpace) → (CompletelyNormalSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.RSWSpace := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.RSWSpace)
  have h408 : CompletelyNormalSpace TopologyByExample.RSWSpace := propLogic5 (CompletelyNormalSpace TopologyByExample.RSWSpace) (PerfectlyNormalSpace TopologyByExample.RSWSpace) fact242 h411
  exact h408

private theorem fact244 : CompletelyNormalSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace := by
  have h412 : (CompletelyNormalSpace TopologyByExample.RSWSpace) → (T2Space TopologyByExample.RSWSpace) → (CompletelyNormalSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2
    let : CompletelyNormalSpace TopologyByExample.RSWSpace := h1
    let : T2Space TopologyByExample.RSWSpace := h2
    exact («conditional_rule.conditions-imply-completely-normal-hausdorff» (X := X) : CompletelyNormalSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace)
  have h407 : CompletelyNormalSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace := propLogic1 (CompletelyNormalSpace TopologyByExample.RSWSpace) (CompletelyNormalSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace) (T2Space TopologyByExample.RSWSpace) fact243 fact238 h412
  exact h407

private theorem fact245 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable

private theorem fact246 : SecondCountableTopology TopologyByExample.RSWSpace := by
  have h415 : (TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace) → (TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace) → (SecondCountableTopology TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology TopologyByExample.RSWSpace)
  have h414 : SecondCountableTopology TopologyByExample.RSWSpace := propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace) (SecondCountableTopology TopologyByExample.RSWSpace) (TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace) fact235 fact245 h415
  exact h414

private theorem fact247 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) := by
  have h416 : (SecondCountableTopology TopologyByExample.RSWSpace) → (CompletelyNormalSpace TopologyByExample.RSWSpace) → (TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) → (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2 h3
    let : SecondCountableTopology TopologyByExample.RSWSpace := h1
    let : CompletelyNormalSpace TopologyByExample.RSWSpace := h2
    let : TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace := h3
    exact («conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := X) : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace)
  have h413 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) := propLogic39 (CompletelyNormalSpace TopologyByExample.RSWSpace) (TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) (SecondCountableTopology TopologyByExample.RSWSpace) (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) fact246 fact243 fact240 h416
  exact h413

private theorem fact248 : RegularSpace TopologyByExample.RSWSpace := by
  have h418 : (TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace) → (RegularSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace TopologyByExample.RSWSpace)
  have h417 : RegularSpace TopologyByExample.RSWSpace := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace) (RegularSpace TopologyByExample.RSWSpace) fact235 h418
  exact h417

private theorem fact249 : TotallyDisconnectedSpace TopologyByExample.RSWSpace := by
  have h421 : (TotallySeparatedSpace TopologyByExample.RSWSpace) → (TotallyDisconnectedSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1
    let : TotallySeparatedSpace TopologyByExample.RSWSpace := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.RSWSpace)
  have h420 : TotallyDisconnectedSpace TopologyByExample.RSWSpace := propLogic5 (TotallyDisconnectedSpace TopologyByExample.RSWSpace) (TotallySeparatedSpace TopologyByExample.RSWSpace) fact237 h421
  exact h420

private theorem fact250 : ¬(ZeroDimensionalSpace TopologyByExample.RSWSpace) := by
  have h423 : (ZeroDimensionalSpace TopologyByExample.RSWSpace) → (TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1
    let : ZeroDimensionalSpace TopologyByExample.RSWSpace := h1
    exact («conditional_rule.zero-dimensional-implies-countable-dimensional» (X := X) : TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace)
  have h422 : ¬(ZeroDimensionalSpace TopologyByExample.RSWSpace) := propLogic11 (TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) (ZeroDimensionalSpace TopologyByExample.RSWSpace) fact247 h423
  exact h422

private theorem fact251 : ¬(SigmaCompactSpace TopologyByExample.RSWSpace) := by
  have h424 : (NormalSpace TopologyByExample.RSWSpace) → (T2Space TopologyByExample.RSWSpace) → (SigmaCompactSpace TopologyByExample.RSWSpace) → (TotallyDisconnectedSpace TopologyByExample.RSWSpace) → (ZeroDimensionalSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2 h3 h4
    let : NormalSpace TopologyByExample.RSWSpace := h1
    let : T2Space TopologyByExample.RSWSpace := h2
    let : SigmaCompactSpace TopologyByExample.RSWSpace := h3
    let : TotallyDisconnectedSpace TopologyByExample.RSWSpace := h4
    exact («conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.RSWSpace)
  have h419 : ¬(SigmaCompactSpace TopologyByExample.RSWSpace) := propLogic40 (NormalSpace TopologyByExample.RSWSpace) (SigmaCompactSpace TopologyByExample.RSWSpace) (T2Space TopologyByExample.RSWSpace) (TotallyDisconnectedSpace TopologyByExample.RSWSpace) (ZeroDimensionalSpace TopologyByExample.RSWSpace) fact239 fact238 fact249 fact250 h424
  exact h419

private theorem fact252 : TopologyByExample.FullyT4Space TopologyByExample.RSWSpace := by
  have h427 : (NormalSpace TopologyByExample.RSWSpace) → (ParacompactSpace TopologyByExample.RSWSpace) → (TopologyByExample.FullyT4Space TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2
    let : NormalSpace TopologyByExample.RSWSpace := h1
    let : ParacompactSpace TopologyByExample.RSWSpace := h2
    exact («conditional_rule.normal-paracompact-implies-fully-t4» (X := X) : TopologyByExample.FullyT4Space TopologyByExample.RSWSpace)
  have h426 : TopologyByExample.FullyT4Space TopologyByExample.RSWSpace := propLogic2 (TopologyByExample.FullyT4Space TopologyByExample.RSWSpace) (NormalSpace TopologyByExample.RSWSpace) (ParacompactSpace TopologyByExample.RSWSpace) fact239 fact236 h427
  exact h426

private theorem fact253 : T1Space TopologyByExample.RSWSpace := by
  have h429 : (T2Space TopologyByExample.RSWSpace) → (T1Space TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1
    let : T2Space TopologyByExample.RSWSpace := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.RSWSpace)
  have h428 : T1Space TopologyByExample.RSWSpace := propLogic5 (T1Space TopologyByExample.RSWSpace) (T2Space TopologyByExample.RSWSpace) fact238 h429
  exact h428

private theorem fact254 : TopologyByExample.FullyT4Space TopologyByExample.RSWSpace ∧ T1Space TopologyByExample.RSWSpace := by
  have h430 : (TopologyByExample.FullyT4Space TopologyByExample.RSWSpace) → (T1Space TopologyByExample.RSWSpace) → (TopologyByExample.FullyT4Space TopologyByExample.RSWSpace ∧ T1Space TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2
    let : TopologyByExample.FullyT4Space TopologyByExample.RSWSpace := h1
    let : T1Space TopologyByExample.RSWSpace := h2
    exact («conditional_rule.fully-t4-t1-implies-fully-normal» (X := X) : TopologyByExample.FullyT4Space TopologyByExample.RSWSpace ∧ T1Space TopologyByExample.RSWSpace)
  have h425 : TopologyByExample.FullyT4Space TopologyByExample.RSWSpace ∧ T1Space TopologyByExample.RSWSpace := propLogic2 (TopologyByExample.FullyT4Space TopologyByExample.RSWSpace ∧ T1Space TopologyByExample.RSWSpace) (TopologyByExample.FullyT4Space TopologyByExample.RSWSpace) (T1Space TopologyByExample.RSWSpace) fact252 fact253 h430
  exact h425

private theorem fact255 : HereditarilyLindelofSpace TopologyByExample.RSWSpace := by
  have h433 : (SecondCountableTopology TopologyByExample.RSWSpace) → (HereditarilyLindelofSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1
    let : SecondCountableTopology TopologyByExample.RSWSpace := h1
    exact («conditional_rule.second-countable-implies-hereditarily-lindelof» (X := X) : HereditarilyLindelofSpace TopologyByExample.RSWSpace)
  have h432 : HereditarilyLindelofSpace TopologyByExample.RSWSpace := propLogic5 (HereditarilyLindelofSpace TopologyByExample.RSWSpace) (SecondCountableTopology TopologyByExample.RSWSpace) fact246 h433
  exact h432

private theorem fact256 : CompletelyRegularSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace := by
  have h435 : (TopologyByExample.CechCompleteSpace TopologyByExample.RSWSpace) → (CompletelyRegularSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1
    let : TopologyByExample.CechCompleteSpace TopologyByExample.RSWSpace := h1
    exact («conditional_rule.cech-complete-implies-tychonoff-space» (X := X) : CompletelyRegularSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace)
  have h434 : CompletelyRegularSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace := propLogic0 (TopologyByExample.CechCompleteSpace TopologyByExample.RSWSpace) (CompletelyRegularSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace) fact234 h435
  exact h434

private theorem fact257 : TopologyByExample.HereditarilyRealcompactSpace TopologyByExample.RSWSpace := by
  have h436 : (HereditarilyLindelofSpace TopologyByExample.RSWSpace) → (CompletelyRegularSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace) → (TopologyByExample.HereditarilyRealcompactSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2
    let : HereditarilyLindelofSpace TopologyByExample.RSWSpace := h1
    exact («conditional_rule.hereditarily-lindelof-tychonoff-space-implies-hereditarily-realcompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyRealcompactSpace TopologyByExample.RSWSpace)
  have h431 : TopologyByExample.HereditarilyRealcompactSpace TopologyByExample.RSWSpace := propLogic1 (HereditarilyLindelofSpace TopologyByExample.RSWSpace) (TopologyByExample.HereditarilyRealcompactSpace TopologyByExample.RSWSpace) (CompletelyRegularSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace) fact255 fact256 h436
  exact h431

private theorem fact258 : NormalSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace := by
  have h438 : (NormalSpace TopologyByExample.RSWSpace) → (T2Space TopologyByExample.RSWSpace) → (NormalSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2
    let : NormalSpace TopologyByExample.RSWSpace := h1
    let : T2Space TopologyByExample.RSWSpace := h2
    exact («conditional_rule.conditions-imply-normal-hausdorff» (X := X) : NormalSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace)
  have h437 : NormalSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace := propLogic1 (NormalSpace TopologyByExample.RSWSpace) (NormalSpace TopologyByExample.RSWSpace ∧ T2Space TopologyByExample.RSWSpace) (T2Space TopologyByExample.RSWSpace) fact239 fact238 h438
  exact h437

private theorem fact259 : TopologyByExample.SubmetrizableSpace TopologyByExample.RSWSpace := by
  have h441 : (TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace) → (TopologyByExample.SubmetrizableSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace := h1
    exact («conditional_rule.metrizable-implies-submetrizable» (X := X) : TopologyByExample.SubmetrizableSpace TopologyByExample.RSWSpace)
  have h440 : TopologyByExample.SubmetrizableSpace TopologyByExample.RSWSpace := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace) (TopologyByExample.SubmetrizableSpace TopologyByExample.RSWSpace) fact235 h441
  exact h440

private theorem fact260 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.RSWSpace := by
  have h444 : (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace) → (TopologyByExample.DieudonneCompleteSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := h1
    exact («conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := X) : TopologyByExample.DieudonneCompleteSpace TopologyByExample.RSWSpace)
  have h443 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.RSWSpace := propLogic0 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace) (TopologyByExample.DieudonneCompleteSpace TopologyByExample.RSWSpace) fact233 h444
  exact h443

private theorem fact261 : CompletelyRegularSpace TopologyByExample.RSWSpace := by
  have h445 : (TopologyByExample.DieudonneCompleteSpace TopologyByExample.RSWSpace) → (CompletelyRegularSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1
    let : TopologyByExample.DieudonneCompleteSpace TopologyByExample.RSWSpace := h1
    exact («conditional_rule.dieudonne-complete-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.RSWSpace)
  have h442 : CompletelyRegularSpace TopologyByExample.RSWSpace := propLogic5 (CompletelyRegularSpace TopologyByExample.RSWSpace) (TopologyByExample.DieudonneCompleteSpace TopologyByExample.RSWSpace) fact260 h445
  exact h442

private theorem fact262 : Cardinal.mk TopologyByExample.RSWSpace ≤ 2 ^ Cardinal.continuum := by
  have h447 : (TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace) → (T2Space TopologyByExample.RSWSpace) → (Cardinal.mk TopologyByExample.RSWSpace ≤ 2 ^ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2
    let : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := h1
    let : T2Space TopologyByExample.RSWSpace := h2
    exact («conditional_rule.separable-t2-implies-cardinality-at-most-2-to-c» (X := X) : Cardinal.mk TopologyByExample.RSWSpace ≤ 2 ^ Cardinal.continuum)
  have h446 : Cardinal.mk TopologyByExample.RSWSpace ≤ 2 ^ Cardinal.continuum := propLogic2 (Cardinal.mk TopologyByExample.RSWSpace ≤ 2 ^ Cardinal.continuum) (TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace) (T2Space TopologyByExample.RSWSpace) fact245 fact238 h447
  exact h446

private theorem fact263 : TopologyByExample.RealcompactSpace TopologyByExample.RSWSpace := by
  have h448 : (TopologyByExample.SubmetrizableSpace TopologyByExample.RSWSpace) → (CompletelyRegularSpace TopologyByExample.RSWSpace) → (Cardinal.mk TopologyByExample.RSWSpace ≤ 2 ^ Cardinal.continuum) → (TopologyByExample.RealcompactSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1 h2 h3
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.RSWSpace := h1
    let : CompletelyRegularSpace TopologyByExample.RSWSpace := h2
    exact («conditional_rule.submetrizable-completely-regular-cardinality-at-most-2-to-c-implies-realcompact» (X := X) (h3 := h3) : TopologyByExample.RealcompactSpace TopologyByExample.RSWSpace)
  have h439 : TopologyByExample.RealcompactSpace TopologyByExample.RSWSpace := propLogic20 (Cardinal.mk TopologyByExample.RSWSpace ≤ 2 ^ Cardinal.continuum) (CompletelyRegularSpace TopologyByExample.RSWSpace) (TopologyByExample.RealcompactSpace TopologyByExample.RSWSpace) (TopologyByExample.SubmetrizableSpace TopologyByExample.RSWSpace) fact259 fact261 fact262 h448
  exact h439

private theorem fact264 : TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins Bool) ℝ := by
  have h449 : TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins Bool) ℝ := (by
    let I := Bool
    exact (TopologyByExample.LocalModels.line_origins))
  exact h449

private theorem fact265 : T1Space (TopologyByExample.LineWithOrigins Bool) := by
  have h452 : T1Space (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
  exact h452

private theorem fact266 : T0Space (TopologyByExample.LineWithOrigins Bool) := by
  have h453 : (T1Space (TopologyByExample.LineWithOrigins Bool)) → (T0Space (TopologyByExample.LineWithOrigins Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.LineWithOrigins Bool
    intro h1
    let : T1Space (TopologyByExample.LineWithOrigins Bool) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.LineWithOrigins Bool))
  have h451 : T0Space (TopologyByExample.LineWithOrigins Bool) := propLogic5 (T0Space (TopologyByExample.LineWithOrigins Bool)) (T1Space (TopologyByExample.LineWithOrigins Bool)) fact265 h453
  exact h451

private theorem fact267 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) := by
  have h455 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
  exact h455

private theorem fact268 : ¬(TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins Bool)) := by
  have h457 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h457
  have h456 : ¬(TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins Bool)) := (by
    let I := Bool
    let h_nontrivial := h457
    exact (TopologyByExample.not_injectivelyPathConnectedSpace_lineWithOrigins))
  exact h456

private theorem fact269 : ¬(T2Space (TopologyByExample.LineWithOrigins Bool)) := by
  have h458 : (T2Space (TopologyByExample.LineWithOrigins Bool)) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool)) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.LineWithOrigins Bool
    intro h1 h2
    let : T2Space (TopologyByExample.LineWithOrigins Bool) := h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins Bool))
  have h454 : ¬(T2Space (TopologyByExample.LineWithOrigins Bool)) := propLogic27 (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins Bool)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool)) (T2Space (TopologyByExample.LineWithOrigins Bool)) fact267 fact268 h458
  exact h454

private theorem fact270 : ¬(R1Space (TopologyByExample.LineWithOrigins Bool)) := by
  have h459 : (R1Space (TopologyByExample.LineWithOrigins Bool)) → (T0Space (TopologyByExample.LineWithOrigins Bool)) → (T2Space (TopologyByExample.LineWithOrigins Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.LineWithOrigins Bool
    intro h1 h2
    let : R1Space (TopologyByExample.LineWithOrigins Bool) := h1
    let : T0Space (TopologyByExample.LineWithOrigins Bool) := h2
    exact («conditional_rule.r1-t0-implies-t2» (X := X) : T2Space (TopologyByExample.LineWithOrigins Bool))
  have h450 : ¬(R1Space (TopologyByExample.LineWithOrigins Bool)) := propLogic10 (R1Space (TopologyByExample.LineWithOrigins Bool)) (T0Space (TopologyByExample.LineWithOrigins Bool)) (T2Space (TopologyByExample.LineWithOrigins Bool)) fact266 fact269 h459
  exact h450

private theorem fact271 : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.LineWithOrigins Bool)) := by
  have h461 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h461
  have h460 : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.LineWithOrigins Bool)) := (by
    let I := Bool
    let h_nontrivial := h461
    exact (TopologyByExample.LineWithOrigins.not_semiregularSpace))
  exact h460

private theorem fact272 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace

private theorem fact273 : TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins Bool) := by
  have h464 : (TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins Bool) ℝ) → (TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.LineWithOrigins Bool
    intro h1
    exact («conditional_rule.locally-one-euclidean-implies-locally-n-euclidean» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins Bool))
  have h463 : TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins Bool) := propLogic5 (TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins Bool)) (TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins Bool) ℝ) fact264 h464
  exact h463

private theorem fact274 : TopologyByExample.LocalModels.Variable false (TopologyByExample.LineWithOrigins Bool) := by
  have h465 : (TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins Bool)) → (TopologyByExample.LocalModels.Variable false (TopologyByExample.LineWithOrigins Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.LineWithOrigins Bool
    intro h1
    exact («conditional_rule.locally-n-euclidean-implies-locally-euclidean» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Variable false (TopologyByExample.LineWithOrigins Bool))
  have h462 : TopologyByExample.LocalModels.Variable false (TopologyByExample.LineWithOrigins Bool) := propLogic5 (TopologyByExample.LocalModels.Variable false (TopologyByExample.LineWithOrigins Bool)) (TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins Bool)) fact273 h465
  exact h462

private theorem fact275 : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) := by
  have h469 : (TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool)) → (PreconnectedSpace (TopologyByExample.LineWithOrigins Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.LineWithOrigins Bool
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool))
  have h468 : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) := propLogic5 (PreconnectedSpace (TopologyByExample.LineWithOrigins Bool)) (TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool)) fact267 h469
  exact h468

private theorem fact276 : TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins Bool) := by
  have h470 : TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    exact (TopologyByExample.locallyInjectivelyPathConnectedSpace_lineWithOrigins))
  exact h470

private theorem fact277 : ¬(NormalSpace (TopologyByExample.LineWithOrigins Bool)) := by
  have h471 : (NormalSpace (TopologyByExample.LineWithOrigins Bool)) → (PreconnectedSpace (TopologyByExample.LineWithOrigins Bool)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins Bool)) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.LineWithOrigins Bool
    intro h1 h2 h3
    let : NormalSpace (TopologyByExample.LineWithOrigins Bool) := h1
    let : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) := h2
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins Bool) := h3
    exact («conditional_rule.normal-connected-locally-arc-connected-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins Bool))
  have h467 : ¬(NormalSpace (TopologyByExample.LineWithOrigins Bool)) := propLogic41 (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins Bool)) (PreconnectedSpace (TopologyByExample.LineWithOrigins Bool)) (TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins Bool)) (NormalSpace (TopologyByExample.LineWithOrigins Bool)) fact275 fact276 fact268 h471
  exact h467

private theorem fact278 : ¬(TopologyByExample.CollectionwiseNormalSpace (TopologyByExample.LineWithOrigins Bool)) := by
  have h472 : (TopologyByExample.CollectionwiseNormalSpace (TopologyByExample.LineWithOrigins Bool)) → (NormalSpace (TopologyByExample.LineWithOrigins Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.LineWithOrigins Bool
    intro h1
    let : TopologyByExample.CollectionwiseNormalSpace (TopologyByExample.LineWithOrigins Bool) := h1
    exact («conditional_rule.collectionwise-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.LineWithOrigins Bool))
  have h466 : ¬(TopologyByExample.CollectionwiseNormalSpace (TopologyByExample.LineWithOrigins Bool)) := propLogic3 (TopologyByExample.CollectionwiseNormalSpace (TopologyByExample.LineWithOrigins Bool)) (NormalSpace (TopologyByExample.LineWithOrigins Bool)) fact277 h472
  exact h466

private theorem fact279 : ¬(CompletelyNormalSpace (TopologyByExample.LineWithOrigins Bool)) := by
  have h474 : (CompletelyNormalSpace (TopologyByExample.LineWithOrigins Bool)) → (NormalSpace (TopologyByExample.LineWithOrigins Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.LineWithOrigins Bool
    intro h1
    let : CompletelyNormalSpace (TopologyByExample.LineWithOrigins Bool) := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace (TopologyByExample.LineWithOrigins Bool))
  have h473 : ¬(CompletelyNormalSpace (TopologyByExample.LineWithOrigins Bool)) := propLogic3 (CompletelyNormalSpace (TopologyByExample.LineWithOrigins Bool)) (NormalSpace (TopologyByExample.LineWithOrigins Bool)) fact277 h474
  exact h473

private theorem fact280 : ¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool)) := by
  have h476 : (TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool)) → (TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.LineWithOrigins Bool
    intro h1
    let : TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool) := h1
    exact («conditional_rule.kc-implies-coherent» (X := X) : TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))
  have h475 : ¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool)) := propLogic11 (TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) (TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool)) fact272 h476
  exact h475

private theorem fact281 : ∃ s : Set TopologyByExample.RadialMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialMetric.exists_closed_discrete_continuum_le

private theorem fact282 : ContractibleSpace TopologyByExample.RadialMetric := TopologyByExample.HomotopyMore.radialMetric

private theorem fact283 : SimplyConnectedSpace TopologyByExample.RadialMetric := by
  have h479 : (ContractibleSpace TopologyByExample.RadialMetric) → (SimplyConnectedSpace TopologyByExample.RadialMetric) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialMetric
    intro h1
    let : ContractibleSpace TopologyByExample.RadialMetric := h1
    exact («conditional_rule.contractible-implies-simply-connected» (X := X) : SimplyConnectedSpace TopologyByExample.RadialMetric)
  have h478 : SimplyConnectedSpace TopologyByExample.RadialMetric := propLogic0 (ContractibleSpace TopologyByExample.RadialMetric) (SimplyConnectedSpace TopologyByExample.RadialMetric) fact282 h479
  exact h478

private theorem fact284 : IsEmpty TopologyByExample.RadialMetric ∨ SimplyConnectedSpace TopologyByExample.RadialMetric := by
  have h480 : (SimplyConnectedSpace TopologyByExample.RadialMetric) → (IsEmpty TopologyByExample.RadialMetric ∨ SimplyConnectedSpace TopologyByExample.RadialMetric) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialMetric
    intro h1
    let : SimplyConnectedSpace TopologyByExample.RadialMetric := h1
    exact («conditional_rule.simply-connected-implies-unique-path-class» (X := X) : IsEmpty TopologyByExample.RadialMetric ∨ SimplyConnectedSpace TopologyByExample.RadialMetric)
  have h477 : IsEmpty TopologyByExample.RadialMetric ∨ SimplyConnectedSpace TopologyByExample.RadialMetric := propLogic0 (SimplyConnectedSpace TopologyByExample.RadialMetric) (IsEmpty TopologyByExample.RadialMetric ∨ SimplyConnectedSpace TopologyByExample.RadialMetric) fact283 h480
  exact h477

private theorem fact285 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.RadialMetric) := by
  have h482 : (ContractibleSpace TopologyByExample.RadialMetric) → (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.RadialMetric)) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialMetric
    intro h1
    let : ContractibleSpace TopologyByExample.RadialMetric := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.RadialMetric))
  have h481 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.RadialMetric) := propLogic0 (ContractibleSpace TopologyByExample.RadialMetric) (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.RadialMetric)) fact282 h482
  exact h481

private theorem fact286 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialMetric := inferInstance

private theorem fact287 : TopologicalSpace.MetrizableSpace TopologyByExample.RadialMetric := by
  have h486 : (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialMetric) → (TopologicalSpace.MetrizableSpace TopologyByExample.RadialMetric) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialMetric
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialMetric := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.RadialMetric)
  have h485 : TopologicalSpace.MetrizableSpace TopologyByExample.RadialMetric := propLogic0 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialMetric) (TopologicalSpace.MetrizableSpace TopologyByExample.RadialMetric) fact286 h486
  exact h485

private theorem fact288 : ParacompactSpace TopologyByExample.RadialMetric := by
  have h487 : (TopologicalSpace.MetrizableSpace TopologyByExample.RadialMetric) → (ParacompactSpace TopologyByExample.RadialMetric) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialMetric
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.RadialMetric := h1
    exact («conditional_rule.metrizable-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.RadialMetric)
  have h484 : ParacompactSpace TopologyByExample.RadialMetric := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.RadialMetric) (ParacompactSpace TopologyByExample.RadialMetric) fact287 h487
  exact h484

private theorem fact289 : ¬(∀ s : Set TopologyByExample.RadialMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  have h490 : (∃ s : Set TopologyByExample.RadialMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (¬(∀ s : Set TopologyByExample.RadialMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialMetric
    intro h1
    exact («conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := X) (h1 := h1) : ¬(∀ s : Set TopologyByExample.RadialMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)))
  have h489 : ¬(∀ s : Set TopologyByExample.RadialMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := propLogic29 (∃ s : Set TopologyByExample.RadialMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (∀ s : Set TopologyByExample.RadialMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) fact281 h490
  exact h489

private theorem fact290 : ¬(LindelofSpace TopologyByExample.RadialMetric) := by
  have h491 : (LindelofSpace TopologyByExample.RadialMetric) → (∀ s : Set TopologyByExample.RadialMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialMetric
    intro h1
    let : LindelofSpace TopologyByExample.RadialMetric := h1
    exact («conditional_rule.lindelof-implies-countable-extent» (X := X) : ∀ s : Set TopologyByExample.RadialMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  have h488 : ¬(LindelofSpace TopologyByExample.RadialMetric) := propLogic11 (∀ s : Set TopologyByExample.RadialMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (LindelofSpace TopologyByExample.RadialMetric) fact289 h491
  exact h488

private theorem fact291 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.RadialMetric) := by
  have h492 : (TopologyByExample.WeaklyLindelofSpace TopologyByExample.RadialMetric) → (ParacompactSpace TopologyByExample.RadialMetric) → (LindelofSpace TopologyByExample.RadialMetric) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialMetric
    intro h1 h2
    let : TopologyByExample.WeaklyLindelofSpace TopologyByExample.RadialMetric := h1
    let : ParacompactSpace TopologyByExample.RadialMetric := h2
    exact («conditional_rule.weakly-lindelof-paracompact-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.RadialMetric)
  have h483 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.RadialMetric) := propLogic27 (LindelofSpace TopologyByExample.RadialMetric) (ParacompactSpace TopologyByExample.RadialMetric) (TopologyByExample.WeaklyLindelofSpace TopologyByExample.RadialMetric) fact288 fact290 h492
  exact h483

private theorem fact292 : CompactSpace (TopologyByExample.ModifiedFort ℝ) := TopologyByExample.ModifiedFort.compactSpace

private theorem fact293 : TopologyByExample.CompactTests.KOmega false (TopologyByExample.ModifiedFort ℝ) := by
  have h494 : (CompactSpace (TopologyByExample.ModifiedFort ℝ)) → (TopologyByExample.CompactTests.KOmega false (TopologyByExample.ModifiedFort ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ModifiedFort ℝ
    intro h1
    let : CompactSpace (TopologyByExample.ModifiedFort ℝ) := h1
    exact («conditional_rule.compact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false (TopologyByExample.ModifiedFort ℝ))
  have h493 : TopologyByExample.CompactTests.KOmega false (TopologyByExample.ModifiedFort ℝ) := propLogic0 (CompactSpace (TopologyByExample.ModifiedFort ℝ)) (TopologyByExample.CompactTests.KOmega false (TopologyByExample.ModifiedFort ℝ)) fact292 h494
  exact h493

private theorem fact294 : ¬(TopologyByExample.SubparacompactSpace (TopologyByExample.ModifiedFort ℝ)) := TopologyByExample.ModifiedFort.not_subparacompact

private theorem fact295 : Cardinal.mk (TopologyByExample.ModifiedFort ℝ) = Cardinal.continuum := TopologyByExample.RealCardinalities.sum_bool Cardinal.mk_real

private theorem fact296 : ¬(Cardinal.mk (TopologyByExample.ModifiedFort ℝ) < Cardinal.continuum) := by
  have h496 : (Cardinal.mk (TopologyByExample.ModifiedFort ℝ) = Cardinal.continuum) → (¬(Cardinal.mk (TopologyByExample.ModifiedFort ℝ) < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.ModifiedFort ℝ
    intro h1
    exact («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := X) (h1 := h1) : ¬(Cardinal.mk (TopologyByExample.ModifiedFort ℝ) < Cardinal.continuum))
  have h495 : ¬(Cardinal.mk (TopologyByExample.ModifiedFort ℝ) < Cardinal.continuum) := propLogic29 (Cardinal.mk (TopologyByExample.ModifiedFort ℝ) = Cardinal.continuum) (Cardinal.mk (TopologyByExample.ModifiedFort ℝ) < Cardinal.continuum) fact295 h496
  exact h495

private theorem fact297 : TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.ModifiedFort ℝ) := TopologyByExample.CoverGames.modified

private theorem fact298 : TopologyByExample.CoverGames.Wins .point .one .sequence (TopologyByExample.ModifiedFort ℝ) := by
  have h498 : (TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.ModifiedFort ℝ)) → (TopologyByExample.CoverGames.Wins .point .one .sequence (TopologyByExample.ModifiedFort ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ModifiedFort ℝ
    intro h1
    exact («conditional_rule.strategically-rothberger-implies-rothberger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .one .sequence (TopologyByExample.ModifiedFort ℝ))
  have h497 : TopologyByExample.CoverGames.Wins .point .one .sequence (TopologyByExample.ModifiedFort ℝ) := propLogic5 (TopologyByExample.CoverGames.Wins .point .one .sequence (TopologyByExample.ModifiedFort ℝ)) (TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.ModifiedFort ℝ)) fact297 h498
  exact h497

private theorem fact299 : ¬(∀ S : Set (Set (TopologyByExample.ModifiedFort ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ModifiedFort.not_countableChainCondition

private theorem fact300 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ModifiedFort ℝ)) := by
  have h501 : (TopologicalSpace.SeparableSpace (TopologyByExample.ModifiedFort ℝ)) → (∀ S : Set (Set (TopologyByExample.ModifiedFort ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.ModifiedFort ℝ
    intro h1
    let : TopologicalSpace.SeparableSpace (TopologyByExample.ModifiedFort ℝ) := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set (TopologyByExample.ModifiedFort ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h500 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ModifiedFort ℝ)) := propLogic11 (∀ S : Set (Set (TopologyByExample.ModifiedFort ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.ModifiedFort ℝ)) fact299 h501
  exact h500

private theorem fact301 : ¬(Countable (TopologyByExample.ModifiedFort ℝ)) := by
  have h502 : (Countable (TopologyByExample.ModifiedFort ℝ)) → (TopologicalSpace.SeparableSpace (TopologyByExample.ModifiedFort ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ModifiedFort ℝ
    intro h1
    let : Countable (TopologyByExample.ModifiedFort ℝ) := h1
    exact («conditional_rule.countable-implies-separable» (X := X) : TopologicalSpace.SeparableSpace (TopologyByExample.ModifiedFort ℝ))
  have h499 : ¬(Countable (TopologyByExample.ModifiedFort ℝ)) := propLogic3 (Countable (TopologyByExample.ModifiedFort ℝ)) (TopologicalSpace.SeparableSpace (TopologyByExample.ModifiedFort ℝ)) fact300 h502
  exact h499

private theorem fact302 : TopologyByExample.CoverGames.Wins .point .fin .two (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := TopologyByExample.Fortissimo.twoMarkov

private theorem fact303 : TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := by
  have h504 : TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.anticompactSpace))
  exact h504

private theorem fact304 : ¬(Countable (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) := by
  have h506 : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := TopologyByExample.FortissimoCardinalities.alephOne_uncountable
  let : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := h506
  have h505 : ¬(Countable (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) := (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    let h_uncountable := h506
    exact (TopologyByExample.Fortissimo.not_countable))
  exact h505

private theorem fact305 : ¬(SigmaCompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) := by
  have h507 : (TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) → (SigmaCompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) → (Countable (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne
    intro h1 h2
    let : TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := h1
    let : SigmaCompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := h2
    exact («conditional_rule.anticompact-sigma-compact-implies-countable» (X := X) : Countable (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))
  have h503 : ¬(SigmaCompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) := propLogic42 (TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) (Countable (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) (SigmaCompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) fact303 fact304 h507
  exact h503

private theorem fact306 : ¬(TopologyByExample.CompactTests.Hemicompact (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) := by
  have h509 : (TopologyByExample.CompactTests.Hemicompact (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) → (SigmaCompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne
    intro h1
    let : TopologyByExample.CompactTests.Hemicompact (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := h1
    exact («conditional_rule.hemicompact-implies-sigma-compact» (X := X) : SigmaCompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))
  have h508 : ¬(TopologyByExample.CompactTests.Hemicompact (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) := propLogic3 (TopologyByExample.CompactTests.Hemicompact (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) (SigmaCompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) fact305 h509
  exact h508

private theorem fact307 : ZeroDimensionalSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := by
  have h512 : ZeroDimensionalSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.zeroDimensionalSpace))
  exact h512

private theorem fact308 : CompletelyRegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := by
  have h513 : (ZeroDimensionalSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) → (CompletelyRegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne
    intro h1
    let : ZeroDimensionalSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))
  have h511 : CompletelyRegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := propLogic5 (CompletelyRegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) (ZeroDimensionalSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) fact307 h513
  exact h511

private theorem fact309 : RegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := by
  have h514 : (CompletelyRegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) → (RegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne
    intro h1
    let : CompletelyRegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))
  have h510 : RegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := propLogic0 (CompletelyRegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) (RegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) fact308 h514
  exact h510

private theorem fact310 : ¬(TopologyByExample.AsphericalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.CWManifolds.sphere_not_aspherical

private theorem fact311 : TopologicalSpace.MetrizableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.metrizableSpace

private theorem fact312 : T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h516 : (TopologicalSpace.MetrizableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) → (T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := by
    clear * -
    let X : Type _ := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
    intro h1
    let : TopologicalSpace.MetrizableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))
  have h515 : T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := propLogic0 (TopologicalSpace.MetrizableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) fact311 h516
  exact h515

private theorem fact313 : SimplyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.CWManifolds.sphere_simplyConnected

private theorem fact314 : ¬(IsEmpty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := by
  have h518 : (SimplyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) → (¬(IsEmpty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) := by
    clear * -
    let X : Type _ := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
    intro h1
    let : SimplyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h1
    exact («conditional_rule.simply-connected-implies-nonempty» (X := X) : ¬(IsEmpty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
  have h517 : ¬(IsEmpty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := propLogic30 (IsEmpty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (SimplyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) fact313 h518
  exact h517

private theorem fact315 : ¬(TopologyByExample.AdmitsHSpaceStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.CWComplexes.sphere_not_hSpace

private theorem fact316 : TopologyByExample.HasCofiniteTopology (CofiniteTopology ℕ) := by
  have h519 : TopologyByExample.HasCofiniteTopology (CofiniteTopology ℕ) := (by
    let X := ℕ
    exact (TopologyByExample.HasCofiniteTopology.canonical))
  exact h519

private theorem fact317 : Countable (CofiniteTopology ℕ) := by
  have h524 : Countable ℕ := inferInstance
  let : Countable ℕ := h524
  have h523 : Countable (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_countable := h524
    exact (TopologyByExample.CofiniteTopology.countable))
  exact h523

private theorem fact318 : T1Space (CofiniteTopology ℕ) := by
  have h525 : T1Space (CofiniteTopology ℕ) := (by
    let X := ℕ
    exact (inferInstance))
  exact h525

private theorem fact319 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) := by
  have h527 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h527
  have h526 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) := (by
    let X := ℕ
    let h_infinite := h527
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
  exact h526

private theorem fact320 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) := by
  have h528 : (Countable (CofiniteTopology ℕ)) → (T1Space (CofiniteTopology ℕ)) → (¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) → (TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    intro h1 h2 h3
    let : Countable (CofiniteTopology ℕ) := h1
    let : T1Space (CofiniteTopology ℕ) := h2
    exact («conditional_rule.countable-t1-second-category-implies-isolated-point» (X := X) (h3 := h3) : TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ))
  have h522 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) := propLogic26 (Countable (CofiniteTopology ℕ)) (TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) (¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) (T1Space (CofiniteTopology ℕ)) fact317 fact318 fact319 h528
  exact h522

private theorem condition321 : Nonempty (CofiniteTopology ℕ) := by
  have h530 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h530
  have h529 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h530
    exact (inferInstance))
  exact h529

private theorem fact322 : ¬(BaireSpace (CofiniteTopology ℕ)) := by
  have h531 : Nonempty (CofiniteTopology ℕ) := condition321
  have h532 : (BaireSpace (CofiniteTopology ℕ)) → (¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) := by
    clear * - h531
    let X : Type _ := CofiniteTopology ℕ
    let : Nonempty (CofiniteTopology ℕ) := h531
    intro h1
    let : BaireSpace (CofiniteTopology ℕ) := h1
    exact («conditional_rule.baire-nonempty-implies-second-category» (X := X) : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ)))
  have h521 : ¬(BaireSpace (CofiniteTopology ℕ)) := propLogic3 (BaireSpace (CofiniteTopology ℕ)) (¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) fact320 h532
  exact h521

private theorem fact323 : ¬(TopologyByExample.StronglyChoquetSpace (CofiniteTopology ℕ)) := by
  have h533 : (TopologyByExample.StronglyChoquetSpace (CofiniteTopology ℕ)) → (BaireSpace (CofiniteTopology ℕ)) := by
    clear * -
    let X : Type _ := CofiniteTopology ℕ
    intro h1
    let : TopologyByExample.StronglyChoquetSpace (CofiniteTopology ℕ) := h1
    exact («conditional_rule.strongly-choquet-implies-baire» (X := X) : BaireSpace (CofiniteTopology ℕ))
  have h520 : ¬(TopologyByExample.StronglyChoquetSpace (CofiniteTopology ℕ)) := propLogic11 (BaireSpace (CofiniteTopology ℕ)) (TopologyByExample.StronglyChoquetSpace (CofiniteTopology ℕ)) fact322 h533
  exact h520

private theorem fact324 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace

private theorem fact325 : ¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_torsion

private theorem fact326 : TopologyByExample.CountableEndomorphisms TopologyByExample.Kannan.Space := inferInstance

private theorem fact327 : ¬(Finite TopologyByExample.Kannan.Space) := TopologyByExample.Kannan.infinite_space

private theorem fact328 : T2Space TopologyByExample.Kannan.Space := inferInstance

private theorem fact329 : Countable TopologyByExample.Kannan.Space := by
  have h536 : (TopologyByExample.CountableEndomorphisms TopologyByExample.Kannan.Space) → (Countable TopologyByExample.Kannan.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Kannan.Space
    intro h1
    let : TopologyByExample.CountableEndomorphisms TopologyByExample.Kannan.Space := h1
    exact («conditional_rule.countable-endomorphisms-implies-countable» (X := X) : Countable TopologyByExample.Kannan.Space)
  have h535 : Countable TopologyByExample.Kannan.Space := propLogic5 (Countable TopologyByExample.Kannan.Space) (TopologyByExample.CountableEndomorphisms TopologyByExample.Kannan.Space) fact326 h536
  exact h535

private theorem fact330 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Kannan.Space := by
  have h540 : (TopologyByExample.CountableEndomorphisms TopologyByExample.Kannan.Space) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Kannan.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Kannan.Space
    intro h1
    let : TopologyByExample.CountableEndomorphisms TopologyByExample.Kannan.Space := h1
    exact («conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Kannan.Space)
  have h539 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Kannan.Space := propLogic0 (TopologyByExample.CountableEndomorphisms TopologyByExample.Kannan.Space) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Kannan.Space) fact326 h540
  exact h539

private theorem fact331 : ¬(BaireSpace TopologyByExample.Kannan.Space) := by
  have h541 : (Countable TopologyByExample.Kannan.Space) → (T2Space TopologyByExample.Kannan.Space) → (BaireSpace TopologyByExample.Kannan.Space) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Kannan.Space) → (Finite TopologyByExample.Kannan.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Kannan.Space
    intro h1 h2 h3 h4
    let : Countable TopologyByExample.Kannan.Space := h1
    let : T2Space TopologyByExample.Kannan.Space := h2
    let : BaireSpace TopologyByExample.Kannan.Space := h3
    let : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Kannan.Space := h4
    exact («conditional_rule.countable-t2-baire-countable-homeo-implies-finite» (X := X) : Finite TopologyByExample.Kannan.Space)
  have h538 : ¬(BaireSpace TopologyByExample.Kannan.Space) := propLogic43 (BaireSpace TopologyByExample.Kannan.Space) (Countable TopologyByExample.Kannan.Space) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Kannan.Space) (Finite TopologyByExample.Kannan.Space) (T2Space TopologyByExample.Kannan.Space) fact329 fact328 fact330 fact327 h541
  exact h538

private theorem fact332 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Kannan.Space) := by
  have h542 : (TopologyByExample.ScatteredSpace TopologyByExample.Kannan.Space) → (BaireSpace TopologyByExample.Kannan.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Kannan.Space
    intro h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.Kannan.Space := h1
    exact («conditional_rule.scattered-implies-baire» (X := X) : BaireSpace TopologyByExample.Kannan.Space)
  have h537 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Kannan.Space) := propLogic11 (BaireSpace TopologyByExample.Kannan.Space) (TopologyByExample.ScatteredSpace TopologyByExample.Kannan.Space) fact331 h542
  exact h537

private theorem fact333 : ¬(CompactSpace TopologyByExample.Kannan.Space) := by
  have h543 : (CompactSpace TopologyByExample.Kannan.Space) → (T2Space TopologyByExample.Kannan.Space) → (Countable TopologyByExample.Kannan.Space) → (TopologyByExample.ScatteredSpace TopologyByExample.Kannan.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Kannan.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Kannan.Space := h1
    let : T2Space TopologyByExample.Kannan.Space := h2
    let : Countable TopologyByExample.Kannan.Space := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace TopologyByExample.Kannan.Space)
  have h534 : ¬(CompactSpace TopologyByExample.Kannan.Space) := propLogic44 (CompactSpace TopologyByExample.Kannan.Space) (Countable TopologyByExample.Kannan.Space) (TopologyByExample.ScatteredSpace TopologyByExample.Kannan.Space) (T2Space TopologyByExample.Kannan.Space) fact328 fact329 fact332 h543
  exact h534

private theorem fact334 : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance

private theorem fact335 : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.RudinDowker.Space := by
  have h545 : (TopologyByExample.PSpace TopologyByExample.RudinDowker.Space) → (TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.RudinDowker.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinDowker.Space
    intro h1
    let : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := h1
    exact («conditional_rule.p-space-implies-basically-disconnected» (X := X) : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.RudinDowker.Space)
  have h544 : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.RudinDowker.Space := propLogic5 (TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.RudinDowker.Space) (TopologyByExample.PSpace TopologyByExample.RudinDowker.Space) fact334 h545
  exact h544

private theorem fact336 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance

private theorem fact337 : T2Space TopologyByExample.RudinDowker.Space := inferInstance

private theorem fact338 : NormalSpace TopologyByExample.RudinDowker.Space ∧ T2Space TopologyByExample.RudinDowker.Space := by
  have h548 : (NormalSpace TopologyByExample.RudinDowker.Space) → (T2Space TopologyByExample.RudinDowker.Space) → (NormalSpace TopologyByExample.RudinDowker.Space ∧ T2Space TopologyByExample.RudinDowker.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinDowker.Space
    intro h1 h2
    let : NormalSpace TopologyByExample.RudinDowker.Space := h1
    let : T2Space TopologyByExample.RudinDowker.Space := h2
    exact («conditional_rule.conditions-imply-normal-hausdorff» (X := X) : NormalSpace TopologyByExample.RudinDowker.Space ∧ T2Space TopologyByExample.RudinDowker.Space)
  have h547 : NormalSpace TopologyByExample.RudinDowker.Space ∧ T2Space TopologyByExample.RudinDowker.Space := propLogic1 (NormalSpace TopologyByExample.RudinDowker.Space) (NormalSpace TopologyByExample.RudinDowker.Space ∧ T2Space TopologyByExample.RudinDowker.Space) (T2Space TopologyByExample.RudinDowker.Space) fact336 fact337 h548
  exact h547

private theorem fact339 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace

private theorem fact340 : TopologyByExample.DowkerSpace (TopologyByExample.RudinDowker.Space) := by
  have h549 : (NormalSpace TopologyByExample.RudinDowker.Space ∧ T2Space TopologyByExample.RudinDowker.Space) → (¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space)) → (TopologyByExample.DowkerSpace (TopologyByExample.RudinDowker.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinDowker.Space
    intro h1 h2
    exact («conditional_rule.normal-hausdorff-not-countably-paracompact-implies-dowker» (X := X) (h1 := h1) (h2 := h2) : TopologyByExample.DowkerSpace (TopologyByExample.RudinDowker.Space))
  have h546 : TopologyByExample.DowkerSpace (TopologyByExample.RudinDowker.Space) := propLogic45 (TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) (TopologyByExample.DowkerSpace (TopologyByExample.RudinDowker.Space)) (NormalSpace TopologyByExample.RudinDowker.Space ∧ T2Space TopologyByExample.RudinDowker.Space) fact338 fact339 h549
  exact h546

private theorem fact341 : T1Space TopologyByExample.RudinDowker.Space := by
  have h552 : (T2Space TopologyByExample.RudinDowker.Space) → (T1Space TopologyByExample.RudinDowker.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinDowker.Space
    intro h1
    let : T2Space TopologyByExample.RudinDowker.Space := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.RudinDowker.Space)
  have h551 : T1Space TopologyByExample.RudinDowker.Space := propLogic5 (T1Space TopologyByExample.RudinDowker.Space) (T2Space TopologyByExample.RudinDowker.Space) fact337 h552
  exact h551

private theorem fact342 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space := by
  have h553 : (TopologyByExample.PSpace TopologyByExample.RudinDowker.Space) → (T1Space TopologyByExample.RudinDowker.Space) → (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinDowker.Space
    intro h1 h2
    let : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := h1
    let : T1Space TopologyByExample.RudinDowker.Space := h2
    exact («conditional_rule.p-space-sequentially-discrete» (X := X) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space)
  have h550 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space := propLogic1 (TopologyByExample.PSpace TopologyByExample.RudinDowker.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space) (T1Space TopologyByExample.RudinDowker.Space) fact334 fact341 h553
  exact h550

private theorem fact343 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.VanMill.Carrier := inferInstance

private theorem fact344 : SecondCountableTopology TopologyByExample.VanMill.Carrier := inferInstance

private theorem fact345 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Carrier) := TopologyByExample.VanMill.not_hasCountableDispersionSet

private theorem fact346 : ¬(Countable TopologyByExample.VanMill.Carrier) := by
  have h559 : (Countable TopologyByExample.VanMill.Carrier) → (TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1
    let : Countable TopologyByExample.VanMill.Carrier := h1
    exact («conditional_rule.countable-implies-countable-dispersion-set» (X := X) : TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Carrier)
  have h558 : ¬(Countable TopologyByExample.VanMill.Carrier) := propLogic3 (Countable TopologyByExample.VanMill.Carrier) (TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Carrier) fact345 h559
  exact h558

private theorem fact347 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.VanMill.Carrier) := by
  have h560 : (SecondCountableTopology TopologyByExample.VanMill.Carrier) → (TopologyByExample.ScatteredSpace TopologyByExample.VanMill.Carrier) → (Countable TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.VanMill.Carrier := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.VanMill.Carrier := h2
    exact («conditional_rule.scattered-second-countable-implies-countable» (X := X) : Countable TopologyByExample.VanMill.Carrier)
  have h557 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.VanMill.Carrier) := propLogic14 (Countable TopologyByExample.VanMill.Carrier) (TopologyByExample.ScatteredSpace TopologyByExample.VanMill.Carrier) (SecondCountableTopology TopologyByExample.VanMill.Carrier) fact344 fact346 h560
  exact h557

private theorem fact348 : ¬(DiscreteTopology TopologyByExample.VanMill.Carrier) := by
  have h561 : (DiscreteTopology TopologyByExample.VanMill.Carrier) → (TopologyByExample.ScatteredSpace TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1
    let : DiscreteTopology TopologyByExample.VanMill.Carrier := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace TopologyByExample.VanMill.Carrier)
  have h556 : ¬(DiscreteTopology TopologyByExample.VanMill.Carrier) := propLogic3 (DiscreteTopology TopologyByExample.VanMill.Carrier) (TopologyByExample.ScatteredSpace TopologyByExample.VanMill.Carrier) fact347 h561
  exact h556

private theorem fact349 : PreconnectedSpace TopologyByExample.VanMill.Carrier := by
  have h562 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.VanMill.Carrier) → (¬(PreconnectedSpace TopologyByExample.VanMill.Carrier)) → (DiscreteTopology TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.VanMill.Carrier := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology TopologyByExample.VanMill.Carrier)
  have h555 : PreconnectedSpace TopologyByExample.VanMill.Carrier := propLogic46 (PreconnectedSpace TopologyByExample.VanMill.Carrier) (DiscreteTopology TopologyByExample.VanMill.Carrier) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.VanMill.Carrier) fact343 fact348 h562
  exact h555

private theorem fact350 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.VanMill.Carrier := inferInstance

private theorem fact351 : CompletelyRegularSpace TopologyByExample.VanMill.Carrier := by
  have h567 : (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.VanMill.Carrier) → (CompletelyRegularSpace TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.VanMill.Carrier := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.VanMill.Carrier)
  have h566 : CompletelyRegularSpace TopologyByExample.VanMill.Carrier := propLogic0 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.VanMill.Carrier) (CompletelyRegularSpace TopologyByExample.VanMill.Carrier) fact350 h567
  exact h566

private theorem fact352 : RegularSpace TopologyByExample.VanMill.Carrier := by
  have h568 : (CompletelyRegularSpace TopologyByExample.VanMill.Carrier) → (RegularSpace TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1
    let : CompletelyRegularSpace TopologyByExample.VanMill.Carrier := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace TopologyByExample.VanMill.Carrier)
  have h565 : RegularSpace TopologyByExample.VanMill.Carrier := propLogic0 (CompletelyRegularSpace TopologyByExample.VanMill.Carrier) (RegularSpace TopologyByExample.VanMill.Carrier) fact351 h568
  exact h565

private theorem fact353 : LindelofSpace TopologyByExample.VanMill.Carrier := by
  have h570 : (SecondCountableTopology TopologyByExample.VanMill.Carrier) → (LindelofSpace TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1
    let : SecondCountableTopology TopologyByExample.VanMill.Carrier := h1
    exact («conditional_rule.second-countable-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.VanMill.Carrier)
  have h569 : LindelofSpace TopologyByExample.VanMill.Carrier := propLogic5 (LindelofSpace TopologyByExample.VanMill.Carrier) (SecondCountableTopology TopologyByExample.VanMill.Carrier) fact344 h570
  exact h569

private theorem fact354 : NormalSpace TopologyByExample.VanMill.Carrier := by
  have h571 : (RegularSpace TopologyByExample.VanMill.Carrier) → (LindelofSpace TopologyByExample.VanMill.Carrier) → (NormalSpace TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1 h2
    let : RegularSpace TopologyByExample.VanMill.Carrier := h1
    let : LindelofSpace TopologyByExample.VanMill.Carrier := h2
    exact («conditional_rule.regular-lindelof-implies-normal» (X := X) : NormalSpace TopologyByExample.VanMill.Carrier)
  have h564 : NormalSpace TopologyByExample.VanMill.Carrier := propLogic17 (LindelofSpace TopologyByExample.VanMill.Carrier) (NormalSpace TopologyByExample.VanMill.Carrier) (RegularSpace TopologyByExample.VanMill.Carrier) fact352 fact353 h571
  exact h564

private theorem fact355 : TopologyByExample.PunctiformSpace TopologyByExample.VanMill.Carrier := inferInstance

private theorem fact356 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.VanMill.Carrier := by
  have h575 : (TopologyByExample.PunctiformSpace TopologyByExample.VanMill.Carrier) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1
    let : TopologyByExample.PunctiformSpace TopologyByExample.VanMill.Carrier := h1
    exact («conditional_rule.punctiform-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.VanMill.Carrier)
  have h574 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.VanMill.Carrier := propLogic0 (TopologyByExample.PunctiformSpace TopologyByExample.VanMill.Carrier) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.VanMill.Carrier) fact355 h575
  exact h574

private theorem fact357 : ¬(Subsingleton TopologyByExample.VanMill.Carrier) := by
  have h577 : (Subsingleton TopologyByExample.VanMill.Carrier) → (TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1
    let : Subsingleton TopologyByExample.VanMill.Carrier := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.has-countable-dispersion-set.True» (X := X) : TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Carrier)
  have h576 : ¬(Subsingleton TopologyByExample.VanMill.Carrier) := propLogic11 (TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Carrier) (Subsingleton TopologyByExample.VanMill.Carrier) fact345 h577
  exact h576

private theorem fact358 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.VanMill.Carrier) := by
  have h578 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.VanMill.Carrier) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.VanMill.Carrier) → (Subsingleton TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.VanMill.Carrier := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.VanMill.Carrier := h2
    exact («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.VanMill.Carrier)
  have h573 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.VanMill.Carrier) := propLogic47 (TopologyByExample.PathPreconnectedSpace TopologyByExample.VanMill.Carrier) (Subsingleton TopologyByExample.VanMill.Carrier) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.VanMill.Carrier) fact356 fact357 h578
  exact h573

private theorem fact359 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.VanMill.Carrier) := by
  have h579 : (TopologyByExample.UltraconnectedSpace TopologyByExample.VanMill.Carrier) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.VanMill.Carrier := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.VanMill.Carrier)
  have h572 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.VanMill.Carrier) := propLogic11 (TopologyByExample.PathPreconnectedSpace TopologyByExample.VanMill.Carrier) (TopologyByExample.UltraconnectedSpace TopologyByExample.VanMill.Carrier) fact358 h579
  exact h572

private theorem fact360 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.VanMill.Carrier) := by
  have h580 : (NormalSpace TopologyByExample.VanMill.Carrier) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.VanMill.Carrier) → (TopologyByExample.UltraconnectedSpace TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1 h2
    let : NormalSpace TopologyByExample.VanMill.Carrier := h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.VanMill.Carrier := h2
    exact («conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace TopologyByExample.VanMill.Carrier)
  have h563 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.VanMill.Carrier) := propLogic24 (NormalSpace TopologyByExample.VanMill.Carrier) (TopologyByExample.StronglyConnectedSpace TopologyByExample.VanMill.Carrier) (TopologyByExample.UltraconnectedSpace TopologyByExample.VanMill.Carrier) fact354 fact359 h580
  exact h563

private theorem fact361 : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.VanMill.Carrier) := by
  have h581 : (PreconnectedSpace TopologyByExample.VanMill.Carrier) → (TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.VanMill.Carrier) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.VanMill.Carrier := h1
    exact («conditional_rule.connected-rothberger-implies-strongly-connected» (X := X) (h2 := h2) : TopologyByExample.StronglyConnectedSpace TopologyByExample.VanMill.Carrier)
  have h554 : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.VanMill.Carrier) := propLogic24 (PreconnectedSpace TopologyByExample.VanMill.Carrier) (TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.VanMill.Carrier) (TopologyByExample.StronglyConnectedSpace TopologyByExample.VanMill.Carrier) fact349 fact360 h581
  exact h554

private theorem fact362 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.VanMill.Carrier := by
  have h584 : (SecondCountableTopology TopologyByExample.VanMill.Carrier) → (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1
    let : SecondCountableTopology TopologyByExample.VanMill.Carrier := h1
    exact («conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := X) : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.VanMill.Carrier)
  have h583 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.VanMill.Carrier := propLogic0 (SecondCountableTopology TopologyByExample.VanMill.Carrier) (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.VanMill.Carrier) fact344 h584
  exact h583

private theorem fact363 : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.VanMill.Carrier := by
  have h585 : (RegularSpace TopologyByExample.VanMill.Carrier) → (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.VanMill.Carrier) → (TopologicalSpace.PseudoMetrizableSpace TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1 h2
    let : RegularSpace TopologyByExample.VanMill.Carrier := h1
    let : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.VanMill.Carrier := h2
    exact («conditional_rule.regular-sigma-locally-finite-base-implies-pseudometrizable» (X := X) : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.VanMill.Carrier)
  have h582 : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.VanMill.Carrier := propLogic2 (TopologicalSpace.PseudoMetrizableSpace TopologyByExample.VanMill.Carrier) (RegularSpace TopologyByExample.VanMill.Carrier) (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.VanMill.Carrier) fact352 fact362 h585
  exact h582

private theorem fact364 : T1Space TopologyByExample.VanMill.Carrier := by
  have h589 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.VanMill.Carrier) → (T1Space TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.VanMill.Carrier := h1
    exact («conditional_rule.totally-path-disconnected-implies-t1» (X := X) : T1Space TopologyByExample.VanMill.Carrier)
  have h588 : T1Space TopologyByExample.VanMill.Carrier := propLogic5 (T1Space TopologyByExample.VanMill.Carrier) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.VanMill.Carrier) fact356 h589
  exact h588

private theorem fact365 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.VanMill.Carrier) := by
  have h592 : (TopologyByExample.EmbeddableInRealLine TopologyByExample.VanMill.Carrier) → (TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1
    let : TopologyByExample.EmbeddableInRealLine TopologyByExample.VanMill.Carrier := h1
    exact («conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := X) : TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Carrier)
  have h591 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.VanMill.Carrier) := propLogic3 (TopologyByExample.EmbeddableInRealLine TopologyByExample.VanMill.Carrier) (TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Carrier) fact345 h592
  exact h591

private theorem fact366 : ¬(ZeroDimensionalSpace TopologyByExample.VanMill.Carrier) := by
  have h593 : (ZeroDimensionalSpace TopologyByExample.VanMill.Carrier) → (SecondCountableTopology TopologyByExample.VanMill.Carrier) → (T1Space TopologyByExample.VanMill.Carrier) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1 h2 h3
    let : ZeroDimensionalSpace TopologyByExample.VanMill.Carrier := h1
    let : SecondCountableTopology TopologyByExample.VanMill.Carrier := h2
    let : T1Space TopologyByExample.VanMill.Carrier := h3
    exact («conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := X) : TopologyByExample.EmbeddableInRealLine TopologyByExample.VanMill.Carrier)
  have h590 : ¬(ZeroDimensionalSpace TopologyByExample.VanMill.Carrier) := propLogic41 (TopologyByExample.EmbeddableInRealLine TopologyByExample.VanMill.Carrier) (SecondCountableTopology TopologyByExample.VanMill.Carrier) (T1Space TopologyByExample.VanMill.Carrier) (ZeroDimensionalSpace TopologyByExample.VanMill.Carrier) fact344 fact364 fact365 h593
  exact h590

private theorem fact367 : ¬(SigmaCompactSpace TopologyByExample.VanMill.Carrier) := by
  have h594 : (SigmaCompactSpace TopologyByExample.VanMill.Carrier) → (RegularSpace TopologyByExample.VanMill.Carrier) → (T1Space TopologyByExample.VanMill.Carrier) → (TopologyByExample.PunctiformSpace TopologyByExample.VanMill.Carrier) → (ZeroDimensionalSpace TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1 h2 h3 h4
    let : SigmaCompactSpace TopologyByExample.VanMill.Carrier := h1
    let : RegularSpace TopologyByExample.VanMill.Carrier := h2
    let : T1Space TopologyByExample.VanMill.Carrier := h3
    let : TopologyByExample.PunctiformSpace TopologyByExample.VanMill.Carrier := h4
    exact («conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.VanMill.Carrier)
  have h587 : ¬(SigmaCompactSpace TopologyByExample.VanMill.Carrier) := propLogic48 (TopologyByExample.PunctiformSpace TopologyByExample.VanMill.Carrier) (RegularSpace TopologyByExample.VanMill.Carrier) (SigmaCompactSpace TopologyByExample.VanMill.Carrier) (T1Space TopologyByExample.VanMill.Carrier) (ZeroDimensionalSpace TopologyByExample.VanMill.Carrier) fact352 fact364 fact355 fact366 h594
  exact h587

private theorem fact368 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.VanMill.Carrier) := by
  have h595 : (TopologyByExample.CompactTests.Hemicompact TopologyByExample.VanMill.Carrier) → (SigmaCompactSpace TopologyByExample.VanMill.Carrier) := by
    clear * -
    let X : Type _ := TopologyByExample.VanMill.Carrier
    intro h1
    let : TopologyByExample.CompactTests.Hemicompact TopologyByExample.VanMill.Carrier := h1
    exact («conditional_rule.hemicompact-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.VanMill.Carrier)
  have h586 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.VanMill.Carrier) := propLogic3 (TopologyByExample.CompactTests.Hemicompact TopologyByExample.VanMill.Carrier) (SigmaCompactSpace TopologyByExample.VanMill.Carrier) fact367 h595
  exact h586

private theorem fact369 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.sequentiallyDiscreteSpace

private theorem fact370 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoWeakPPointDeletion := by
  have h599 : (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoWeakPPointDeletion) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoWeakPPointDeletion) := by
    clear * -
    let X : Type _ := TopologyByExample.CoWeakPPointDeletion
    intro h1
    let : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoWeakPPointDeletion := h1
    exact («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoWeakPPointDeletion)
  have h598 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoWeakPPointDeletion := propLogic0 (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoWeakPPointDeletion) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoWeakPPointDeletion) fact369 h599
  exact h598

private theorem fact371 : T1Space TopologyByExample.CoWeakPPointDeletion := by
  have h600 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoWeakPPointDeletion) → (T1Space TopologyByExample.CoWeakPPointDeletion) := by
    clear * -
    let X : Type _ := TopologyByExample.CoWeakPPointDeletion
    intro h1
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoWeakPPointDeletion := h1
    exact («conditional_rule.totally-path-disconnected-implies-t1» (X := X) : T1Space TopologyByExample.CoWeakPPointDeletion)
  have h597 : T1Space TopologyByExample.CoWeakPPointDeletion := propLogic5 (T1Space TopologyByExample.CoWeakPPointDeletion) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoWeakPPointDeletion) fact370 h600
  exact h597

private theorem fact372 : TopologyByExample.CoherentSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.coherentSpace

private theorem fact373 : LocallyCompactSpace TopologyByExample.CoWeakPPointDeletion := TopologyByExample.CoWeakPPointDeletion.locallyCompactSpace

private theorem fact374 : ¬(TopologyByExample.KCSpace TopologyByExample.CoWeakPPointDeletion) := TopologyByExample.CoWeakPPointDeletion.not_kcSpace

private theorem fact375 : ¬(T2Space TopologyByExample.CoWeakPPointDeletion) := by
  have h602 : (T2Space TopologyByExample.CoWeakPPointDeletion) → (TopologyByExample.KCSpace TopologyByExample.CoWeakPPointDeletion) := by
    clear * -
    let X : Type _ := TopologyByExample.CoWeakPPointDeletion
    intro h1
    let : T2Space TopologyByExample.CoWeakPPointDeletion := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace TopologyByExample.CoWeakPPointDeletion)
  have h601 : ¬(T2Space TopologyByExample.CoWeakPPointDeletion) := propLogic11 (TopologyByExample.KCSpace TopologyByExample.CoWeakPPointDeletion) (T2Space TopologyByExample.CoWeakPPointDeletion) fact374 h602
  exact h601

private theorem fact376 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CoWeakPPointDeletion) := by
  have h603 : (T1Space TopologyByExample.CoWeakPPointDeletion) → (TopologyByExample.WellFilteredSpace TopologyByExample.CoWeakPPointDeletion) → (TopologyByExample.CoherentSpace TopologyByExample.CoWeakPPointDeletion) → (LocallyCompactSpace TopologyByExample.CoWeakPPointDeletion) → (T2Space TopologyByExample.CoWeakPPointDeletion) := by
    clear * -
    let X : Type _ := TopologyByExample.CoWeakPPointDeletion
    intro h1 h2 h3 h4
    let : T1Space TopologyByExample.CoWeakPPointDeletion := h1
    let : TopologyByExample.WellFilteredSpace TopologyByExample.CoWeakPPointDeletion := h2
    let : TopologyByExample.CoherentSpace TopologyByExample.CoWeakPPointDeletion := h3
    let : LocallyCompactSpace TopologyByExample.CoWeakPPointDeletion := h4
    exact («conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := X) : T2Space TopologyByExample.CoWeakPPointDeletion)
  have h596 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CoWeakPPointDeletion) := propLogic49 (TopologyByExample.CoherentSpace TopologyByExample.CoWeakPPointDeletion) (LocallyCompactSpace TopologyByExample.CoWeakPPointDeletion) (T1Space TopologyByExample.CoWeakPPointDeletion) (T2Space TopologyByExample.CoWeakPPointDeletion) (TopologyByExample.WellFilteredSpace TopologyByExample.CoWeakPPointDeletion) fact371 fact372 fact373 fact375 h603
  exact h596

private theorem fact377 : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.locallyInjectivelyPathConnectedSpace

private theorem fact378 : T2Space TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.t2Space

private theorem fact379 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DoubleOriginPlane := by
  have h605 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.DoubleOriginPlane) → (T2Space TopologyByExample.DoubleOriginPlane) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DoubleOriginPlane) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubleOriginPlane
    intro h1 h2
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.DoubleOriginPlane := h1
    let : T2Space TopologyByExample.DoubleOriginPlane := h2
    exact («conditional_rule.locally-arc-connected-t2-implies-locally-embedded-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DoubleOriginPlane)
  have h604 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DoubleOriginPlane := propLogic1 (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.DoubleOriginPlane) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DoubleOriginPlane) (T2Space TopologyByExample.DoubleOriginPlane) fact377 fact378 h605
  exact h604

private theorem fact380 : ¬(T25Space TopologyByExample.DoubleOriginPlane) := TopologyByExample.DoubleOriginPlane.not_t25Space

private theorem fact381 : ¬(Cardinal.mk TopologyByExample.KnasterBingHBouquet ≤ 2 ^ Cardinal.continuum) := TopologyByExample.Theorems.T1BiconnectedBingMainClosures.KnasterBingHBouquet.not_cardinality_atMost

private theorem fact382 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.hasDispersionPoint

private theorem fact383 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace

private theorem fact384 : ¬(TopologyByExample.CompactTests.KOneHausdorff (OnePoint TopologyByExample.ArensFort)) := by
  have h607 : (TopologyByExample.CompactTests.KOneHausdorff (OnePoint TopologyByExample.ArensFort)) → (TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.ArensFort
    intro h1
    let : TopologyByExample.CompactTests.KOneHausdorff (OnePoint TopologyByExample.ArensFort) := h1
    exact («conditional_rule.k1-hausdorff-implies-kc-space» (X := X) : TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort))
  have h606 : ¬(TopologyByExample.CompactTests.KOneHausdorff (OnePoint TopologyByExample.ArensFort)) := propLogic3 (TopologyByExample.CompactTests.KOneHausdorff (OnePoint TopologyByExample.ArensFort)) (TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) fact383 h607
  exact h606

private theorem fact385 : TopologyByExample.CompactTests.KTwoHausdorff (OnePoint TopologyByExample.ArensFort) := TopologyByExample.CompactTests.arens_k2h

private theorem fact386 : PreirreducibleSpace TopologyByExample.PowerNatScottSpace := TopologyByExample.PowerNatScottSpace.preirreducibleSpace

private theorem fact387 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_noetherianSpace

private theorem fact388 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.PowerNatScottSpace) := by
  have h609 : (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.PowerNatScottSpace) → (PreirreducibleSpace TopologyByExample.PowerNatScottSpace) → (TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerNatScottSpace
    intro h1 h2
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.PowerNatScottSpace := h1
    let : PreirreducibleSpace TopologyByExample.PowerNatScottSpace := h2
    exact («conditional_rule.hereditarily-paracompact-hyperconnected-implies-noetherian» (X := X) : TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace)
  have h608 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.PowerNatScottSpace) := propLogic10 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.PowerNatScottSpace) (PreirreducibleSpace TopologyByExample.PowerNatScottSpace) (TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace) fact386 fact387 h609
  exact h608

private theorem fact389 : CompactSpace TopologyByExample.PowerNatScottSpace := inferInstance

private theorem fact390 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance

private theorem fact391 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace := by
  have h613 : (TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace) → (TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerNatScottSpace
    intro h1
    let : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := h1
    exact («conditional_rule.b-space-implies-c-space» (X := X) : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace)
  have h612 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace := propLogic0 (TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace) (TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace) fact390 h613
  exact h612

private theorem fact392 : TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace := inferInstance

private theorem fact393 : TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace := by
  have h614 : (TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace) → (TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace) → (TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerNatScottSpace
    intro h1 h2
    let : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace := h1
    let : TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace := h2
    exact («conditional_rule.c-space-d-space-implies-sober» (X := X) : TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace)
  have h611 : TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace := propLogic6 (TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace) (TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace) (TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace) fact391 fact392 h614
  exact h611

private theorem fact394 : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := inferInstance

private theorem fact395 : PrespectralSpace TopologyByExample.PowerNatScottSpace := by
  have h616 : (TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace) → (PrespectralSpace TopologyByExample.PowerNatScottSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerNatScottSpace
    intro h1
    let : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := h1
    exact («conditional_rule.b-space-implies-compact-open-basis» (X := X) : PrespectralSpace TopologyByExample.PowerNatScottSpace)
  have h615 : PrespectralSpace TopologyByExample.PowerNatScottSpace := propLogic0 (TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace) (PrespectralSpace TopologyByExample.PowerNatScottSpace) fact390 h616
  exact h615

private theorem fact396 : SpectralSpace TopologyByExample.PowerNatScottSpace := by
  have h617 : (CompactSpace TopologyByExample.PowerNatScottSpace) → (TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace) → (TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace) → (PrespectralSpace TopologyByExample.PowerNatScottSpace) → (SpectralSpace TopologyByExample.PowerNatScottSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerNatScottSpace
    intro h1 h2 h3 h4
    let : CompactSpace TopologyByExample.PowerNatScottSpace := h1
    let : TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace := h2
    let : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := h3
    let : PrespectralSpace TopologyByExample.PowerNatScottSpace := h4
    exact («conditional_rule.compact-sober-coherent-compact-open-basis-implies-spectral» (X := X) : SpectralSpace TopologyByExample.PowerNatScottSpace)
  have h610 : SpectralSpace TopologyByExample.PowerNatScottSpace := propLogic50 (TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace) (CompactSpace TopologyByExample.PowerNatScottSpace) (PrespectralSpace TopologyByExample.PowerNatScottSpace) (TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace) (SpectralSpace TopologyByExample.PowerNatScottSpace) fact389 fact393 fact394 fact395 h617
  exact h610

private theorem fact397 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RigidTreeLayer.X := TopologyByExample.RigidTreeLayer.sequentiallyDiscrete

private theorem fact398 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.RigidTreeLayer.X)) := fun h => h TopologyByExample.RigidTreeLayer.meagre

private theorem condition399 : Nonempty TopologyByExample.RigidTreeLayer.X := by
  have h620 : Nonempty TopologyByExample.RigidTreeLayer.X := inferInstance
  exact h620

private theorem fact400 : ¬(BaireSpace TopologyByExample.RigidTreeLayer.X) := by
  have h621 : Nonempty TopologyByExample.RigidTreeLayer.X := condition399
  have h622 : (BaireSpace TopologyByExample.RigidTreeLayer.X) → (¬ IsMeagre (Set.univ : Set TopologyByExample.RigidTreeLayer.X)) := by
    clear * - h621
    let X : Type _ := TopologyByExample.RigidTreeLayer.X
    let : Nonempty TopologyByExample.RigidTreeLayer.X := h621
    intro h1
    let : BaireSpace TopologyByExample.RigidTreeLayer.X := h1
    exact («conditional_rule.baire-nonempty-implies-second-category» (X := X) : ¬ IsMeagre (Set.univ : Set TopologyByExample.RigidTreeLayer.X))
  have h619 : ¬(BaireSpace TopologyByExample.RigidTreeLayer.X) := propLogic3 (BaireSpace TopologyByExample.RigidTreeLayer.X) (¬ IsMeagre (Set.univ : Set TopologyByExample.RigidTreeLayer.X)) fact398 h622
  exact h619

private theorem fact401 : ¬(TopologyByExample.StronglyChoquetSpace TopologyByExample.RigidTreeLayer.X) := by
  have h623 : (TopologyByExample.StronglyChoquetSpace TopologyByExample.RigidTreeLayer.X) → (BaireSpace TopologyByExample.RigidTreeLayer.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeLayer.X
    intro h1
    let : TopologyByExample.StronglyChoquetSpace TopologyByExample.RigidTreeLayer.X := h1
    exact («conditional_rule.strongly-choquet-implies-baire» (X := X) : BaireSpace TopologyByExample.RigidTreeLayer.X)
  have h618 : ¬(TopologyByExample.StronglyChoquetSpace TopologyByExample.RigidTreeLayer.X) := propLogic11 (BaireSpace TopologyByExample.RigidTreeLayer.X) (TopologyByExample.StronglyChoquetSpace TopologyByExample.RigidTreeLayer.X) fact400 h623
  exact h618

private theorem fact402 : TopologyByExample.BiconnectedSpace TopologyByExample.UniformUltrafilterOmegaOne := TopologyByExample.UniformUltrafilterOmegaOne.biconnectedSpace

private theorem fact403 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.UniformUltrafilterOmegaOne) := TopologyByExample.UniformUltrafilterOmegaOne.not_hasCountableDispersionSet

/-- `rationals` realizes `admits-topological-group-structure countable`. -/
theorem face0013 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧ (Countable X) := by
  exact ⟨(ℚ), inferInstance, fact0, fact1⟩
assert_standard_axioms face0013

/-- `rationals` realizes `aleph-space omega-rothberger`. -/
theorem face0021 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence ℚ := Classical.byContradiction (fun hx ↦ (@k3_1 (ℚ) inferInstance fact1 hx))
  exact ⟨(ℚ), inferInstance, fact8, d0⟩
assert_standard_axioms face0021

/-- `rationals` realizes `aleph-space ~arc-connected`. -/
theorem face0024 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∧ (¬(TopologyByExample.InjectivelyPathConnectedSpace X)) := by
  exact ⟨(ℚ), inferInstance, fact8, fact11⟩
assert_standard_axioms face0024

/-- `rationals` realizes `aleph-zero-space ~locally-arc-connected`. -/
theorem face0033 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ∧ (¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) := by
  exact ⟨(ℚ), inferInstance, fact15, fact18⟩
assert_standard_axioms face0033

/-- `rationals` realizes `aleph-zero-space ~polish`. -/
theorem face0034 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ∧ (¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)) := by
  exact ⟨(ℚ), inferInstance, fact15, fact22⟩
assert_standard_axioms face0034

/-- `rationals` realizes `cardinality-less-than-c ~f-space`. -/
theorem face0216 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X < Cardinal.continuum) ∧ (¬(TopologyByExample.FSpace X)) := by
  exact ⟨(ℚ), inferInstance, fact16, fact27⟩
assert_standard_axioms face0216

/-- `rationals` realizes `cardinality-less-than-c ~pseudocompact`. -/
theorem face0217 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X < Cardinal.continuum) ∧ (¬(TopologyByExample.PseudocompactSpace X)) := by
  exact ⟨(ℚ), inferInstance, fact16, fact33⟩
assert_standard_axioms face0217

/-- `rationals` realizes `cgwh ultraparacompact`. -/
theorem face0229 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact39, fact41⟩
assert_standard_axioms face0229

/-- `rationals` realizes `closed-retracts ultraparacompact`. -/
theorem face0246 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ClosedRetracts X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact42, fact41⟩
assert_standard_axioms face0246

/-- `rationals` realizes `countable pseudoradial`. -/
theorem face0320 : ∃ (X : Type) (_ : TopologicalSpace X), (Countable X) ∧ (TopologyByExample.RadialMore.Pseudo X) := by
  exact ⟨(ℚ), inferInstance, fact1, fact43⟩
assert_standard_axioms face0320

/-- `rationals` realizes `countable zero-dimensional`. -/
theorem face0321 : ∃ (X : Type) (_ : TopologicalSpace X), (Countable X) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(ℚ), inferInstance, fact1, fact40⟩
assert_standard_axioms face0321

/-- `rationals` realizes `countable-k-network linearly-orderable`. -/
theorem face0343 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableKNetwork X) ∧ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) := by
  exact ⟨(ℚ), inferInstance, fact14, fact45⟩
assert_standard_axioms face0343

/-- `rationals` realizes `countable-network linearly-orderable`. -/
theorem face0348 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableNetwork X) ∧ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) := by
  exact ⟨(ℚ), inferInstance, fact46, fact45⟩
assert_standard_axioms face0348

/-- `rationals` realizes `countable-network totally-disconnected`. -/
theorem face0350 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableNetwork X) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(ℚ), inferInstance, fact46, fact50⟩
assert_standard_axioms face0350

/-- `rationals` realizes `countably-infinite kc-space`. -/
theorem face0407 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph0) ∧ (TopologyByExample.KCSpace X) := by
  exact ⟨(ℚ), inferInstance, fact53, fact37⟩
assert_standard_axioms face0407

/-- `rationals` realizes `countably-infinite locally-hausdorff`. -/
theorem face0408 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph0) ∧ (TopologyByExample.LocallyHausdorffSpace X) := by
  exact ⟨(ℚ), inferInstance, fact53, fact54⟩
assert_standard_axioms face0408

/-- `rationals` realizes `countably-infinite punctiform`. -/
theorem face0409 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph0) ∧ (TopologyByExample.PunctiformSpace X) := by
  exact ⟨(ℚ), inferInstance, fact53, fact55⟩
assert_standard_axioms face0409

/-- `rationals` realizes `countably-infinite ~strongly-connected`. -/
theorem face0411 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph0) ∧ (¬(TopologyByExample.StronglyConnectedSpace X)) := by
  exact ⟨(ℚ), inferInstance, fact53, fact57⟩
assert_standard_axioms face0411

/-- `rationals` realizes `dieudonne-complete ~k-menger`. -/
theorem face0436 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DieudonneCompleteSpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) := by
  exact ⟨(ℚ), inferInstance, fact60, rationals_not_k_menger⟩
assert_standard_axioms face0436

/-- `rationals` realizes `dieudonne-complete ~locally-relatively-compact`. -/
theorem face0437 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DieudonneCompleteSpace X) ∧ (¬(TopologyByExample.LocallyRelativelyCompactSpace X)) := by
  exact ⟨(ℚ), inferInstance, fact60, fact61⟩
assert_standard_axioms face0437

/-- `rationals` realizes `dieudonne-complete ~locally-simply-connected`. -/
theorem face0438 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DieudonneCompleteSpace X) ∧ (¬(TopologyByExample.LocalHomotopy.LocalSimple (X))) := by
  exact ⟨(ℚ), inferInstance, fact60, fact64⟩
assert_standard_axioms face0438

/-- `rationals` realizes `dieudonne-complete ~omega-bounded`. -/
theorem face0439 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DieudonneCompleteSpace X) ∧ (¬(∀ s : Set X, s.Countable → IsCompact (closure s))) := by
  exact ⟨(ℚ), inferInstance, fact60, fact66⟩
assert_standard_axioms face0439

/-- `rationals` realizes `embeddable-in-euclidean-space markov-rothberger`. -/
theorem face0465 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EuclideanEmbeddable X) ∧ (TopologyByExample.CoverGames.Wins .point .one .current X) := by
  exact ⟨(ℚ), inferInstance, fact68, fact69⟩
assert_standard_axioms face0465

/-- `rationals` realizes `embeddable-in-euclidean-space ultraparacompact`. -/
theorem face0466 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EuclideanEmbeddable X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact68, fact41⟩
assert_standard_axioms face0466

/-- `rationals` realizes `embeddable-in-euclidean-space ~sigma-locally-compact`. -/
theorem face0468 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EuclideanEmbeddable X) ∧ (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)) := by
  exact ⟨(ℚ), inferInstance, fact68, fact70⟩
assert_standard_axioms face0468

/-- `rationals` realizes `embeddable-in-real-line nowhere-locally-compact`. -/
theorem face0471 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EmbeddableInRealLine X) ∧ (TopologyByExample.NowhereLocallyCompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact67, fact73⟩
assert_standard_axioms face0471

/-- `rationals` realizes `embeddable-in-real-line ~k-menger`. -/
theorem face0474 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EmbeddableInRealLine X) ∧ (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) := by
  exact ⟨(ℚ), inferInstance, fact67, rationals_not_k_menger⟩
assert_standard_axioms face0474

/-- `rationals` realizes `finitely-many-orbits ~k-menger`. -/
theorem face0519 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FinitelyManyOrbitsSpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) := by
  exact ⟨(ℚ), inferInstance, fact74, rationals_not_k_menger⟩
assert_standard_axioms face0519

/-- `rationals` realizes `fully-normal ultraparacompact`. -/
theorem face0536 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact78, fact41⟩
assert_standard_axioms face0536

/-- `rationals` realizes `gdelta-diagonal ultraparacompact`. -/
theorem face0541 : ∃ (X : Type) (_ : TopologicalSpace X), (IsGδ (Set.diagonal X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact79, fact41⟩
assert_standard_axioms face0541

/-- `rationals` realizes `gdelta-points strategically-rothberger`. -/
theorem face0544 : ∃ (X : Type) (_ : TopologicalSpace X), (∀ x : X, IsGδ ({x} : Set X)) ∧ (TopologyByExample.CoverGames.Wins .point .one .history X) := by
  exact ⟨(ℚ), inferInstance, fact80, fact81⟩
assert_standard_axioms face0544

/-- `rationals` realizes `gdelta-space ultraparacompact`. -/
theorem face0550 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.GDeltaSpace X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact82, fact41⟩
assert_standard_axioms face0550

/-- `rationals` realizes `hereditarily-collectionwise-normal ~locally-contractible`. -/
theorem face0594 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) ∧ (¬(TopologyByExample.LocalHomotopy.LocalContractible (X))) := by
  exact ⟨(ℚ), inferInstance, fact84, fact85⟩
assert_standard_axioms face0594

/-- `rationals` realizes `hereditarily-separable ~lc-one`. -/
theorem face0605 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HereditarilySeparableSpace X) ∧ (¬(TopologyByExample.LocalHomotopy.LCOne (X))) := by
  exact ⟨(ℚ), inferInstance, fact86, fact63⟩
assert_standard_axioms face0605

/-- `rationals` realizes `k1-hausdorff ~strongly-choquet`. -/
theorem face0702 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOneHausdorff X) ∧ (¬(TopologyByExample.StronglyChoquetSpace X)) := by
  exact ⟨(ℚ), inferInstance, fact87, fact90⟩
assert_standard_axioms face0702

/-- `rationals` realizes `locally-metrizable omega-rothberger`. -/
theorem face0786 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyMetrizableSpace X) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence ℚ := Classical.byContradiction (fun hx ↦ (@k3_1 (ℚ) inferInstance fact1 hx))
  exact ⟨(ℚ), inferInstance, fact91, d0⟩
assert_standard_axioms face0786

/-- `rationals` realizes `locally-metrizable ultraparacompact`. -/
theorem face0787 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyMetrizableSpace X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact91, fact41⟩
assert_standard_axioms face0787

/-- `rationals` realizes `locally-orderable ultraparacompact`. -/
theorem face0818 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyOrderableSpace X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact93, fact41⟩
assert_standard_axioms face0818

/-- `rationals` realizes `markov-rothberger pseudometrizable`. -/
theorem face0833 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .one .current X) ∧ (TopologicalSpace.PseudoMetrizableSpace X) := by
  exact ⟨(ℚ), inferInstance, fact69, fact94⟩
assert_standard_axioms face0833

/-- `rationals` realizes `markov-rothberger t1`. -/
theorem face0834 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .one .current X) ∧ (T1Space X) := by
  exact ⟨(ℚ), inferInstance, fact69, fact44⟩
assert_standard_axioms face0834

/-- `rationals` realizes `markov-rothberger ~polish`. -/
theorem face0835 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .one .current X) ∧ (¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)) := by
  exact ⟨(ℚ), inferInstance, fact69, fact22⟩
assert_standard_axioms face0835

/-- `rationals` realizes `menger totally-separated`. -/
theorem face0843 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .fin .sequence X) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(ℚ), inferInstance, fact96, fact49⟩
assert_standard_axioms face0843

/-- `rationals` realizes `metrizable strategically-rothberger`. -/
theorem face0847 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.MetrizableSpace X) ∧ (TopologyByExample.CoverGames.Wins .point .one .history X) := by
  exact ⟨(ℚ), inferInstance, fact2, fact81⟩
assert_standard_axioms face0847

/-- `rationals` realizes `monotonically-normal omega-rothberger`. -/
theorem face0850 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.MonotonicallyNormalSpace X) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence ℚ := Classical.byContradiction (fun hx ↦ (@k3_1 (ℚ) inferInstance fact1 hx))
  exact ⟨(ℚ), inferInstance, fact83, d0⟩
assert_standard_axioms face0850

/-- `rationals` realizes `moore-space omega-rothberger`. -/
theorem face0852 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.Develop.Moore X) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence ℚ := Classical.byContradiction (fun hx ↦ (@k3_1 (ℚ) inferInstance fact1 hx))
  exact ⟨(ℚ), inferInstance, fact98, d0⟩
assert_standard_axioms face0852

/-- `rationals` realizes `omega-rothberger separable-compression`. -/
theorem face0869 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∧ (TopologyByExample.SeparableCompression X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence ℚ := Classical.byContradiction (fun hx ↦ (@k3_1 (ℚ) inferInstance fact1 hx))
  exact ⟨(ℚ), inferInstance, d0, fact99⟩
assert_standard_axioms face0869

/-- `rationals` realizes `omega-rothberger ~pseudocompact`. -/
theorem face0873 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∧ (¬(TopologyByExample.PseudocompactSpace X)) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence ℚ := Classical.byContradiction (fun hx ↦ (@k3_1 (ℚ) inferInstance fact1 hx))
  exact ⟨(ℚ), inferInstance, d0, fact33⟩
assert_standard_axioms face0873

/-- `rationals` realizes `omega-rothberger ~scott`. -/
theorem face0874 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∧ (¬(TopologyByExample.ScottTopologySpace X)) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence ℚ := Classical.byContradiction (fun hx ↦ (@k3_1 (ℚ) inferInstance fact1 hx))
  exact ⟨(ℚ), inferInstance, d0, fact100⟩
assert_standard_axioms face0874

/-- `rationals` realizes `omega-rothberger ~strongly-connected`. -/
theorem face0875 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∧ (¬(TopologyByExample.StronglyConnectedSpace X)) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence ℚ := Classical.byContradiction (fun hx ↦ (@k3_1 (ℚ) inferInstance fact1 hx))
  exact ⟨(ℚ), inferInstance, d0, fact57⟩
assert_standard_axioms face0875

/-- `rationals` realizes `pseudometrizable strategically-rothberger`. -/
theorem face0922 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.PseudoMetrizableSpace X) ∧ (TopologyByExample.CoverGames.Wins .point .one .history X) := by
  exact ⟨(ℚ), inferInstance, fact94, fact81⟩
assert_standard_axioms face0922

/-- `rationals` realizes `r1 ultraparacompact`. -/
theorem face0937 : ∃ (X : Type) (_ : TopologicalSpace X), (R1Space X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact101, fact41⟩
assert_standard_axioms face0937

/-- `rationals` realizes `rothberger t2`. -/
theorem face0946 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .one .sequence X) ∧ (T2Space X) := by
  exact ⟨(ℚ), inferInstance, fact95, fact4⟩
assert_standard_axioms face0946

/-- `rationals` realizes `semi-hausdorff ultraparacompact`. -/
theorem face0954 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.SemiHausdorffSpace X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact102, fact41⟩
assert_standard_axioms face0954

/-- `rationals` realizes `semimetrizable ultraparacompact`. -/
theorem face0970 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.Develop.Semi X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact103, fact41⟩
assert_standard_axioms face0970

/-- `rationals` realizes `strongly-2-homogeneous ultraparacompact`. -/
theorem face0997 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.StronglyTwoHomogeneousSpace X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact104, fact41⟩
assert_standard_axioms face0997

/-- `rationals` realizes `totally-path-disconnected ultraparacompact`. -/
theorem face1027 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.TotallyPathDisconnectedSpace X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact105, fact41⟩
assert_standard_axioms face1027

/-- `rationals` realizes `ultraparacompact unique-sequential-limits`. -/
theorem face1037 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.UltraparacompactSpace X) ∧ (TopologyByExample.UniqueSequentialLimitsSpace X) := by
  exact ⟨(ℚ), inferInstance, fact41, fact106⟩
assert_standard_axioms face1037

/-- `rationals` realizes `ultraparacompact weak-hausdorff`. -/
theorem face1038 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.UltraparacompactSpace X) ∧ (TopologyByExample.WeakHausdorffSpace X) := by
  exact ⟨(ℚ), inferInstance, fact41, fact38⟩
assert_standard_axioms face1038

/-- `rationals` realizes `ultraparacompact ~unique-path-class`. -/
theorem face1039 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.UltraparacompactSpace X) ∧ (¬(IsEmpty X ∨ SimplyConnectedSpace X)) := by
  exact ⟨(ℚ), inferInstance, fact41, fact108⟩
assert_standard_axioms face1039

/-- `rationals` realizes `ultraparacompact ~weakly-locally-compact`. -/
theorem face1042 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.UltraparacompactSpace X) ∧ (¬(WeaklyLocallyCompactSpace X)) := by
  exact ⟨(ℚ), inferInstance, fact41, fact9⟩
assert_standard_axioms face1042

/-- `rationals` realizes `~arc-connected hereditarily-realcompact`. -/
theorem face1099 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.InjectivelyPathConnectedSpace X)) ∧ (TopologyByExample.HereditarilyRealcompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact11, fact111⟩
assert_standard_axioms face1099

/-- `rationals` realizes `~arc-connected separable-compression`. -/
theorem face1100 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.InjectivelyPathConnectedSpace X)) ∧ (TopologyByExample.SeparableCompression X) := by
  exact ⟨(ℚ), inferInstance, fact11, fact99⟩
assert_standard_axioms face1100

/-- `rationals` realizes `~b-space strategically-rothberger`. -/
theorem face1116 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.BSpace X)) ∧ (TopologyByExample.CoverGames.Wins .point .one .history X) := by
  exact ⟨(ℚ), inferInstance, fact113, fact81⟩
assert_standard_axioms face1116

/-- `rationals` realizes `~baire pseudometrizable`. -/
theorem face1119 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(BaireSpace X)) ∧ (TopologicalSpace.PseudoMetrizableSpace X) := by
  exact ⟨(ℚ), inferInstance, fact89, fact94⟩
assert_standard_axioms face1119

/-- `rationals` realizes `~baire totally-disconnected`. -/
theorem face1121 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(BaireSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(ℚ), inferInstance, fact89, fact50⟩
assert_standard_axioms face1121

/-- `rationals` realizes `~baire zero-dimensional`. -/
theorem face1123 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(BaireSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(ℚ), inferInstance, fact89, fact40⟩
assert_standard_axioms face1123

/-- `rationals` realizes `~c-space omega-rothberger`. -/
theorem face1133 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CSpace X)) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence ℚ := Classical.byContradiction (fun hx ↦ (@k3_1 (ℚ) inferInstance fact1 hx))
  exact ⟨(ℚ), inferInstance, fact112, d0⟩
assert_standard_axioms face1133

/-- `rationals` realizes `~c-space rothberger`. -/
theorem face1134 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CSpace X)) ∧ (TopologyByExample.CoverGames.Wins .point .one .sequence X) := by
  exact ⟨(ℚ), inferInstance, fact112, fact95⟩
assert_standard_axioms face1134

/-- `rationals` realizes `~c-space ultraparacompact`. -/
theorem face1136 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact112, fact41⟩
assert_standard_axioms face1136

/-- `rationals` realizes `~compact dieudonne-complete`. -/
theorem face1190 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactSpace X)) ∧ (TopologyByExample.DieudonneCompleteSpace X) := by
  exact ⟨(ℚ), inferInstance, fact31, fact60⟩
assert_standard_axioms face1190

/-- `rationals` realizes `~compact-open-basis ultraparacompact`. -/
theorem face1203 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(PrespectralSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact114, fact41⟩
assert_standard_axioms face1203

/-- `rationals` realizes `~compact-open-homeo-group totally-disconnected`. -/
theorem face1210 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactOpenHomeoGroup X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(ℚ), inferInstance, fact51, fact50⟩
assert_standard_axioms face1210

/-- `rationals` realizes `~compact-open-homeo-group totally-separated`. -/
theorem face1211 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactOpenHomeoGroup X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(ℚ), inferInstance, fact51, fact49⟩
assert_standard_axioms face1211

/-- `rationals` realizes `~countable-dense-homogeneous omega-rothberger`. -/
theorem face1249 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence ℚ := Classical.byContradiction (fun hx ↦ (@k3_1 (ℚ) inferInstance fact1 hx))
  exact ⟨(ℚ), inferInstance, fact115, d0⟩
assert_standard_axioms face1249

/-- `rationals` realizes `~countable-dense-homogeneous totally-separated`. -/
theorem face1251 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(ℚ), inferInstance, fact115, fact49⟩
assert_standard_axioms face1251

/-- `rationals` realizes `~countable-dense-homogeneous ultraparacompact`. -/
theorem face1252 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact115, fact41⟩
assert_standard_axioms face1252

/-- `rationals` realizes `~finite-homeomorphism-group ultraparacompact`. -/
theorem face1355 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FiniteHomeomorphismGroup X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact117, fact41⟩
assert_standard_axioms face1355

/-- `rationals` realizes `~finitely-generated-homology ultraparacompact`. -/
theorem face1360 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FinitelyGeneratedHomologySpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact118, fact41⟩
assert_standard_axioms face1360

/-- `rationals` realizes `~hemicompact markov-rothberger`. -/
theorem face1412 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.Hemicompact X)) ∧ (TopologyByExample.CoverGames.Wins .point .one .current X) := by
  exact ⟨(ℚ), inferInstance, fact119, fact69⟩
assert_standard_axioms face1412

/-- `rationals` realizes `~hemicompact metrizable`. -/
theorem face1413 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.Hemicompact X)) ∧ (TopologicalSpace.MetrizableSpace X) := by
  exact ⟨(ℚ), inferInstance, fact119, fact2⟩
assert_standard_axioms face1413

/-- `rationals` realizes `~hemicompact omega-rothberger`. -/
theorem face1414 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.Hemicompact X)) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence ℚ := Classical.byContradiction (fun hx ↦ (@k3_1 (ℚ) inferInstance fact1 hx))
  exact ⟨(ℚ), inferInstance, fact119, d0⟩
assert_standard_axioms face1414

/-- `rationals` realizes `~k-menger lindelof`. -/
theorem face1442 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) ∧ (LindelofSpace X) := by
  exact ⟨(ℚ), inferInstance, rationals_not_k_menger, fact30⟩
assert_standard_axioms face1442

/-- `rationals` realizes `~k-menger omega-menger`. -/
theorem face1444 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) ∧ (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence ℚ := Classical.byContradiction (fun hx ↦ (@k3_1 (ℚ) inferInstance fact1 hx))
  have d1 : TopologyByExample.CoverGames.Wins .omega .fin .sequence ℚ := (@imp0269 (ℚ) inferInstance d0)
  exact ⟨(ℚ), inferInstance, rationals_not_k_menger, d1⟩
assert_standard_axioms face1444

/-- `rationals` realizes `~k-rothberger markov-rothberger`. -/
theorem face1454 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .compact .one .sequence X)) ∧ (TopologyByExample.CoverGames.Wins .point .one .current X) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .compact .one .sequence ℚ) := (fun hx ↦ rationals_not_k_menger (@imp0091 (ℚ) inferInstance hx))
  exact ⟨(ℚ), inferInstance, d0, fact69⟩
assert_standard_axioms face1454

/-- `rationals` realizes `~k-rothberger omega-rothberger`. -/
theorem face1455 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .compact .one .sequence X)) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .compact .one .sequence ℚ) := (fun hx ↦ rationals_not_k_menger (@imp0091 (ℚ) inferInstance hx))
  have d1 : TopologyByExample.CoverGames.Wins .omega .one .sequence ℚ := Classical.byContradiction (fun hx ↦ (@k3_1 (ℚ) inferInstance fact1 hx))
  exact ⟨(ℚ), inferInstance, d0, d1⟩
assert_standard_axioms face1455

/-- `rationals` realizes `~lc-one strongly-2-homogeneous`. -/
theorem face1479 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocalHomotopy.LCOne (X))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace X) := by
  exact ⟨(ℚ), inferInstance, fact63, fact104⟩
assert_standard_axioms face1479

/-- `rationals` realizes `~lc-one van-douwen-d-space`. -/
theorem face1481 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocalHomotopy.LCOne (X))) ∧ (TopologyByExample.VanDouwenDSpace X) := by
  have d0 : TopologyByExample.VanDouwenDSpace ℚ := Classical.byContradiction (fun hx ↦ (@k6_1 (ℚ) inferInstance fact44 fact96 hx))
  exact ⟨(ℚ), inferInstance, fact63, d0⟩
assert_standard_axioms face1481

/-- `rationals` realizes `~locally-arc-connected monotonically-normal`. -/
theorem face1487 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) ∧ (TopologyByExample.MonotonicallyNormalSpace X) := by
  exact ⟨(ℚ), inferInstance, fact18, fact83⟩
assert_standard_axioms face1487

/-- `rationals` realizes `~locally-arc-connected moore-space`. -/
theorem face1488 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) ∧ (TopologyByExample.Develop.Moore X) := by
  exact ⟨(ℚ), inferInstance, fact18, fact98⟩
assert_standard_axioms face1488

/-- `rationals` realizes `~locally-arc-connected separable-compression`. -/
theorem face1490 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) ∧ (TopologyByExample.SeparableCompression X) := by
  exact ⟨(ℚ), inferInstance, fact18, fact99⟩
assert_standard_axioms face1490

/-- `rationals` realizes `~locally-compact moore-space`. -/
theorem face1493 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(LocallyCompactSpace X)) ∧ (TopologyByExample.Develop.Moore X) := by
  exact ⟨(ℚ), inferInstance, fact24, fact98⟩
assert_standard_axioms face1493

/-- `rationals` realizes `~locally-compact pseudometrizable`. -/
theorem face1495 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(LocallyCompactSpace X)) ∧ (TopologicalSpace.PseudoMetrizableSpace X) := by
  exact ⟨(ℚ), inferInstance, fact24, fact94⟩
assert_standard_axioms face1495

/-- `rationals` realizes `~locally-compact totally-separated`. -/
theorem face1497 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(LocallyCompactSpace X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(ℚ), inferInstance, fact24, fact49⟩
assert_standard_axioms face1497

/-- `rationals` realizes `~locally-connected ultraparacompact`. -/
theorem face1500 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(LocallyConnectedSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact120, fact41⟩
assert_standard_axioms face1500

/-- `rationals` realizes `~locally-relatively-compact pseudometrizable`. -/
theorem face1513 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyRelativelyCompactSpace X)) ∧ (TopologicalSpace.PseudoMetrizableSpace X) := by
  exact ⟨(ℚ), inferInstance, fact61, fact94⟩
assert_standard_axioms face1513

/-- `rationals` realizes `~locally-simply-connected strongly-2-homogeneous`. -/
theorem face1519 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocalHomotopy.LocalSimple (X))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace X) := by
  exact ⟨(ℚ), inferInstance, fact64, fact104⟩
assert_standard_axioms face1519

/-- `rationals` realizes `~markov-k-menger strongly-2-homogeneous`. -/
theorem face1522 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .compact .fin .current X)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace X) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .history ℚ) := (fun hx ↦ rationals_not_k_menger (@imp0120 (ℚ) inferInstance hx))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .current ℚ) := (fun hx ↦ d0 (@imp0119 (ℚ) inferInstance hx))
  exact ⟨(ℚ), inferInstance, d1, fact104⟩
assert_standard_axioms face1522

/-- `rationals` realizes `~second-category totally-disconnected`. -/
theorem face1605 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(¬ IsMeagre (Set.univ : Set X))) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(ℚ), inferInstance, fact121, fact50⟩
assert_standard_axioms face1605

/-- `rationals` realizes `~sigma-locally-compact sigma-relatively-compact`. -/
theorem face1620 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)) ∧ (TopologyByExample.CoverGames.SigmaRelative X) := by
  exact ⟨(ℚ), inferInstance, fact70, fact122⟩
assert_standard_axioms face1620

/-- `rationals` realizes `~strongly-choquet totally-separated`. -/
theorem face1634 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.StronglyChoquetSpace X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(ℚ), inferInstance, fact90, fact49⟩
assert_standard_axioms face1634

/-- `rationals` realizes `~subsingleton ultraparacompact`. -/
theorem face1655 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Subsingleton X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact10, fact41⟩
assert_standard_axioms face1655

/-- `rationals` realizes `~ultraconnected ultraparacompact`. -/
theorem face1665 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.UltraconnectedSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℚ), inferInstance, fact124, fact41⟩
assert_standard_axioms face1665

/-- `continuum-cube` realizes `cardinality-2-to-c continuum-space`. -/
theorem face0176 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact125, fact130⟩
assert_standard_axioms face0176

/-- `continuum-cube` realizes `cardinality-2-to-c finitely-many-orbits`. -/
theorem face0181 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologyByExample.FinitelyManyOrbitsSpace X) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact125, fact132⟩
assert_standard_axioms face0181

/-- `continuum-cube` realizes `cardinality-2-to-c k-omega-3-space`. -/
theorem face0182 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact125, fact135⟩
assert_standard_axioms face0182

/-- `continuum-cube` realizes `cardinality-2-to-c menger`. -/
theorem face0186 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologyByExample.CoverGames.Wins .point .fin .sequence X) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact125, fact141⟩
assert_standard_axioms face0186

/-- `continuum-cube` realizes `cardinality-2-to-c sigma-locally-compact`. -/
theorem face0192 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact125, fact143⟩
assert_standard_axioms face0192

/-- `continuum-cube` realizes `cardinality-2-to-c strategically-menger`. -/
theorem face0196 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologyByExample.CoverGames.Wins .point .fin .history X) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact125, fact140⟩
assert_standard_axioms face0196

/-- `continuum-cube` realizes `contains-beta-nat k-omega-3-space`. -/
theorem face0286 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ContainsBetaNat X) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact144, fact135⟩
assert_standard_axioms face0286

/-- `continuum-cube` realizes `contains-beta-nat weakly-contractible`. -/
theorem face0290 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ContainsBetaNat X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact144, fact146⟩
assert_standard_axioms face0290

/-- `continuum-cube` realizes `contains-beta-nat weakly-locally-contractible`. -/
theorem face0291 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ContainsBetaNat X) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact144, fact147⟩
assert_standard_axioms face0291

/-- `continuum-cube` realizes `locally-embedded-arc-connected ~weakly-first-countable`. -/
theorem face0754 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyArcConnectedSpace X) ∧ (¬(TopologyByExample.RadialMore.Weak X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact149, fact152⟩
assert_standard_axioms face0754

/-- `continuum-cube` realizes `~alpha-1 weakly-contractible`. -/
theorem face1067 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .one X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact157, fact146⟩
assert_standard_axioms face1067

/-- `continuum-cube` realizes `~alpha-1 weakly-locally-contractible`. -/
theorem face1068 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .one X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact157, fact147⟩
assert_standard_axioms face1068

/-- `continuum-cube` realizes `~alpha-1-5 semilocally-contractible`. -/
theorem face1071 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .half X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact156, fact158⟩
assert_standard_axioms face1071

/-- `continuum-cube` realizes `~alpha-1-5 weakly-locally-simply-connected`. -/
theorem face1074 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .half X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact156, fact160⟩
assert_standard_axioms face1074

/-- `continuum-cube` realizes `~alpha-2 embedded-arc-connected`. -/
theorem face1075 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .two X)) ∧ (TopologyByExample.ArcConnectedSpace X) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact155, fact162⟩
assert_standard_axioms face1075

/-- `continuum-cube` realizes `~alpha-2 k-omega-3-space`. -/
theorem face1077 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .two X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact155, fact135⟩
assert_standard_axioms face1077

/-- `continuum-cube` realizes `~alpha-2 locally-embedded-arc-connected`. -/
theorem face1078 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .two X)) ∧ (TopologyByExample.LocallyArcConnectedSpace X) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact155, fact149⟩
assert_standard_axioms face1078

/-- `continuum-cube` realizes `~alpha-2 semilocally-contractible`. -/
theorem face1079 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .two X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact155, fact158⟩
assert_standard_axioms face1079

/-- `continuum-cube` realizes `~alpha-3 open-path-components`. -/
theorem face1082 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .three X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact154, fact164⟩
assert_standard_axioms face1082

/-- `continuum-cube` realizes `~alpha-3 semilocally-contractible`. -/
theorem face1084 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .three X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact154, fact158⟩
assert_standard_axioms face1084

/-- `continuum-cube` realizes `~alpha-3 weakly-contractible`. -/
theorem face1087 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .three X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact154, fact146⟩
assert_standard_axioms face1087

/-- `continuum-cube` realizes `~alpha-3 weakly-locally-contractible`. -/
theorem face1088 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .three X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact154, fact147⟩
assert_standard_axioms face1088

/-- `continuum-cube` realizes `~alpha-4 k-omega-3-space`. -/
theorem face1090 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .four X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact153, fact135⟩
assert_standard_axioms face1090

/-- `continuum-cube` realizes `~alpha-4 semilocally-contractible`. -/
theorem face1092 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .four X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact153, fact158⟩
assert_standard_axioms face1092

/-- `continuum-cube` realizes `~alpha-4 weakly-locally-simply-connected`. -/
theorem face1094 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .four X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact153, fact160⟩
assert_standard_axioms face1094

/-- `continuum-cube` realizes `~cardinality-at-most-c weakly-contractible`. -/
theorem face1150 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact165, fact146⟩
assert_standard_axioms face1150

/-- `continuum-cube` realizes `~cardinality-less-than-2-to-c k-omega-1-space`. -/
theorem face1153 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  have d0 : ¬(Cardinal.mk TopologyByExample.ContinuumCube < 2 ^ Cardinal.continuum) := (fun hx ↦ (@c1_3 (TopologyByExample.ContinuumCube) fact125 hx))
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, d0, fact133⟩
assert_standard_axioms face1153

/-- `continuum-cube` realizes `~cardinality-less-than-2-to-c k-omega-3-space`. -/
theorem face1154 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  have d0 : ¬(Cardinal.mk TopologyByExample.ContinuumCube < 2 ^ Cardinal.continuum) := (fun hx ↦ (@c1_3 (TopologyByExample.ContinuumCube) fact125 hx))
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, d0, fact135⟩
assert_standard_axioms face1154

/-- `continuum-cube` realizes `~countable-tightness finitely-generated-homology`. -/
theorem face1275 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablyTightSpace X)) ∧ (TopologyByExample.FinitelyGeneratedHomologySpace X) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact150, fact167⟩
assert_standard_axioms face1275

/-- `continuum-cube` realizes `~countable-tightness weakly-contractible`. -/
theorem face1278 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablyTightSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact150, fact146⟩
assert_standard_axioms face1278

/-- `continuum-cube` realizes `~countable-tightness weakly-locally-contractible`. -/
theorem face1279 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablyTightSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact150, fact147⟩
assert_standard_axioms face1279

/-- `continuum-cube` realizes `~radial weakly-locally-contractible`. -/
theorem face1589 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.RadialSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(TopologyByExample.ContinuumCube), inferInstance, fact169, fact147⟩
assert_standard_axioms face1589

/-- `he-dcpo` realizes `at-least-three-points strongly-connected`. -/
theorem face0096 : ∃ (X : Type) (_ : TopologicalSpace X), (3 ≤ Cardinal.mk X) ∧ (TopologyByExample.StronglyConnectedSpace X) := by
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, fact173, fact175⟩
assert_standard_axioms face0096

/-- `he-dcpo` realizes `basically-disconnected ~has-countable-dispersion-set`. -/
theorem face0114 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (¬(TopologyByExample.HasCountableDispersionSet X)) := by
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, fact176, fact177⟩
assert_standard_axioms face0114

/-- `he-dcpo` realizes `density-at-most-c ~weight-at-most-c`. -/
theorem face0428 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) ∧ (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, fact179, fact183⟩
assert_standard_axioms face0428

/-- `he-dcpo` realizes `f-space ~has-countable-dispersion-set`. -/
theorem face0505 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FSpace X) ∧ (¬(TopologyByExample.HasCountableDispersionSet X)) := by
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, fact184, fact177⟩
assert_standard_axioms face0505

/-- `he-dcpo` realizes `k-rothberger ~metacompact`. -/
theorem face0694 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .one .sequence X) ∧ (¬(TopologyByExample.MetacompactSpace X)) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current TopologyByExample.HeDcpo := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.HeDcpo) inferInstance fact188 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .one .history TopologyByExample.HeDcpo := (@imp0089 (TopologyByExample.HeDcpo) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .one .sequence TopologyByExample.HeDcpo := (@imp0090 (TopologyByExample.HeDcpo) inferInstance d1)
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, d2, fact190⟩
assert_standard_axioms face0694

/-- `he-dcpo` realizes `lindelof ~strongly-paracompact`. -/
theorem face0742 : ∃ (X : Type) (_ : TopologicalSpace X), (LindelofSpace X) ∧ (¬(TopologyByExample.StronglyParacompactSpace X)) := by
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, fact191, fact193⟩
assert_standard_axioms face0742

/-- `he-dcpo` realizes `locally-connected ~sigma-locally-finite-base`. -/
theorem face0748 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyConnectedSpace X) ∧ (¬(TopologyByExample.SigmaLocallyFiniteBase X)) := by
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, fact194, fact196⟩
assert_standard_axioms face0748

/-- `he-dcpo` realizes `markov-k-rothberger ~strongly-paracompact`. -/
theorem face0829 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .one .current X) ∧ (¬(TopologyByExample.StronglyParacompactSpace X)) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current TopologyByExample.HeDcpo := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.HeDcpo) inferInstance fact188 hx))
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, d0, fact193⟩
assert_standard_axioms face0829

/-- `he-dcpo` realizes `~baire strategically-k-menger`. -/
theorem face1120 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(BaireSpace X)) ∧ (TopologyByExample.CoverGames.Wins .compact .fin .history X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current TopologyByExample.HeDcpo := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.HeDcpo) inferInstance fact188 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current TopologyByExample.HeDcpo := (@imp0521 (TopologyByExample.HeDcpo) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .fin .history TopologyByExample.HeDcpo := (@imp0119 (TopologyByExample.HeDcpo) inferInstance d1)
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, fact197, d2⟩
assert_standard_axioms face1120

/-- `he-dcpo` realizes `~cardinality-at-most-2-to-c open-components`. -/
theorem face1139 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) ∧ (TopologyByExample.LocalHomotopy.OpenComponents (X)) := by
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, fact182, fact198⟩
assert_standard_axioms face1139

/-- `he-dcpo` realizes `~cardinality-at-most-2-to-c separable`. -/
theorem face1141 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) ∧ (TopologicalSpace.SeparableSpace X) := by
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, fact182, fact178⟩
assert_standard_axioms face1141

/-- `he-dcpo` realizes `~cardinality-at-most-c t0`. -/
theorem face1148 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧ (T0Space X) := by
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, fact199, fact181⟩
assert_standard_axioms face1148

/-- `he-dcpo` realizes `~cardinality-less-than-2-to-c strategically-k-menger`. -/
theorem face1156 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) ∧ (TopologyByExample.CoverGames.Wins .compact .fin .history X) := by
  have d0 : ¬(Cardinal.mk TopologyByExample.HeDcpo < 2 ^ Cardinal.continuum) := (fun hx ↦ (@c1_4 (TopologyByExample.HeDcpo) hx fact182))
  have d1 : TopologyByExample.CoverGames.Wins .compact .one .current TopologyByExample.HeDcpo := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.HeDcpo) inferInstance fact188 hx))
  have d2 : TopologyByExample.CoverGames.Wins .compact .fin .current TopologyByExample.HeDcpo := (@imp0521 (TopologyByExample.HeDcpo) inferInstance d1)
  have d3 : TopologyByExample.CoverGames.Wins .compact .fin .history TopologyByExample.HeDcpo := (@imp0119 (TopologyByExample.HeDcpo) inferInstance d2)
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, d0, d3⟩
assert_standard_axioms face1156

/-- `he-dcpo` realizes `~countable strongly-connected`. -/
theorem face1239 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Countable X)) ∧ (TopologyByExample.StronglyConnectedSpace X) := by
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, fact200, fact175⟩
assert_standard_axioms face1239

/-- `he-dcpo` realizes `~fully-t4 k-lindelof`. -/
theorem face1374 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FullyT4Space X)) ∧ (TopologyByExample.CoverGames.CountableSubcover .compact X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current TopologyByExample.HeDcpo := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.HeDcpo) inferInstance fact188 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current TopologyByExample.HeDcpo := (@imp0521 (TopologyByExample.HeDcpo) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .fin .history TopologyByExample.HeDcpo := (@imp0119 (TopologyByExample.HeDcpo) inferInstance d1)
  have d3 : TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.HeDcpo := (@imp0120 (TopologyByExample.HeDcpo) inferInstance d2)
  have d4 : TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.HeDcpo := (@imp0121 (TopologyByExample.HeDcpo) inferInstance d3)
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, fact201, d4⟩
assert_standard_axioms face1374

/-- `he-dcpo` realizes `~locally-relatively-compact pseudocompact`. -/
theorem face1512 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyRelativelyCompactSpace X)) ∧ (TopologyByExample.PseudocompactSpace X) := by
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, fact202, fact203⟩
assert_standard_axioms face1512

/-- `he-dcpo` realizes `~locally-relatively-compact strategically-k-rothberger`. -/
theorem face1516 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyRelativelyCompactSpace X)) ∧ (TopologyByExample.CoverGames.Wins .compact .one .history X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current TopologyByExample.HeDcpo := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.HeDcpo) inferInstance fact188 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .one .history TopologyByExample.HeDcpo := (@imp0089 (TopologyByExample.HeDcpo) inferInstance d0)
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, fact202, d1⟩
assert_standard_axioms face1516

/-- `he-dcpo` realizes `~omega-bounded pseudocompact`. -/
theorem face1539 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(∀ s : Set X, s.Countable → IsCompact (closure s))) ∧ (TopologyByExample.PseudocompactSpace X) := by
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, fact204, fact203⟩
assert_standard_axioms face1539

/-- `he-dcpo` realizes `~second-countable weakly-lindelof`. -/
theorem face1607 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(SecondCountableTopology X)) ∧ (TopologyByExample.WeaklyLindelofSpace X) := by
  exact ⟨(TopologyByExample.HeDcpo), inferInstance, fact205, fact206⟩
assert_standard_axioms face1607

/-- `opc-rationals` realizes `biconnected ~countable-homeomorphism-group`. -/
theorem face0140 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup X)) := by
  exact ⟨(OnePoint ℚ), inferInstance, fact210, fact211⟩
assert_standard_axioms face0140

/-- `opc-rationals` realizes `biconnected ~hereditarily-collectionwise-normal`. -/
theorem face0147 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace X)) := by
  exact ⟨(OnePoint ℚ), inferInstance, fact210, fact214⟩
assert_standard_axioms face0147

/-- `opc-rationals` realizes `biconnected ~torsion-homeomorphism-group`. -/
theorem face0169 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup X)) := by
  exact ⟨(OnePoint ℚ), inferInstance, fact210, fact216⟩
assert_standard_axioms face0169

/-- `opc-rationals` realizes `has-dispersion-point ~second-category`. -/
theorem face0572 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasDispersionPoint X) ∧ (¬(¬ IsMeagre (Set.univ : Set X))) := by
  exact ⟨(OnePoint ℚ), inferInstance, fact209, fact220⟩
assert_standard_axioms face0572

/-- `opc-rationals` realizes `~abelian-homeomorphism-group biconnected`. -/
theorem face1059 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AbelianHomeomorphismGroup X)) ∧ (TopologyByExample.BiconnectedSpace X) := by
  exact ⟨(OnePoint ℚ), inferInstance, fact222, fact210⟩
assert_standard_axioms face1059

/-- `opc-rationals` realizes `~alpha-1-5 omega-rothberger`. -/
theorem face1070 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .half X)) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence (OnePoint ℚ) := Classical.byContradiction (fun hx ↦ (@k3_1 (OnePoint ℚ) inferInstance fact217 hx))
  exact ⟨(OnePoint ℚ), inferInstance, fact226, d0⟩
assert_standard_axioms face1070

/-- `opc-rationals` realizes `~alpha-2 has-dispersion-point`. -/
theorem face1076 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .two X)) ∧ (TopologyByExample.HasDispersionPoint X) := by
  exact ⟨(OnePoint ℚ), inferInstance, fact225, fact209⟩
assert_standard_axioms face1076

/-- `opc-rationals` realizes `~alpha-3 totally-path-disconnected`. -/
theorem face1085 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .three X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(OnePoint ℚ), inferInstance, fact224, fact227⟩
assert_standard_axioms face1085

/-- `opc-rationals` realizes `~alpha-4 biconnected`. -/
theorem face1089 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .four X)) ∧ (TopologyByExample.BiconnectedSpace X) := by
  exact ⟨(OnePoint ℚ), inferInstance, fact223, fact210⟩
assert_standard_axioms face1089

/-- `opc-rationals` realizes `~alpha-4 totally-path-disconnected`. -/
theorem face1093 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .four X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(OnePoint ℚ), inferInstance, fact223, fact227⟩
assert_standard_axioms face1093

/-- `opc-rationals` realizes `~alpha-4 zero-set-f-space`. -/
theorem face1095 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .four X)) ∧ (TopologyByExample.ZeroSetFSpace X) := by
  exact ⟨(OnePoint ℚ), inferInstance, fact223, fact229⟩
assert_standard_axioms face1095

/-- `opc-rationals` realizes `~semi-hausdorff weak-hausdorff`. -/
theorem face1610 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SemiHausdorffSpace X)) ∧ (TopologyByExample.WeakHausdorffSpace X) := by
  exact ⟨(OnePoint ℚ), inferInstance, fact230, fact232⟩
assert_standard_axioms face1610

/-- `rsw-space` realizes `cech-complete ~finite-dimensional`. -/
theorem face0223 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CechCompleteSpace X) ∧ (¬(TopologyByExample.FiniteDimensionalSpace X)) := by
  exact ⟨(TopologyByExample.RSWSpace), inferInstance, fact234, fact241⟩
assert_standard_axioms face0223

/-- `rsw-space` realizes `completely-normal-hausdorff ~countable-dimensional`. -/
theorem face0276 : ∃ (X : Type) (_ : TopologicalSpace X), (CompletelyNormalSpace X ∧ T2Space X) ∧ (¬(TopologyByExample.CountableDimensionalSpace X)) := by
  exact ⟨(TopologyByExample.RSWSpace), inferInstance, fact244, fact247⟩
assert_standard_axioms face0276

/-- `rsw-space` realizes `k-lindelof ~markov-menger`. -/
theorem face0617 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.CountableSubcover .compact X) ∧ (¬(TopologyByExample.CoverGames.Wins .point .fin .current X)) := by
  have d0 : TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.RSWSpace := Classical.byContradiction (fun hx ↦ (@k4_1 (TopologyByExample.RSWSpace) inferInstance fact246 hx))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.RSWSpace) := (fun hx ↦ (@k7_1 (TopologyByExample.RSWSpace) inferInstance fact248 hx fact251))
  exact ⟨(TopologyByExample.RSWSpace), inferInstance, d0, d1⟩
assert_standard_axioms face0617

/-- `rsw-space` realizes `second-countable ~sigma-compact`. -/
theorem face0953 : ∃ (X : Type) (_ : TopologicalSpace X), (SecondCountableTopology X) ∧ (¬(SigmaCompactSpace X)) := by
  exact ⟨(TopologyByExample.RSWSpace), inferInstance, fact246, fact251⟩
assert_standard_axioms face0953

/-- `rsw-space` realizes `~countable-dimensional fully-normal`. -/
theorem face1253 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableDimensionalSpace X)) ∧ (TopologyByExample.FullyT4Space X ∧ T1Space X) := by
  exact ⟨(TopologyByExample.RSWSpace), inferInstance, fact247, fact254⟩
assert_standard_axioms face1253

/-- `rsw-space` realizes `~countable-dimensional hereditarily-realcompact`. -/
theorem face1254 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableDimensionalSpace X)) ∧ (TopologyByExample.HereditarilyRealcompactSpace X) := by
  exact ⟨(TopologyByExample.RSWSpace), inferInstance, fact247, fact257⟩
assert_standard_axioms face1254

/-- `rsw-space` realizes `~countable-dimensional normal-hausdorff`. -/
theorem face1256 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableDimensionalSpace X)) ∧ (NormalSpace X ∧ T2Space X) := by
  exact ⟨(TopologyByExample.RSWSpace), inferInstance, fact247, fact258⟩
assert_standard_axioms face1256

/-- `rsw-space` realizes `~countable-dimensional realcompact`. -/
theorem face1257 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableDimensionalSpace X)) ∧ (TopologyByExample.RealcompactSpace X) := by
  exact ⟨(TopologyByExample.RSWSpace), inferInstance, fact247, fact263⟩
assert_standard_axioms face1257

/-- `rsw-space` realizes `~finite-dimensional totally-separated`. -/
theorem face1350 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FiniteDimensionalSpace X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.RSWSpace), inferInstance, fact241, fact237⟩
assert_standard_axioms face1350

/-- `line-two-origins` realizes `locally-one-euclidean ~r1`. -/
theorem face0814 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Charts X ℝ) ∧ (¬(R1Space X)) := by
  exact ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, fact264, fact270⟩
assert_standard_axioms face0814

/-- `line-two-origins` realizes `locally-one-euclidean ~semiregular`. -/
theorem face0815 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Charts X ℝ) ∧ (¬(TopologyByExample.SemiregularSpace X)) := by
  exact ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, fact264, fact271⟩
assert_standard_axioms face0815

/-- `line-two-origins` realizes `~coherent locally-euclidean`. -/
theorem face1170 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoherentSpace X)) ∧ (TopologyByExample.LocalModels.Variable false X) := by
  exact ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, fact272, fact274⟩
assert_standard_axioms face1170

/-- `line-two-origins` realizes `~collectionwise-normal locally-n-euclidean`. -/
theorem face1183 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CollectionwiseNormalSpace X)) ∧ (TopologyByExample.LocalModels.Fixed false X) := by
  exact ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, fact278, fact273⟩
assert_standard_axioms face1183

/-- `line-two-origins` realizes `~completely-normal locally-n-euclidean`. -/
theorem face1213 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompletelyNormalSpace X)) ∧ (TopologyByExample.LocalModels.Fixed false X) := by
  exact ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, fact279, fact273⟩
assert_standard_axioms face1213

/-- `line-two-origins` realizes `~kc-space locally-n-euclidean`. -/
theorem face1472 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.KCSpace X)) ∧ (TopologyByExample.LocalModels.Fixed false X) := by
  exact ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, fact280, fact273⟩
assert_standard_axioms face1472

/-- `radial-metric` realizes `closed-discrete-continuum unique-path-class`. -/
theorem face0244 : ∃ (X : Type) (_ : TopologicalSpace X), (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ∧ (IsEmpty X ∨ SimplyConnectedSpace X) := by
  exact ⟨(TopologyByExample.RadialMetric), inferInstance, fact281, fact284⟩
assert_standard_axioms face0244

/-- `radial-metric` realizes `closed-discrete-continuum weakly-contractible`. -/
theorem face0245 : ∃ (X : Type) (_ : TopologicalSpace X), (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.RadialMetric), inferInstance, fact281, fact285⟩
assert_standard_axioms face0245

/-- `radial-metric` realizes `weakly-contractible ~weakly-lindelof`. -/
theorem face1046 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.WeakContractible (X)) ∧ (¬(TopologyByExample.WeaklyLindelofSpace X)) := by
  exact ⟨(TopologyByExample.RadialMetric), inferInstance, fact285, fact291⟩
assert_standard_axioms face1046

/-- `radial-metric` realizes `~countable-extent weakly-contractible`. -/
theorem face1259 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.RadialMetric), inferInstance, fact289, fact285⟩
assert_standard_axioms face1259

/-- `radial-metric` realizes `~omega-lindelof weakly-contractible`. -/
theorem face1546 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.RadialMetric) := (fun hx ↦ (@k2_2 (TopologyByExample.RadialMetric) inferInstance hx fact290))
  exact ⟨(TopologyByExample.RadialMetric), inferInstance, d0, fact285⟩
assert_standard_axioms face1546

/-- `modified-fort` realizes `k-omega-1-space ~subparacompact`. -/
theorem face0647 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(TopologyByExample.SubparacompactSpace X)) := by
  exact ⟨(TopologyByExample.ModifiedFort ℝ), inferInstance, fact293, fact294⟩
assert_standard_axioms face0647

/-- `modified-fort` realizes `~cardinality-less-than-c rothberger`. -/
theorem face1157 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X < Cardinal.continuum)) ∧ (TopologyByExample.CoverGames.Wins .point .one .sequence X) := by
  exact ⟨(TopologyByExample.ModifiedFort ℝ), inferInstance, fact296, fact298⟩
assert_standard_axioms face1157

/-- `modified-fort` realizes `~countable rothberger`. -/
theorem face1237 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Countable X)) ∧ (TopologyByExample.CoverGames.Wins .point .one .sequence X) := by
  exact ⟨(TopologyByExample.ModifiedFort ℝ), inferInstance, fact301, fact298⟩
assert_standard_axioms face1237

/-- `modified-fort` realizes `~countable strategically-rothberger`. -/
theorem face1238 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Countable X)) ∧ (TopologyByExample.CoverGames.Wins .point .one .history X) := by
  exact ⟨(TopologyByExample.ModifiedFort ℝ), inferInstance, fact301, fact297⟩
assert_standard_axioms face1238

/-- `fortissimo-aleph-one` realizes `2-markov-menger ~sigma-compact`. -/
theorem face0003 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .fin .two X) ∧ (¬(SigmaCompactSpace X)) := by
  exact ⟨(TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne), inferInstance, fact302, fact305⟩
assert_standard_axioms face0003

/-- `fortissimo-aleph-one` realizes `~hemicompact k-menger`. -/
theorem face1410 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.Hemicompact X)) ∧ (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .sequence (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := (@imp0090 (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) inferInstance fortissimo_strategic_k)
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := (@imp0091 (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) inferInstance d0)
  exact ⟨(TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne), inferInstance, fact306, d1⟩
assert_standard_axioms face1410

/-- `fortissimo-aleph-one` realizes `~sigma-relatively-compact strategically-k-rothberger`. -/
theorem face1626 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.SigmaRelative X)) ∧ (TopologyByExample.CoverGames.Wins .compact .one .history X) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .point .fin .current (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) := (fun hx ↦ (@k7_1 (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) inferInstance fact309 hx fact305))
  have d1 : ¬(TopologyByExample.CoverGames.SigmaRelative (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) := (fun hx ↦ d0 (@imp0649 (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) inferInstance hx))
  exact ⟨(TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne), inferInstance, d1, fortissimo_strategic_k⟩
assert_standard_axioms face1626

/-- `sphere` realizes `~aspherical t2`. -/
theorem face1106 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AsphericalSpace X)) ∧ (T2Space X) := by
  exact ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, fact310, fact312⟩
assert_standard_axioms face1106

/-- `sphere` realizes `~empty-space-property ~h-space`. -/
theorem face1338 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(IsEmpty X)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure X)) := by
  exact ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, fact314, fact315⟩
assert_standard_axioms face1338

/-- `sphere` realizes `~h-space simply-connected`. -/
theorem face1397 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AdmitsHSpaceStructure X)) ∧ (SimplyConnectedSpace X) := by
  exact ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, fact315, fact313⟩
assert_standard_axioms face1397

/-- `cofinite-naturals` realizes `has-cofinite-topology ~strongly-choquet`. -/
theorem face0561 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasCofiniteTopology X) ∧ (¬(TopologyByExample.StronglyChoquetSpace X)) := by
  exact ⟨(CofiniteTopology ℕ), inferInstance, fact316, fact323⟩
assert_standard_axioms face0561

/-- `cofinite-naturals` realizes `noetherian ~torsion-homeomorphism-group`. -/
theorem face0855 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.NoetherianSpace X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup X)) := by
  exact ⟨(CofiniteTopology ℕ), inferInstance, fact324, fact325⟩
assert_standard_axioms face0855

/-- `kannan-rajagopalan-hart` realizes `countable-endomorphisms ~finite`. -/
theorem face0332 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableEndomorphisms X) ∧ (¬(Finite X)) := by
  exact ⟨(TopologyByExample.Kannan.Space), inferInstance, fact326, fact327⟩
assert_standard_axioms face0332

/-- `kannan-rajagopalan-hart` realizes `~compact countable-endomorphisms`. -/
theorem face1189 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactSpace X)) ∧ (TopologyByExample.CountableEndomorphisms X) := by
  exact ⟨(TopologyByExample.Kannan.Space), inferInstance, fact333, fact326⟩
assert_standard_axioms face1189

/-- `rudin-dowker-space` realizes `basically-disconnected dowker`. -/
theorem face0103 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (TopologyByExample.DowkerSpace (X)) := by
  exact ⟨(TopologyByExample.RudinDowker.Space), inferInstance, fact335, fact340⟩
assert_standard_axioms face0103

/-- `rudin-dowker-space` realizes `dowker sequentially-discrete`. -/
theorem face0450 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DowkerSpace (X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.RudinDowker.Space), inferInstance, fact340, fact342⟩
assert_standard_axioms face0450

/-- `van-mill-boolean-group` realizes `~omega-rothberger uniquely-homogeneous`. -/
theorem face1552 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace X) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.VanMill.Carrier) := (fun hx ↦ (@k13_4 (TopologyByExample.VanMill.Carrier) inferInstance hx fact361))
  exact ⟨(TopologyByExample.VanMill.Carrier), inferInstance, d0, fact343⟩
assert_standard_axioms face1552

/-- `van-mill-boolean-group` realizes `~strategically-k-menger uniquely-homogeneous`. -/
theorem face1632 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .compact .fin .history X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace X) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.VanMill.Carrier) := (fun hx ↦ (@k11_1 (TopologyByExample.VanMill.Carrier) inferInstance fact363 hx fact368))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .history TopologyByExample.VanMill.Carrier) := (fun hx ↦ d0 (@imp0120 (TopologyByExample.VanMill.Carrier) inferInstance hx))
  exact ⟨(TopologyByExample.VanMill.Carrier), inferInstance, d1, fact343⟩
assert_standard_axioms face1632

/-- `co-weak-p-point-deletion` realizes `sequentially-discrete ~well-filtered`. -/
theorem face0985 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.SequentiallyDiscreteSpace X) ∧ (¬(TopologyByExample.WellFilteredSpace X)) := by
  exact ⟨(TopologyByExample.CoWeakPPointDeletion), inferInstance, fact369, fact376⟩
assert_standard_axioms face0985

/-- `double-origin-plane` realizes `locally-embedded-arc-connected ~urysohn`. -/
theorem face0753 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyArcConnectedSpace X) ∧ (¬(T25Space X)) := by
  exact ⟨(TopologyByExample.DoubleOriginPlane), inferInstance, fact379, fact380⟩
assert_standard_axioms face0753

/-- `knaster-bing-h-bouquet` realizes `~cardinality-at-most-2-to-c has-dispersion-point`. -/
theorem face1137 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) ∧ (TopologyByExample.HasDispersionPoint X) := by
  exact ⟨(TopologyByExample.KnasterBingHBouquet), inferInstance, fact381, fact382⟩
assert_standard_axioms face1137

/-- `opc-arens-fort` realizes `~k1-hausdorff k2-hausdorff`. -/
theorem face1456 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.KOneHausdorff X)) ∧ (TopologyByExample.CompactTests.KTwoHausdorff X) := by
  exact ⟨(OnePoint TopologyByExample.ArensFort), inferInstance, fact384, fact385⟩
assert_standard_axioms face1456

/-- `power-nat-scott` realizes `~hereditarily-paracompact spectral`. -/
theorem face1421 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HereditarilyParacompactSpace X)) ∧ (SpectralSpace X) := by
  exact ⟨(TopologyByExample.PowerNatScottSpace), inferInstance, fact388, fact396⟩
assert_standard_axioms face1421

/-- `rigid-tree-layer` realizes `sequentially-discrete ~strongly-choquet`. -/
theorem face0979 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.SequentiallyDiscreteSpace X) ∧ (¬(TopologyByExample.StronglyChoquetSpace X)) := by
  exact ⟨(TopologyByExample.RigidTreeLayer.X), inferInstance, fact397, fact401⟩
assert_standard_axioms face0979

/-- `uniform-ultrafilter-omega1` realizes `biconnected ~has-countable-dispersion-set`. -/
theorem face0146 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.HasCountableDispersionSet X)) := by
  exact ⟨(TopologyByExample.UniformUltrafilterOmegaOne), inferInstance, fact402, fact403⟩
assert_standard_axioms face0146

end TopologyByExample.ForbiddenTriples
