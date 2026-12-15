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
public import TopologyByExample.Spaces.BaloghSpaces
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
public import TopologyByExample.Spaces.ChenCore
public import TopologyByExample.Spaces.ChenDcpo
public import TopologyByExample.Spaces.ChenScott
public import TopologyByExample.Spaces.ChenTopology
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteErdosStars
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.Earring
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcScattered
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.CWRP2Antipodal
public import TopologyByExample.Theorems.CWRadial
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.CardinalityTransfers
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentFirstLocal
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactBiconnectedObstructions
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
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
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountablyCompactFullNormality
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.DimensionOrigins
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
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
public import TopologyByExample.Theorems.EarringArcs
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EndomorphismSeries
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomotopyMoreCross
public import TopologyByExample.Theorems.HyperconnectedSobriety
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedComposition
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocalSeparation
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MADLabelled
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricSigmaBasis
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.NetworkValues
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenOrbitSeparation
public import TopologyByExample.Theorems.OrderConnectedIntervals
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderScott
public import TopologyByExample.Theorems.OrderSeqCompact
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaDirected
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.ParticularPointTopologies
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
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PrespectralPower
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PropertyCombinations
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.PseudocompactCovers
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.SampleTrivialResolutions
public import TopologyByExample.Theorems.ScatteredActions
public import TopologyByExample.Theorems.ScatteredGaps
public import TopologyByExample.Theorems.SecondLimitOrdinal
public import TopologyByExample.Theorems.SecondScottSobriety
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
public import TopologyByExample.Theorems.SizeThreeGapResolutions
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
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TriageBatch8Theorems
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

private theorem «construction_induced.subsingleton-characterisation.finite.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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

private theorem «construction_induced.subsingleton-characterisation.first-countable.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    FirstCountableTopology X := by
  have s1 : FirstCountableTopology Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    exact v_first_countable
  have s2 : FirstCountableTopology Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    exact v_first_countable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.firstCountableTopology_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.firstCountableTopology_iff h.some).2 s2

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

private theorem «construction_induced.subsingleton-characterisation.rigid.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RigidSpace X := by
  have s1 : TopologyByExample.RigidSpace Empty := by
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    exact v_rigid
  have s2 : TopologyByExample.RigidSpace Unit := by
    have v_rigid : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
    exact v_rigid
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.rigidSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.rigidSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.urysohn.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    T25Space X := by
  have s1 : T25Space Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_1 v_embeddable_in_real_line v_nowhere_locally_compact)
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_2 : (TopologyByExample.RigidSpace Empty) → T0Space Empty := by
      intro h1
      exact (TopologyByExample.rigid_t0Space : T0Space Empty)
    have v_t0 : T0Space Empty := (i_2 v_rigid)
    have i_3 : (ZeroDimensionalSpace Empty) → (T0Space Empty) → TotallySeparatedSpace Empty := by
      intro h1 h2
      exact (inferInstance : TotallySeparatedSpace Empty)
    have v_totally_separated : TotallySeparatedSpace Empty := (i_3 v_zero_dimensional v_t0)
    have i_4 : (TotallySeparatedSpace Empty) → T25Space Empty := by
      intro h1
      exact (inferInstance : T25Space Empty)
    have v_urysohn : T25Space Empty := (i_4 v_totally_separated)
    exact v_urysohn
  have s2 : T25Space Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_2 : (TopologyByExample.FixedPointProperty Unit) → T0Space Unit := by
      intro h1
      exact (TopologyByExample.fixedPointProperty_t0Space : T0Space Unit)
    have v_t0 : T0Space Unit := (i_2 v_fixed_point_property)
    have i_3 : (CompletelyRegularSpace Unit) → (T0Space Unit) → TopologyByExample.FunctionallyHausdorffSpace Unit := by
      intro h1 h2
      exact (inferInstance : TopologyByExample.FunctionallyHausdorffSpace Unit)
    have v_functionally_hausdorff : TopologyByExample.FunctionallyHausdorffSpace Unit := (i_3 v_completely_regular v_t0)
    have i_4 : (TopologyByExample.FunctionallyHausdorffSpace Unit) → T25Space Unit := by
      intro h1
      exact (inferInstance : T25Space Unit)
    have v_urysohn : T25Space Unit := (i_4 v_functionally_hausdorff)
    exact v_urysohn
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.t25Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.t25Space_iff h.some).2 s2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.2-markov-menger-implies-strategically-menger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .two X) ↦ (TopologyByExample.CoverGames.Wins.history h1 : TopologyByExample.CoverGames.Wins .point .fin .history X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.alexandrov-t1-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] ↦ (inferInstance : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.almost-discrete-implies-scattered» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] ↦ (TopologyByExample.SampleTrivialResolutions.scattered_of_almostDiscrete : TopologyByExample.ScatteredSpace X)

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
private abbrev «conditional_rule.arc-connected-scattered-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.subsingleton_of_injectivelyPathConnectedSpace_of_scatteredSpace : Subsingleton X)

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
private abbrev «conditional_rule.biconnected-arc-connected-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] ↦ (TopologyByExample.BiconnectedSpace.subsingleton_of_injectivelyPathConnectedSpace : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.biconnected-t2-implies-punctiform» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] [TopologyByExample.BiconnectedSpace X] ↦ (TopologyByExample.PolishSpaces.biconnected_t2_punctiform : TopologyByExample.PunctiformSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [T2Space X] [LocallyConnectedSpace X] ↦ (TopologyByExample.BiconnectedSpace.subsingleton_of_locallyConnectedSpace : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-aleph-one-implies-uncountable» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) ↦ (TopologyByExample.CardinalityAlephOne.not_countable h1 : ¬(Countable X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-at-most-2-to-c-implies-below-measurable» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ↦ (TopologyByExample.BelowMeasurable.two_continuum h1 : TopologyByExample.BelowMeasurable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-at-most-c-implies-cardinality-at-most-2-to-c» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) ↦ (TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_le_two_to_c h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) ↦ (TopologyByExample.CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2 : Cardinal.mk X = Cardinal.continuum)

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
private abbrev «conditional_rule.compact-t0-nonempty-implies-has-closed-point» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [T0Space X] [Nonempty X] ↦ (TopologyByExample.hasClosedPoint_of_compactSpace_t0Space : TopologyByExample.HasClosedPoint X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-t2-biconnected-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.BiconnectedSpace X] ↦ (TopologyByExample.subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace : Subsingleton X)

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
private abbrev «conditional_rule.completely-metrizable-implies-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] ↦ (TopologyByExample.metrizableSpace_of_isCompletelyMetrizableSpace : TopologicalSpace.MetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.completely-normal-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyNormalSpace X] ↦ (inferInstance : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.FSpace X] (h3 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↦ (TopologyByExample.CompactHausdorff.completelyRegular_fSpace_ccc_extremallyDisconnected h3 : ExtremallyDisconnected X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.completely-regular-implies-regular» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] ↦ (inferInstance : RegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.completely-regular-less-than-continuum-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) ↦ (TopologyByExample.PolishSpaces.zeroDimensional_of_completelyRegular_small h2 : ZeroDimensionalSpace X)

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
private abbrev «conditional_rule.conditions-imply-normal-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] [T2Space X] ↦ (TopologyByExample.PropertyCombinations.NormalHausdorff.intro : NormalSpace X ∧ T2Space X)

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
private abbrev «conditional_rule.connected-rothberger-implies-strongly-connected» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .sequence X) ↦ (TopologyByExample.CoverGames.strongly_connected h2 : TopologyByExample.StronglyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [T2Space X] [TopologyByExample.PunctiformSpace X] (h4 : ¬(TopologyByExample.NowhereLocallyCompactSpace X)) ↦ (TopologyByExample.PolishSpaces.connected_t2_punctiform_not_nowhereLocallyCompact_subsingleton h4 : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.connected-totally-disconnected-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] ↦ (subsingleton_of_preconnected_totallyDisconnected : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.connected-zero-dimensional-implies-indiscrete» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [ZeroDimensionalSpace X] ↦ (TopologyByExample.indiscreteTopology_of_preconnectedSpace : IndiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.finite.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.finite.True» : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.first-countable.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.first-countable.True» : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.perfectly-normal.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.perfectly-normal.True» : PerfectlyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.rigid.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.rigid.True» : TopologyByExample.RigidSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.urysohn.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.urysohn.True» : T25Space X)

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
private abbrev «conditional_rule.countable-implies-hereditarily-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.hereditarilyLindelofSpace_of_countable : HereditarilyLindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (inferInstance : LindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-network-implies-hereditarily-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] ↦ (TopologyByExample.CountableNetwork.hereditarilyLindelof : HereditarilyLindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-pi-weight-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] ↦ (TopologyByExample.CountablePiWeight.separable : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-discrete-ultrametrizable» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (fun h ↦ let _ := h; TopologyByExample.ultrametrizable_nat_power : ((DiscreteTopology X) → (TopologyByExample.UltrametrizableSpace (ℕ → X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (⟨fun h ↦ (TopologyByExample.locallyCompactSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyCompactSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyCompactSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩ : ((LocallyCompactSpace (ℕ → X)) → (LocallyCompactSpace X)) ∧ ((LocallyCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((LocallyCompactSpace X) → (CompactSpace X) → (LocallyCompactSpace (ℕ → X))))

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
private abbrev «conditional_rule.countably-compact-fully-t4-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.FullyT4Space X] ↦ (TopologyByExample.compactSpace_of_countablyCompactSpace_of_fullyT4Space : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countably-compact-implies-countably-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] ↦ (inferInstance : TopologyByExample.CountablyParacompactSpace X)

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
private abbrev «conditional_rule.dim-at-most-one-implies-finite-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.DimAtMostOneSpace X] ↦ (TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional : TopologyByExample.FiniteDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-compact-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [CompactSpace X] ↦ (finite_of_compact_of_discrete : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.finiteCantorBendixsonRankSpace_of_discreteTopology : TopologyByExample.FiniteCantorBendixsonRankSpace X)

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
private abbrev «conditional_rule.discrete-implies-scattered» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : TopologyByExample.ScatteredSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-ultrametrizable» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.ultrametrizable_of_discrete : TopologyByExample.UltrametrizableSpace X)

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
private abbrev «conditional_rule.embeds-in-w-group-implies-completely-regular» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] ↦ (TopologyByExample.EmbedsInWGroup.completelyRegular : CompletelyRegularSpace X)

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
private abbrev «conditional_rule.finite-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (Finite.compactSpace : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-implies-countable-endomorphisms» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (TopologyByExample.countableEndomorphisms_of_finite : TopologyByExample.CountableEndomorphisms X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-implies-finitely-many-open-sets» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (TopologyByExample.FiniteOpens.of_finite : Finite (TopologicalSpace.Opens X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-implies-locally-finite» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (TopologyByExample.LocallyFiniteSpace.of_finite : TopologyByExample.LocallyFiniteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finitely-many-open-sets-implies-artinian» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) ↦ (TopologyByExample.FiniteOpens.artinian h1 : TopologyByExample.ArtinianSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finitely-many-open-sets-implies-noetherian» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) ↦ (TopologyByExample.FiniteOpens.noetherian h1 : TopologicalSpace.NoetherianSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-coherent-core-compact-d-space-implies-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.CoherentSpace X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.DSpace X] ↦ (TopologyByExample.CoherentFirstLocal.locallyCompactSpace_of_dSpace : LocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-hemicompact-implies-weakly-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.CompactTests.Hemicompact X] ↦ (TopologyByExample.CompactTests.first_hemi : WeaklyLocallyCompactSpace X)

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
private abbrev «conditional_rule.frechet-urysohn-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [FrechetUrysohnSpace X] ↦ (inferInstance : SequentialSpace X)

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
private abbrev «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» :=
  fun (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] ↦ (TopologyByExample.countableChainCondition_of_hereditarilyLindelofSpace : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.homogeneous-implies-finitely-many-orbits» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] ↦ (TopologyByExample.HomeoGroups.homogeneous_finitelyManyOrbits : TopologyByExample.FinitelyManyOrbitsSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-implies-strongly-connected» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] ↦ (inferInstance : TopologyByExample.StronglyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-second-category-implies-baire» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] (h2 : ¬ IsMeagre (Set.univ : Set X)) ↦ (TopologyByExample.baireSpace_of_preirreducible_not_meagre h2 : BaireSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-t1-sober-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [T1Space X] [TopologyByExample.SoberSpace X] ↦ (TopologyByExample.subsingleton_of_hyperconnected_t1_sober : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-connected» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (TopologyByExample.IndiscreteTopology.preconnectedSpace : PreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-implies-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (inferInstance : TopologyByExample.PathPreconnectedSpace X)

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
private abbrev «conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] ↦ (TopologyByExample.CompactTests.omega_strong h1 : TopologyByExample.CompactTests.KOmega true X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k-omega-1-space-t1-implies-hemicompact» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [T1Space X] ↦ (TopologyByExample.CompactTests.omega_hemi h1 : TopologyByExample.CompactTests.Hemicompact X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k1-space-hemicompact-implies-k-omega-1-space» :=
  fun (X : Type _) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.CompactTests.Hemicompact X] ↦ (TopologyByExample.CompactTests.one_hemi_omega : TopologyByExample.CompactTests.KOmega false X)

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
private abbrev «conditional_rule.kc-space-implies-weak-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] ↦ (TopologyByExample.weakHausdorff_of_kc : TopologyByExample.WeakHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.lc-one-implies-locally-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) ↦ (TopologyByExample.LocalHomotopy.local_of_one h1 : LocallyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.lc-one-implies-semilocally-simply-connected» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) ↦ (TopologyByExample.LocalHomotopy.semiSimple_of_one h1 : TopologyByExample.LocalHomotopy.SemiSimple (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.limit-point-compact-implies-countable-extent» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ↦ (TopologyByExample.countableExtent_of_limitPointCompact h1 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.lindelof-countably-compact-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [LindelofSpace X] [CountablyCompactSpace X] ↦ (LindelofSpace.compactSpace : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.lindelof-implies-weakly-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [LindelofSpace X] ↦ (TopologyByExample.WeaklyLindelofSpace.of_lindelof : TopologyByExample.WeaklyLindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.lindelof-metrizable-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [LindelofSpace X] ↦ (inferInstance : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [CountablyCompactSpace X] ↦ (TopologyByExample.seqCompactSpace_of_exists_linearOrder h1 : SeqCompactSpace X)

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
private abbrev «conditional_rule.linearly-orderable-totally-disconnected-implies-totally-separated» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TotallyDisconnectedSpace X] ↦ (by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.totallySeparatedSpace_of_orderTopology : TotallySeparatedSpace X)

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
private abbrev «conditional_rule.locally-contractible-implies-locally-simply-connected» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) ↦ (TopologyByExample.LocalHomotopy.simple_of_local h1 : TopologyByExample.LocalHomotopy.LocalSimple (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-countable-first-countable-regular-t2-implies-locally-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [FirstCountableTopology X] [RegularSpace X] [T2Space X] ↦ (TopologyByExample.LocallyMetrizableSpace.of_locally_countable : TopologyByExample.LocallyMetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-metrizable-implies-locally-pseudometrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] ↦ (TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable : TopologyByExample.LocallyPseudoMetrizableSpace X)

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
private abbrev «conditional_rule.locally-path-connected-implies-locally-connected» :=
  fun (X : Type _) [TopologicalSpace X] [LocallyPathConnectedSpace X] ↦ (inferInstance : LocallyConnectedSpace X)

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
private abbrev «conditional_rule.menger-implies-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) ↦ (TopologyByExample.CoverGames.menger_lindelof h1 : LindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metacompact-countably-compact-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] [CountablyCompactSpace X] ↦ (TopologyByExample.compactSpace_of_metacompactSpace_of_countablyCompactSpace : CompactSpace X)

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
private abbrev «conditional_rule.noetherian-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] ↦ (inferInstance : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [Nonempty X] ↦ (TopologyByExample.not_nowhere_of_weaklyLocallyCompact : ¬(TopologyByExample.NowhereLocallyCompactSpace X))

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
private abbrev «conditional_rule.normal-strongly-connected-implies-ultraconnected» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyConnectedSpace X] ↦ (TopologyByExample.ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace : TopologyByExample.UltraconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) ↦ (TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2 : TopologyByExample.SequentiallyDiscreteSpace X)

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
private abbrev «conditional_rule.p-space-sequentially-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] ↦ (TopologyByExample.PSpace.sequentiallyDiscreteSpace : TopologyByExample.SequentiallyDiscreteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.para-lindelof-implies-meta-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ParaLindelofSpace X] ↦ (TopologyByExample.meta_of_para : TopologyByExample.MetaLindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.paracompact-countably-compact-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [CountablyCompactSpace X] ↦ (TopologyByExample.compactSpace_of_paracompactSpace_of_countablyCompactSpace : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.paracompact-hyperconnected-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [PreirreducibleSpace X] ↦ (TopologyByExample.compactSpace_of_paracompact_hyperconnected : CompactSpace X)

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
private abbrev «conditional_rule.perfectly-normal-implies-completely-normal» :=
  fun (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] ↦ (inferInstance : CompletelyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.perfectly-normal-implies-countably-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] ↦ (TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace : TopologyByExample.CountablyParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.polish-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ↦ (TopologyByExample.PropertyCombinations.Polish.toSeparable h1 : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-compact» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.compactSpace_prod_iff : (CompactSpace (X × Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-compact.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [CompactSpace Y] ↦ (inferInstance : CompactSpace (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-connected» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.preconnectedSpace_prod_iff : (PreconnectedSpace (X × Y)) ↔ (PreconnectedSpace X) ∧ (PreconnectedSpace Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-connected.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [PreconnectedSpace X] [PreconnectedSpace Y] ↦ (inferInstance : PreconnectedSpace (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-finite» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.finite_prod_iff : (Finite (X × Y)) ↔ (Finite X) ∧ (Finite Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-finite.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Finite X] [Finite Y] ↦ (inferInstance : Finite (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-h-space» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.CWComplexes.prod_admitsHSpaceStructure_iff : (TopologyByExample.AdmitsHSpaceStructure (X × Y)) ↔ (TopologyByExample.AdmitsHSpaceStructure X) ∧ (TopologyByExample.AdmitsHSpaceStructure Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-hyperconnected» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.preirreducibleSpace_prod_iff : (PreirreducibleSpace (X × Y)) ↔ (PreirreducibleSpace X) ∧ (PreirreducibleSpace Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-hyperconnected.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [PreirreducibleSpace X] [PreirreducibleSpace Y] ↦ (inferInstance : PreirreducibleSpace (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-nontrivial-at-least-four-points» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.SmallCardinalities.four_prod : ((Subsingleton X) ∨ (Subsingleton Y) ∨ (4 ≤ Cardinal.mk (X × Y))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-rationally-acyclic-contractible-factor».{uCarrier} :=
  fun (X Y : Type uCarrier) [TopologicalSpace X] [TopologicalSpace Y] ↦ (⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩ : ((ContractibleSpace Y) → (TopologyByExample.RationallyAcyclicSpace X) → (TopologyByExample.RationallyAcyclicSpace (X × Y))) ∧ ((ContractibleSpace Y) → (TopologyByExample.RationallyAcyclicSpace (X × Y)) → (TopologyByExample.RationallyAcyclicSpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.RationallyAcyclicSpace Y) → (TopologyByExample.RationallyAcyclicSpace (X × Y))) ∧ ((ContractibleSpace X) → (TopologyByExample.RationallyAcyclicSpace (X × Y)) → (TopologyByExample.RationallyAcyclicSpace Y)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-strongly-connected» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.stronglyConnectedSpace_prod_iff : (TopologyByExample.StronglyConnectedSpace (X × Y)) ↔ (TopologyByExample.StronglyConnectedSpace X) ∧ (TopologyByExample.StronglyConnectedSpace Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-strongly-connected.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.StronglyConnectedSpace Y] ↦ (inferInstance : TopologyByExample.StronglyConnectedSpace (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-t0» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.t0Space_prod_iff : (T0Space (X × Y)) ↔ (T0Space X) ∧ (T0Space Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-t0.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [T0Space X] [T0Space Y] ↦ (inferInstance : T0Space (X × Y))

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
private abbrev «conditional_rule.pseudocompact-countably-paracompact-countably-compact» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.PseudocompactSpace X] [TopologyByExample.CountablyParacompactSpace X] ↦ (TopologyByExample.countablyCompactSpace_of_pseudocompact_of_countablyParacompact : CountablyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.quasi-sober-t0-implies-sober» :=
  fun (X : Type _) [TopologicalSpace X] [QuasiSober X] [T0Space X] ↦ (TopologyByExample.sober_of_quasiSober : TopologyByExample.SoberSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.realcompact-implies-completely-regular» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] ↦ (inferInstance : CompletelyRegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.realcompact-implies-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] ↦ (inferInstance : T2Space X)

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
private abbrev «conditional_rule.regular-hausdorff-sigma-locally-finite-network-implies-sigma-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.SigmaLocallyFiniteNetwork X] ↦ (TopologyByExample.Networks.Sigma.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] [HereditarilyLindelofSpace X] ↦ (TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace : PerfectlyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-scattered-countable-homeo-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.CountableHomeomorphismGroup X] ↦ (TopologyByExample.HomeoGroups.regular_scattered_countableHomeo_finite : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-sigma-locally-finite-base-implies-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] ↦ (TopologyByExample.SizeThreeGapResolutions.paracompactSpace_of_regular_sigmaLocallyFiniteBase : ParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] ↦ (TopologyByExample.locallyCompactSpace_of_regularSpace_of_weaklyLocallyCompactSpace : LocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-implies-t-d» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.ScatteredGaps.td : TopologyByExample.TDSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] ↦ (inferInstance : T0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) ↦ (TopologyByExample.PolishSpaces.scattered_no_isolated_nowhereLocallyCompact h2 : TopologyByExample.NowhereLocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-open-orbits-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.OpenOrbitsSpace X] ↦ (TopologyByExample.discreteTopology_of_scattered_openOrbits : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [RegularSpace X] [FrechetUrysohnSpace X] [TopologyByExample.CompactOpenHomeoGroup X] ↦ (TopologyByExample.HomeoGroups.weaklyLocallyCompactSpace_of_scattered_compactOpenHomeoGroup : WeaklyLocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-separable-implies-countable-pi-weight» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.SeparableSpace X] ↦ (TopologyByExample.CountablePiWeight.of_scattered : TopologyByExample.CountablePiWeight X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-t1-abelian-homeo-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] [TopologyByExample.AbelianHomeomorphismGroup X] ↦ (TopologyByExample.HomeoGroups.scattered_t1_abelian_finite : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-t1-implies-totally-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] ↦ (inferInstance : TotallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-t1-rigid-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] [TopologyByExample.RigidSpace X] ↦ (TopologyByExample.PolishSpaces.scattered_t1_rigid_discrete : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.WeightAtMostContinuum X] ↦ (TopologyByExample.CompactHausdorff.scattered_weightAtMostContinuum_cardAtMostContinuum : Cardinal.mk X ≤ Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (inferInstance : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-implies-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (inferInstance : LindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-locally-compact-scott-d-space-implies-sober» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] [LocallyCompactSpace X] [TopologyByExample.ScottTopologySpace X] [TopologyByExample.DSpace X] ↦ (TopologyByExample.SecondScott.soberSpace : TopologyByExample.SoberSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-t0-not-smaller-than-continuum-implies-cardinality-c» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] (h3 : ¬(Cardinal.mk X < Cardinal.continuum)) ↦ (TopologyByExample.cardinalityContinuum_of_secondCountable_t0_not_less h3 : Cardinal.mk X = Cardinal.continuum)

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
private abbrev «conditional_rule.sequential-implies-k2-space» :=
  fun (X : Type _) [TopologicalSpace X] [SequentialSpace X] ↦ (TopologyByExample.compactlyGenerated_of_sequential : CompactlyGeneratedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] ↦ (TopologyByExample.SequentiallyDiscreteSpace.discreteTopology : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sigma-compact-implies-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] ↦ (inferInstance : LindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] [RegularSpace X] [T1Space X] [TopologyByExample.PunctiformSpace X] ↦ (TopologyByExample.PolishSpaces.sigmaCompact_regular_t1_punctiform_zeroDimensional : ZeroDimensionalSpace X)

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
private abbrev «conditional_rule.simply-connected-implies-weakly-locally-simply-connected» :=
  fun (X : Type _) [TopologicalSpace X] [SimplyConnectedSpace X] ↦ (TopologyByExample.LocalHomotopy.weak_of_simple : TopologyByExample.LocalHomotopy.WeakLocalSimple (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strategically-menger-implies-menger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .history X) ↦ (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X)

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
private abbrev «conditional_rule.strongly-connected-implies-pseudocompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] ↦ (inferInstance : TopologyByExample.PseudocompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-paracompact-implies-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyParacompactSpace X] ↦ (TopologyByExample.paracompact_of_strong : ParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.submetrizable-countably-compact-implies-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [CountablyCompactSpace X] ↦ (TopologyByExample.metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace : TopologicalSpace.MetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.subparacompact-implies-submetacompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubparacompactSpace X] ↦ (TopologyByExample.submeta_of_subpara : TopologyByExample.SubmetacompactSpace X)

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
private abbrev «conditional_rule.t0-regular-implies-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [T0Space X] [RegularSpace X] ↦ (TopologyByExample.t25Space_of_t0Space_of_regularSpace : T25Space X)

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
private abbrev «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] [TotallyDisconnectedSpace X] [WeaklyLocallyCompactSpace X] ↦ (inferInstance : ZeroDimensionalSpace X)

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
private abbrev «conditional_rule.totally-path-disconnected-finitely-generated-homology-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.FinitelyGeneratedHomologySpace X] ↦ (TopologyByExample.TotallyPathDisconnectedSpace.finite_of_finitelyGeneratedHomology : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-separated-implies-totally-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] ↦ (inferInstance : TotallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.ultraconnected-closed-point-d-space-implies-fixed-point-property» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] [TopologyByExample.DSpace X] ↦ (TopologyByExample.SpecializationContractions.ultraconnected_closedPoint_fixedPoint : TopologyByExample.FixedPointProperty X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.ultranormal-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] ↦ (TopologyByExample.normal_of_ultranormal : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.unique-path-class-implies-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : IsEmpty X ∨ SimplyConnectedSpace X) ↦ (TopologyByExample.pathPreconnectedSpace_of_uniquePathClass h1 : TopologyByExample.PathPreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.urysohn-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [T25Space X] ↦ (inferInstance : T2Space X)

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
private abbrev «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] [TopologyByExample.BiconnectedSpace X] ↦ (TopologyByExample.subsingleton_of_weaklyLocallyCompactSpace_of_t2Space_of_biconnectedSpace : Subsingleton X)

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
private abbrev «conditional_rule.well-filtered-core-compact-implies-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoreCompactSpace X] ↦ (TopologyByExample.locallyCompactSpace_of_wellFiltered_of_coreCompact : LocallyCompactSpace X)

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


private theorem propLogic0 (P1 P2 : Prop) : (P2) → ((P2) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic1 (P1 P2 : Prop) : (P1) → ((P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic2 (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic3 (P1 P2 P3 : Prop) : (P1) → (P2) → ((P1) → (P2) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic4 (P1 P2 P3 : Prop) : (P3) → (P2) → ((P3) → (P2) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic5 (P1 P2 P3 : Prop) : (P2) → (P3) → ((P2) → (P3) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic6 (P1 P2 : Prop) : (¬(P1)) → ((P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic7 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic8 (P1 P2 : Prop) : (¬(P2)) → ((P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic9 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic10 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic11 (P1 P2 : Prop) : (P2) → ((P2) → (¬(P1))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic12 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (¬(P1)) → (P2)) → (P1) := by
  classical
  tauto

private theorem propLogic13 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic14 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (P4) → (P5) → ((P2) → (P1) → (P4) → (P5) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic15 (P1 P2 : Prop) : (¬(P2)) → ((¬(P2)) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic16 (P1 P2 P3 P4 : Prop) : (P1) → (P2) → (P3) → ((P1) → (P2) → (P3) → (P4)) → (P4) := by
  classical
  tauto

private theorem propLogic17 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P3) → ((P2) → (P1) → (P4) → (¬(P3))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic18 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P2)) → ((P3) → (P4) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic19 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic20 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic21 (P1 P2 : Prop) : (P1) → ((P1) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic22 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic23 (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic24 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P1)) → ((P3) → (P4) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic25 (P1 P2 P3 P4 : Prop) : (P4) → (P1) → (¬(P3)) → ((P2) → (P4) → (P1) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic26 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic27 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic28 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P2)) → ((P3) → (P4) → (¬(P2)) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic29 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic30 (P1 P2 P3 P4 : Prop) : (P3) → (P1) → (¬(P4)) → ((P3) → (P1) → (P2) → (P4)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic31 (P1 P2 P3 P4 : Prop) : (P3) → (P1) → (¬(P2)) → ((P4) → (P3) → (P1) → (P2)) → (¬(P4)) := by
  classical
  tauto

private theorem propLogic32 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic33 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic34 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic35 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P4) → (P1) → (¬(P5)) → ((P3) → (P2) → (P4) → (P1) → (P5)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic36 (P1 P2 P3 P4 : Prop) : (P1) → (P2) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P4)) := by
  classical
  tauto

private theorem propLogic37 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P2)) → ((P1) → (P4) → (P3) → (P2)) → (¬(P4)) := by
  classical
  tauto

private theorem propLogic38 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P5) → (P3) → (¬(P4)) → ((P1) → (P5) → (P3) → (¬(P2)) → (P4)) → (P2) := by
  classical
  tauto

private theorem propLogic39 (P1 P2 : Prop) : (P2) → ((P1) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic40 (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (P1) → ((P4) → (P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic41 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P3) → (P1) → (¬(P5)) → ((P4) → (P2) → (P3) → (P1) → (P5)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic42 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P2) → (P3) → (¬(P5)) → ((P4) → (P1) → (P2) → (P3) → (P5)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic43 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P3) → (P2) → (¬(P5)) → ((P4) → (P3) → (P2) → (P1) → (P5)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic44 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (¬(P1)) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic45 (P1 P2 P3 : Prop) : (¬(P3)) → (¬(P2)) → ((((P3) ∨ (P2) ∨ (P1)))) → (P1) := by
  classical
  tauto

private theorem propLogic46 (P1 P2 P3 : Prop) : (¬(P1)) → (((P3) ↔ (P2) ∧ (P1))) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic47 (P1 P2 P3 : Prop) : (¬(P2)) → (((P3) ↔ (P2) ∧ (P1))) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic48 (P1 P2 P3 : Prop) : (¬(P3)) → (¬(P2)) → ((P1) → (¬(P3)) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic49 (P1 P2 P3 : Prop) : (¬(P1)) → ((((P3) → (P2)) ∧ ((P3) → (P1)) ∧ ((P2) → (P1) → (P3)))) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic50 (P1 P2 : Prop) : (P1) → ((((P1) → (P2)))) → (P2) := by
  classical
  tauto

private theorem propLogic51 (P1 P2 P3 : Prop) : (¬(P1)) → (((P2) ↔ (P1) ∧ (P3))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic52 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P3) → ((((P2) → (P3) → (P4)) ∧ ((P2) → (P4) → (P3)) ∧ ((P1) → (P5) → (P4)) ∧ ((P1) → (P4) → (P5)))) → (P4) := by
  classical
  tauto



private theorem fact0 : Cardinal.mk TopologyByExample.OmegaOne ≤ 2 ^ Cardinal.continuum := TopologyByExample.omegaOne_cardinalityAtMostTwoToContinuum

private theorem fact1 : TopologyByExample.BelowMeasurable TopologyByExample.OmegaOne := by
  have h2 : (Cardinal.mk TopologyByExample.OmegaOne ≤ 2 ^ Cardinal.continuum) → (TopologyByExample.BelowMeasurable TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.cardinality-at-most-2-to-c-implies-below-measurable» (X := X) (h1 := h1) : TopologyByExample.BelowMeasurable TopologyByExample.OmegaOne)
  have h1 : TopologyByExample.BelowMeasurable TopologyByExample.OmegaOne := propLogic0 (TopologyByExample.BelowMeasurable TopologyByExample.OmegaOne) (Cardinal.mk TopologyByExample.OmegaOne ≤ 2 ^ Cardinal.continuum) fact0 h2
  exact h1

private theorem fact2 : Cardinal.mk TopologyByExample.OmegaOne = Cardinal.aleph 1 := TopologyByExample.OrdinalCardinalities.omegaOne

private theorem fact3 : TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne := TopologyByExample.PointGames.omegaOne.2

private theorem fact4 : CompletelyRegularSpace TopologyByExample.OmegaOne := by
  have h6 : (TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne) → (CompletelyRegularSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne := h1
    exact («conditional_rule.embeds-in-w-group-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.OmegaOne)
  have h5 : CompletelyRegularSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyRegularSpace TopologyByExample.OmegaOne) (TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne) fact3 h6
  exact h5

private theorem fact5 : RegularSpace TopologyByExample.OmegaOne := by
  have h7 : (CompletelyRegularSpace TopologyByExample.OmegaOne) → (RegularSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : CompletelyRegularSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace TopologyByExample.OmegaOne)
  have h4 : RegularSpace TopologyByExample.OmegaOne := propLogic1 (CompletelyRegularSpace TopologyByExample.OmegaOne) (RegularSpace TopologyByExample.OmegaOne) fact4 h7
  exact h4

private theorem fact6 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology

private theorem fact7 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h9 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h8 : T2Space TopologyByExample.OmegaOne := propLogic1 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact6 h9
    exact h8

private theorem fact8 : RegularSpace TopologyByExample.OmegaOne ∧ T2Space TopologyByExample.OmegaOne := by
  have h10 : (RegularSpace TopologyByExample.OmegaOne) → (T2Space TopologyByExample.OmegaOne) → (RegularSpace TopologyByExample.OmegaOne ∧ T2Space TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : RegularSpace TopologyByExample.OmegaOne := h1
    let : T2Space TopologyByExample.OmegaOne := h2
    exact («conditional_rule.conditions-imply-regular-hausdorff» (X := X) : RegularSpace TopologyByExample.OmegaOne ∧ T2Space TopologyByExample.OmegaOne)
  have h3 : RegularSpace TopologyByExample.OmegaOne ∧ T2Space TopologyByExample.OmegaOne := propLogic2 (RegularSpace TopologyByExample.OmegaOne) (RegularSpace TopologyByExample.OmegaOne ∧ T2Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) fact5 fact7 h10
  exact h3

private theorem fact9 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace

private theorem fact10 : T1Space TopologyByExample.OmegaOne := by
  have h13 : (T2Space TopologyByExample.OmegaOne) → (T1Space TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : T2Space TopologyByExample.OmegaOne := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.OmegaOne)
  have h12 : T1Space TopologyByExample.OmegaOne := propLogic0 (T1Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) fact7 h13
  exact h12

private theorem fact11 : TotallyDisconnectedSpace TopologyByExample.OmegaOne := by
  have h14 : (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) → (T1Space TopologyByExample.OmegaOne) → (TotallyDisconnectedSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := h1
    let : T1Space TopologyByExample.OmegaOne := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.OmegaOne)
  have h11 : TotallyDisconnectedSpace TopologyByExample.OmegaOne := propLogic3 (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) fact9 fact10 h14
  exact h11

private theorem fact12 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace

private theorem fact13 : CompactlyGeneratedSpace TopologyByExample.OmegaOne := by
  have h17 : (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (T2Space TopologyByExample.OmegaOne) → (CompactlyGeneratedSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := h1
    let : T2Space TopologyByExample.OmegaOne := h2
    exact («conditional_rule.weakly-locally-compact-t2-implies-k2-space» (X := X) : CompactlyGeneratedSpace TopologyByExample.OmegaOne)
  have h16 : CompactlyGeneratedSpace TopologyByExample.OmegaOne := propLogic4 (CompactlyGeneratedSpace TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) fact12 fact7 h17
  exact h16

private theorem fact14 : TopologyByExample.KCSpace TopologyByExample.OmegaOne := by
  have h20 : (T2Space TopologyByExample.OmegaOne) → (TopologyByExample.KCSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : T2Space TopologyByExample.OmegaOne := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace TopologyByExample.OmegaOne)
  have h19 : TopologyByExample.KCSpace TopologyByExample.OmegaOne := propLogic0 (TopologyByExample.KCSpace TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) fact7 h20
  exact h19

private theorem fact15 : TopologyByExample.WeakHausdorffSpace TopologyByExample.OmegaOne := by
  have h21 : (TopologyByExample.KCSpace TopologyByExample.OmegaOne) → (TopologyByExample.WeakHausdorffSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TopologyByExample.KCSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.kc-space-implies-weak-hausdorff» (X := X) : TopologyByExample.WeakHausdorffSpace TopologyByExample.OmegaOne)
  have h18 : TopologyByExample.WeakHausdorffSpace TopologyByExample.OmegaOne := propLogic1 (TopologyByExample.KCSpace TopologyByExample.OmegaOne) (TopologyByExample.WeakHausdorffSpace TopologyByExample.OmegaOne) fact14 h21
  exact h18

private theorem fact16 : CompactlyGeneratedSpace TopologyByExample.OmegaOne ∧ TopologyByExample.WeakHausdorffSpace TopologyByExample.OmegaOne := by
  have h22 : (CompactlyGeneratedSpace TopologyByExample.OmegaOne) → (TopologyByExample.WeakHausdorffSpace TopologyByExample.OmegaOne) → (CompactlyGeneratedSpace TopologyByExample.OmegaOne ∧ TopologyByExample.WeakHausdorffSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : CompactlyGeneratedSpace TopologyByExample.OmegaOne := h1
    let : TopologyByExample.WeakHausdorffSpace TopologyByExample.OmegaOne := h2
    exact («conditional_rule.k2-space-weak-hausdorff-implies-cgwh» (X := X) : CompactlyGeneratedSpace TopologyByExample.OmegaOne ∧ TopologyByExample.WeakHausdorffSpace TopologyByExample.OmegaOne)
  have h15 : CompactlyGeneratedSpace TopologyByExample.OmegaOne ∧ TopologyByExample.WeakHausdorffSpace TopologyByExample.OmegaOne := propLogic5 (CompactlyGeneratedSpace TopologyByExample.OmegaOne ∧ TopologyByExample.WeakHausdorffSpace TopologyByExample.OmegaOne) (CompactlyGeneratedSpace TopologyByExample.OmegaOne) (TopologyByExample.WeakHausdorffSpace TopologyByExample.OmegaOne) fact13 fact15 h22
  exact h15

private theorem fact17 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne := by
  have h25 : (TotallyDisconnectedSpace TopologyByExample.OmegaOne) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne)
  have h24 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne := propLogic1 (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne) fact11 h25
  exact h24

private theorem fact18 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace

private theorem fact19 : ¬(Finite TopologyByExample.OmegaOne) := by
  have h27 : (Finite TopologyByExample.OmegaOne) → (CompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : Finite TopologyByExample.OmegaOne := h1
    exact («conditional_rule.finite-implies-compact» (X := X) : CompactSpace TopologyByExample.OmegaOne)
  have h26 : ¬(Finite TopologyByExample.OmegaOne) := propLogic6 (CompactSpace TopologyByExample.OmegaOne) (Finite TopologyByExample.OmegaOne) fact18 h27
  exact h26

private theorem fact20 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.OmegaOne) := by
  have h28 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne) → (TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.OmegaOne) → (Finite TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne := h1
    let : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.OmegaOne := h2
    exact («conditional_rule.totally-path-disconnected-finitely-generated-homology-implies-finite» (X := X) : Finite TopologyByExample.OmegaOne)
  have h23 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.OmegaOne) := propLogic7 (Finite TopologyByExample.OmegaOne) (TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.OmegaOne) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne) fact17 fact19 h28
  exact h23

private theorem fact21 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_finiteRank

private theorem fact22 : ¬(DiscreteTopology TopologyByExample.OmegaOne) := by
  have h31 : (DiscreteTopology TopologyByExample.OmegaOne) → (TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : DiscreteTopology TopologyByExample.OmegaOne := h1
    exact («conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := X) : TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOne)
  have h30 : ¬(DiscreteTopology TopologyByExample.OmegaOne) := propLogic8 (DiscreteTopology TopologyByExample.OmegaOne) (TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOne) fact21 h31
  exact h30

private theorem fact23 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OmegaOne) := by
  have h32 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OmegaOne) → (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) → (DiscreteTopology TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OmegaOne := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := h2
    exact («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.OmegaOne)
  have h29 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OmegaOne) := propLogic9 (DiscreteTopology TopologyByExample.OmegaOne) (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OmegaOne) (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) fact9 fact22 h32
  exact h29

private theorem fact24 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOne) := by
  have h36 : (T2Space TopologyByExample.OmegaOne) → (LocallyPathConnectedSpace TopologyByExample.OmegaOne) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : T2Space TopologyByExample.OmegaOne := h1
    let : LocallyPathConnectedSpace TopologyByExample.OmegaOne := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OmegaOne)
  have h35 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOne) := propLogic7 (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OmegaOne) (LocallyPathConnectedSpace TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) fact7 fact23 h36
  exact h35

private theorem fact25 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.OmegaOne)) := by
  have h37 : (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.OmegaOne)) → (LocallyPathConnectedSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.lc-one-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.OmegaOne)
  have h34 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.OmegaOne)) := propLogic8 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.OmegaOne)) (LocallyPathConnectedSpace TopologyByExample.OmegaOne) fact24 h37
  exact h34

private theorem fact26 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.OmegaOne)) := by
  have h38 : (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.OmegaOne)) → (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.locally-simply-connected-implies-lc-one» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.OmegaOne))
  have h33 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.OmegaOne)) := propLogic6 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.OmegaOne)) (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.OmegaOne)) fact25 h38
  exact h33

private theorem fact27 : LocallyCompactSpace TopologyByExample.OmegaOne := by
  have h41 : (RegularSpace TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (LocallyCompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : RegularSpace TopologyByExample.OmegaOne := h1
    let : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := h2
    exact («conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := X) : LocallyCompactSpace TopologyByExample.OmegaOne)
  have h40 : LocallyCompactSpace TopologyByExample.OmegaOne := propLogic5 (LocallyCompactSpace TopologyByExample.OmegaOne) (RegularSpace TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) fact5 fact12 h41
  exact h40

private theorem fact28 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne := by
  have h42 : (LocallyCompactSpace TopologyByExample.OmegaOne) → (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : LocallyCompactSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.locally-compact-implies-core-compact» (X := X) : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne)
  have h39 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne := propLogic0 (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne) (LocallyCompactSpace TopologyByExample.OmegaOne) fact27 h42
  exact h39

private theorem fact29 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition

private theorem fact30 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) := by
  have h45 : (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) → (∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h44 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) := propLogic6 (∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) fact29 h45
  exact h44

private theorem fact31 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne ∧ TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) := by
  have h46 : (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne ∧ TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) → (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.polish-implies-separable» (X := X) (h1 := h1) : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne)
  have h43 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne ∧ TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) := propLogic8 (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne ∧ TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) fact30 h46
  exact h43

private theorem fact32 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded

private theorem fact33 : CountablyCompactSpace TopologyByExample.OmegaOne := by
  have h50 : (∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s)) → (CountablyCompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.omega-bounded-implies-countably-compact» (X := X) (h1 := h1) : CountablyCompactSpace TopologyByExample.OmegaOne)
  have h49 : CountablyCompactSpace TopologyByExample.OmegaOne := propLogic0 (CountablyCompactSpace TopologyByExample.OmegaOne) (∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s)) fact32 h50
  exact h49

private theorem fact34 : ∀ s : Set TopologyByExample.OmegaOne, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h51 : (CountablyCompactSpace TopologyByExample.OmegaOne) → (∀ s : Set TopologyByExample.OmegaOne, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : CountablyCompactSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.countably-compact-implies-limit-point-compact» (X := X) : ∀ s : Set TopologyByExample.OmegaOne, s.Infinite → ∃ x, AccPt x (𝓟 s))
  have h48 : ∀ s : Set TopologyByExample.OmegaOne, s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogic1 (CountablyCompactSpace TopologyByExample.OmegaOne) (∀ s : Set TopologyByExample.OmegaOne, s.Infinite → ∃ x, AccPt x (𝓟 s)) fact33 h51
  exact h48

private theorem fact35 : ∀ s : Set TopologyByExample.OmegaOne, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  have h52 : (∀ s : Set TopologyByExample.OmegaOne, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set TopologyByExample.OmegaOne, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.limit-point-compact-implies-countable-extent» (X := X) (h1 := h1) : ∀ s : Set TopologyByExample.OmegaOne, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  have h47 : ∀ s : Set TopologyByExample.OmegaOne, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := propLogic0 (∀ s : Set TopologyByExample.OmegaOne, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (∀ s : Set TopologyByExample.OmegaOne, s.Infinite → ∃ x, AccPt x (𝓟 s)) fact34 h52
  exact h47

private theorem fact36 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OmegaOne.bddAbove_of_countable

private theorem fact37 : ¬(LindelofSpace TopologyByExample.OmegaOne) := by
  have h54 : (LindelofSpace TopologyByExample.OmegaOne) → (TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : LindelofSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.lindelof-implies-weakly-lindelof» (X := X) : TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne)
  have h53 : ¬(LindelofSpace TopologyByExample.OmegaOne) := propLogic8 (LindelofSpace TopologyByExample.OmegaOne) (TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) fact36 h54
  exact h53

private theorem fact38 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology

private theorem fact39 : TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOne := by
  have h56 : (FirstCountableTopology TopologyByExample.OmegaOne) → (TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : FirstCountableTopology TopologyByExample.OmegaOne := h1
    exact («conditional_rule.first-countable-implies-countable-pi-character» (X := X) : TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOne)
  have h55 : TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOne := propLogic0 (TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOne) (FirstCountableTopology TopologyByExample.OmegaOne) fact38 h56
  exact h55

private theorem fact40 : ¬(TopologyByExample.CountablePiWeight TopologyByExample.OmegaOne) := by
  have h58 : (TopologyByExample.CountablePiWeight TopologyByExample.OmegaOne) → (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TopologyByExample.CountablePiWeight TopologyByExample.OmegaOne := h1
    exact («conditional_rule.countable-pi-weight-implies-separable» (X := X) : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne)
  have h57 : ¬(TopologyByExample.CountablePiWeight TopologyByExample.OmegaOne) := propLogic8 (TopologyByExample.CountablePiWeight TopologyByExample.OmegaOne) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) fact30 h58
  exact h57

private theorem fact41 : ¬(SigmaCompactSpace TopologyByExample.OmegaOne) := by
  have h61 : (SigmaCompactSpace TopologyByExample.OmegaOne) → (LindelofSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : SigmaCompactSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.sigma-compact-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.OmegaOne)
  have h60 : ¬(SigmaCompactSpace TopologyByExample.OmegaOne) := propLogic6 (LindelofSpace TopologyByExample.OmegaOne) (SigmaCompactSpace TopologyByExample.OmegaOne) fact37 h61
  exact h60

private theorem fact42 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.OmegaOne) := by
  have h62 : (TopologyByExample.CompactTests.Hemicompact TopologyByExample.OmegaOne) → (SigmaCompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TopologyByExample.CompactTests.Hemicompact TopologyByExample.OmegaOne := h1
    exact («conditional_rule.hemicompact-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.OmegaOne)
  have h59 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.OmegaOne) := propLogic8 (TopologyByExample.CompactTests.Hemicompact TopologyByExample.OmegaOne) (SigmaCompactSpace TopologyByExample.OmegaOne) fact41 h62
  exact h59

private theorem fact43 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne := by
  have h64 : (CountablyCompactSpace TopologyByExample.OmegaOne) → (TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : CountablyCompactSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.countably-compact-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne)
  have h63 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne := propLogic1 (CountablyCompactSpace TopologyByExample.OmegaOne) (TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne) fact33 h64
  exact h63

private theorem fact44 : ¬(ParacompactSpace TopologyByExample.OmegaOne) := by
  have h66 : (ParacompactSpace TopologyByExample.OmegaOne) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (CompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : ParacompactSpace TopologyByExample.OmegaOne := h1
    let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
    exact («conditional_rule.paracompact-countably-compact-implies-compact» (X := X) : CompactSpace TopologyByExample.OmegaOne)
  have h65 : ¬(ParacompactSpace TopologyByExample.OmegaOne) := propLogic10 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (ParacompactSpace TopologyByExample.OmegaOne) fact33 fact18 h66
  exact h65

private theorem fact45 : FrechetUrysohnSpace TopologyByExample.OmegaOne := by
  have h68 : (FirstCountableTopology TopologyByExample.OmegaOne) → (FrechetUrysohnSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : FirstCountableTopology TopologyByExample.OmegaOne := h1
    exact («conditional_rule.first-countable-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace TopologyByExample.OmegaOne)
  have h67 : FrechetUrysohnSpace TopologyByExample.OmegaOne := propLogic1 (FirstCountableTopology TopologyByExample.OmegaOne) (FrechetUrysohnSpace TopologyByExample.OmegaOne) fact38 h68
  exact h67

private theorem fact46 : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h70 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := h1) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne)
    have h69 : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne := propLogic0 (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact6 h70
    exact h69

private theorem condition47 : Nonempty TopologyByExample.OmegaOne := by
  have h73 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h73

private theorem fact48 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OmegaOne) := by
  have h74 : Nonempty TopologyByExample.OmegaOne := condition47
  have h75 : (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OmegaOne)) := by
    clear * - h74
    let X : Type _ := TopologyByExample.OmegaOne
    let : Nonempty TopologyByExample.OmegaOne := h74
    intro h1
    let : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := X) : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OmegaOne))
  have h72 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OmegaOne) := propLogic11 (TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) fact12 h75
  exact h72

private theorem fact49 : TopologyByExample.HasIsolatedPoint TopologyByExample.OmegaOne := by
  have h76 : (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) → (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OmegaOne)) → (TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := X) (h2 := h2) : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OmegaOne)
  have h71 : TopologyByExample.HasIsolatedPoint TopologyByExample.OmegaOne := propLogic12 (TopologyByExample.HasIsolatedPoint TopologyByExample.OmegaOne) (TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OmegaOne) (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) fact9 fact48 h76
  exact h71

private theorem fact50 : TopologyByExample.KCSquare TopologyByExample.OmegaOne := by
  have h78 : (T2Space TopologyByExample.OmegaOne) → (TopologyByExample.KCSquare TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : T2Space TopologyByExample.OmegaOne := h1
    exact («conditional_rule.t2-implies-kc-square» (X := X) : TopologyByExample.KCSquare TopologyByExample.OmegaOne)
  have h77 : TopologyByExample.KCSquare TopologyByExample.OmegaOne := propLogic0 (TopologyByExample.KCSquare TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) fact7 h78
  exact h77

private theorem fact51 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace

private theorem fact52 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) := by
  have h82 : (TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) → (PerfectlyNormalSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.OmegaOne)
  have h81 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) := propLogic8 (TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) (PerfectlyNormalSpace TopologyByExample.OmegaOne) fact51 h82
  exact h81

private theorem fact53 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.OmegaOne) := by
  have h83 : (TopologyByExample.SubmetrizableSpace TopologyByExample.OmegaOne) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.OmegaOne := h1
    let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
    exact («conditional_rule.submetrizable-countably-compact-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne)
  have h80 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.OmegaOne) := propLogic13 (CountablyCompactSpace TopologyByExample.OmegaOne) (TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) (TopologyByExample.SubmetrizableSpace TopologyByExample.OmegaOne) fact33 fact52 h83
  exact h80

private theorem fact54 : ¬(TopologyByExample.SeparableCompression TopologyByExample.OmegaOne) := by
  have h84 : (TopologyByExample.SeparableCompression TopologyByExample.OmegaOne) → (TopologyByExample.SubmetrizableSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TopologyByExample.SeparableCompression TopologyByExample.OmegaOne := h1
    exact («conditional_rule.separable-compression-implies-submetrizable» (X := X) : TopologyByExample.SubmetrizableSpace TopologyByExample.OmegaOne)
  have h79 : ¬(TopologyByExample.SeparableCompression TopologyByExample.OmegaOne) := propLogic8 (TopologyByExample.SeparableCompression TopologyByExample.OmegaOne) (TopologyByExample.SubmetrizableSpace TopologyByExample.OmegaOne) fact53 h84
  exact h79

private theorem fact55 : TopologyByExample.LocallyCountableSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.locallyCountable

private theorem fact56 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.OmegaOne := by
  have h86 : (TopologyByExample.LocallyCountableSpace TopologyByExample.OmegaOne) → (FirstCountableTopology TopologyByExample.OmegaOne) → (RegularSpace TopologyByExample.OmegaOne) → (T2Space TopologyByExample.OmegaOne) → (TopologyByExample.LocallyMetrizableSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2 h3 h4
    let : TopologyByExample.LocallyCountableSpace TopologyByExample.OmegaOne := h1
    let : FirstCountableTopology TopologyByExample.OmegaOne := h2
    let : RegularSpace TopologyByExample.OmegaOne := h3
    let : T2Space TopologyByExample.OmegaOne := h4
    exact («conditional_rule.locally-countable-first-countable-regular-t2-implies-locally-metrizable» (X := X) : TopologyByExample.LocallyMetrizableSpace TopologyByExample.OmegaOne)
  have h85 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.OmegaOne := propLogic14 (FirstCountableTopology TopologyByExample.OmegaOne) (TopologyByExample.LocallyCountableSpace TopologyByExample.OmegaOne) (TopologyByExample.LocallyMetrizableSpace TopologyByExample.OmegaOne) (RegularSpace TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) fact55 fact38 fact5 fact7 h86
  exact h85

private theorem fact57 : ¬(Subsingleton TopologyByExample.OmegaOne) := by
  have h89 : (Subsingleton TopologyByExample.OmegaOne) → (PerfectlyNormalSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : Subsingleton TopologyByExample.OmegaOne := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.perfectly-normal.True» (X := X) : PerfectlyNormalSpace TopologyByExample.OmegaOne)
  have h88 : ¬(Subsingleton TopologyByExample.OmegaOne) := propLogic6 (PerfectlyNormalSpace TopologyByExample.OmegaOne) (Subsingleton TopologyByExample.OmegaOne) fact51 h89
  exact h88

private theorem fact58 : Nontrivial TopologyByExample.OmegaOne := by
  have h90 : (¬(Subsingleton TopologyByExample.OmegaOne)) → (Nontrivial TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.not-subsingleton-implies-nondegenerate» (X := X) (h1 := h1) : Nontrivial TopologyByExample.OmegaOne)
  have h87 : Nontrivial TopologyByExample.OmegaOne := propLogic15 (Nontrivial TopologyByExample.OmegaOne) (Subsingleton TopologyByExample.OmegaOne) fact57 h90
  exact h87

private theorem fact59 : TotallySeparatedSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h92 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (TotallyDisconnectedSpace TopologyByExample.OmegaOne) → (TotallySeparatedSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : TotallyDisconnectedSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-totally-disconnected-implies-totally-separated» (X := X) (h1 := h1) : TotallySeparatedSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-totally-disconnected-implies-totally-separated» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TotallySeparatedSpace TopologyByExample.OmegaOne)
    have h91 : TotallySeparatedSpace TopologyByExample.OmegaOne := propLogic3 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (TotallySeparatedSpace TopologyByExample.OmegaOne) fact6 fact11 h92
    exact h91

private theorem fact60 : TopologyByExample.OrdinalTopologySpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.ordinalTopology

private theorem fact61 : ¬(TopologyByExample.StronglyParacompactSpace TopologyByExample.OmegaOne) := by
  have h94 : (TopologyByExample.StronglyParacompactSpace TopologyByExample.OmegaOne) → (ParacompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TopologyByExample.StronglyParacompactSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.strongly-paracompact-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.OmegaOne)
  have h93 : ¬(TopologyByExample.StronglyParacompactSpace TopologyByExample.OmegaOne) := propLogic6 (ParacompactSpace TopologyByExample.OmegaOne) (TopologyByExample.StronglyParacompactSpace TopologyByExample.OmegaOne) fact44 h94
  exact h93

private theorem fact62 : ZeroDimensionalSpace TopologyByExample.OmegaOne := by
  have h96 : (T2Space TopologyByExample.OmegaOne) → (TotallyDisconnectedSpace TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (ZeroDimensionalSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2 h3
    let : T2Space TopologyByExample.OmegaOne := h1
    let : TotallyDisconnectedSpace TopologyByExample.OmegaOne := h2
    let : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := h3
    exact («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.OmegaOne)
  have h95 : ZeroDimensionalSpace TopologyByExample.OmegaOne := propLogic16 (T2Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) (ZeroDimensionalSpace TopologyByExample.OmegaOne) fact7 fact11 fact12 h96
  exact h95

private theorem fact63 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) := by
  have h101 : (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) → (FrechetUrysohnSpace TopologyByExample.OmegaOne) → (DiscreteTopology TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne := h1
    let : FrechetUrysohnSpace TopologyByExample.OmegaOne := h2
    exact («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.OmegaOne)
  have h100 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) := propLogic10 (DiscreteTopology TopologyByExample.OmegaOne) (FrechetUrysohnSpace TopologyByExample.OmegaOne) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) fact45 fact22 h101
  exact h100

private theorem fact64 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne := by
  have h102 : (T1Space TopologyByExample.OmegaOne) → (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne)) → (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : T1Space TopologyByExample.OmegaOne := h1
    exact («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := X) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne)
  have h99 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne := propLogic12 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) fact10 fact63 h102
  exact h99

private theorem fact65 : ¬(TopologyByExample.FSpace TopologyByExample.OmegaOne) := by
  have h103 : (TopologyByExample.FSpace TopologyByExample.OmegaOne) → (CompletelyRegularSpace TopologyByExample.OmegaOne) → (T2Space TopologyByExample.OmegaOne) → (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2 h3
    let : TopologyByExample.FSpace TopologyByExample.OmegaOne := h1
    let : CompletelyRegularSpace TopologyByExample.OmegaOne := h2
    let : T2Space TopologyByExample.OmegaOne := h3
    exact («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := X) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne))
  have h98 : ¬(TopologyByExample.FSpace TopologyByExample.OmegaOne) := propLogic17 (CompletelyRegularSpace TopologyByExample.OmegaOne) (TopologyByExample.FSpace TopologyByExample.OmegaOne) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) fact4 fact7 fact64 h103
  exact h98

private theorem fact66 : ¬(TopologyByExample.ZeroSetFSpace TopologyByExample.OmegaOne) := by
  have h104 : (TopologyByExample.ZeroSetFSpace TopologyByExample.OmegaOne) → (TopologyByExample.FSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TopologyByExample.ZeroSetFSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.zero-set-f-space-implies-f-space» (X := X) : TopologyByExample.FSpace TopologyByExample.OmegaOne)
  have h97 : ¬(TopologyByExample.ZeroSetFSpace TopologyByExample.OmegaOne) := propLogic6 (TopologyByExample.FSpace TopologyByExample.OmegaOne) (TopologyByExample.ZeroSetFSpace TopologyByExample.OmegaOne) fact65 h104
  exact h97

private theorem fact67 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OmegaOne) := by
  have h106 : (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) → (T1Space TopologyByExample.OmegaOne) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OmegaOne) → (Finite TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2 h3
    let : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := h1
    let : T1Space TopologyByExample.OmegaOne := h2
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OmegaOne := h3
    exact («conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := X) : Finite TopologyByExample.OmegaOne)
  have h105 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OmegaOne) := propLogic18 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OmegaOne) (Finite TopologyByExample.OmegaOne) (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) fact9 fact10 fact19 h106
  exact h105

private theorem fact68 : TopologyByExample.PunctiformSpace TopologyByExample.OmegaOne := by
  have h108 : (TotallyDisconnectedSpace TopologyByExample.OmegaOne) → (TopologyByExample.PunctiformSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.totally-disconnected-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace TopologyByExample.OmegaOne)
  have h107 : TopologyByExample.PunctiformSpace TopologyByExample.OmegaOne := propLogic0 (TopologyByExample.PunctiformSpace TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) fact11 h108
  exact h107

private theorem fact69 : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOne) := by
  have h110 : (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOne) → (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) → (Subsingleton TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOne := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := h2
    exact («conditional_rule.arc-connected-scattered-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.OmegaOne)
  have h109 : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOne) := propLogic19 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOne) (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (Subsingleton TopologyByExample.OmegaOne) fact9 fact57 h110
  exact h109

private theorem fact70 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h113 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h112 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact6 h113
    exact h112

private theorem fact71 : CompletelyNormalSpace TopologyByExample.OmegaOne ∧ T2Space TopologyByExample.OmegaOne := by
  have h114 : (CompletelyNormalSpace TopologyByExample.OmegaOne) → (T2Space TopologyByExample.OmegaOne) → (CompletelyNormalSpace TopologyByExample.OmegaOne ∧ T2Space TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : CompletelyNormalSpace TopologyByExample.OmegaOne := h1
    let : T2Space TopologyByExample.OmegaOne := h2
    exact («conditional_rule.conditions-imply-completely-normal-hausdorff» (X := X) : CompletelyNormalSpace TopologyByExample.OmegaOne ∧ T2Space TopologyByExample.OmegaOne)
  have h111 : CompletelyNormalSpace TopologyByExample.OmegaOne ∧ T2Space TopologyByExample.OmegaOne := propLogic2 (CompletelyNormalSpace TopologyByExample.OmegaOne) (CompletelyNormalSpace TopologyByExample.OmegaOne ∧ T2Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) fact70 fact7 h114
  exact h111

private theorem fact72 : TopologyByExample.TDSpace TopologyByExample.OmegaOne := by
  have h118 : (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) → (TopologyByExample.TDSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.scattered-implies-t-d» (X := X) : TopologyByExample.TDSpace TopologyByExample.OmegaOne)
  have h117 : TopologyByExample.TDSpace TopologyByExample.OmegaOne := propLogic1 (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (TopologyByExample.TDSpace TopologyByExample.OmegaOne) fact9 h118
  exact h117

private theorem fact73 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOne) := by
  have h120 : (AlexandrovDiscrete TopologyByExample.OmegaOne) → (T1Space TopologyByExample.OmegaOne) → (DiscreteTopology TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : AlexandrovDiscrete TopologyByExample.OmegaOne := h1
    let : T1Space TopologyByExample.OmegaOne := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.OmegaOne)
  have h119 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOne) := propLogic20 (AlexandrovDiscrete TopologyByExample.OmegaOne) (DiscreteTopology TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) fact10 fact22 h120
  exact h119

private theorem fact74 : ¬(TopologyByExample.CSpace TopologyByExample.OmegaOne) := by
  have h121 : (TopologyByExample.TDSpace TopologyByExample.OmegaOne) → (TopologyByExample.CSpace TopologyByExample.OmegaOne) → (AlexandrovDiscrete TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.TDSpace TopologyByExample.OmegaOne := h1
    let : TopologyByExample.CSpace TopologyByExample.OmegaOne := h2
    exact («conditional_rule.t-d-c-space-implies-alexandrov» (X := X) : AlexandrovDiscrete TopologyByExample.OmegaOne)
  have h116 : ¬(TopologyByExample.CSpace TopologyByExample.OmegaOne) := propLogic7 (AlexandrovDiscrete TopologyByExample.OmegaOne) (TopologyByExample.CSpace TopologyByExample.OmegaOne) (TopologyByExample.TDSpace TopologyByExample.OmegaOne) fact72 fact73 h121
  exact h116

private theorem fact75 : ¬(TopologyByExample.BSpace TopologyByExample.OmegaOne) := by
  have h122 : (TopologyByExample.BSpace TopologyByExample.OmegaOne) → (TopologyByExample.CSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TopologyByExample.BSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.b-space-implies-c-space» (X := X) : TopologyByExample.CSpace TopologyByExample.OmegaOne)
  have h115 : ¬(TopologyByExample.BSpace TopologyByExample.OmegaOne) := propLogic8 (TopologyByExample.BSpace TopologyByExample.OmegaOne) (TopologyByExample.CSpace TopologyByExample.OmegaOne) fact74 h122
  exact h115

private theorem fact76 : TopologyByExample.PseudocompactSpace TopologyByExample.OmegaOne := by
  have h124 : (CountablyCompactSpace TopologyByExample.OmegaOne) → (TopologyByExample.PseudocompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : CountablyCompactSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.countably-compact-implies-pseudocompact» (X := X) : TopologyByExample.PseudocompactSpace TopologyByExample.OmegaOne)
  have h123 : TopologyByExample.PseudocompactSpace TopologyByExample.OmegaOne := propLogic1 (CountablyCompactSpace TopologyByExample.OmegaOne) (TopologyByExample.PseudocompactSpace TopologyByExample.OmegaOne) fact33 h124
  exact h123

private theorem fact77 : ¬(Countable TopologyByExample.OmegaOne) := by
  have h126 : (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.aleph 1) → (¬(Countable TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.cardinality-aleph-one-implies-uncountable» (X := X) (h1 := h1) : ¬(Countable TopologyByExample.OmegaOne))
  have h125 : ¬(Countable TopologyByExample.OmegaOne) := propLogic21 (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.aleph 1) (Countable TopologyByExample.OmegaOne) fact2 h126
  exact h125

private theorem fact78 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OmegaOne) := by
  have h128 : (RegularSpace TopologyByExample.OmegaOne) → (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OmegaOne) → (Finite TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2 h3
    let : RegularSpace TopologyByExample.OmegaOne := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := h2
    let : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OmegaOne := h3
    exact («conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := X) : Finite TopologyByExample.OmegaOne)
  have h127 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OmegaOne) := propLogic18 (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OmegaOne) (Finite TopologyByExample.OmegaOne) (RegularSpace TopologyByExample.OmegaOne) (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) fact5 fact9 fact19 h128
  exact h127

private theorem fact79 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) := TopologyByExample.omegaOne_not_finitelyManyOrbits

private theorem fact80 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OmegaOne) := by
  have h130 : (CountablyCompactSpace TopologyByExample.OmegaOne) → (TopologyByExample.FullyT4Space TopologyByExample.OmegaOne) → (CompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.OmegaOne := h1
    let : TopologyByExample.FullyT4Space TopologyByExample.OmegaOne := h2
    exact («conditional_rule.countably-compact-fully-t4-implies-compact» (X := X) : CompactSpace TopologyByExample.OmegaOne)
  have h129 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OmegaOne) := propLogic22 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (TopologyByExample.FullyT4Space TopologyByExample.OmegaOne) fact33 fact18 h130
  exact h129

private theorem fact81 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OmegaOne) := by
  have h132 : (TopologyByExample.HomogeneousSpace TopologyByExample.OmegaOne) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne)
  have h131 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OmegaOne) := propLogic6 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) (TopologyByExample.HomogeneousSpace TopologyByExample.OmegaOne) fact79 h132
  exact h131

private theorem fact82 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h134 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h133 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic23 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact6 fact33 h134
    exact h133

private theorem fact83 : ¬(TopologyByExample.CompactTests.KOmega false TopologyByExample.OmegaOne) := by
  have h136 : (TopologyByExample.CompactTests.KOmega false TopologyByExample.OmegaOne) → (T1Space TopologyByExample.OmegaOne) → (TopologyByExample.CompactTests.Hemicompact TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : T1Space TopologyByExample.OmegaOne := h2
    exact («conditional_rule.k-omega-1-space-t1-implies-hemicompact» (X := X) (h1 := h1) : TopologyByExample.CompactTests.Hemicompact TopologyByExample.OmegaOne)
  have h135 : ¬(TopologyByExample.CompactTests.KOmega false TopologyByExample.OmegaOne) := propLogic9 (TopologyByExample.CompactTests.Hemicompact TopologyByExample.OmegaOne) (TopologyByExample.CompactTests.KOmega false TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) fact10 fact42 h136
  exact h135

private theorem fact84 : TopologyByExample.WSpace TopologyByExample.OmegaOne := by
  have h138 : (FirstCountableTopology TopologyByExample.OmegaOne) → (TopologyByExample.WSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : FirstCountableTopology TopologyByExample.OmegaOne := h1
    exact («conditional_rule.first-countable-implies-w-space» (X := X) : TopologyByExample.WSpace TopologyByExample.OmegaOne)
  have h137 : TopologyByExample.WSpace TopologyByExample.OmegaOne := propLogic1 (FirstCountableTopology TopologyByExample.OmegaOne) (TopologyByExample.WSpace TopologyByExample.OmegaOne) fact38 h138
  exact h137

private theorem fact85 : TopologyByExample.ProximalSpace TopologyByExample.OmegaOne := TopologyByExample.PointGames.omegaOne.1

private theorem fact86 : ¬(TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.OmegaOne)) := by
  have h140 : (TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.OmegaOne)) → (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.locally-contractible-implies-locally-simply-connected» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.OmegaOne))
  have h139 : ¬(TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.OmegaOne)) := propLogic8 (TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.OmegaOne)) (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.OmegaOne)) fact26 h140
  exact h139

private theorem fact87 : TopologyByExample.LocallyOrderableSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h142 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace TopologyByExample.OmegaOne)
    have h141 : TopologyByExample.LocallyOrderableSpace TopologyByExample.OmegaOne := propLogic1 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace TopologyByExample.OmegaOne) fact6 h142
    exact h141

private theorem fact88 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.OmegaOne) := by
  have h147 : (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.OmegaOne) → (LindelofSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.menger-implies-lindelof» (X := X) (h1 := h1) : LindelofSpace TopologyByExample.OmegaOne)
  have h146 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.OmegaOne) := propLogic6 (LindelofSpace TopologyByExample.OmegaOne) (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.OmegaOne) fact37 h147
  exact h146

private theorem fact89 : ¬(TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.OmegaOne) := by
  have h148 : (TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.OmegaOne) → (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.strategically-menger-implies-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.OmegaOne)
  have h145 : ¬(TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.OmegaOne) := propLogic6 (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.OmegaOne) (TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.OmegaOne) fact88 h148
  exact h145

private theorem fact90 : ¬(TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.OmegaOne) := by
  have h149 : (TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.OmegaOne) → (TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.2-markov-menger-implies-strategically-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.OmegaOne)
  have h144 : ¬(TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.OmegaOne) := propLogic8 (TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.OmegaOne) (TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.OmegaOne) fact89 h149
  exact h144

private theorem fact91 : ¬(TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.OmegaOne) := by
  have h150 : (TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.OmegaOne) → (TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.markov-menger-implies-2-markov-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.OmegaOne)
  have h143 : ¬(TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.OmegaOne) := propLogic6 (TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.OmegaOne) (TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.OmegaOne) fact90 h150
  exact h143

private theorem fact92 : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.OmegaOne) := by
  have h152 : (CountablyCompactSpace TopologyByExample.OmegaOne) → (TopologyByExample.MetaLindelofSpace TopologyByExample.OmegaOne) → (CompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.OmegaOne := h1
    let : TopologyByExample.MetaLindelofSpace TopologyByExample.OmegaOne := h2
    exact («conditional_rule.countably-compact-meta-lindelof-implies-compact» (X := X) : CompactSpace TopologyByExample.OmegaOne)
  have h151 : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.OmegaOne) := propLogic22 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (TopologyByExample.MetaLindelofSpace TopologyByExample.OmegaOne) fact33 fact18 h152
  exact h151

private theorem fact93 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.OmegaOne) := by
  have h154 : (TopologyByExample.MetacompactSpace TopologyByExample.OmegaOne) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (CompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.MetacompactSpace TopologyByExample.OmegaOne := h1
    let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
    exact («conditional_rule.metacompact-countably-compact-implies-compact» (X := X) : CompactSpace TopologyByExample.OmegaOne)
  have h153 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.OmegaOne) := propLogic10 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (TopologyByExample.MetacompactSpace TopologyByExample.OmegaOne) fact33 fact18 h154
  exact h153

private theorem fact94 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OmegaOne) := by
  have h156 : (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.OmegaOne) → (DiscreteTopology TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.OmegaOne := h2
    exact («conditional_rule.scattered-open-orbits-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.OmegaOne)
  have h155 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OmegaOne) := propLogic7 (DiscreteTopology TopologyByExample.OmegaOne) (TopologyByExample.OpenOrbitsSpace TopologyByExample.OmegaOne) (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) fact9 fact22 h156
  exact h155

private theorem fact95 : ¬(TopologyByExample.PSpace TopologyByExample.OmegaOne) := by
  have h158 : (TopologyByExample.PSpace TopologyByExample.OmegaOne) → (T1Space TopologyByExample.OmegaOne) → (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.PSpace TopologyByExample.OmegaOne := h1
    let : T1Space TopologyByExample.OmegaOne := h2
    exact («conditional_rule.p-space-sequentially-discrete» (X := X) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne)
  have h157 : ¬(TopologyByExample.PSpace TopologyByExample.OmegaOne) := propLogic20 (TopologyByExample.PSpace TopologyByExample.OmegaOne) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) fact10 fact63 h158
  exact h157

private theorem fact96 : ¬(TopologyByExample.ParaLindelofSpace TopologyByExample.OmegaOne) := by
  have h160 : (TopologyByExample.ParaLindelofSpace TopologyByExample.OmegaOne) → (TopologyByExample.MetaLindelofSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TopologyByExample.ParaLindelofSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.para-lindelof-implies-meta-lindelof» (X := X) : TopologyByExample.MetaLindelofSpace TopologyByExample.OmegaOne)
  have h159 : ¬(TopologyByExample.ParaLindelofSpace TopologyByExample.OmegaOne) := propLogic6 (TopologyByExample.MetaLindelofSpace TopologyByExample.OmegaOne) (TopologyByExample.ParaLindelofSpace TopologyByExample.OmegaOne) fact92 h160
  exact h159

private theorem fact97 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.OmegaOne) := by
  have h162 : (TopologyByExample.RealcompactSpace TopologyByExample.OmegaOne) → (TopologyByExample.PseudocompactSpace TopologyByExample.OmegaOne) → (CompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.RealcompactSpace TopologyByExample.OmegaOne := h1
    let : TopologyByExample.PseudocompactSpace TopologyByExample.OmegaOne := h2
    exact («conditional_rule.realcompact-pseudocompact-implies-compact» (X := X) : CompactSpace TopologyByExample.OmegaOne)
  have h161 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.OmegaOne) := propLogic10 (CompactSpace TopologyByExample.OmegaOne) (TopologyByExample.PseudocompactSpace TopologyByExample.OmegaOne) (TopologyByExample.RealcompactSpace TopologyByExample.OmegaOne) fact76 fact18 h162
  exact h161

private theorem fact98 : ¬(TopologyByExample.RigidSpace TopologyByExample.OmegaOne) := by
  have h164 : (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) → (T1Space TopologyByExample.OmegaOne) → (TopologyByExample.RigidSpace TopologyByExample.OmegaOne) → (DiscreteTopology TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2 h3
    let : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := h1
    let : T1Space TopologyByExample.OmegaOne := h2
    let : TopologyByExample.RigidSpace TopologyByExample.OmegaOne := h3
    exact («conditional_rule.scattered-t1-rigid-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.OmegaOne)
  have h163 : ¬(TopologyByExample.RigidSpace TopologyByExample.OmegaOne) := propLogic24 (DiscreteTopology TopologyByExample.OmegaOne) (TopologyByExample.RigidSpace TopologyByExample.OmegaOne) (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) fact9 fact10 fact22 h164
  exact h163

private theorem fact99 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOne) := by
  have h166 : (TopologyByExample.TDSpace TopologyByExample.OmegaOne) → (TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOne) → (AlexandrovDiscrete TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.TDSpace TopologyByExample.OmegaOne := h1
    let : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOne := h2
    exact («conditional_rule.t-d-scott-implies-alexandrov» (X := X) : AlexandrovDiscrete TopologyByExample.OmegaOne)
  have h165 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOne) := propLogic7 (AlexandrovDiscrete TopologyByExample.OmegaOne) (TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOne) (TopologyByExample.TDSpace TopologyByExample.OmegaOne) fact72 fact73 h166
  exact h165

private theorem fact100 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.OmegaOne) := by
  have h168 : (RegularSpace TopologyByExample.OmegaOne) → (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.OmegaOne) → (ParacompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : RegularSpace TopologyByExample.OmegaOne := h1
    let : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.OmegaOne := h2
    exact («conditional_rule.regular-sigma-locally-finite-base-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.OmegaOne)
  have h167 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.OmegaOne) := propLogic22 (ParacompactSpace TopologyByExample.OmegaOne) (RegularSpace TopologyByExample.OmegaOne) (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.OmegaOne) fact5 fact44 h168
  exact h167

private theorem fact101 : ¬(HereditarilyLindelofSpace TopologyByExample.OmegaOne) := by
  have h173 : (HereditarilyLindelofSpace TopologyByExample.OmegaOne) → (∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : HereditarilyLindelofSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h172 : ¬(HereditarilyLindelofSpace TopologyByExample.OmegaOne) := propLogic6 (∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.OmegaOne) fact29 h173
  exact h172

private theorem fact102 : ¬(TopologyByExample.CountableNetwork TopologyByExample.OmegaOne) := by
  have h174 : (TopologyByExample.CountableNetwork TopologyByExample.OmegaOne) → (HereditarilyLindelofSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TopologyByExample.CountableNetwork TopologyByExample.OmegaOne := h1
    exact («conditional_rule.countable-network-implies-hereditarily-lindelof» (X := X) : HereditarilyLindelofSpace TopologyByExample.OmegaOne)
  have h171 : ¬(TopologyByExample.CountableNetwork TopologyByExample.OmegaOne) := propLogic8 (TopologyByExample.CountableNetwork TopologyByExample.OmegaOne) (HereditarilyLindelofSpace TopologyByExample.OmegaOne) fact101 h174
  exact h171

private theorem fact103 : ¬(TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.OmegaOne) := by
  have h175 : (CountablyCompactSpace TopologyByExample.OmegaOne) → (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.OmegaOne) → (TopologyByExample.CountableNetwork TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.OmegaOne := h1
    let : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.OmegaOne := h2
    exact («conditional_rule.countably-compact-sigma-locally-finite-network-implies-countable-network» (X := X) : TopologyByExample.CountableNetwork TopologyByExample.OmegaOne)
  have h170 : ¬(TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.OmegaOne) := propLogic22 (TopologyByExample.CountableNetwork TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.OmegaOne) fact33 fact102 h175
  exact h170

private theorem fact104 : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.OmegaOne) := by
  have h176 : (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.OmegaOne) → (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.OmegaOne := h1
    exact («conditional_rule.sigma-locally-finite-k-network-implies-sigma-locally-finite-network» (X := X) : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.OmegaOne)
  have h169 : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.OmegaOne) := propLogic8 (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.OmegaOne) (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.OmegaOne) fact103 h176
  exact h169

private theorem fact105 : ¬(TopologyByExample.SubmetacompactSpace TopologyByExample.OmegaOne) := by
  have h178 : (CountablyCompactSpace TopologyByExample.OmegaOne) → (TopologyByExample.SubmetacompactSpace TopologyByExample.OmegaOne) → (CompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.OmegaOne := h1
    let : TopologyByExample.SubmetacompactSpace TopologyByExample.OmegaOne := h2
    exact («conditional_rule.countably-compact-submetacompact-implies-compact» (X := X) : CompactSpace TopologyByExample.OmegaOne)
  have h177 : ¬(TopologyByExample.SubmetacompactSpace TopologyByExample.OmegaOne) := propLogic22 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (TopologyByExample.SubmetacompactSpace TopologyByExample.OmegaOne) fact33 fact18 h178
  exact h177

private theorem fact106 : ¬(TopologyByExample.SubparacompactSpace TopologyByExample.OmegaOne) := by
  have h180 : (TopologyByExample.SubparacompactSpace TopologyByExample.OmegaOne) → (TopologyByExample.SubmetacompactSpace TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : TopologyByExample.SubparacompactSpace TopologyByExample.OmegaOne := h1
    exact («conditional_rule.subparacompact-implies-submetacompact» (X := X) : TopologyByExample.SubmetacompactSpace TopologyByExample.OmegaOne)
  have h179 : ¬(TopologyByExample.SubparacompactSpace TopologyByExample.OmegaOne) := propLogic6 (TopologyByExample.SubmetacompactSpace TopologyByExample.OmegaOne) (TopologyByExample.SubparacompactSpace TopologyByExample.OmegaOne) fact105 h180
  exact h179

private theorem fact107 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosStar.Space := TopologyByExample.ErdosStar.isCompletelyMetrizableSpace

private theorem fact108 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space := by
  have h186 : (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosStar.Space) → (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space)
  have h185 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space := propLogic1 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosStar.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space) fact107 h186
  exact h185

private theorem fact109 : T2Space TopologyByExample.ErdosStar.Space := by
  have h187 : (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space) → (T2Space TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.ErdosStar.Space)
  have h184 : T2Space TopologyByExample.ErdosStar.Space := propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space) (T2Space TopologyByExample.ErdosStar.Space) fact108 h187
  exact h184

private theorem fact110 : TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space := TopologyByExample.ErdosStar.hasDispersionPoint

private theorem fact111 : TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space := by
  have h189 : (TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space) → (TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space)
  have h188 : TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space := propLogic0 (TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space) fact110 h189
  exact h188

private theorem fact112 : ¬(TopologyByExample.RigidSpace TopologyByExample.ErdosStar.Space) := TopologyByExample.ErdosStar.not_rigid

private theorem fact113 : ¬(Subsingleton TopologyByExample.ErdosStar.Space) := by
  have h191 : (Subsingleton TopologyByExample.ErdosStar.Space) → (TopologyByExample.RigidSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : Subsingleton TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.rigid.True» (X := X) : TopologyByExample.RigidSpace TopologyByExample.ErdosStar.Space)
  have h190 : ¬(Subsingleton TopologyByExample.ErdosStar.Space) := propLogic6 (TopologyByExample.RigidSpace TopologyByExample.ErdosStar.Space) (Subsingleton TopologyByExample.ErdosStar.Space) fact112 h191
  exact h190

private theorem fact114 : ¬(CompactSpace TopologyByExample.ErdosStar.Space) := by
  have h192 : (CompactSpace TopologyByExample.ErdosStar.Space) → (T2Space TopologyByExample.ErdosStar.Space) → (TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space) → (Subsingleton TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ErdosStar.Space := h1
    let : T2Space TopologyByExample.ErdosStar.Space := h2
    let : TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space := h3
    exact («conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.ErdosStar.Space)
  have h183 : ¬(CompactSpace TopologyByExample.ErdosStar.Space) := propLogic25 (TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space) (CompactSpace TopologyByExample.ErdosStar.Space) (Subsingleton TopologyByExample.ErdosStar.Space) (T2Space TopologyByExample.ErdosStar.Space) fact109 fact111 fact113 h192
  exact h183

private theorem fact115 : ¬(Finite TopologyByExample.ErdosStar.Space) := by
  have h193 : (Finite TopologyByExample.ErdosStar.Space) → (CompactSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : Finite TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.finite-implies-compact» (X := X) : CompactSpace TopologyByExample.ErdosStar.Space)
  have h182 : ¬(Finite TopologyByExample.ErdosStar.Space) := propLogic6 (CompactSpace TopologyByExample.ErdosStar.Space) (Finite TopologyByExample.ErdosStar.Space) fact114 h193
  exact h182

private theorem fact116 : 4 ≤ Cardinal.mk TopologyByExample.ErdosStar.Space := by
  have h194 : (¬(Finite TopologyByExample.ErdosStar.Space)) → (4 ≤ Cardinal.mk TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    exact («conditional_rule.infinite-implies-at-least-four-points» (X := X) (h1 := h1) : 4 ≤ Cardinal.mk TopologyByExample.ErdosStar.Space)
  have h181 : 4 ≤ Cardinal.mk TopologyByExample.ErdosStar.Space := propLogic15 (4 ≤ Cardinal.mk TopologyByExample.ErdosStar.Space) (Finite TopologyByExample.ErdosStar.Space) fact115 h194
  exact h181

private theorem fact117 : TopologicalSpace.SeparableSpace TopologyByExample.ErdosStar.Space := TopologyByExample.ErdosStar.separableSpace

private theorem fact118 : SecondCountableTopology TopologyByExample.ErdosStar.Space := by
  have h197 : (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space) → (TopologicalSpace.SeparableSpace TopologyByExample.ErdosStar.Space) → (SecondCountableTopology TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology TopologyByExample.ErdosStar.Space)
  have h196 : SecondCountableTopology TopologyByExample.ErdosStar.Space := propLogic2 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space) (SecondCountableTopology TopologyByExample.ErdosStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ErdosStar.Space) fact108 fact117 h197
  exact h196

private theorem fact119 : TopologyByExample.FixedPointProperty TopologyByExample.ErdosStar.Space := TopologyByExample.ErdosStar.fixedPointProperty

private theorem fact120 : T0Space TopologyByExample.ErdosStar.Space := by
  have h199 : (TopologyByExample.FixedPointProperty TopologyByExample.ErdosStar.Space) → (T0Space TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TopologyByExample.FixedPointProperty TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.fixed-point-property-implies-t0» (X := X) : T0Space TopologyByExample.ErdosStar.Space)
  have h198 : T0Space TopologyByExample.ErdosStar.Space := propLogic1 (TopologyByExample.FixedPointProperty TopologyByExample.ErdosStar.Space) (T0Space TopologyByExample.ErdosStar.Space) fact119 h199
  exact h198

private theorem fact121 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.ErdosStar.Space := by
  have h203 : (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosStar.Space) → (TopologyByExample.DieudonneCompleteSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := X) : TopologyByExample.DieudonneCompleteSpace TopologyByExample.ErdosStar.Space)
  have h202 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.ErdosStar.Space := propLogic1 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.DieudonneCompleteSpace TopologyByExample.ErdosStar.Space) fact107 h203
  exact h202

private theorem fact122 : CompletelyRegularSpace TopologyByExample.ErdosStar.Space := by
  have h204 : (TopologyByExample.DieudonneCompleteSpace TopologyByExample.ErdosStar.Space) → (CompletelyRegularSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TopologyByExample.DieudonneCompleteSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.dieudonne-complete-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.ErdosStar.Space)
  have h201 : CompletelyRegularSpace TopologyByExample.ErdosStar.Space := propLogic0 (CompletelyRegularSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.DieudonneCompleteSpace TopologyByExample.ErdosStar.Space) fact121 h204
  exact h201

private theorem fact123 : PreconnectedSpace TopologyByExample.ErdosStar.Space := by
  have h207 : (TopologyByExample.FixedPointProperty TopologyByExample.ErdosStar.Space) → (PreconnectedSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TopologyByExample.FixedPointProperty TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.fixed-point-property-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.ErdosStar.Space)
  have h206 : PreconnectedSpace TopologyByExample.ErdosStar.Space := propLogic0 (PreconnectedSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.FixedPointProperty TopologyByExample.ErdosStar.Space) fact119 h207
  exact h206

private theorem fact124 : ¬(IndiscreteTopology TopologyByExample.ErdosStar.Space) := by
  have h209 : (IndiscreteTopology TopologyByExample.ErdosStar.Space) → (T0Space TopologyByExample.ErdosStar.Space) → (Subsingleton TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : IndiscreteTopology TopologyByExample.ErdosStar.Space := h1
    let : T0Space TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.indiscrete-t0-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.ErdosStar.Space)
  have h208 : ¬(IndiscreteTopology TopologyByExample.ErdosStar.Space) := propLogic20 (IndiscreteTopology TopologyByExample.ErdosStar.Space) (Subsingleton TopologyByExample.ErdosStar.Space) (T0Space TopologyByExample.ErdosStar.Space) fact120 fact113 h209
  exact h208

private theorem fact125 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosStar.Space) := by
  have h210 : (PreconnectedSpace TopologyByExample.ErdosStar.Space) → (ZeroDimensionalSpace TopologyByExample.ErdosStar.Space) → (IndiscreteTopology TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ErdosStar.Space := h1
    let : ZeroDimensionalSpace TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := X) : IndiscreteTopology TopologyByExample.ErdosStar.Space)
  have h205 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosStar.Space) := propLogic26 (PreconnectedSpace TopologyByExample.ErdosStar.Space) (IndiscreteTopology TopologyByExample.ErdosStar.Space) (ZeroDimensionalSpace TopologyByExample.ErdosStar.Space) fact123 fact124 h210
  exact h205

private theorem fact126 : ¬(Cardinal.mk TopologyByExample.ErdosStar.Space < Cardinal.continuum) := by
  have h211 : (CompletelyRegularSpace TopologyByExample.ErdosStar.Space) → (Cardinal.mk TopologyByExample.ErdosStar.Space < Cardinal.continuum) → (ZeroDimensionalSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : CompletelyRegularSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.completely-regular-less-than-continuum-implies-zero-dimensional» (X := X) (h2 := h2) : ZeroDimensionalSpace TopologyByExample.ErdosStar.Space)
  have h200 : ¬(Cardinal.mk TopologyByExample.ErdosStar.Space < Cardinal.continuum) := propLogic27 (Cardinal.mk TopologyByExample.ErdosStar.Space < Cardinal.continuum) (CompletelyRegularSpace TopologyByExample.ErdosStar.Space) (ZeroDimensionalSpace TopologyByExample.ErdosStar.Space) fact122 fact125 h211
  exact h200

private theorem fact127 : Cardinal.mk TopologyByExample.ErdosStar.Space = Cardinal.continuum := by
  have h212 : (SecondCountableTopology TopologyByExample.ErdosStar.Space) → (T0Space TopologyByExample.ErdosStar.Space) → (¬(Cardinal.mk TopologyByExample.ErdosStar.Space < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.ErdosStar.Space = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2 h3
    let : SecondCountableTopology TopologyByExample.ErdosStar.Space := h1
    let : T0Space TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.second-countable-t0-not-smaller-than-continuum-implies-cardinality-c» (X := X) (h3 := h3) : Cardinal.mk TopologyByExample.ErdosStar.Space = Cardinal.continuum)
  have h195 : Cardinal.mk TopologyByExample.ErdosStar.Space = Cardinal.continuum := propLogic28 (Cardinal.mk TopologyByExample.ErdosStar.Space = Cardinal.continuum) (Cardinal.mk TopologyByExample.ErdosStar.Space < Cardinal.continuum) (SecondCountableTopology TopologyByExample.ErdosStar.Space) (T0Space TopologyByExample.ErdosStar.Space) fact118 fact120 fact126 h212
  exact h195

private theorem fact128 : ¬(Countable TopologyByExample.ErdosStar.Space) := by
  have h214 : (Countable TopologyByExample.ErdosStar.Space) → (CompletelyRegularSpace TopologyByExample.ErdosStar.Space) → (ZeroDimensionalSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : Countable TopologyByExample.ErdosStar.Space := h1
    let : CompletelyRegularSpace TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.ErdosStar.Space)
  have h213 : ¬(Countable TopologyByExample.ErdosStar.Space) := propLogic29 (CompletelyRegularSpace TopologyByExample.ErdosStar.Space) (Countable TopologyByExample.ErdosStar.Space) (ZeroDimensionalSpace TopologyByExample.ErdosStar.Space) fact122 fact125 h214
  exact h213

private theorem fact129 : PerfectlyNormalSpace TopologyByExample.ErdosStar.Space := by
  have h218 : (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space) → (PerfectlyNormalSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.ErdosStar.Space)
  have h217 : PerfectlyNormalSpace TopologyByExample.ErdosStar.Space := propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space) (PerfectlyNormalSpace TopologyByExample.ErdosStar.Space) fact108 h218
  exact h217

private theorem fact130 : CompletelyNormalSpace TopologyByExample.ErdosStar.Space := by
  have h219 : (PerfectlyNormalSpace TopologyByExample.ErdosStar.Space) → (CompletelyNormalSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.ErdosStar.Space)
  have h216 : CompletelyNormalSpace TopologyByExample.ErdosStar.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.ErdosStar.Space) (PerfectlyNormalSpace TopologyByExample.ErdosStar.Space) fact129 h219
  exact h216

private theorem fact131 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ErdosStar.Space) := TopologyByExample.ErdosStar.not_weaklyInfiniteDimensional

private theorem fact132 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.ErdosStar.Space) := by
  have h220 : (SecondCountableTopology TopologyByExample.ErdosStar.Space) → (CompletelyNormalSpace TopologyByExample.ErdosStar.Space) → (TopologyByExample.CountableDimensionalSpace TopologyByExample.ErdosStar.Space) → (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2 h3
    let : SecondCountableTopology TopologyByExample.ErdosStar.Space := h1
    let : CompletelyNormalSpace TopologyByExample.ErdosStar.Space := h2
    let : TopologyByExample.CountableDimensionalSpace TopologyByExample.ErdosStar.Space := h3
    exact («conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := X) : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ErdosStar.Space)
  have h215 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.ErdosStar.Space) := propLogic30 (CompletelyNormalSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.CountableDimensionalSpace TopologyByExample.ErdosStar.Space) (SecondCountableTopology TopologyByExample.ErdosStar.Space) (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ErdosStar.Space) fact118 fact130 fact131 h220
  exact h215

private theorem fact133 : ParacompactSpace TopologyByExample.ErdosStar.Space := by
  have h224 : (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space) → (ParacompactSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.metrizable-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.ErdosStar.Space)
  have h223 : ParacompactSpace TopologyByExample.ErdosStar.Space := propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space) (ParacompactSpace TopologyByExample.ErdosStar.Space) fact108 h224
  exact h223

private theorem fact134 : NormalSpace TopologyByExample.ErdosStar.Space := by
  have h225 : (ParacompactSpace TopologyByExample.ErdosStar.Space) → (T2Space TopologyByExample.ErdosStar.Space) → (NormalSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : ParacompactSpace TopologyByExample.ErdosStar.Space := h1
    let : T2Space TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.paracompact-t2-implies-normal» (X := X) : NormalSpace TopologyByExample.ErdosStar.Space)
  have h222 : NormalSpace TopologyByExample.ErdosStar.Space := propLogic5 (NormalSpace TopologyByExample.ErdosStar.Space) (ParacompactSpace TopologyByExample.ErdosStar.Space) (T2Space TopologyByExample.ErdosStar.Space) fact133 fact109 h225
  exact h222

private theorem fact135 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.ErdosStar.Space) := by
  have h226 : (NormalSpace TopologyByExample.ErdosStar.Space) → (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ErdosStar.Space) → (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : NormalSpace TopologyByExample.ErdosStar.Space := h1
    let : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := X) : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ErdosStar.Space)
  have h221 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.ErdosStar.Space) := propLogic27 (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ErdosStar.Space) (NormalSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ErdosStar.Space) fact134 fact131 h226
  exact h221

private theorem fact136 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosStar.Space) := by
  have h229 : (TopologicalSpace.NoetherianSpace TopologyByExample.ErdosStar.Space) → (CompactSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TopologicalSpace.NoetherianSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace TopologyByExample.ErdosStar.Space)
  have h228 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosStar.Space) := propLogic6 (CompactSpace TopologyByExample.ErdosStar.Space) (TopologicalSpace.NoetherianSpace TopologyByExample.ErdosStar.Space) fact114 h229
  exact h228

private theorem fact137 : ¬(Finite (TopologicalSpace.Opens TopologyByExample.ErdosStar.Space)) := by
  have h230 : (Finite (TopologicalSpace.Opens TopologyByExample.ErdosStar.Space)) → (TopologicalSpace.NoetherianSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    exact («conditional_rule.finitely-many-open-sets-implies-noetherian» (X := X) (h1 := h1) : TopologicalSpace.NoetherianSpace TopologyByExample.ErdosStar.Space)
  have h227 : ¬(Finite (TopologicalSpace.Opens TopologyByExample.ErdosStar.Space)) := propLogic8 (Finite (TopologicalSpace.Opens TopologyByExample.ErdosStar.Space)) (TopologicalSpace.NoetherianSpace TopologyByExample.ErdosStar.Space) fact136 h230
  exact h227

private theorem fact138 : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.ErdosStar.Space := by
  have h232 : (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space) → (TopologicalSpace.PseudoMetrizableSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.metrizable-implies-pseudometrizable» (X := X) : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.ErdosStar.Space)
  have h231 : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.ErdosStar.Space := propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space) (TopologicalSpace.PseudoMetrizableSpace TopologyByExample.ErdosStar.Space) fact108 h232
  exact h231

private theorem fact139 : FirstCountableTopology TopologyByExample.ErdosStar.Space := by
  have h235 : (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space) → (FirstCountableTopology TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.metrizable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.ErdosStar.Space)
  have h234 : FirstCountableTopology TopologyByExample.ErdosStar.Space := propLogic0 (FirstCountableTopology TopologyByExample.ErdosStar.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space) fact108 h235
  exact h234

private theorem fact140 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ErdosStar.Space) := by
  have h237 : (WeaklyLocallyCompactSpace TopologyByExample.ErdosStar.Space) → (T2Space TopologyByExample.ErdosStar.Space) → (TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space) → (Subsingleton TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2 h3
    let : WeaklyLocallyCompactSpace TopologyByExample.ErdosStar.Space := h1
    let : T2Space TopologyByExample.ErdosStar.Space := h2
    let : TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space := h3
    exact («conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.ErdosStar.Space)
  have h236 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ErdosStar.Space) := propLogic31 (TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space) (Subsingleton TopologyByExample.ErdosStar.Space) (T2Space TopologyByExample.ErdosStar.Space) (WeaklyLocallyCompactSpace TopologyByExample.ErdosStar.Space) fact109 fact111 fact113 h237
  exact h236

private theorem fact141 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.ErdosStar.Space) := by
  have h238 : (FirstCountableTopology TopologyByExample.ErdosStar.Space) → (TopologyByExample.CompactTests.Hemicompact TopologyByExample.ErdosStar.Space) → (WeaklyLocallyCompactSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : FirstCountableTopology TopologyByExample.ErdosStar.Space := h1
    let : TopologyByExample.CompactTests.Hemicompact TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.first-countable-hemicompact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.ErdosStar.Space)
  have h233 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.ErdosStar.Space) := propLogic32 (FirstCountableTopology TopologyByExample.ErdosStar.Space) (TopologyByExample.CompactTests.Hemicompact TopologyByExample.ErdosStar.Space) (WeaklyLocallyCompactSpace TopologyByExample.ErdosStar.Space) fact139 fact140 h238
  exact h233

private theorem fact142 : T1Space TopologyByExample.ErdosStar.Space := by
  have h241 : (T2Space TopologyByExample.ErdosStar.Space) → (T1Space TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : T2Space TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.ErdosStar.Space)
  have h240 : T1Space TopologyByExample.ErdosStar.Space := propLogic0 (T1Space TopologyByExample.ErdosStar.Space) (T2Space TopologyByExample.ErdosStar.Space) fact109 h241
  exact h240

private theorem fact143 : ¬(TopologyByExample.CompactTests.KOmega false TopologyByExample.ErdosStar.Space) := by
  have h242 : (TopologyByExample.CompactTests.KOmega false TopologyByExample.ErdosStar.Space) → (T1Space TopologyByExample.ErdosStar.Space) → (TopologyByExample.CompactTests.Hemicompact TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : T1Space TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.k-omega-1-space-t1-implies-hemicompact» (X := X) (h1 := h1) : TopologyByExample.CompactTests.Hemicompact TopologyByExample.ErdosStar.Space)
  have h239 : ¬(TopologyByExample.CompactTests.KOmega false TopologyByExample.ErdosStar.Space) := propLogic9 (TopologyByExample.CompactTests.Hemicompact TopologyByExample.ErdosStar.Space) (TopologyByExample.CompactTests.KOmega false TopologyByExample.ErdosStar.Space) (T1Space TopologyByExample.ErdosStar.Space) fact142 fact141 h242
  exact h239

private theorem fact144 : ¬(LocallyConnectedSpace TopologyByExample.ErdosStar.Space) := by
  have h246 : (TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space) → (T2Space TopologyByExample.ErdosStar.Space) → (LocallyConnectedSpace TopologyByExample.ErdosStar.Space) → (Subsingleton TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2 h3
    let : TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space := h1
    let : T2Space TopologyByExample.ErdosStar.Space := h2
    let : LocallyConnectedSpace TopologyByExample.ErdosStar.Space := h3
    exact («conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.ErdosStar.Space)
  have h245 : ¬(LocallyConnectedSpace TopologyByExample.ErdosStar.Space) := propLogic33 (TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space) (LocallyConnectedSpace TopologyByExample.ErdosStar.Space) (Subsingleton TopologyByExample.ErdosStar.Space) (T2Space TopologyByExample.ErdosStar.Space) fact111 fact109 fact113 h246
  exact h245

private theorem fact145 : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosStar.Space) := by
  have h247 : (LocallyPathConnectedSpace TopologyByExample.ErdosStar.Space) → (LocallyConnectedSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : LocallyPathConnectedSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.ErdosStar.Space)
  have h244 : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosStar.Space) := propLogic6 (LocallyConnectedSpace TopologyByExample.ErdosStar.Space) (LocallyPathConnectedSpace TopologyByExample.ErdosStar.Space) fact144 h247
  exact h244

private theorem fact146 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.ErdosStar.Space)) := by
  have h248 : (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.ErdosStar.Space)) → (LocallyPathConnectedSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    exact («conditional_rule.lc-one-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.ErdosStar.Space)
  have h243 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.ErdosStar.Space)) := propLogic8 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.ErdosStar.Space)) (LocallyPathConnectedSpace TopologyByExample.ErdosStar.Space) fact145 h248
  exact h243

private theorem fact147 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.ErdosStar.Space)) := by
  have h251 : (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.ErdosStar.Space)) → (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.ErdosStar.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    exact («conditional_rule.locally-simply-connected-implies-lc-one» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.ErdosStar.Space))
  have h250 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.ErdosStar.Space)) := propLogic6 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.ErdosStar.Space)) (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.ErdosStar.Space)) fact146 h251
  exact h250

private theorem fact148 : ¬(TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.ErdosStar.Space)) := by
  have h252 : (TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.ErdosStar.Space)) → (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.ErdosStar.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    exact («conditional_rule.locally-contractible-implies-locally-simply-connected» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.ErdosStar.Space))
  have h249 : ¬(TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.ErdosStar.Space)) := propLogic8 (TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.ErdosStar.Space)) (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.ErdosStar.Space)) fact147 h252
  exact h249

private theorem fact149 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ErdosStar.Space) := by
  have h255 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.ErdosStar.Space) → (CompletelyRegularSpace TopologyByExample.ErdosStar.Space) → (IndiscreteTopology TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.ErdosStar.Space := h1
    let : CompletelyRegularSpace TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := X) : IndiscreteTopology TopologyByExample.ErdosStar.Space)
  have h254 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ErdosStar.Space) := propLogic13 (CompletelyRegularSpace TopologyByExample.ErdosStar.Space) (IndiscreteTopology TopologyByExample.ErdosStar.Space) (TopologyByExample.StronglyConnectedSpace TopologyByExample.ErdosStar.Space) fact122 fact124 h255
  exact h254

private theorem fact150 : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.ErdosStar.Space) := by
  have h256 : (PreconnectedSpace TopologyByExample.ErdosStar.Space) → (TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.ErdosStar.Space) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.connected-rothberger-implies-strongly-connected» (X := X) (h2 := h2) : TopologyByExample.StronglyConnectedSpace TopologyByExample.ErdosStar.Space)
  have h253 : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.ErdosStar.Space) := propLogic32 (PreconnectedSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.ErdosStar.Space) (TopologyByExample.StronglyConnectedSpace TopologyByExample.ErdosStar.Space) fact123 fact149 h256
  exact h253

private theorem fact151 : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ErdosStar.Space) := by
  have h259 : (TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space) → (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ErdosStar.Space) → (Subsingleton TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space := h1
    let : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.ErdosStar.Space)
  have h258 : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ErdosStar.Space) := propLogic27 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space) (Subsingleton TopologyByExample.ErdosStar.Space) fact111 fact113 h259
  exact h258

private theorem fact152 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ErdosStar.Space) := by
  have h260 : (T2Space TopologyByExample.ErdosStar.Space) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ErdosStar.Space) → (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : T2Space TopologyByExample.ErdosStar.Space := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ErdosStar.Space)
  have h257 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ErdosStar.Space) := propLogic7 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ErdosStar.Space) (T2Space TopologyByExample.ErdosStar.Space) fact109 fact151 h260
  exact h257

private theorem fact153 : RegularSpace TopologyByExample.ErdosStar.Space := by
  have h263 : (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space) → (RegularSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace TopologyByExample.ErdosStar.Space)
  have h262 : RegularSpace TopologyByExample.ErdosStar.Space := propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space) (RegularSpace TopologyByExample.ErdosStar.Space) fact108 h263
  exact h262

private theorem fact154 : TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space := by
  have h265 : (T2Space TopologyByExample.ErdosStar.Space) → (TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space) → (TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : T2Space TopologyByExample.ErdosStar.Space := h1
    let : TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.biconnected-t2-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space)
  have h264 : TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space := propLogic34 (TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space) (T2Space TopologyByExample.ErdosStar.Space) fact109 fact111 h265
  exact h264

private theorem fact155 : ¬(SigmaCompactSpace TopologyByExample.ErdosStar.Space) := by
  have h266 : (SigmaCompactSpace TopologyByExample.ErdosStar.Space) → (RegularSpace TopologyByExample.ErdosStar.Space) → (T1Space TopologyByExample.ErdosStar.Space) → (TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space) → (ZeroDimensionalSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2 h3 h4
    let : SigmaCompactSpace TopologyByExample.ErdosStar.Space := h1
    let : RegularSpace TopologyByExample.ErdosStar.Space := h2
    let : T1Space TopologyByExample.ErdosStar.Space := h3
    let : TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space := h4
    exact («conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.ErdosStar.Space)
  have h261 : ¬(SigmaCompactSpace TopologyByExample.ErdosStar.Space) := propLogic35 (TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space) (RegularSpace TopologyByExample.ErdosStar.Space) (SigmaCompactSpace TopologyByExample.ErdosStar.Space) (T1Space TopologyByExample.ErdosStar.Space) (ZeroDimensionalSpace TopologyByExample.ErdosStar.Space) fact153 fact142 fact154 fact125 h266
  exact h261

private theorem fact156 : ¬(SigmaCompactSpace TopologyByExample.ErdosStar.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ErdosStar.Space) := by
  have h268 : (SigmaCompactSpace TopologyByExample.ErdosStar.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ErdosStar.Space) → (WeaklyLocallyCompactSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    exact («conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := X) (h1 := h1) : WeaklyLocallyCompactSpace TopologyByExample.ErdosStar.Space)
  have h267 : ¬(SigmaCompactSpace TopologyByExample.ErdosStar.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ErdosStar.Space) := propLogic8 (SigmaCompactSpace TopologyByExample.ErdosStar.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ErdosStar.Space) (WeaklyLocallyCompactSpace TopologyByExample.ErdosStar.Space) fact140 h268
  exact h267

private theorem fact157 : ¬(TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.ErdosStar.Space) := by
  have h270 : (CompletelyRegularSpace TopologyByExample.ErdosStar.Space) → (TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.ErdosStar.Space) → (ZeroDimensionalSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : CompletelyRegularSpace TopologyByExample.ErdosStar.Space := h1
    let : TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.completely-regular-strongly-zero-dimensional-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.ErdosStar.Space)
  have h269 : ¬(TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.ErdosStar.Space) := propLogic32 (CompletelyRegularSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.ErdosStar.Space) (ZeroDimensionalSpace TopologyByExample.ErdosStar.Space) fact122 fact125 h270
  exact h269

private theorem fact158 : ∀ S : Set (Set TopologyByExample.ErdosStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have h274 : (TopologicalSpace.SeparableSpace TopologyByExample.ErdosStar.Space) → (∀ S : Set (Set TopologyByExample.ErdosStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set TopologyByExample.ErdosStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h273 : ∀ S : Set (Set TopologyByExample.ErdosStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := propLogic0 (∀ S : Set (Set TopologyByExample.ErdosStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ErdosStar.Space) fact117 h274
  exact h273

private theorem fact159 : ¬(TotallyDisconnectedSpace TopologyByExample.ErdosStar.Space) := by
  have h278 : (PreconnectedSpace TopologyByExample.ErdosStar.Space) → (TotallyDisconnectedSpace TopologyByExample.ErdosStar.Space) → (Subsingleton TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ErdosStar.Space := h1
    let : TotallyDisconnectedSpace TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.ErdosStar.Space)
  have h277 : ¬(TotallyDisconnectedSpace TopologyByExample.ErdosStar.Space) := propLogic26 (PreconnectedSpace TopologyByExample.ErdosStar.Space) (Subsingleton TopologyByExample.ErdosStar.Space) (TotallyDisconnectedSpace TopologyByExample.ErdosStar.Space) fact123 fact113 h278
  exact h277

private theorem fact160 : ¬(TotallySeparatedSpace TopologyByExample.ErdosStar.Space) := by
  have h279 : (TotallySeparatedSpace TopologyByExample.ErdosStar.Space) → (TotallyDisconnectedSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TotallySeparatedSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.ErdosStar.Space)
  have h276 : ¬(TotallySeparatedSpace TopologyByExample.ErdosStar.Space) := propLogic6 (TotallyDisconnectedSpace TopologyByExample.ErdosStar.Space) (TotallySeparatedSpace TopologyByExample.ErdosStar.Space) fact159 h279
  exact h276

private theorem fact161 : ¬(ExtremallyDisconnected TopologyByExample.ErdosStar.Space) := by
  have h280 : (ExtremallyDisconnected TopologyByExample.ErdosStar.Space) → (T2Space TopologyByExample.ErdosStar.Space) → (TotallySeparatedSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : ExtremallyDisconnected TopologyByExample.ErdosStar.Space := h1
    let : T2Space TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.ErdosStar.Space)
  have h275 : ¬(ExtremallyDisconnected TopologyByExample.ErdosStar.Space) := propLogic19 (ExtremallyDisconnected TopologyByExample.ErdosStar.Space) (T2Space TopologyByExample.ErdosStar.Space) (TotallySeparatedSpace TopologyByExample.ErdosStar.Space) fact109 fact160 h280
  exact h275

private theorem fact162 : ¬(TopologyByExample.FSpace TopologyByExample.ErdosStar.Space) := by
  have h281 : (CompletelyRegularSpace TopologyByExample.ErdosStar.Space) → (TopologyByExample.FSpace TopologyByExample.ErdosStar.Space) → (∀ S : Set (Set TopologyByExample.ErdosStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (ExtremallyDisconnected TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2 h3
    let : CompletelyRegularSpace TopologyByExample.ErdosStar.Space := h1
    let : TopologyByExample.FSpace TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := X) (h3 := h3) : ExtremallyDisconnected TopologyByExample.ErdosStar.Space)
  have h272 : ¬(TopologyByExample.FSpace TopologyByExample.ErdosStar.Space) := propLogic36 (CompletelyRegularSpace TopologyByExample.ErdosStar.Space) (∀ S : Set (Set TopologyByExample.ErdosStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (ExtremallyDisconnected TopologyByExample.ErdosStar.Space) (TopologyByExample.FSpace TopologyByExample.ErdosStar.Space) fact122 fact158 fact161 h281
  exact h272

private theorem fact163 : ¬(TopologyByExample.ZeroSetFSpace TopologyByExample.ErdosStar.Space) := by
  have h282 : (TopologyByExample.ZeroSetFSpace TopologyByExample.ErdosStar.Space) → (TopologyByExample.FSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TopologyByExample.ZeroSetFSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.zero-set-f-space-implies-f-space» (X := X) : TopologyByExample.FSpace TopologyByExample.ErdosStar.Space)
  have h271 : ¬(TopologyByExample.ZeroSetFSpace TopologyByExample.ErdosStar.Space) := propLogic6 (TopologyByExample.FSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.ZeroSetFSpace TopologyByExample.ErdosStar.Space) fact162 h282
  exact h271

private theorem fact164 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosStar.Space := by
  have h285 : (PerfectlyNormalSpace TopologyByExample.ErdosStar.Space) → (TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.perfectly-normal-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosStar.Space)
  have h284 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosStar.Space := propLogic0 (TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosStar.Space) (PerfectlyNormalSpace TopologyByExample.ErdosStar.Space) fact129 h285
  exact h284

private theorem fact165 : LindelofSpace TopologyByExample.ErdosStar.Space := by
  have h288 : (SecondCountableTopology TopologyByExample.ErdosStar.Space) → (LindelofSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : SecondCountableTopology TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.second-countable-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.ErdosStar.Space)
  have h287 : LindelofSpace TopologyByExample.ErdosStar.Space := propLogic0 (LindelofSpace TopologyByExample.ErdosStar.Space) (SecondCountableTopology TopologyByExample.ErdosStar.Space) fact118 h288
  exact h287

private theorem fact166 : ¬(CountablyCompactSpace TopologyByExample.ErdosStar.Space) := by
  have h289 : (LindelofSpace TopologyByExample.ErdosStar.Space) → (CountablyCompactSpace TopologyByExample.ErdosStar.Space) → (CompactSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2
    let : LindelofSpace TopologyByExample.ErdosStar.Space := h1
    let : CountablyCompactSpace TopologyByExample.ErdosStar.Space := h2
    exact («conditional_rule.lindelof-countably-compact-implies-compact» (X := X) : CompactSpace TopologyByExample.ErdosStar.Space)
  have h286 : ¬(CountablyCompactSpace TopologyByExample.ErdosStar.Space) := propLogic7 (CompactSpace TopologyByExample.ErdosStar.Space) (CountablyCompactSpace TopologyByExample.ErdosStar.Space) (LindelofSpace TopologyByExample.ErdosStar.Space) fact165 fact114 h289
  exact h286

private theorem fact167 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ErdosStar.Space) := by
  have h290 : (CompletelyRegularSpace TopologyByExample.ErdosStar.Space) → (TopologyByExample.PseudocompactSpace TopologyByExample.ErdosStar.Space) → (TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosStar.Space) → (CountablyCompactSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2 h3
    let : CompletelyRegularSpace TopologyByExample.ErdosStar.Space := h1
    let : TopologyByExample.PseudocompactSpace TopologyByExample.ErdosStar.Space := h2
    let : TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosStar.Space := h3
    exact («conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := X) : CountablyCompactSpace TopologyByExample.ErdosStar.Space)
  have h283 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ErdosStar.Space) := propLogic37 (CompletelyRegularSpace TopologyByExample.ErdosStar.Space) (CountablyCompactSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.PseudocompactSpace TopologyByExample.ErdosStar.Space) fact122 fact164 fact166 h290
  exact h283

private theorem fact168 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ErdosStar.Space := by
  have h292 : (PreconnectedSpace TopologyByExample.ErdosStar.Space) → (T2Space TopologyByExample.ErdosStar.Space) → (TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space) → (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ErdosStar.Space)) → (Subsingleton TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1 h2 h3 h4
    let : PreconnectedSpace TopologyByExample.ErdosStar.Space := h1
    let : T2Space TopologyByExample.ErdosStar.Space := h2
    let : TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space := h3
    exact («conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := X) (h4 := h4) : Subsingleton TopologyByExample.ErdosStar.Space)
  have h291 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ErdosStar.Space := propLogic38 (PreconnectedSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space) (Subsingleton TopologyByExample.ErdosStar.Space) (T2Space TopologyByExample.ErdosStar.Space) fact123 fact109 fact154 fact113 h292
  exact h291

private theorem fact169 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ErdosStar.Space) := by
  have h294 : (TopologyByExample.DimAtMostOneSpace TopologyByExample.ErdosStar.Space) → (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    let : TopologyByExample.DimAtMostOneSpace TopologyByExample.ErdosStar.Space := h1
    exact («conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := X) : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ErdosStar.Space)
  have h293 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ErdosStar.Space) := propLogic8 (TopologyByExample.DimAtMostOneSpace TopologyByExample.ErdosStar.Space) (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ErdosStar.Space) fact135 h294
  exact h293

private theorem fact170 : ¬(¬ TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space) := by
  have h296 : (¬ TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space) → (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    exact («conditional_rule.dispersion-free-implies-not-has-dispersion-point» (X := X) (h1 := h1) : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space))
  have h295 : ¬(¬ TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space) := propLogic39 (¬ TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space) (TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space) fact110 h296
  exact h295

private theorem fact171 : CompactSpace TopologyByExample.ChenDcpo := inferInstance

private theorem fact172 : TopologyByExample.UltraconnectedSpace TopologyByExample.ChenDcpo := TopologyByExample.ChenDcpo.ultraconnectedSpace

private theorem condition173 : Nonempty TopologyByExample.ChenDcpo := by
  have h299 : Nonempty TopologyByExample.ChenDcpo := inferInstance
  exact h299

private theorem fact174 : ContractibleSpace TopologyByExample.ChenDcpo := by
  have h300 : Nonempty TopologyByExample.ChenDcpo := condition173
  have h301 : (CompactSpace TopologyByExample.ChenDcpo) → (TopologyByExample.UltraconnectedSpace TopologyByExample.ChenDcpo) → (ContractibleSpace TopologyByExample.ChenDcpo) := by
    clear * - h300
    let X : Type _ := TopologyByExample.ChenDcpo
    let : Nonempty TopologyByExample.ChenDcpo := h300
    intro h1 h2
    let : CompactSpace TopologyByExample.ChenDcpo := h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.ChenDcpo := h2
    exact («conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := X) : ContractibleSpace TopologyByExample.ChenDcpo)
  have h298 : ContractibleSpace TopologyByExample.ChenDcpo := propLogic2 (CompactSpace TopologyByExample.ChenDcpo) (ContractibleSpace TopologyByExample.ChenDcpo) (TopologyByExample.UltraconnectedSpace TopologyByExample.ChenDcpo) fact171 fact172 h301
  exact h298

private theorem fact175 : TopologyByExample.AcyclicSpace TopologyByExample.ChenDcpo := by
  have h302 : (ContractibleSpace TopologyByExample.ChenDcpo) → (TopologyByExample.AcyclicSpace TopologyByExample.ChenDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1
    let : ContractibleSpace TopologyByExample.ChenDcpo := h1
    exact («conditional_rule.contractible-implies-acyclic» (X := X) : TopologyByExample.AcyclicSpace TopologyByExample.ChenDcpo)
  have h297 : TopologyByExample.AcyclicSpace TopologyByExample.ChenDcpo := propLogic0 (TopologyByExample.AcyclicSpace TopologyByExample.ChenDcpo) (ContractibleSpace TopologyByExample.ChenDcpo) fact174 h302
  exact h297

private theorem fact176 : PreirreducibleSpace TopologyByExample.ChenDcpo := inferInstance

private theorem fact177 : ¬(BaireSpace TopologyByExample.ChenDcpo) := TopologyByExample.ChenDcpo.not_baireSpace

private theorem fact178 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ChenDcpo)) := by
  have h304 : (PreirreducibleSpace TopologyByExample.ChenDcpo) → (¬ IsMeagre (Set.univ : Set TopologyByExample.ChenDcpo)) → (BaireSpace TopologyByExample.ChenDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.ChenDcpo := h1
    exact («conditional_rule.hyperconnected-second-category-implies-baire» (X := X) (h2 := h2) : BaireSpace TopologyByExample.ChenDcpo)
  have h303 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ChenDcpo)) := propLogic22 (BaireSpace TopologyByExample.ChenDcpo) (PreirreducibleSpace TopologyByExample.ChenDcpo) (¬ IsMeagre (Set.univ : Set TopologyByExample.ChenDcpo)) fact176 fact177 h304
  exact h303

private theorem fact179 : ¬(TopologyByExample.StronglyChoquetSpace TopologyByExample.ChenDcpo) := by
  have h306 : (TopologyByExample.StronglyChoquetSpace TopologyByExample.ChenDcpo) → (BaireSpace TopologyByExample.ChenDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1
    let : TopologyByExample.StronglyChoquetSpace TopologyByExample.ChenDcpo := h1
    exact («conditional_rule.strongly-choquet-implies-baire» (X := X) : BaireSpace TopologyByExample.ChenDcpo)
  have h305 : ¬(TopologyByExample.StronglyChoquetSpace TopologyByExample.ChenDcpo) := propLogic6 (BaireSpace TopologyByExample.ChenDcpo) (TopologyByExample.StronglyChoquetSpace TopologyByExample.ChenDcpo) fact177 h306
  exact h305

private theorem fact180 : TopologyByExample.DSpace TopologyByExample.ChenDcpo := inferInstance

private theorem fact181 : T0Space TopologyByExample.ChenDcpo := by
  have h311 : (TopologyByExample.DSpace TopologyByExample.ChenDcpo) → (T0Space TopologyByExample.ChenDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1
    let : TopologyByExample.DSpace TopologyByExample.ChenDcpo := h1
    exact («conditional_rule.d-space-implies-t0» (X := X) : T0Space TopologyByExample.ChenDcpo)
  have h310 : T0Space TopologyByExample.ChenDcpo := propLogic1 (TopologyByExample.DSpace TopologyByExample.ChenDcpo) (T0Space TopologyByExample.ChenDcpo) fact180 h311
  exact h310

private theorem fact182 : TopologyByExample.HasClosedPoint TopologyByExample.ChenDcpo := by
  have h312 : Nonempty TopologyByExample.ChenDcpo := condition173
  have h313 : (CompactSpace TopologyByExample.ChenDcpo) → (T0Space TopologyByExample.ChenDcpo) → (TopologyByExample.HasClosedPoint TopologyByExample.ChenDcpo) := by
    clear * - h312
    let X : Type _ := TopologyByExample.ChenDcpo
    let : Nonempty TopologyByExample.ChenDcpo := h312
    intro h1 h2
    let : CompactSpace TopologyByExample.ChenDcpo := h1
    let : T0Space TopologyByExample.ChenDcpo := h2
    exact («conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := X) : TopologyByExample.HasClosedPoint TopologyByExample.ChenDcpo)
  have h309 : TopologyByExample.HasClosedPoint TopologyByExample.ChenDcpo := propLogic2 (CompactSpace TopologyByExample.ChenDcpo) (TopologyByExample.HasClosedPoint TopologyByExample.ChenDcpo) (T0Space TopologyByExample.ChenDcpo) fact171 fact181 h313
  exact h309

private theorem fact183 : TopologyByExample.FixedPointProperty TopologyByExample.ChenDcpo := by
  have h314 : (TopologyByExample.UltraconnectedSpace TopologyByExample.ChenDcpo) → (TopologyByExample.HasClosedPoint TopologyByExample.ChenDcpo) → (TopologyByExample.DSpace TopologyByExample.ChenDcpo) → (TopologyByExample.FixedPointProperty TopologyByExample.ChenDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1 h2 h3
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.ChenDcpo := h1
    let : TopologyByExample.HasClosedPoint TopologyByExample.ChenDcpo := h2
    let : TopologyByExample.DSpace TopologyByExample.ChenDcpo := h3
    exact («conditional_rule.ultraconnected-closed-point-d-space-implies-fixed-point-property» (X := X) : TopologyByExample.FixedPointProperty TopologyByExample.ChenDcpo)
  have h308 : TopologyByExample.FixedPointProperty TopologyByExample.ChenDcpo := propLogic40 (TopologyByExample.DSpace TopologyByExample.ChenDcpo) (TopologyByExample.FixedPointProperty TopologyByExample.ChenDcpo) (TopologyByExample.HasClosedPoint TopologyByExample.ChenDcpo) (TopologyByExample.UltraconnectedSpace TopologyByExample.ChenDcpo) fact172 fact182 fact180 h314
  exact h308

private theorem fact184 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ChenDcpo := by
  have h315 : (TopologyByExample.FixedPointProperty TopologyByExample.ChenDcpo) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ChenDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1
    let : TopologyByExample.FixedPointProperty TopologyByExample.ChenDcpo := h1
    exact («conditional_rule.fixed-point-property-implies-hfpp» (X := X) : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ChenDcpo)
  have h307 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ChenDcpo := propLogic1 (TopologyByExample.FixedPointProperty TopologyByExample.ChenDcpo) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ChenDcpo) fact183 h315
  exact h307

private theorem fact185 : WeaklyLocallyCompactSpace TopologyByExample.ChenDcpo := by
  have h318 : (CompactSpace TopologyByExample.ChenDcpo) → (WeaklyLocallyCompactSpace TopologyByExample.ChenDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1
    let : CompactSpace TopologyByExample.ChenDcpo := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.ChenDcpo)
  have h317 : WeaklyLocallyCompactSpace TopologyByExample.ChenDcpo := propLogic1 (CompactSpace TopologyByExample.ChenDcpo) (WeaklyLocallyCompactSpace TopologyByExample.ChenDcpo) fact171 h318
  exact h317

private theorem fact186 : SigmaCompactSpace TopologyByExample.ChenDcpo := by
  have h320 : (CompactSpace TopologyByExample.ChenDcpo) → (SigmaCompactSpace TopologyByExample.ChenDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1
    let : CompactSpace TopologyByExample.ChenDcpo := h1
    exact («conditional_rule.compact-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.ChenDcpo)
  have h319 : SigmaCompactSpace TopologyByExample.ChenDcpo := propLogic1 (CompactSpace TopologyByExample.ChenDcpo) (SigmaCompactSpace TopologyByExample.ChenDcpo) fact171 h320
  exact h319

private theorem fact187 : TopologyByExample.CompactTests.Hemicompact TopologyByExample.ChenDcpo := by
  have h321 : (WeaklyLocallyCompactSpace TopologyByExample.ChenDcpo) → (SigmaCompactSpace TopologyByExample.ChenDcpo) → (TopologyByExample.CompactTests.Hemicompact TopologyByExample.ChenDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1 h2
    let : WeaklyLocallyCompactSpace TopologyByExample.ChenDcpo := h1
    let : SigmaCompactSpace TopologyByExample.ChenDcpo := h2
    exact («conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X := X) : TopologyByExample.CompactTests.Hemicompact TopologyByExample.ChenDcpo)
  have h316 : TopologyByExample.CompactTests.Hemicompact TopologyByExample.ChenDcpo := propLogic4 (TopologyByExample.CompactTests.Hemicompact TopologyByExample.ChenDcpo) (SigmaCompactSpace TopologyByExample.ChenDcpo) (WeaklyLocallyCompactSpace TopologyByExample.ChenDcpo) fact185 fact186 h321
  exact h316

private theorem fact188 : SecondCountableTopology TopologyByExample.ChenDcpo := inferInstance

private theorem fact189 : TopologyByExample.ScottTopologySpace TopologyByExample.ChenDcpo := inferInstance

private theorem fact190 : ¬(TopologyByExample.SoberSpace TopologyByExample.ChenDcpo) := TopologyByExample.ChenDcpo.not_soberSpace

private theorem fact191 : ¬(LocallyCompactSpace TopologyByExample.ChenDcpo) := by
  have h323 : (SecondCountableTopology TopologyByExample.ChenDcpo) → (LocallyCompactSpace TopologyByExample.ChenDcpo) → (TopologyByExample.ScottTopologySpace TopologyByExample.ChenDcpo) → (TopologyByExample.DSpace TopologyByExample.ChenDcpo) → (TopologyByExample.SoberSpace TopologyByExample.ChenDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1 h2 h3 h4
    let : SecondCountableTopology TopologyByExample.ChenDcpo := h1
    let : LocallyCompactSpace TopologyByExample.ChenDcpo := h2
    let : TopologyByExample.ScottTopologySpace TopologyByExample.ChenDcpo := h3
    let : TopologyByExample.DSpace TopologyByExample.ChenDcpo := h4
    exact («conditional_rule.second-countable-locally-compact-scott-d-space-implies-sober» (X := X) : TopologyByExample.SoberSpace TopologyByExample.ChenDcpo)
  have h322 : ¬(LocallyCompactSpace TopologyByExample.ChenDcpo) := propLogic41 (TopologyByExample.DSpace TopologyByExample.ChenDcpo) (LocallyCompactSpace TopologyByExample.ChenDcpo) (TopologyByExample.ScottTopologySpace TopologyByExample.ChenDcpo) (SecondCountableTopology TopologyByExample.ChenDcpo) (TopologyByExample.SoberSpace TopologyByExample.ChenDcpo) fact188 fact189 fact180 fact190 h323
  exact h322

private theorem fact192 : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ChenDcpo) := by
  have h326 : (ContractibleSpace TopologyByExample.ChenDcpo) → (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ChenDcpo)) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1
    let : ContractibleSpace TopologyByExample.ChenDcpo := h1
    exact («conditional_rule.contractible-implies-weakly-locally-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ChenDcpo))
  have h325 : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ChenDcpo) := propLogic1 (ContractibleSpace TopologyByExample.ChenDcpo) (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ChenDcpo)) fact174 h326
  exact h325

private theorem fact193 : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.ChenDcpo) := by
  have h327 : (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ChenDcpo)) → (TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.ChenDcpo)) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1
    exact («conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.ChenDcpo))
  have h324 : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.ChenDcpo) := propLogic0 (TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.ChenDcpo)) (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ChenDcpo)) fact192 h327
  exact h324

private theorem fact194 : TopologyByExample.CoreCompactSpace TopologyByExample.ChenDcpo := inferInstance

private theorem fact195 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.ChenDcpo) := by
  have h329 : (TopologyByExample.WellFilteredSpace TopologyByExample.ChenDcpo) → (TopologyByExample.CoreCompactSpace TopologyByExample.ChenDcpo) → (LocallyCompactSpace TopologyByExample.ChenDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1 h2
    let : TopologyByExample.WellFilteredSpace TopologyByExample.ChenDcpo := h1
    let : TopologyByExample.CoreCompactSpace TopologyByExample.ChenDcpo := h2
    exact («conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := X) : LocallyCompactSpace TopologyByExample.ChenDcpo)
  have h328 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.ChenDcpo) := propLogic13 (TopologyByExample.CoreCompactSpace TopologyByExample.ChenDcpo) (LocallyCompactSpace TopologyByExample.ChenDcpo) (TopologyByExample.WellFilteredSpace TopologyByExample.ChenDcpo) fact194 fact191 h329
  exact h328

private theorem fact196 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ChenDcpo) := by
  have h331 : (ContractibleSpace TopologyByExample.ChenDcpo) → (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ChenDcpo)) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1
    let : ContractibleSpace TopologyByExample.ChenDcpo := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ChenDcpo))
  have h330 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ChenDcpo) := propLogic1 (ContractibleSpace TopologyByExample.ChenDcpo) (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ChenDcpo)) fact174 h331
  exact h330

private theorem fact197 : SimplyConnectedSpace TopologyByExample.ChenDcpo := by
  have h334 : (ContractibleSpace TopologyByExample.ChenDcpo) → (SimplyConnectedSpace TopologyByExample.ChenDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1
    let : ContractibleSpace TopologyByExample.ChenDcpo := h1
    exact («conditional_rule.contractible-implies-simply-connected» (X := X) : SimplyConnectedSpace TopologyByExample.ChenDcpo)
  have h333 : SimplyConnectedSpace TopologyByExample.ChenDcpo := propLogic1 (ContractibleSpace TopologyByExample.ChenDcpo) (SimplyConnectedSpace TopologyByExample.ChenDcpo) fact174 h334
  exact h333

private theorem fact198 : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.ChenDcpo) := by
  have h335 : (SimplyConnectedSpace TopologyByExample.ChenDcpo) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.ChenDcpo)) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1
    let : SimplyConnectedSpace TopologyByExample.ChenDcpo := h1
    exact («conditional_rule.simply-connected-implies-weakly-locally-simply-connected» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.ChenDcpo))
  have h332 : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.ChenDcpo) := propLogic1 (SimplyConnectedSpace TopologyByExample.ChenDcpo) (TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.ChenDcpo)) fact197 h335
  exact h332

private theorem fact199 : FirstCountableTopology TopologyByExample.ChenDcpo := by
  have h338 : (SecondCountableTopology TopologyByExample.ChenDcpo) → (FirstCountableTopology TopologyByExample.ChenDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1
    let : SecondCountableTopology TopologyByExample.ChenDcpo := h1
    exact («conditional_rule.second-countable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.ChenDcpo)
  have h337 : FirstCountableTopology TopologyByExample.ChenDcpo := propLogic0 (FirstCountableTopology TopologyByExample.ChenDcpo) (SecondCountableTopology TopologyByExample.ChenDcpo) fact188 h338
  exact h337

private theorem fact200 : ¬(TopologyByExample.CoherentSpace TopologyByExample.ChenDcpo) := by
  have h339 : (FirstCountableTopology TopologyByExample.ChenDcpo) → (TopologyByExample.CoherentSpace TopologyByExample.ChenDcpo) → (TopologyByExample.CoreCompactSpace TopologyByExample.ChenDcpo) → (TopologyByExample.DSpace TopologyByExample.ChenDcpo) → (LocallyCompactSpace TopologyByExample.ChenDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1 h2 h3 h4
    let : FirstCountableTopology TopologyByExample.ChenDcpo := h1
    let : TopologyByExample.CoherentSpace TopologyByExample.ChenDcpo := h2
    let : TopologyByExample.CoreCompactSpace TopologyByExample.ChenDcpo := h3
    let : TopologyByExample.DSpace TopologyByExample.ChenDcpo := h4
    exact («conditional_rule.first-countable-coherent-core-compact-d-space-implies-locally-compact» (X := X) : LocallyCompactSpace TopologyByExample.ChenDcpo)
  have h336 : ¬(TopologyByExample.CoherentSpace TopologyByExample.ChenDcpo) := propLogic42 (TopologyByExample.CoherentSpace TopologyByExample.ChenDcpo) (TopologyByExample.CoreCompactSpace TopologyByExample.ChenDcpo) (TopologyByExample.DSpace TopologyByExample.ChenDcpo) (FirstCountableTopology TopologyByExample.ChenDcpo) (LocallyCompactSpace TopologyByExample.ChenDcpo) fact199 fact194 fact180 fact191 h339
  exact h336

private theorem fact201 : ¬(QuasiSober TopologyByExample.ChenDcpo) := by
  have h341 : (QuasiSober TopologyByExample.ChenDcpo) → (T0Space TopologyByExample.ChenDcpo) → (TopologyByExample.SoberSpace TopologyByExample.ChenDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.ChenDcpo
    intro h1 h2
    let : QuasiSober TopologyByExample.ChenDcpo := h1
    let : T0Space TopologyByExample.ChenDcpo := h2
    exact («conditional_rule.quasi-sober-t0-implies-sober» (X := X) : TopologyByExample.SoberSpace TopologyByExample.ChenDcpo)
  have h340 : ¬(QuasiSober TopologyByExample.ChenDcpo) := propLogic20 (QuasiSober TopologyByExample.ChenDcpo) (TopologyByExample.SoberSpace TopologyByExample.ChenDcpo) (T0Space TopologyByExample.ChenDcpo) fact181 fact190 h341
  exact h340

private theorem fact202 : TopologyByExample.RealcompactSpace TopologyByExample.PowerSetErdosStar := TopologyByExample.PowerSetErdosStar.realcompactSpace

private theorem fact203 : CompletelyRegularSpace TopologyByExample.PowerSetErdosStar := by
  have h346 : (TopologyByExample.RealcompactSpace TopologyByExample.PowerSetErdosStar) → (CompletelyRegularSpace TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    let : TopologyByExample.RealcompactSpace TopologyByExample.PowerSetErdosStar := h1
    exact («conditional_rule.realcompact-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.PowerSetErdosStar)
  have h345 : CompletelyRegularSpace TopologyByExample.PowerSetErdosStar := propLogic0 (CompletelyRegularSpace TopologyByExample.PowerSetErdosStar) (TopologyByExample.RealcompactSpace TopologyByExample.PowerSetErdosStar) fact202 h346
  exact h345

private theorem fact204 : RegularSpace TopologyByExample.PowerSetErdosStar := by
  have h347 : (CompletelyRegularSpace TopologyByExample.PowerSetErdosStar) → (RegularSpace TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    let : CompletelyRegularSpace TopologyByExample.PowerSetErdosStar := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace TopologyByExample.PowerSetErdosStar)
  have h344 : RegularSpace TopologyByExample.PowerSetErdosStar := propLogic1 (CompletelyRegularSpace TopologyByExample.PowerSetErdosStar) (RegularSpace TopologyByExample.PowerSetErdosStar) fact203 h347
  exact h344

private theorem fact205 : T2Space TopologyByExample.PowerSetErdosStar := by
  have h349 : (TopologyByExample.RealcompactSpace TopologyByExample.PowerSetErdosStar) → (T2Space TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    let : TopologyByExample.RealcompactSpace TopologyByExample.PowerSetErdosStar := h1
    exact («conditional_rule.realcompact-implies-hausdorff» (X := X) : T2Space TopologyByExample.PowerSetErdosStar)
  have h348 : T2Space TopologyByExample.PowerSetErdosStar := propLogic1 (TopologyByExample.RealcompactSpace TopologyByExample.PowerSetErdosStar) (T2Space TopologyByExample.PowerSetErdosStar) fact202 h349
  exact h348

private theorem fact206 : RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar := by
  have h350 : (RegularSpace TopologyByExample.PowerSetErdosStar) → (T2Space TopologyByExample.PowerSetErdosStar) → (RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1 h2
    let : RegularSpace TopologyByExample.PowerSetErdosStar := h1
    let : T2Space TopologyByExample.PowerSetErdosStar := h2
    exact («conditional_rule.conditions-imply-regular-hausdorff» (X := X) : RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar)
  have h343 : RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar := propLogic2 (RegularSpace TopologyByExample.PowerSetErdosStar) (RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar) (T2Space TopologyByExample.PowerSetErdosStar) fact204 fact205 h350
  exact h343

private theorem fact207 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PowerSetErdosStar := TopologyByExample.PowerSetErdosStar.isCompletelyMetrizableSpace

private theorem fact208 : TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar := by
  have h354 : (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PowerSetErdosStar) → (TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PowerSetErdosStar := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar)
  have h353 : TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar := propLogic1 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PowerSetErdosStar) (TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar) fact207 h354
  exact h353

private theorem fact209 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.PowerSetErdosStar := by
  have h355 : (TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar) → (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar := h1
    exact («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := X) : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.PowerSetErdosStar)
  have h352 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.PowerSetErdosStar := propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar) (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.PowerSetErdosStar) fact208 h355
  exact h352

private theorem fact210 : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PowerSetErdosStar := by
  have h356 : (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.PowerSetErdosStar) → (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.PowerSetErdosStar := h1
    exact («conditional_rule.sigma-locally-finite-base-implies-sigma-locally-finite-k-network» (X := X) : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PowerSetErdosStar)
  have h351 : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PowerSetErdosStar := propLogic1 (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.PowerSetErdosStar) (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PowerSetErdosStar) fact209 h356
  exact h351

private theorem fact211 : (RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PowerSetErdosStar := by
  have h357 : (RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar) → (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PowerSetErdosStar) → ((RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1 h2
    let : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PowerSetErdosStar := h2
    exact («conditional_rule.regular-hausdorff-sigma-locally-finite-k-network-implies-aleph-space» (X := X) (h1 := h1) : (RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PowerSetErdosStar)
  have h342 : (RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PowerSetErdosStar := propLogic5 ((RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PowerSetErdosStar) (RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar) (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PowerSetErdosStar) fact206 fact210 h357
  exact h342

private theorem fact212 : Cardinal.mk TopologyByExample.PowerSetErdosStar = 2 ^ Cardinal.continuum := TopologyByExample.PowerSetErdosStar.cardinality

private theorem fact213 : TopologyByExample.HasDispersionPoint TopologyByExample.PowerSetErdosStar := TopologyByExample.PowerSetErdosStar.hasDispersionPoint

private theorem fact214 : TopologyByExample.BiconnectedSpace TopologyByExample.PowerSetErdosStar := by
  have h359 : (TopologyByExample.HasDispersionPoint TopologyByExample.PowerSetErdosStar) → (TopologyByExample.BiconnectedSpace TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    let : TopologyByExample.HasDispersionPoint TopologyByExample.PowerSetErdosStar := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace TopologyByExample.PowerSetErdosStar)
  have h358 : TopologyByExample.BiconnectedSpace TopologyByExample.PowerSetErdosStar := propLogic0 (TopologyByExample.BiconnectedSpace TopologyByExample.PowerSetErdosStar) (TopologyByExample.HasDispersionPoint TopologyByExample.PowerSetErdosStar) fact213 h359
  exact h358

private theorem fact215 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.PowerSetErdosStar := by
  have h362 : (TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar) → (TopologyByExample.LocallyMetrizableSpace TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar := h1
    exact («conditional_rule.metrizable-implies-locally-metrizable» (X := X) : TopologyByExample.LocallyMetrizableSpace TopologyByExample.PowerSetErdosStar)
  have h361 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.PowerSetErdosStar := propLogic0 (TopologyByExample.LocallyMetrizableSpace TopologyByExample.PowerSetErdosStar) (TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar) fact208 h362
  exact h361

private theorem fact216 : TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.PowerSetErdosStar := by
  have h363 : (TopologyByExample.LocallyMetrizableSpace TopologyByExample.PowerSetErdosStar) → (TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    let : TopologyByExample.LocallyMetrizableSpace TopologyByExample.PowerSetErdosStar := h1
    exact («conditional_rule.locally-metrizable-implies-locally-pseudometrizable» (X := X) : TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.PowerSetErdosStar)
  have h360 : TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.PowerSetErdosStar := propLogic1 (TopologyByExample.LocallyMetrizableSpace TopologyByExample.PowerSetErdosStar) (TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.PowerSetErdosStar) fact215 h363
  exact h360

private theorem fact217 : PerfectlyNormalSpace TopologyByExample.PowerSetErdosStar := by
  have h366 : (TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar) → (PerfectlyNormalSpace TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.PowerSetErdosStar)
  have h365 : PerfectlyNormalSpace TopologyByExample.PowerSetErdosStar := propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar) (PerfectlyNormalSpace TopologyByExample.PowerSetErdosStar) fact208 h366
  exact h365

private theorem fact218 : T1Space TopologyByExample.PowerSetErdosStar := by
  have h368 : (T2Space TopologyByExample.PowerSetErdosStar) → (T1Space TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    let : T2Space TopologyByExample.PowerSetErdosStar := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.PowerSetErdosStar)
  have h367 : T1Space TopologyByExample.PowerSetErdosStar := propLogic0 (T1Space TopologyByExample.PowerSetErdosStar) (T2Space TopologyByExample.PowerSetErdosStar) fact205 h368
  exact h367

private theorem fact219 : PerfectlyNormalSpace TopologyByExample.PowerSetErdosStar ∧ T1Space TopologyByExample.PowerSetErdosStar := by
  have h369 : (PerfectlyNormalSpace TopologyByExample.PowerSetErdosStar) → (T1Space TopologyByExample.PowerSetErdosStar) → (PerfectlyNormalSpace TopologyByExample.PowerSetErdosStar ∧ T1Space TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1 h2
    let : PerfectlyNormalSpace TopologyByExample.PowerSetErdosStar := h1
    let : T1Space TopologyByExample.PowerSetErdosStar := h2
    exact («conditional_rule.conditions-imply-perfectly-normal-t1» (X := X) : PerfectlyNormalSpace TopologyByExample.PowerSetErdosStar ∧ T1Space TopologyByExample.PowerSetErdosStar)
  have h364 : PerfectlyNormalSpace TopologyByExample.PowerSetErdosStar ∧ T1Space TopologyByExample.PowerSetErdosStar := propLogic2 (PerfectlyNormalSpace TopologyByExample.PowerSetErdosStar) (PerfectlyNormalSpace TopologyByExample.PowerSetErdosStar ∧ T1Space TopologyByExample.PowerSetErdosStar) (T1Space TopologyByExample.PowerSetErdosStar) fact217 fact218 h369
  exact h364

private theorem fact220 : TopologyByExample.Develop.Developable TopologyByExample.PowerSetErdosStar := by
  have h372 : (TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar) → (TopologyByExample.Develop.Developable TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar := h1
    exact («conditional_rule.metrizable-implies-developable» (X := X) : TopologyByExample.Develop.Developable TopologyByExample.PowerSetErdosStar)
  have h371 : TopologyByExample.Develop.Developable TopologyByExample.PowerSetErdosStar := propLogic0 (TopologyByExample.Develop.Developable TopologyByExample.PowerSetErdosStar) (TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar) fact208 h372
  exact h371

private theorem fact221 : TopologyByExample.Develop.Semi TopologyByExample.PowerSetErdosStar := by
  have h373 : (TopologyByExample.Develop.Developable TopologyByExample.PowerSetErdosStar) → (T1Space TopologyByExample.PowerSetErdosStar) → (TopologyByExample.Develop.Semi TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1 h2
    let : TopologyByExample.Develop.Developable TopologyByExample.PowerSetErdosStar := h1
    let : T1Space TopologyByExample.PowerSetErdosStar := h2
    exact («conditional_rule.developable-t1-implies-semimetrizable» (X := X) : TopologyByExample.Develop.Semi TopologyByExample.PowerSetErdosStar)
  have h370 : TopologyByExample.Develop.Semi TopologyByExample.PowerSetErdosStar := propLogic2 (TopologyByExample.Develop.Developable TopologyByExample.PowerSetErdosStar) (TopologyByExample.Develop.Semi TopologyByExample.PowerSetErdosStar) (T1Space TopologyByExample.PowerSetErdosStar) fact220 fact218 h373
  exact h370

private theorem fact222 : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.PowerSetErdosStar := by
  have h376 : (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PowerSetErdosStar) → (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PowerSetErdosStar := h1
    exact («conditional_rule.sigma-locally-finite-k-network-implies-sigma-locally-finite-network» (X := X) : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.PowerSetErdosStar)
  have h375 : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.PowerSetErdosStar := propLogic1 (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PowerSetErdosStar) (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.PowerSetErdosStar) fact210 h376
  exact h375

private theorem fact223 : (RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar) ∧ TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.PowerSetErdosStar := by
  have h377 : (RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar) → (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.PowerSetErdosStar) → ((RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar) ∧ TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1 h2
    let : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.PowerSetErdosStar := h2
    exact («conditional_rule.regular-hausdorff-sigma-locally-finite-network-implies-sigma-space» (X := X) (h1 := h1) : (RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar) ∧ TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.PowerSetErdosStar)
  have h374 : (RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar) ∧ TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.PowerSetErdosStar := propLogic3 (RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar) (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.PowerSetErdosStar) ((RegularSpace TopologyByExample.PowerSetErdosStar ∧ T2Space TopologyByExample.PowerSetErdosStar) ∧ TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.PowerSetErdosStar) fact206 fact222 h377
  exact h374

private theorem fact224 : TopologyByExample.SubmetrizableSpace TopologyByExample.PowerSetErdosStar := by
  have h379 : (TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar) → (TopologyByExample.SubmetrizableSpace TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar := h1
    exact («conditional_rule.metrizable-implies-submetrizable» (X := X) : TopologyByExample.SubmetrizableSpace TopologyByExample.PowerSetErdosStar)
  have h378 : TopologyByExample.SubmetrizableSpace TopologyByExample.PowerSetErdosStar := propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar) (TopologyByExample.SubmetrizableSpace TopologyByExample.PowerSetErdosStar) fact208 h379
  exact h378

private theorem fact225 : ¬(¬ TopologyByExample.HasDispersionPoint TopologyByExample.PowerSetErdosStar) := by
  have h381 : (¬ TopologyByExample.HasDispersionPoint TopologyByExample.PowerSetErdosStar) → (¬(TopologyByExample.HasDispersionPoint TopologyByExample.PowerSetErdosStar)) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    exact («conditional_rule.dispersion-free-implies-not-has-dispersion-point» (X := X) (h1 := h1) : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PowerSetErdosStar))
  have h380 : ¬(¬ TopologyByExample.HasDispersionPoint TopologyByExample.PowerSetErdosStar) := propLogic39 (¬ TopologyByExample.HasDispersionPoint TopologyByExample.PowerSetErdosStar) (TopologyByExample.HasDispersionPoint TopologyByExample.PowerSetErdosStar) fact213 h381
  exact h380

private theorem fact226 : ¬(∀ S : Set (Set TopologyByExample.PowerSetErdosStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.PowerSetErdosStar.not_ccc

private theorem fact227 : ¬(TopologyByExample.CountableSpread TopologyByExample.PowerSetErdosStar) := by
  have h383 : (TopologyByExample.CountableSpread TopologyByExample.PowerSetErdosStar) → (∀ S : Set (Set TopologyByExample.PowerSetErdosStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    let : TopologyByExample.CountableSpread TopologyByExample.PowerSetErdosStar := h1
    exact («conditional_rule.countable-spread-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set TopologyByExample.PowerSetErdosStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h382 : ¬(TopologyByExample.CountableSpread TopologyByExample.PowerSetErdosStar) := propLogic6 (∀ S : Set (Set TopologyByExample.PowerSetErdosStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.CountableSpread TopologyByExample.PowerSetErdosStar) fact226 h383
  exact h382

private theorem fact228 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.PowerSetErdosStar) := by
  have h386 : (TopologicalSpace.SeparableSpace TopologyByExample.PowerSetErdosStar) → (∀ S : Set (Set TopologyByExample.PowerSetErdosStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.PowerSetErdosStar := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set TopologyByExample.PowerSetErdosStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h385 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.PowerSetErdosStar) := propLogic6 (∀ S : Set (Set TopologyByExample.PowerSetErdosStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.PowerSetErdosStar) fact226 h386
  exact h385

private theorem fact229 : ¬(LindelofSpace TopologyByExample.PowerSetErdosStar) := by
  have h387 : (TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar) → (LindelofSpace TopologyByExample.PowerSetErdosStar) → (TopologicalSpace.SeparableSpace TopologyByExample.PowerSetErdosStar) := by
    clear * -
    let X : Type _ := TopologyByExample.PowerSetErdosStar
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar := h1
    let : LindelofSpace TopologyByExample.PowerSetErdosStar := h2
    exact («conditional_rule.lindelof-metrizable-implies-separable» (X := X) : TopologicalSpace.SeparableSpace TopologyByExample.PowerSetErdosStar)
  have h384 : ¬(LindelofSpace TopologyByExample.PowerSetErdosStar) := propLogic27 (LindelofSpace TopologyByExample.PowerSetErdosStar) (TopologicalSpace.MetrizableSpace TopologyByExample.PowerSetErdosStar) (TopologicalSpace.SeparableSpace TopologyByExample.PowerSetErdosStar) fact208 fact228 h387
  exact h384

private theorem fact230 : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.SequentialFan) := TopologyByExample.Alpha.sequentialFan

private theorem fact231 : ¬(TopologyByExample.Alpha.Space .three TopologyByExample.SequentialFan) := by
  have h392 : (TopologyByExample.Alpha.Space .three TopologyByExample.SequentialFan) → (TopologyByExample.Alpha.Space .four TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    exact («conditional_rule.alpha-3-implies-alpha-4» (X := X) (h1 := h1) : TopologyByExample.Alpha.Space .four TopologyByExample.SequentialFan)
  have h391 : ¬(TopologyByExample.Alpha.Space .three TopologyByExample.SequentialFan) := propLogic8 (TopologyByExample.Alpha.Space .three TopologyByExample.SequentialFan) (TopologyByExample.Alpha.Space .four TopologyByExample.SequentialFan) fact230 h392
  exact h391

private theorem fact232 : ¬(TopologyByExample.Alpha.Space .two TopologyByExample.SequentialFan) := by
  have h393 : (TopologyByExample.Alpha.Space .two TopologyByExample.SequentialFan) → (TopologyByExample.Alpha.Space .three TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    exact («conditional_rule.alpha-2-implies-alpha-3» (X := X) (h1 := h1) : TopologyByExample.Alpha.Space .three TopologyByExample.SequentialFan)
  have h390 : ¬(TopologyByExample.Alpha.Space .two TopologyByExample.SequentialFan) := propLogic8 (TopologyByExample.Alpha.Space .two TopologyByExample.SequentialFan) (TopologyByExample.Alpha.Space .three TopologyByExample.SequentialFan) fact231 h393
  exact h390

private theorem fact233 : ¬(TopologyByExample.Alpha.Space .half TopologyByExample.SequentialFan) := by
  have h394 : (TopologyByExample.Alpha.Space .half TopologyByExample.SequentialFan) → (TopologyByExample.Alpha.Space .two TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    exact («conditional_rule.alpha-1-5-implies-alpha-2» (X := X) (h1 := h1) : TopologyByExample.Alpha.Space .two TopologyByExample.SequentialFan)
  have h389 : ¬(TopologyByExample.Alpha.Space .half TopologyByExample.SequentialFan) := propLogic8 (TopologyByExample.Alpha.Space .half TopologyByExample.SequentialFan) (TopologyByExample.Alpha.Space .two TopologyByExample.SequentialFan) fact232 h394
  exact h389

private theorem fact234 : ¬(TopologyByExample.Alpha.Space .one TopologyByExample.SequentialFan) := by
  have h395 : (TopologyByExample.Alpha.Space .one TopologyByExample.SequentialFan) → (TopologyByExample.Alpha.Space .half TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    exact («conditional_rule.alpha-1-implies-alpha-1-5» (X := X) (h1 := h1) : TopologyByExample.Alpha.Space .half TopologyByExample.SequentialFan)
  have h388 : ¬(TopologyByExample.Alpha.Space .one TopologyByExample.SequentialFan) := propLogic8 (TopologyByExample.Alpha.Space .one TopologyByExample.SequentialFan) (TopologyByExample.Alpha.Space .half TopologyByExample.SequentialFan) fact233 h395
  exact h388

private theorem fact235 : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace

private theorem fact236 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace

private theorem fact237 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan := by
  have h400 : (TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan) → (TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    let : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := h1
    exact («conditional_rule.almost-discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan)
  have h399 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan := propLogic1 (TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan) (TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan) fact236 h400
  exact h399

private theorem fact238 : T0Space TopologyByExample.SequentialFan := by
  have h401 : (TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan) → (T0Space TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space TopologyByExample.SequentialFan)
  have h398 : T0Space TopologyByExample.SequentialFan := propLogic1 (TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan) (T0Space TopologyByExample.SequentialFan) fact237 h401
  exact h398

private theorem fact239 : TotallySeparatedSpace TopologyByExample.SequentialFan := by
  have h402 : (ZeroDimensionalSpace TopologyByExample.SequentialFan) → (T0Space TopologyByExample.SequentialFan) → (TotallySeparatedSpace TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.SequentialFan := h1
    let : T0Space TopologyByExample.SequentialFan := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.SequentialFan)
  have h397 : TotallySeparatedSpace TopologyByExample.SequentialFan := propLogic34 (T0Space TopologyByExample.SequentialFan) (TotallySeparatedSpace TopologyByExample.SequentialFan) (ZeroDimensionalSpace TopologyByExample.SequentialFan) fact235 fact238 h402
  exact h397

private theorem fact240 : TotallyDisconnectedSpace TopologyByExample.SequentialFan := by
  have h403 : (TotallySeparatedSpace TopologyByExample.SequentialFan) → (TotallyDisconnectedSpace TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    let : TotallySeparatedSpace TopologyByExample.SequentialFan := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.SequentialFan)
  have h396 : TotallyDisconnectedSpace TopologyByExample.SequentialFan := propLogic0 (TotallyDisconnectedSpace TopologyByExample.SequentialFan) (TotallySeparatedSpace TopologyByExample.SequentialFan) fact239 h403
  exact h396

private theorem fact241 : Countable TopologyByExample.SequentialFan := inferInstance

private theorem fact242 : LindelofSpace TopologyByExample.SequentialFan := by
  have h406 : (Countable TopologyByExample.SequentialFan) → (LindelofSpace TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    let : Countable TopologyByExample.SequentialFan := h1
    exact («conditional_rule.countable-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.SequentialFan)
  have h405 : LindelofSpace TopologyByExample.SequentialFan := propLogic1 (Countable TopologyByExample.SequentialFan) (LindelofSpace TopologyByExample.SequentialFan) fact241 h406
  exact h405

private theorem fact243 : TopologyByExample.UltraparacompactSpace TopologyByExample.SequentialFan := by
  have h407 : (ZeroDimensionalSpace TopologyByExample.SequentialFan) → (LindelofSpace TopologyByExample.SequentialFan) → (TopologyByExample.UltraparacompactSpace TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.SequentialFan := h1
    let : LindelofSpace TopologyByExample.SequentialFan := h2
    exact («conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := X) : TopologyByExample.UltraparacompactSpace TopologyByExample.SequentialFan)
  have h404 : TopologyByExample.UltraparacompactSpace TopologyByExample.SequentialFan := propLogic34 (LindelofSpace TopologyByExample.SequentialFan) (TopologyByExample.UltraparacompactSpace TopologyByExample.SequentialFan) (ZeroDimensionalSpace TopologyByExample.SequentialFan) fact235 fact242 h407
  exact h404

private theorem fact244 : TopologyByExample.PunctiformSpace TopologyByExample.SequentialFan := by
  have h409 : (TotallyDisconnectedSpace TopologyByExample.SequentialFan) → (TopologyByExample.PunctiformSpace TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.SequentialFan := h1
    exact («conditional_rule.totally-disconnected-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace TopologyByExample.SequentialFan)
  have h408 : TopologyByExample.PunctiformSpace TopologyByExample.SequentialFan := propLogic0 (TopologyByExample.PunctiformSpace TopologyByExample.SequentialFan) (TotallyDisconnectedSpace TopologyByExample.SequentialFan) fact240 h409
  exact h408

private theorem fact245 : CompletelyRegularSpace TopologyByExample.SequentialFan := by
  have h413 : (ZeroDimensionalSpace TopologyByExample.SequentialFan) → (CompletelyRegularSpace TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    let : ZeroDimensionalSpace TopologyByExample.SequentialFan := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.SequentialFan)
  have h412 : CompletelyRegularSpace TopologyByExample.SequentialFan := propLogic0 (CompletelyRegularSpace TopologyByExample.SequentialFan) (ZeroDimensionalSpace TopologyByExample.SequentialFan) fact235 h413
  exact h412

private theorem fact246 : RegularSpace TopologyByExample.SequentialFan := by
  have h414 : (CompletelyRegularSpace TopologyByExample.SequentialFan) → (RegularSpace TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    let : CompletelyRegularSpace TopologyByExample.SequentialFan := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace TopologyByExample.SequentialFan)
  have h411 : RegularSpace TopologyByExample.SequentialFan := propLogic1 (CompletelyRegularSpace TopologyByExample.SequentialFan) (RegularSpace TopologyByExample.SequentialFan) fact245 h414
  exact h411

private theorem fact247 : FrechetUrysohnSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instFrechetUrysohnSpace

private theorem fact248 : HereditarilyLindelofSpace TopologyByExample.SequentialFan := by
  have h418 : (Countable TopologyByExample.SequentialFan) → (HereditarilyLindelofSpace TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    let : Countable TopologyByExample.SequentialFan := h1
    exact («conditional_rule.countable-implies-hereditarily-lindelof» (X := X) : HereditarilyLindelofSpace TopologyByExample.SequentialFan)
  have h417 : HereditarilyLindelofSpace TopologyByExample.SequentialFan := propLogic1 (Countable TopologyByExample.SequentialFan) (HereditarilyLindelofSpace TopologyByExample.SequentialFan) fact241 h418
  exact h417

private theorem fact249 : PerfectlyNormalSpace TopologyByExample.SequentialFan := by
  have h419 : (RegularSpace TopologyByExample.SequentialFan) → (HereditarilyLindelofSpace TopologyByExample.SequentialFan) → (PerfectlyNormalSpace TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1 h2
    let : RegularSpace TopologyByExample.SequentialFan := h1
    let : HereditarilyLindelofSpace TopologyByExample.SequentialFan := h2
    exact («conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.SequentialFan)
  have h416 : PerfectlyNormalSpace TopologyByExample.SequentialFan := propLogic34 (HereditarilyLindelofSpace TopologyByExample.SequentialFan) (PerfectlyNormalSpace TopologyByExample.SequentialFan) (RegularSpace TopologyByExample.SequentialFan) fact246 fact248 h419
  exact h416

private theorem fact250 : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology

private theorem fact251 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) := by
  have h420 : (WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) → (PerfectlyNormalSpace TopologyByExample.SequentialFan) → (FirstCountableTopology TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1 h2
    let : WeaklyLocallyCompactSpace TopologyByExample.SequentialFan := h1
    let : PerfectlyNormalSpace TopologyByExample.SequentialFan := h2
    exact («conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.SequentialFan)
  have h415 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) := propLogic10 (FirstCountableTopology TopologyByExample.SequentialFan) (PerfectlyNormalSpace TopologyByExample.SequentialFan) (WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) fact249 fact250 h420
  exact h415

private theorem fact252 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SequentialFan) := by
  have h421 : (TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan) → (RegularSpace TopologyByExample.SequentialFan) → (FrechetUrysohnSpace TopologyByExample.SequentialFan) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SequentialFan) → (WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1 h2 h3 h4
    let : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan := h1
    let : RegularSpace TopologyByExample.SequentialFan := h2
    let : FrechetUrysohnSpace TopologyByExample.SequentialFan := h3
    let : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SequentialFan := h4
    exact («conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.SequentialFan)
  have h410 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SequentialFan) := propLogic43 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SequentialFan) (FrechetUrysohnSpace TopologyByExample.SequentialFan) (RegularSpace TopologyByExample.SequentialFan) (TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan) (WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) fact237 fact246 fact247 fact251 h421
  exact h410

private theorem fact253 : SequentialSpace TopologyByExample.SequentialFan := by
  have h427 : (FrechetUrysohnSpace TopologyByExample.SequentialFan) → (SequentialSpace TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    let : FrechetUrysohnSpace TopologyByExample.SequentialFan := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace TopologyByExample.SequentialFan)
  have h426 : SequentialSpace TopologyByExample.SequentialFan := propLogic1 (FrechetUrysohnSpace TopologyByExample.SequentialFan) (SequentialSpace TopologyByExample.SequentialFan) fact247 h427
  exact h426

private theorem fact254 : CompactlyGeneratedSpace TopologyByExample.SequentialFan := by
  have h428 : (SequentialSpace TopologyByExample.SequentialFan) → (CompactlyGeneratedSpace TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    let : SequentialSpace TopologyByExample.SequentialFan := h1
    exact («conditional_rule.sequential-implies-k2-space» (X := X) : CompactlyGeneratedSpace TopologyByExample.SequentialFan)
  have h425 : CompactlyGeneratedSpace TopologyByExample.SequentialFan := propLogic0 (CompactlyGeneratedSpace TopologyByExample.SequentialFan) (SequentialSpace TopologyByExample.SequentialFan) fact253 h428
  exact h425

private theorem fact255 : CompactlyCoherentSpace TopologyByExample.SequentialFan := by
  have h429 : (CompactlyGeneratedSpace TopologyByExample.SequentialFan) → (CompactlyCoherentSpace TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    let : CompactlyGeneratedSpace TopologyByExample.SequentialFan := h1
    exact («conditional_rule.k2-space-implies-k1-space» (X := X) : CompactlyCoherentSpace TopologyByExample.SequentialFan)
  have h424 : CompactlyCoherentSpace TopologyByExample.SequentialFan := propLogic0 (CompactlyCoherentSpace TopologyByExample.SequentialFan) (CompactlyGeneratedSpace TopologyByExample.SequentialFan) fact254 h429
  exact h424

private theorem fact256 : TopologyByExample.CompactTests.Hemicompact TopologyByExample.SequentialFan := TopologyByExample.CompactTests.sequentialFan

private theorem fact257 : TopologyByExample.CompactTests.KOmega false TopologyByExample.SequentialFan := by
  have h430 : (CompactlyCoherentSpace TopologyByExample.SequentialFan) → (TopologyByExample.CompactTests.Hemicompact TopologyByExample.SequentialFan) → (TopologyByExample.CompactTests.KOmega false TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1 h2
    let : CompactlyCoherentSpace TopologyByExample.SequentialFan := h1
    let : TopologyByExample.CompactTests.Hemicompact TopologyByExample.SequentialFan := h2
    exact («conditional_rule.k1-space-hemicompact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false TopologyByExample.SequentialFan)
  have h423 : TopologyByExample.CompactTests.KOmega false TopologyByExample.SequentialFan := propLogic34 (TopologyByExample.CompactTests.Hemicompact TopologyByExample.SequentialFan) (TopologyByExample.CompactTests.KOmega false TopologyByExample.SequentialFan) (CompactlyCoherentSpace TopologyByExample.SequentialFan) fact255 fact256 h430
  exact h423

private theorem fact258 : T25Space TopologyByExample.SequentialFan := by
  have h434 : (T0Space TopologyByExample.SequentialFan) → (RegularSpace TopologyByExample.SequentialFan) → (T25Space TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1 h2
    let : T0Space TopologyByExample.SequentialFan := h1
    let : RegularSpace TopologyByExample.SequentialFan := h2
    exact («conditional_rule.t0-regular-implies-urysohn» (X := X) : T25Space TopologyByExample.SequentialFan)
  have h433 : T25Space TopologyByExample.SequentialFan := propLogic23 (RegularSpace TopologyByExample.SequentialFan) (T0Space TopologyByExample.SequentialFan) (T25Space TopologyByExample.SequentialFan) fact238 fact246 h434
  exact h433

private theorem fact259 : T2Space TopologyByExample.SequentialFan := by
  have h435 : (T25Space TopologyByExample.SequentialFan) → (T2Space TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    let : T25Space TopologyByExample.SequentialFan := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space TopologyByExample.SequentialFan)
  have h432 : T2Space TopologyByExample.SequentialFan := propLogic0 (T2Space TopologyByExample.SequentialFan) (T25Space TopologyByExample.SequentialFan) fact258 h435
  exact h432

private theorem fact260 : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.SequentialFan := by
  have h436 : (T2Space TopologyByExample.SequentialFan) → (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1
    let : T2Space TopologyByExample.SequentialFan := h1
    exact («conditional_rule.t2-implies-k1-hausdorff» (X := X) : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.SequentialFan)
  have h431 : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.SequentialFan := propLogic0 (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.SequentialFan) (T2Space TopologyByExample.SequentialFan) fact259 h436
  exact h431

private theorem fact261 : TopologyByExample.CompactTests.KOmega true TopologyByExample.SequentialFan := by
  have h437 : (TopologyByExample.CompactTests.KOmega false TopologyByExample.SequentialFan) → (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.SequentialFan) → (TopologyByExample.CompactTests.KOmega true TopologyByExample.SequentialFan) := by
    clear * -
    let X : Type _ := TopologyByExample.SequentialFan
    intro h1 h2
    let : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.SequentialFan := h2
    exact («conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» (X := X) (h1 := h1) : TopologyByExample.CompactTests.KOmega true TopologyByExample.SequentialFan)
  have h422 : TopologyByExample.CompactTests.KOmega true TopologyByExample.SequentialFan := propLogic2 (TopologyByExample.CompactTests.KOmega false TopologyByExample.SequentialFan) (TopologyByExample.CompactTests.KOmega true TopologyByExample.SequentialFan) (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.SequentialFan) fact257 fact260 h437
  exact h422

private theorem fact262 : AlexandrovDiscrete TopologyByExample.Pseudocircle := inferInstance

private theorem fact263 : ¬(NormalSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_normalSpace

private theorem fact264 : ¬(TopologyByExample.UltranormalSpace TopologyByExample.Pseudocircle) := by
  have h439 : (TopologyByExample.UltranormalSpace TopologyByExample.Pseudocircle) → (NormalSpace TopologyByExample.Pseudocircle) := by
    clear * -
    let X : Type _ := TopologyByExample.Pseudocircle
    intro h1
    let : TopologyByExample.UltranormalSpace TopologyByExample.Pseudocircle := h1
    exact («conditional_rule.ultranormal-implies-normal» (X := X) : NormalSpace TopologyByExample.Pseudocircle)
  have h438 : ¬(TopologyByExample.UltranormalSpace TopologyByExample.Pseudocircle) := propLogic6 (NormalSpace TopologyByExample.Pseudocircle) (TopologyByExample.UltranormalSpace TopologyByExample.Pseudocircle) fact263 h439
  exact h438

private theorem fact265 : Finite TopologyByExample.Pseudocircle := inferInstance

private theorem fact266 : Finite (TopologicalSpace.Opens TopologyByExample.Pseudocircle) := by
  have h442 : (Finite TopologyByExample.Pseudocircle) → (Finite (TopologicalSpace.Opens TopologyByExample.Pseudocircle)) := by
    clear * -
    let X : Type _ := TopologyByExample.Pseudocircle
    intro h1
    let : Finite TopologyByExample.Pseudocircle := h1
    exact («conditional_rule.finite-implies-finitely-many-open-sets» (X := X) : Finite (TopologicalSpace.Opens TopologyByExample.Pseudocircle))
  have h441 : Finite (TopologicalSpace.Opens TopologyByExample.Pseudocircle) := propLogic1 (Finite TopologyByExample.Pseudocircle) (Finite (TopologicalSpace.Opens TopologyByExample.Pseudocircle)) fact265 h442
  exact h441

private theorem fact267 : TopologyByExample.ArtinianSpace TopologyByExample.Pseudocircle := by
  have h443 : (Finite (TopologicalSpace.Opens TopologyByExample.Pseudocircle)) → (TopologyByExample.ArtinianSpace TopologyByExample.Pseudocircle) := by
    clear * -
    let X : Type _ := TopologyByExample.Pseudocircle
    intro h1
    exact («conditional_rule.finitely-many-open-sets-implies-artinian» (X := X) (h1 := h1) : TopologyByExample.ArtinianSpace TopologyByExample.Pseudocircle)
  have h440 : TopologyByExample.ArtinianSpace TopologyByExample.Pseudocircle := propLogic0 (TopologyByExample.ArtinianSpace TopologyByExample.Pseudocircle) (Finite (TopologicalSpace.Opens TopologyByExample.Pseudocircle)) fact266 h443
  exact h440

private theorem fact268 : TopologyByExample.CountableEndomorphisms TopologyByExample.Pseudocircle := by
  have h445 : (Finite TopologyByExample.Pseudocircle) → (TopologyByExample.CountableEndomorphisms TopologyByExample.Pseudocircle) := by
    clear * -
    let X : Type _ := TopologyByExample.Pseudocircle
    intro h1
    let : Finite TopologyByExample.Pseudocircle := h1
    exact («conditional_rule.finite-implies-countable-endomorphisms» (X := X) : TopologyByExample.CountableEndomorphisms TopologyByExample.Pseudocircle)
  have h444 : TopologyByExample.CountableEndomorphisms TopologyByExample.Pseudocircle := propLogic0 (TopologyByExample.CountableEndomorphisms TopologyByExample.Pseudocircle) (Finite TopologyByExample.Pseudocircle) fact265 h445
  exact h444

private theorem fact269 : ¬(CompletelyNormalSpace TopologyByExample.Pseudocircle) := by
  have h448 : (CompletelyNormalSpace TopologyByExample.Pseudocircle) → (NormalSpace TopologyByExample.Pseudocircle) := by
    clear * -
    let X : Type _ := TopologyByExample.Pseudocircle
    intro h1
    let : CompletelyNormalSpace TopologyByExample.Pseudocircle := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace TopologyByExample.Pseudocircle)
  have h447 : ¬(CompletelyNormalSpace TopologyByExample.Pseudocircle) := propLogic8 (CompletelyNormalSpace TopologyByExample.Pseudocircle) (NormalSpace TopologyByExample.Pseudocircle) fact263 h448
  exact h447

private theorem fact270 : ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Pseudocircle) := by
  have h449 : (TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Pseudocircle) → (CompletelyNormalSpace TopologyByExample.Pseudocircle) := by
    clear * -
    let X : Type _ := TopologyByExample.Pseudocircle
    intro h1
    let : TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Pseudocircle := h1
    exact («conditional_rule.hereditarily-collectionwise-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.Pseudocircle)
  have h446 : ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Pseudocircle) := propLogic6 (CompletelyNormalSpace TopologyByExample.Pseudocircle) (TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Pseudocircle) fact269 h449
  exact h446

private theorem fact271 : TopologyByExample.LocallyFiniteSpace TopologyByExample.Pseudocircle := by
  have h451 : (Finite TopologyByExample.Pseudocircle) → (TopologyByExample.LocallyFiniteSpace TopologyByExample.Pseudocircle) := by
    clear * -
    let X : Type _ := TopologyByExample.Pseudocircle
    intro h1
    let : Finite TopologyByExample.Pseudocircle := h1
    exact («conditional_rule.finite-implies-locally-finite» (X := X) : TopologyByExample.LocallyFiniteSpace TopologyByExample.Pseudocircle)
  have h450 : TopologyByExample.LocallyFiniteSpace TopologyByExample.Pseudocircle := propLogic1 (Finite TopologyByExample.Pseudocircle) (TopologyByExample.LocallyFiniteSpace TopologyByExample.Pseudocircle) fact265 h451
  exact h450

private theorem fact272 : ZeroDimensionalSpace TopologyByExample.Balogh.Space := inferInstance

private theorem fact273 : CompletelyRegularSpace TopologyByExample.Balogh.Space := by
  have h453 : (ZeroDimensionalSpace TopologyByExample.Balogh.Space) → (CompletelyRegularSpace TopologyByExample.Balogh.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Balogh.Space
    intro h1
    let : ZeroDimensionalSpace TopologyByExample.Balogh.Space := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.Balogh.Space)
  have h452 : CompletelyRegularSpace TopologyByExample.Balogh.Space := propLogic0 (CompletelyRegularSpace TopologyByExample.Balogh.Space) (ZeroDimensionalSpace TopologyByExample.Balogh.Space) fact272 h453
  exact h452

private theorem fact274 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Space) := TopologyByExample.Balogh.not_countablyMetacompactSpace

private theorem fact275 : CompletelyNormalSpace TopologyByExample.Balogh.Space := inferInstance

private theorem fact276 : NormalSpace TopologyByExample.Balogh.Space := by
  have h457 : (CompletelyNormalSpace TopologyByExample.Balogh.Space) → (NormalSpace TopologyByExample.Balogh.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Balogh.Space
    intro h1
    let : CompletelyNormalSpace TopologyByExample.Balogh.Space := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace TopologyByExample.Balogh.Space)
  have h456 : NormalSpace TopologyByExample.Balogh.Space := propLogic1 (CompletelyNormalSpace TopologyByExample.Balogh.Space) (NormalSpace TopologyByExample.Balogh.Space) fact275 h457
  exact h456

private theorem fact277 : T2Space TopologyByExample.Balogh.Space := inferInstance

private theorem fact278 : NormalSpace TopologyByExample.Balogh.Space ∧ T2Space TopologyByExample.Balogh.Space := by
  have h458 : (NormalSpace TopologyByExample.Balogh.Space) → (T2Space TopologyByExample.Balogh.Space) → (NormalSpace TopologyByExample.Balogh.Space ∧ T2Space TopologyByExample.Balogh.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Balogh.Space
    intro h1 h2
    let : NormalSpace TopologyByExample.Balogh.Space := h1
    let : T2Space TopologyByExample.Balogh.Space := h2
    exact («conditional_rule.conditions-imply-normal-hausdorff» (X := X) : NormalSpace TopologyByExample.Balogh.Space ∧ T2Space TopologyByExample.Balogh.Space)
  have h455 : NormalSpace TopologyByExample.Balogh.Space ∧ T2Space TopologyByExample.Balogh.Space := propLogic2 (NormalSpace TopologyByExample.Balogh.Space) (NormalSpace TopologyByExample.Balogh.Space ∧ T2Space TopologyByExample.Balogh.Space) (T2Space TopologyByExample.Balogh.Space) fact276 fact277 h458
  exact h455

private theorem fact279 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space) := by
  have h460 : (TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Balogh.Space
    intro h1
    let : TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Space)
  have h459 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space) := propLogic6 (TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Space) (TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space) fact274 h460
  exact h459

private theorem fact280 : TopologyByExample.DowkerSpace (TopologyByExample.Balogh.Space) := by
  have h461 : (NormalSpace TopologyByExample.Balogh.Space ∧ T2Space TopologyByExample.Balogh.Space) → (¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space)) → (TopologyByExample.DowkerSpace (TopologyByExample.Balogh.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.Balogh.Space
    intro h1 h2
    exact («conditional_rule.normal-hausdorff-not-countably-paracompact-implies-dowker» (X := X) (h1 := h1) (h2 := h2) : TopologyByExample.DowkerSpace (TopologyByExample.Balogh.Space))
  have h454 : TopologyByExample.DowkerSpace (TopologyByExample.Balogh.Space) := propLogic44 (TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space) (TopologyByExample.DowkerSpace (TopologyByExample.Balogh.Space)) (NormalSpace TopologyByExample.Balogh.Space ∧ T2Space TopologyByExample.Balogh.Space) fact278 fact279 h461
  exact h454

private theorem fact281 : TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space := inferInstance

private theorem fact282 : T0Space TopologyByExample.Balogh.Space := by
  have h464 : (TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space) → (T0Space TopologyByExample.Balogh.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Balogh.Space
    intro h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space TopologyByExample.Balogh.Space)
  have h463 : T0Space TopologyByExample.Balogh.Space := propLogic1 (TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space) (T0Space TopologyByExample.Balogh.Space) fact281 h464
  exact h463

private theorem fact283 : TotallySeparatedSpace TopologyByExample.Balogh.Space := by
  have h465 : (ZeroDimensionalSpace TopologyByExample.Balogh.Space) → (T0Space TopologyByExample.Balogh.Space) → (TotallySeparatedSpace TopologyByExample.Balogh.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Balogh.Space
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.Balogh.Space := h1
    let : T0Space TopologyByExample.Balogh.Space := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.Balogh.Space)
  have h462 : TotallySeparatedSpace TopologyByExample.Balogh.Space := propLogic34 (T0Space TopologyByExample.Balogh.Space) (TotallySeparatedSpace TopologyByExample.Balogh.Space) (ZeroDimensionalSpace TopologyByExample.Balogh.Space) fact272 fact282 h465
  exact h462

private theorem fact284 : T1Space TopologyByExample.Balogh.Space := by
  have h468 : (T2Space TopologyByExample.Balogh.Space) → (T1Space TopologyByExample.Balogh.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Balogh.Space
    intro h1
    let : T2Space TopologyByExample.Balogh.Space := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.Balogh.Space)
  have h467 : T1Space TopologyByExample.Balogh.Space := propLogic0 (T1Space TopologyByExample.Balogh.Space) (T2Space TopologyByExample.Balogh.Space) fact277 h468
  exact h467

private theorem fact285 : TotallyDisconnectedSpace TopologyByExample.Balogh.Space := by
  have h469 : (TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space) → (T1Space TopologyByExample.Balogh.Space) → (TotallyDisconnectedSpace TopologyByExample.Balogh.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Balogh.Space
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space := h1
    let : T1Space TopologyByExample.Balogh.Space := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.Balogh.Space)
  have h466 : TotallyDisconnectedSpace TopologyByExample.Balogh.Space := propLogic3 (TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space) (T1Space TopologyByExample.Balogh.Space) (TotallyDisconnectedSpace TopologyByExample.Balogh.Space) fact281 fact284 h469
  exact h466

private theorem fact286 : ¬(Finite ℕ) := by
  have h474 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h474
  have h473 : ¬(Finite ℕ) := (by
    let X := ℕ
    let h_infinite := h474
    exact (Infinite.not_finite))
  exact h473

private theorem fact287 : ¬(Subsingleton ℕ) := by
  have h475 : (Subsingleton ℕ) → (Finite ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : Subsingleton ℕ := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.finite.True» (X := X) : Finite ℕ)
  have h472 : ¬(Subsingleton ℕ) := propLogic6 (Finite ℕ) (Subsingleton ℕ) fact286 h475
  exact h472

private theorem fact288 : ¬(Subsingleton (WithTopology Bool ⊤)) := by
  have h477 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h477
  have h476 : ¬(Subsingleton (WithTopology Bool ⊤)) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h477
    exact (not_subsingleton X))
  exact h476

private theorem fact289 : 4 ≤ Cardinal.mk (ℕ × WithTopology Bool ⊤) := by
  have h478 : (((Subsingleton ℕ) ∨ (Subsingleton (WithTopology Bool ⊤)) ∨ (4 ≤ Cardinal.mk (ℕ × WithTopology Bool ⊤)))) := by
    clear * -
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    exact («conditional_rule.product-nontrivial-at-least-four-points» (X := X) (Y := Y) : ((Subsingleton ℕ) ∨ (Subsingleton (WithTopology Bool ⊤)) ∨ (4 ≤ Cardinal.mk (ℕ × WithTopology Bool ⊤))))
  have h471 : 4 ≤ Cardinal.mk (ℕ × WithTopology Bool ⊤) := propLogic45 (4 ≤ Cardinal.mk (ℕ × WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (Subsingleton ℕ) fact287 fact288 h478
  exact h471

private theorem fact290 : 3 ≤ Cardinal.mk (ℕ × WithTopology Bool ⊤) := by
  have h479 : (4 ≤ Cardinal.mk (ℕ × WithTopology Bool ⊤)) → (3 ≤ Cardinal.mk (ℕ × WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := ℕ × WithTopology Bool ⊤
    intro h1
    exact («conditional_rule.at-least-four-points-implies-at-least-three-points» (X := X) (h1 := h1) : 3 ≤ Cardinal.mk (ℕ × WithTopology Bool ⊤))
  have h470 : 3 ≤ Cardinal.mk (ℕ × WithTopology Bool ⊤) := propLogic1 (4 ≤ Cardinal.mk (ℕ × WithTopology Bool ⊤)) (3 ≤ Cardinal.mk (ℕ × WithTopology Bool ⊤)) fact289 h479
  exact h470

private theorem fact291 : IndiscreteTopology (WithTopology Bool ⊤) := by
  have h482 : IndiscreteTopology (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
  exact h482

private theorem fact292 : ¬(T0Space (WithTopology Bool ⊤)) := by
  have h483 : (IndiscreteTopology (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    let : T0Space (WithTopology Bool ⊤) := h2
    exact («conditional_rule.indiscrete-t0-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h481 : ¬(T0Space (WithTopology Bool ⊤)) := propLogic26 (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) fact291 fact288 h483
  exact h481

private theorem condition293 : Nonempty ℕ := by
  have h485 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h485
  have h484 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h485
    exact (inferInstance))
  exact h484

private theorem condition294 : Nonempty (WithTopology Bool ⊤) := by
  have h488 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h488
  have h487 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h488
    exact (inferInstance))
  exact h487

private theorem fact295 : ¬(T0Space (ℕ × WithTopology Bool ⊤)) := by
  have h486 : Nonempty ℕ := condition293
  have h489 : Nonempty (WithTopology Bool ⊤) := condition294
  have h490 : ((T0Space (ℕ × WithTopology Bool ⊤)) ↔ (T0Space ℕ) ∧ (T0Space (WithTopology Bool ⊤))) := by
    clear * - h486 h489
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h486
    let : Nonempty (WithTopology Bool ⊤) := h489
    exact («conditional_rule.product-t0» (X := X) (Y := Y) : (T0Space (ℕ × WithTopology Bool ⊤)) ↔ (T0Space ℕ) ∧ (T0Space (WithTopology Bool ⊤)))
  have h480 : ¬(T0Space (ℕ × WithTopology Bool ⊤)) := propLogic46 (T0Space (WithTopology Bool ⊤)) (T0Space ℕ) (T0Space (ℕ × WithTopology Bool ⊤)) fact292 h490
  exact h480

private theorem fact296 : DiscreteTopology ℕ := by
  have h493 : DiscreteTopology ℕ := (by
    let X := ℕ
    exact (inferInstance))
  exact h493

private theorem fact297 : ¬(CompactSpace ℕ) := by
  have h494 : (DiscreteTopology ℕ) → (CompactSpace ℕ) → (Finite ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1 h2
    let : DiscreteTopology ℕ := h1
    let : CompactSpace ℕ := h2
    exact («conditional_rule.discrete-compact-implies-finite» (X := X) : Finite ℕ)
  have h492 : ¬(CompactSpace ℕ) := propLogic27 (CompactSpace ℕ) (DiscreteTopology ℕ) (Finite ℕ) fact296 fact286 h494
  exact h492

private theorem fact298 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) := by
  have h495 : Nonempty ℕ := condition293
  have h496 : Nonempty (WithTopology Bool ⊤) := condition294
  have h497 : ((CompactSpace (ℕ × WithTopology Bool ⊤)) ↔ (CompactSpace ℕ) ∧ (CompactSpace (WithTopology Bool ⊤))) := by
    clear * - h495 h496
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h495
    let : Nonempty (WithTopology Bool ⊤) := h496
    exact («conditional_rule.product-compact» (X := X) (Y := Y) : (CompactSpace (ℕ × WithTopology Bool ⊤)) ↔ (CompactSpace ℕ) ∧ (CompactSpace (WithTopology Bool ⊤)))
  have h491 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) := propLogic47 (CompactSpace (WithTopology Bool ⊤)) (CompactSpace ℕ) (CompactSpace (ℕ × WithTopology Bool ⊤)) fact297 h497
  exact h491

private theorem fact299 : ¬(Finite (ℕ × WithTopology Bool ⊤)) := by
  have h499 : Nonempty ℕ := condition293
  have h500 : Nonempty (WithTopology Bool ⊤) := condition294
  have h501 : ((Finite (ℕ × WithTopology Bool ⊤)) ↔ (Finite ℕ) ∧ (Finite (WithTopology Bool ⊤))) := by
    clear * - h499 h500
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h499
    let : Nonempty (WithTopology Bool ⊤) := h500
    exact («conditional_rule.product-finite» (X := X) (Y := Y) : (Finite (ℕ × WithTopology Bool ⊤)) ↔ (Finite ℕ) ∧ (Finite (WithTopology Bool ⊤)))
  have h498 : ¬(Finite (ℕ × WithTopology Bool ⊤)) := propLogic47 (Finite (WithTopology Bool ⊤)) (Finite ℕ) (Finite (ℕ × WithTopology Bool ⊤)) fact286 h501
  exact h498

private theorem fact300 : TopologicalSpace.MetrizableSpace ℕ := by
  have h506 : (DiscreteTopology ℕ) → (TopologicalSpace.MetrizableSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : DiscreteTopology ℕ := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace ℕ)
  have h505 : TopologicalSpace.MetrizableSpace ℕ := propLogic1 (DiscreteTopology ℕ) (TopologicalSpace.MetrizableSpace ℕ) fact296 h506
  exact h505

private theorem fact301 : ParacompactSpace ℕ := by
  have h507 : (TopologicalSpace.MetrizableSpace ℕ) → (ParacompactSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℕ := h1
    exact («conditional_rule.metrizable-implies-paracompact» (X := X) : ParacompactSpace ℕ)
  have h504 : ParacompactSpace ℕ := propLogic1 (TopologicalSpace.MetrizableSpace ℕ) (ParacompactSpace ℕ) fact300 h507
  exact h504

private theorem fact302 : ¬(PreirreducibleSpace ℕ) := by
  have h508 : (ParacompactSpace ℕ) → (PreirreducibleSpace ℕ) → (CompactSpace ℕ) := by
    clear * -
    let X : Type _ := ℕ
    intro h1 h2
    let : ParacompactSpace ℕ := h1
    let : PreirreducibleSpace ℕ := h2
    exact («conditional_rule.paracompact-hyperconnected-implies-compact» (X := X) : CompactSpace ℕ)
  have h503 : ¬(PreirreducibleSpace ℕ) := propLogic7 (CompactSpace ℕ) (PreirreducibleSpace ℕ) (ParacompactSpace ℕ) fact301 fact297 h508
  exact h503

private theorem fact303 : ¬(PreirreducibleSpace (ℕ × WithTopology Bool ⊤)) := by
  have h509 : Nonempty ℕ := condition293
  have h510 : Nonempty (WithTopology Bool ⊤) := condition294
  have h511 : ((PreirreducibleSpace (ℕ × WithTopology Bool ⊤)) ↔ (PreirreducibleSpace ℕ) ∧ (PreirreducibleSpace (WithTopology Bool ⊤))) := by
    clear * - h509 h510
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h509
    let : Nonempty (WithTopology Bool ⊤) := h510
    exact («conditional_rule.product-hyperconnected» (X := X) (Y := Y) : (PreirreducibleSpace (ℕ × WithTopology Bool ⊤)) ↔ (PreirreducibleSpace ℕ) ∧ (PreirreducibleSpace (WithTopology Bool ⊤)))
  have h502 : ¬(PreirreducibleSpace (ℕ × WithTopology Bool ⊤)) := propLogic47 (PreirreducibleSpace (WithTopology Bool ⊤)) (PreirreducibleSpace ℕ) (PreirreducibleSpace (ℕ × WithTopology Bool ⊤)) fact302 h511
  exact h502

private theorem fact304 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) := by
  have h515 : (IndiscreteTopology (WithTopology Bool ⊤)) → (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤))
  have h514 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) := propLogic1 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) fact291 h515
  exact h514

private theorem fact305 : Countable (WithTopology Bool ⊤) := inferInstance

private theorem fact306 : ¬(TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) := by
  have h517 : (Countable (WithTopology Bool ⊤)) → (TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : Countable (WithTopology Bool ⊤) := h1
    let : TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.countable-arc-connected-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h516 : ¬(TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) := propLogic27 (TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) (Countable (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) fact305 fact288 h517
  exact h516

private theorem fact307 : ¬(T2Space (WithTopology Bool ⊤)) := by
  have h518 : (T2Space (WithTopology Bool ⊤)) → (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : T2Space (WithTopology Bool ⊤) := h1
    let : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤))
  have h513 : ¬(T2Space (WithTopology Bool ⊤)) := propLogic10 (TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) fact304 fact306 h518
  exact h513

private theorem fact308 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) := by
  have h519 : Nonempty ℕ := condition293
  have h520 : Nonempty (WithTopology Bool ⊤) := condition294
  have h521 : ((T2Space (ℕ × WithTopology Bool ⊤)) ↔ (T2Space ℕ) ∧ (T2Space (WithTopology Bool ⊤))) := by
    clear * - h519 h520
    let X : Type _ := ℕ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℕ := h519
    let : Nonempty (WithTopology Bool ⊤) := h520
    exact («conditional_rule.product-t2» (X := X) (Y := Y) : (T2Space (ℕ × WithTopology Bool ⊤)) ↔ (T2Space ℕ) ∧ (T2Space (WithTopology Bool ⊤)))
  have h512 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) := propLogic46 (T2Space (WithTopology Bool ⊤)) (T2Space ℕ) (T2Space (ℕ × WithTopology Bool ⊤)) fact307 h521
  exact h512

private theorem fact309 : ¬(TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.HawaiianEarring)) := TopologyByExample.HomotopyMore.earring

private theorem fact310 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.HawaiianEarring)) := by
  have h523 : (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.HawaiianEarring)) → (TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.HawaiianEarring)) := by
    clear * -
    let X : Type _ := TopologyByExample.HawaiianEarring
    intro h1
    exact («conditional_rule.lc-one-implies-semilocally-simply-connected» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.HawaiianEarring))
  have h522 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.HawaiianEarring)) := propLogic8 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.HawaiianEarring)) (TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.HawaiianEarring)) fact309 h523
  exact h522

private theorem fact311 : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.locallyInjectivelyPathConnectedSpace

private theorem fact312 : LocallyPathConnectedSpace TopologyByExample.HawaiianEarring := by
  have h525 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.HawaiianEarring) → (LocallyPathConnectedSpace TopologyByExample.HawaiianEarring) := by
    clear * -
    let X : Type _ := TopologyByExample.HawaiianEarring
    intro h1
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.HawaiianEarring := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.HawaiianEarring)
  have h524 : LocallyPathConnectedSpace TopologyByExample.HawaiianEarring := propLogic1 (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.HawaiianEarring) (LocallyPathConnectedSpace TopologyByExample.HawaiianEarring) fact311 h525
  exact h524

private theorem fact313 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.HawaiianEarring)) := by
  have h528 : (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.HawaiianEarring)) → (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.HawaiianEarring)) := by
    clear * -
    let X : Type _ := TopologyByExample.HawaiianEarring
    intro h1
    exact («conditional_rule.locally-simply-connected-implies-lc-one» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.HawaiianEarring))
  have h527 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.HawaiianEarring)) := propLogic6 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.HawaiianEarring)) (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.HawaiianEarring)) fact310 h528
  exact h527

private theorem fact314 : ¬(TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.HawaiianEarring)) := by
  have h529 : (TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.HawaiianEarring)) → (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.HawaiianEarring)) := by
    clear * -
    let X : Type _ := TopologyByExample.HawaiianEarring
    intro h1
    exact («conditional_rule.locally-contractible-implies-locally-simply-connected» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.HawaiianEarring))
  have h526 : ¬(TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.HawaiianEarring)) := propLogic8 (TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.HawaiianEarring)) (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.HawaiianEarring)) fact313 h529
  exact h526

private theorem fact315 : TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.metrizableSpace

private theorem fact316 : T2Space TopologyByExample.HawaiianEarring := by
  have h531 : (TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring) → (T2Space TopologyByExample.HawaiianEarring) := by
    clear * -
    let X : Type _ := TopologyByExample.HawaiianEarring
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.HawaiianEarring)
  have h530 : T2Space TopologyByExample.HawaiianEarring := propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring) (T2Space TopologyByExample.HawaiianEarring) fact315 h531
  exact h530

private theorem fact317 : Cardinal.mk TopologyByExample.StrongUltrafilter = 2 ^ Cardinal.continuum := TopologyByExample.UltrafilterCardinalities.strong

private theorem fact318 : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.StrongUltrafilter := TopologyByExample.StrongUltrafilter.sigmaLocallyFiniteNetwork

private theorem fact319 : TopologyByExample.ScatteredSpace TopologyByExample.StrongUltrafilter := TopologyByExample.StrongUltrafilter.scatteredSpace

private theorem fact320 : TopologicalSpace.SeparableSpace TopologyByExample.StrongUltrafilter := TopologyByExample.StrongUltrafilter.separableSpace

private theorem fact321 : TopologyByExample.CountablePiWeight TopologyByExample.StrongUltrafilter := by
  have h533 : (TopologyByExample.ScatteredSpace TopologyByExample.StrongUltrafilter) → (TopologicalSpace.SeparableSpace TopologyByExample.StrongUltrafilter) → (TopologyByExample.CountablePiWeight TopologyByExample.StrongUltrafilter) := by
    clear * -
    let X : Type _ := TopologyByExample.StrongUltrafilter
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.StrongUltrafilter := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.StrongUltrafilter := h2
    exact («conditional_rule.scattered-separable-implies-countable-pi-weight» (X := X) : TopologyByExample.CountablePiWeight TopologyByExample.StrongUltrafilter)
  have h532 : TopologyByExample.CountablePiWeight TopologyByExample.StrongUltrafilter := propLogic5 (TopologyByExample.CountablePiWeight TopologyByExample.StrongUltrafilter) (TopologyByExample.ScatteredSpace TopologyByExample.StrongUltrafilter) (TopologicalSpace.SeparableSpace TopologyByExample.StrongUltrafilter) fact319 fact320 h533
  exact h532

private theorem fact322 : ¬(Cardinal.mk TopologyByExample.StrongUltrafilter < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.strong_not_less

private theorem fact323 : ¬(Cardinal.mk TopologyByExample.StrongUltrafilter = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.strong_not_continuum

private theorem fact324 : ¬(Cardinal.mk TopologyByExample.StrongUltrafilter ≤ Cardinal.continuum) := by
  have h536 : (Cardinal.mk TopologyByExample.StrongUltrafilter ≤ Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.StrongUltrafilter < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.StrongUltrafilter = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.StrongUltrafilter
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.StrongUltrafilter = Cardinal.continuum)
  have h535 : ¬(Cardinal.mk TopologyByExample.StrongUltrafilter ≤ Cardinal.continuum) := propLogic48 (Cardinal.mk TopologyByExample.StrongUltrafilter ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.StrongUltrafilter = Cardinal.continuum) (Cardinal.mk TopologyByExample.StrongUltrafilter < Cardinal.continuum) fact322 fact323 h536
  exact h535

private theorem fact325 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StrongUltrafilter) := by
  have h537 : (TopologyByExample.ScatteredSpace TopologyByExample.StrongUltrafilter) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.StrongUltrafilter) → (Cardinal.mk TopologyByExample.StrongUltrafilter ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.StrongUltrafilter
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.StrongUltrafilter := h1
    let : TopologyByExample.WeightAtMostContinuum TopologyByExample.StrongUltrafilter := h2
    exact («conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := X) : Cardinal.mk TopologyByExample.StrongUltrafilter ≤ Cardinal.continuum)
  have h534 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StrongUltrafilter) := propLogic22 (Cardinal.mk TopologyByExample.StrongUltrafilter ≤ Cardinal.continuum) (TopologyByExample.ScatteredSpace TopologyByExample.StrongUltrafilter) (TopologyByExample.WeightAtMostContinuum TopologyByExample.StrongUltrafilter) fact319 fact324 h537
  exact h534

private theorem fact326 : TopologyByExample.LocallyCountableSpace TopologyByExample.StrongUltrafilter := TopologyByExample.StrongUltrafilter.locallyCountable

private theorem fact327 : DiscreteTopology TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum := by
  have h539 : DiscreteTopology TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum := (by
    let X := TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum
    exact (inferInstance))
  exact h539

private theorem fact328 : TopologyByExample.UltrametrizableSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum := by
  have h540 : (DiscreteTopology TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) → (TopologyByExample.UltrametrizableSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum
    intro h1
    let : DiscreteTopology TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum := h1
    exact («conditional_rule.discrete-implies-ultrametrizable» (X := X) : TopologyByExample.UltrametrizableSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum)
  have h538 : TopologyByExample.UltrametrizableSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum := propLogic1 (DiscreteTopology TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) (TopologyByExample.UltrametrizableSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) fact327 h540
  exact h538

private theorem fact329 : TopologyByExample.ScatteredSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum := by
  have h543 : (DiscreteTopology TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) → (TopologyByExample.ScatteredSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum
    intro h1
    let : DiscreteTopology TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum)
  have h542 : TopologyByExample.ScatteredSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum := propLogic1 (DiscreteTopology TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) (TopologyByExample.ScatteredSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) fact327 h543
  exact h542

private theorem fact330 : ¬(Cardinal.mk TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum ≤ 2 ^ Cardinal.continuum) := TopologyByExample.SizeTwoGapResolutions.discreteSuperContinuum_not_cardinalityAtMostTwoToContinuum

private theorem fact331 : ¬(Cardinal.mk TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum ≤ Cardinal.continuum) := by
  have h545 : (Cardinal.mk TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum ≤ 2 ^ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum
    intro h1
    exact («conditional_rule.cardinality-at-most-c-implies-cardinality-at-most-2-to-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum ≤ 2 ^ Cardinal.continuum)
  have h544 : ¬(Cardinal.mk TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum ≤ Cardinal.continuum) := propLogic6 (Cardinal.mk TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum ≤ 2 ^ Cardinal.continuum) (Cardinal.mk TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum ≤ Cardinal.continuum) fact330 h545
  exact h544

private theorem fact332 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) := by
  have h546 : (TopologyByExample.ScatteredSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) → (Cardinal.mk TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum := h1
    let : TopologyByExample.WeightAtMostContinuum TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum := h2
    exact («conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := X) : Cardinal.mk TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum ≤ Cardinal.continuum)
  have h541 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) := propLogic22 (Cardinal.mk TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum ≤ Cardinal.continuum) (TopologyByExample.ScatteredSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) (TopologyByExample.WeightAtMostContinuum TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) fact329 fact331 h546
  exact h541

private theorem fact333 : TopologyByExample.LocallyFiniteSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum := by
  have h548 : (DiscreteTopology TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) → (TopologyByExample.LocallyFiniteSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum
    intro h1
    let : DiscreteTopology TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum := h1
    exact («conditional_rule.discrete-implies-locally-finite» (X := X) : TopologyByExample.LocallyFiniteSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum)
  have h547 : TopologyByExample.LocallyFiniteSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum := propLogic1 (DiscreteTopology TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) (TopologyByExample.LocallyFiniteSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum) fact327 h548
  exact h547

private theorem fact334 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance

private theorem fact335 : Countable TopologyByExample.KirchSpace := inferInstance

private theorem fact336 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KirchSpace := by
  have h550 : (PreconnectedSpace TopologyByExample.KirchSpace) → (Countable TopologyByExample.KirchSpace) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.KirchSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.KirchSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KirchSpace := h1
    let : Countable TopologyByExample.KirchSpace := h2
    exact («conditional_rule.connected-countable-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace TopologyByExample.KirchSpace)
  have h549 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KirchSpace := propLogic3 (PreconnectedSpace TopologyByExample.KirchSpace) (Countable TopologyByExample.KirchSpace) (TopologyByExample.StronglyConnectedSpace TopologyByExample.KirchSpace) fact334 fact335 h550
  exact h549

private theorem fact337 : T2Space TopologyByExample.KirchSpace := inferInstance

private theorem fact338 : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space

private theorem fact339 : ¬(Subsingleton TopologyByExample.KirchSpace) := by
  have h555 : (Subsingleton TopologyByExample.KirchSpace) → (T25Space TopologyByExample.KirchSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.KirchSpace
    intro h1
    let : Subsingleton TopologyByExample.KirchSpace := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.urysohn.True» (X := X) : T25Space TopologyByExample.KirchSpace)
  have h554 : ¬(Subsingleton TopologyByExample.KirchSpace) := propLogic8 (Subsingleton TopologyByExample.KirchSpace) (T25Space TopologyByExample.KirchSpace) fact338 h555
  exact h554

private theorem fact340 : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.KirchSpace) := by
  have h556 : (Countable TopologyByExample.KirchSpace) → (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.KirchSpace) → (Subsingleton TopologyByExample.KirchSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.KirchSpace
    intro h1 h2
    let : Countable TopologyByExample.KirchSpace := h1
    let : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.KirchSpace := h2
    exact («conditional_rule.countable-arc-connected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.KirchSpace)
  have h553 : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.KirchSpace) := propLogic27 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.KirchSpace) (Countable TopologyByExample.KirchSpace) (Subsingleton TopologyByExample.KirchSpace) fact335 fact339 h556
  exact h553

private theorem fact341 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) := by
  have h557 : (T2Space TopologyByExample.KirchSpace) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) → (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.KirchSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.KirchSpace
    intro h1 h2
    let : T2Space TopologyByExample.KirchSpace := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.KirchSpace)
  have h552 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) := propLogic7 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.KirchSpace) (TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) (T2Space TopologyByExample.KirchSpace) fact337 fact340 h557
  exact h552

private theorem fact342 : ¬(IsEmpty TopologyByExample.KirchSpace ∨ SimplyConnectedSpace TopologyByExample.KirchSpace) := by
  have h558 : (IsEmpty TopologyByExample.KirchSpace ∨ SimplyConnectedSpace TopologyByExample.KirchSpace) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.KirchSpace
    intro h1
    exact («conditional_rule.unique-path-class-implies-path-connected» (X := X) (h1 := h1) : TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace)
  have h551 : ¬(IsEmpty TopologyByExample.KirchSpace ∨ SimplyConnectedSpace TopologyByExample.KirchSpace) := propLogic6 (TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) (IsEmpty TopologyByExample.KirchSpace ∨ SimplyConnectedSpace TopologyByExample.KirchSpace) fact341 h558
  exact h551

private theorem fact343 : T1Space TopologyByExample.KirchSpace := by
  have h562 : (T2Space TopologyByExample.KirchSpace) → (T1Space TopologyByExample.KirchSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.KirchSpace
    intro h1
    let : T2Space TopologyByExample.KirchSpace := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.KirchSpace)
  have h561 : T1Space TopologyByExample.KirchSpace := propLogic0 (T1Space TopologyByExample.KirchSpace) (T2Space TopologyByExample.KirchSpace) fact337 h562
  exact h561

private theorem fact344 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace := by
  have h563 : (Countable TopologyByExample.KirchSpace) → (T1Space TopologyByExample.KirchSpace) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.KirchSpace
    intro h1 h2
    let : Countable TopologyByExample.KirchSpace := h1
    let : T1Space TopologyByExample.KirchSpace := h2
    exact («conditional_rule.countable-t1-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace)
  have h560 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace := propLogic3 (Countable TopologyByExample.KirchSpace) (T1Space TopologyByExample.KirchSpace) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace) fact335 fact343 h563
  exact h560

private theorem fact345 : ¬(TopologyByExample.CountableEndomorphisms TopologyByExample.KirchSpace) := TopologyByExample.MoreEndomorphisms.kirch

private theorem fact346 : ¬(Finite TopologyByExample.KirchSpace) := by
  have h565 : (Finite TopologyByExample.KirchSpace) → (TopologyByExample.CountableEndomorphisms TopologyByExample.KirchSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.KirchSpace
    intro h1
    let : Finite TopologyByExample.KirchSpace := h1
    exact («conditional_rule.finite-implies-countable-endomorphisms» (X := X) : TopologyByExample.CountableEndomorphisms TopologyByExample.KirchSpace)
  have h564 : ¬(Finite TopologyByExample.KirchSpace) := propLogic6 (TopologyByExample.CountableEndomorphisms TopologyByExample.KirchSpace) (Finite TopologyByExample.KirchSpace) fact345 h565
  exact h564

private theorem fact347 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.KirchSpace) := by
  have h566 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace) → (TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.KirchSpace) → (Finite TopologyByExample.KirchSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.KirchSpace
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace := h1
    let : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.KirchSpace := h2
    exact («conditional_rule.totally-path-disconnected-finitely-generated-homology-implies-finite» (X := X) : Finite TopologyByExample.KirchSpace)
  have h559 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.KirchSpace) := propLogic7 (Finite TopologyByExample.KirchSpace) (TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.KirchSpace) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace) fact344 fact346 h566
  exact h559

private theorem fact348 : Countable (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor) := by
  have h569 : Countable (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor) := TopologyByExample.OrdinalSpace.secondLimit_countable
  have h568 : Countable (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor) := (by
    let α := TopologyByExample.OrdinalSpace.secondLimitSuccessor
    let h_countable := h569
    exact (inferInstance))
  exact h568

private theorem fact349 : HereditarilyLindelofSpace (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor) := by
  have h570 : (Countable (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor)) → (HereditarilyLindelofSpace (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor)) := by
    clear * -
    let X : Type _ := Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor
    intro h1
    let : Countable (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor) := h1
    exact («conditional_rule.countable-implies-hereditarily-lindelof» (X := X) : HereditarilyLindelofSpace (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor))
  have h567 : HereditarilyLindelofSpace (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor) := propLogic1 (Countable (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor)) (HereditarilyLindelofSpace (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor)) fact348 h570
  exact h567

private theorem fact350 : TopologyByExample.OrdinalTopologySpace (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor) := by
  have h571 : TopologyByExample.OrdinalTopologySpace (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor) := (by
    let α := TopologyByExample.OrdinalSpace.secondLimitSuccessor
    exact (TopologyByExample.OrdinalSpace.ordinalTopology))
  exact h571

private theorem fact351 : ¬(LocallyCompactSpace (ℕ → ℕ)) := by
  have h573 : (((LocallyCompactSpace (ℕ → ℕ)) → (LocallyCompactSpace ℕ)) ∧ ((LocallyCompactSpace (ℕ → ℕ)) → (CompactSpace ℕ)) ∧ ((LocallyCompactSpace ℕ) → (CompactSpace ℕ) → (LocallyCompactSpace (ℕ → ℕ)))) := by
    clear * -
    let X : Type _ := ℕ
    exact («conditional_rule.countable-power-locally-compact» (X := X) : ((LocallyCompactSpace (ℕ → ℕ)) → (LocallyCompactSpace ℕ)) ∧ ((LocallyCompactSpace (ℕ → ℕ)) → (CompactSpace ℕ)) ∧ ((LocallyCompactSpace ℕ) → (CompactSpace ℕ) → (LocallyCompactSpace (ℕ → ℕ))))
  have h572 : ¬(LocallyCompactSpace (ℕ → ℕ)) := propLogic49 (CompactSpace ℕ) (LocallyCompactSpace ℕ) (LocallyCompactSpace (ℕ → ℕ)) fact297 h573
  exact h572

private theorem fact352 : TopologyByExample.UltrametrizableSpace (ℕ → ℕ) := by
  have h575 : (((DiscreteTopology ℕ) → (TopologyByExample.UltrametrizableSpace (ℕ → ℕ)))) := by
    clear * -
    let X : Type _ := ℕ
    exact («conditional_rule.countable-power-discrete-ultrametrizable» (X := X) : ((DiscreteTopology ℕ) → (TopologyByExample.UltrametrizableSpace (ℕ → ℕ))))
  have h574 : TopologyByExample.UltrametrizableSpace (ℕ → ℕ) := propLogic50 (DiscreteTopology ℕ) (TopologyByExample.UltrametrizableSpace (ℕ → ℕ)) fact296 h575
  exact h574

private theorem fact353 : ¬(TopologyByExample.LocallyHausdorffSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.LocallyHausdorffSpace.left

private theorem fact354 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace

private theorem fact355 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance

private theorem fact356 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne := by
  have h578 : (TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne) → (T1Space TopologyByExample.CofiniteLeftRayOmegaOne) → (TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteLeftRayOmegaOne
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := h1
    let : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne)
  have h577 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne := propLogic3 (TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne) (T1Space TopologyByExample.CofiniteLeftRayOmegaOne) (TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) fact354 fact355 h578
  exact h577

private theorem fact357 : TopologyByExample.PunctiformSpace TopologyByExample.CofiniteLeftRayOmegaOne := by
  have h579 : (TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) → (TopologyByExample.PunctiformSpace TopologyByExample.CofiniteLeftRayOmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteLeftRayOmegaOne
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne := h1
    exact («conditional_rule.totally-disconnected-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace TopologyByExample.CofiniteLeftRayOmegaOne)
  have h576 : TopologyByExample.PunctiformSpace TopologyByExample.CofiniteLeftRayOmegaOne := propLogic0 (TopologyByExample.PunctiformSpace TopologyByExample.CofiniteLeftRayOmegaOne) (TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) fact356 h579
  exact h576

private theorem fact358 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace

private theorem fact359 : PreconnectedSpace ℝ := by
  have h583 : (TopologyByExample.PathPreconnectedSpace ℝ) → (PreconnectedSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.PathPreconnectedSpace ℝ := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace ℝ)
  have h582 : PreconnectedSpace ℝ := propLogic0 (PreconnectedSpace ℝ) (TopologyByExample.PathPreconnectedSpace ℝ) fact358 h583
  exact h582

private theorem fact360 : PreconnectedSpace (WithTopology Bool ⊤) := by
  have h585 : (IndiscreteTopology (WithTopology Bool ⊤)) → (PreconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-connected» (X := X) : PreconnectedSpace (WithTopology Bool ⊤))
  have h584 : PreconnectedSpace (WithTopology Bool ⊤) := propLogic0 (PreconnectedSpace (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) fact291 h585
  exact h584

private theorem fact361 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) := by
  have h586 : (PreconnectedSpace ℝ) → (PreconnectedSpace (WithTopology Bool ⊤)) → (PreconnectedSpace (ℝ × WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : PreconnectedSpace ℝ := h1
    let : PreconnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.product-connected.forward» (X := X) (Y := Y) : PreconnectedSpace (ℝ × WithTopology Bool ⊤))
  have h581 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) := propLogic23 (PreconnectedSpace (WithTopology Bool ⊤)) (PreconnectedSpace ℝ) (PreconnectedSpace (ℝ × WithTopology Bool ⊤)) fact359 fact360 h586
  exact h581

private theorem fact362 : TopologyByExample.RealcompactSpace ℝ := inferInstance

private theorem fact363 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace

private theorem fact364 : ¬(TopologyByExample.PseudocompactSpace ℝ) := by
  have h590 : (TopologyByExample.RealcompactSpace ℝ) → (TopologyByExample.PseudocompactSpace ℝ) → (CompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.RealcompactSpace ℝ := h1
    let : TopologyByExample.PseudocompactSpace ℝ := h2
    exact («conditional_rule.realcompact-pseudocompact-implies-compact» (X := X) : CompactSpace ℝ)
  have h589 : ¬(TopologyByExample.PseudocompactSpace ℝ) := propLogic7 (CompactSpace ℝ) (TopologyByExample.PseudocompactSpace ℝ) (TopologyByExample.RealcompactSpace ℝ) fact362 fact363 h590
  exact h589

private theorem fact365 : ¬(TopologyByExample.StronglyConnectedSpace ℝ) := by
  have h591 : (TopologyByExample.StronglyConnectedSpace ℝ) → (TopologyByExample.PseudocompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.StronglyConnectedSpace ℝ := h1
    exact («conditional_rule.strongly-connected-implies-pseudocompact» (X := X) : TopologyByExample.PseudocompactSpace ℝ)
  have h588 : ¬(TopologyByExample.StronglyConnectedSpace ℝ) := propLogic6 (TopologyByExample.PseudocompactSpace ℝ) (TopologyByExample.StronglyConnectedSpace ℝ) fact364 h591
  exact h588

private theorem condition366 : Nonempty ℝ := by
  have h592 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h592

private theorem fact367 : ¬(TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤)) := by
  have h593 : Nonempty ℝ := condition366
  have h594 : Nonempty (WithTopology Bool ⊤) := condition294
  have h595 : ((TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤)) ↔ (TopologyByExample.StronglyConnectedSpace ℝ) ∧ (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤))) := by
    clear * - h593 h594
    let X : Type _ := ℝ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℝ := h593
    let : Nonempty (WithTopology Bool ⊤) := h594
    exact («conditional_rule.product-strongly-connected» (X := X) (Y := Y) : (TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤)) ↔ (TopologyByExample.StronglyConnectedSpace ℝ) ∧ (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)))
  have h587 : ¬(TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤)) := propLogic47 (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.StronglyConnectedSpace ℝ) (TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤)) fact365 h595
  exact h587

private theorem fact368 : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence (ℝ × WithTopology Bool ⊤)) := by
  have h596 : (PreconnectedSpace (ℝ × WithTopology Bool ⊤)) → (TopologyByExample.CoverGames.Wins .point .one .sequence (ℝ × WithTopology Bool ⊤)) → (TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := ℝ × WithTopology Bool ⊤
    intro h1 h2
    let : PreconnectedSpace (ℝ × WithTopology Bool ⊤) := h1
    exact («conditional_rule.connected-rothberger-implies-strongly-connected» (X := X) (h2 := h2) : TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤))
  have h580 : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence (ℝ × WithTopology Bool ⊤)) := propLogic32 (PreconnectedSpace (ℝ × WithTopology Bool ⊤)) (TopologyByExample.CoverGames.Wins .point .one .sequence (ℝ × WithTopology Bool ⊤)) (TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤)) fact361 fact367 h596
  exact h580

private theorem fact369 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) := by
  have h598 : Nonempty ℝ := condition366
  have h599 : Nonempty (WithTopology Bool ⊤) := condition294
  have h600 : ((T0Space (ℝ × WithTopology Bool ⊤)) ↔ (T0Space ℝ) ∧ (T0Space (WithTopology Bool ⊤))) := by
    clear * - h598 h599
    let X : Type _ := ℝ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty ℝ := h598
    let : Nonempty (WithTopology Bool ⊤) := h599
    exact («conditional_rule.product-t0» (X := X) (Y := Y) : (T0Space (ℝ × WithTopology Bool ⊤)) ↔ (T0Space ℝ) ∧ (T0Space (WithTopology Bool ⊤)))
  have h597 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) := propLogic46 (T0Space (WithTopology Bool ⊤)) (T0Space ℝ) (T0Space (ℝ × WithTopology Bool ⊤)) fact292 h600
  exact h597

private theorem fact370 : ¬(TopologyByExample.FiniteDimensionalSpace (TopologyByExample.LineWithOrigins ℕ)) := by
  have h602 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h602
  have h601 : ¬(TopologyByExample.FiniteDimensionalSpace (TopologyByExample.LineWithOrigins ℕ)) := (by
    let I := ℕ
    let h_infinite := h602
    exact (TopologyByExample.LineWithOrigins.not_finiteDimensional))
  exact h601

private theorem fact371 : TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins ℕ) ℝ := by
  have h605 : TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins ℕ) ℝ := (by
    let I := ℕ
    exact (TopologyByExample.LocalModels.line_origins))
  exact h605

private theorem fact372 : TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins ℕ) := by
  have h606 : (TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins ℕ) ℝ) → (TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.LineWithOrigins ℕ
    intro h1
    exact («conditional_rule.locally-one-euclidean-implies-locally-n-euclidean» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins ℕ))
  have h604 : TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins ℕ) := propLogic0 (TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins ℕ)) (TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins ℕ) ℝ) fact371 h606
  exact h604

private theorem fact373 : TopologyByExample.LocalModels.Variable false (TopologyByExample.LineWithOrigins ℕ) := by
  have h607 : (TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins ℕ)) → (TopologyByExample.LocalModels.Variable false (TopologyByExample.LineWithOrigins ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.LineWithOrigins ℕ
    intro h1
    exact («conditional_rule.locally-n-euclidean-implies-locally-euclidean» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Variable false (TopologyByExample.LineWithOrigins ℕ))
  have h603 : TopologyByExample.LocalModels.Variable false (TopologyByExample.LineWithOrigins ℕ) := propLogic0 (TopologyByExample.LocalModels.Variable false (TopologyByExample.LineWithOrigins ℕ)) (TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins ℕ)) fact372 h607
  exact h603

private theorem fact374 : ¬(4 ≤ Cardinal.mk (TopologyByExample.ClosedExtension Bool)) := TopologyByExample.SmallCardinalities.not_four (TopologyByExample.SmallCardinalities.option_three Cardinal.mk_bool)

private theorem fact375 : PreirreducibleSpace (TopologyByExample.ClosedExtension Bool) := by
  have h611 : PreirreducibleSpace (TopologyByExample.ClosedExtension Bool) := (by
    let X := Bool
    exact (inferInstance))
  exact h611

private theorem fact376 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension Bool) := by
  have h612 : (PreirreducibleSpace (TopologyByExample.ClosedExtension Bool)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension Bool
    intro h1
    let : PreirreducibleSpace (TopologyByExample.ClosedExtension Bool) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension Bool))
  have h610 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension Bool) := propLogic1 (PreirreducibleSpace (TopologyByExample.ClosedExtension Bool)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension Bool)) fact375 h612
  exact h610

private theorem fact377 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension Bool)) := by
  have h614 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h614
  have h613 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension Bool)) := (by
    let X := Bool
    let h_nontrivial := h614
    exact (TopologyByExample.ClosedExtension.not_ultraconnectedSpace_of_discreteTopology))
  exact h613

private theorem fact378 : ¬(NormalSpace (TopologyByExample.ClosedExtension Bool)) := by
  have h615 : (NormalSpace (TopologyByExample.ClosedExtension Bool)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension Bool)) → (TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension Bool
    intro h1 h2
    let : NormalSpace (TopologyByExample.ClosedExtension Bool) := h1
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension Bool) := h2
    exact («conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension Bool))
  have h609 : ¬(NormalSpace (TopologyByExample.ClosedExtension Bool)) := propLogic19 (NormalSpace (TopologyByExample.ClosedExtension Bool)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension Bool)) (TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension Bool)) fact376 fact377 h615
  exact h609

private theorem fact379 : ¬(TopologyByExample.UltranormalSpace (TopologyByExample.ClosedExtension Bool)) := by
  have h616 : (TopologyByExample.UltranormalSpace (TopologyByExample.ClosedExtension Bool)) → (NormalSpace (TopologyByExample.ClosedExtension Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension Bool
    intro h1
    let : TopologyByExample.UltranormalSpace (TopologyByExample.ClosedExtension Bool) := h1
    exact («conditional_rule.ultranormal-implies-normal» (X := X) : NormalSpace (TopologyByExample.ClosedExtension Bool))
  have h608 : ¬(TopologyByExample.UltranormalSpace (TopologyByExample.ClosedExtension Bool)) := propLogic6 (NormalSpace (TopologyByExample.ClosedExtension Bool)) (TopologyByExample.UltranormalSpace (TopologyByExample.ClosedExtension Bool)) fact378 h616
  exact h608

private theorem fact380 : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.RadialInterval) := TopologyByExample.Alpha.radial

private theorem fact381 : ¬(TopologyByExample.Alpha.Space .three TopologyByExample.RadialInterval) := by
  have h620 : (TopologyByExample.Alpha.Space .three TopologyByExample.RadialInterval) → (TopologyByExample.Alpha.Space .four TopologyByExample.RadialInterval) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialInterval
    intro h1
    exact («conditional_rule.alpha-3-implies-alpha-4» (X := X) (h1 := h1) : TopologyByExample.Alpha.Space .four TopologyByExample.RadialInterval)
  have h619 : ¬(TopologyByExample.Alpha.Space .three TopologyByExample.RadialInterval) := propLogic8 (TopologyByExample.Alpha.Space .three TopologyByExample.RadialInterval) (TopologyByExample.Alpha.Space .four TopologyByExample.RadialInterval) fact380 h620
  exact h619

private theorem fact382 : ¬(TopologyByExample.Alpha.Space .two TopologyByExample.RadialInterval) := by
  have h621 : (TopologyByExample.Alpha.Space .two TopologyByExample.RadialInterval) → (TopologyByExample.Alpha.Space .three TopologyByExample.RadialInterval) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialInterval
    intro h1
    exact («conditional_rule.alpha-2-implies-alpha-3» (X := X) (h1 := h1) : TopologyByExample.Alpha.Space .three TopologyByExample.RadialInterval)
  have h618 : ¬(TopologyByExample.Alpha.Space .two TopologyByExample.RadialInterval) := propLogic8 (TopologyByExample.Alpha.Space .two TopologyByExample.RadialInterval) (TopologyByExample.Alpha.Space .three TopologyByExample.RadialInterval) fact381 h621
  exact h618

private theorem fact383 : ¬(TopologyByExample.Alpha.Space .half TopologyByExample.RadialInterval) := by
  have h622 : (TopologyByExample.Alpha.Space .half TopologyByExample.RadialInterval) → (TopologyByExample.Alpha.Space .two TopologyByExample.RadialInterval) := by
    clear * -
    let X : Type _ := TopologyByExample.RadialInterval
    intro h1
    exact («conditional_rule.alpha-1-5-implies-alpha-2» (X := X) (h1 := h1) : TopologyByExample.Alpha.Space .two TopologyByExample.RadialInterval)
  have h617 : ¬(TopologyByExample.Alpha.Space .half TopologyByExample.RadialInterval) := propLogic8 (TopologyByExample.Alpha.Space .half TopologyByExample.RadialInterval) (TopologyByExample.Alpha.Space .two TopologyByExample.RadialInterval) fact382 h622
  exact h617

private theorem fact384 : TopologyByExample.CWComplexSpace TopologyByExample.RadialInterval := TopologyByExample.CWComplexes.radialInterval_cw

private theorem fact385 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectivePlane) := TopologyByExample.CWComplexes.realProjectivePlane_not_hSpace

private theorem fact386 : ¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.RealProjectivePlane × unitInterval)) := by
  have h624 : ((TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.RealProjectivePlane × unitInterval)) ↔ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.AdmitsHSpaceStructure unitInterval)) := by
    clear * -
    let X : Type _ := TopologyByExample.RealProjectivePlane
    let Y : Type _ := unitInterval
    exact («conditional_rule.product-h-space» (X := X) (Y := Y) : (TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.RealProjectivePlane × unitInterval)) ↔ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.AdmitsHSpaceStructure unitInterval))
  have h623 : ¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.RealProjectivePlane × unitInterval)) := propLogic51 (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectivePlane) (TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.RealProjectivePlane × unitInterval)) (TopologyByExample.AdmitsHSpaceStructure unitInterval) fact385 h624
  exact h623

private theorem fact387 : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible

private theorem fact388 : TopologyByExample.RationallyAcyclicSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_rationallyAcyclic

private theorem fact389 : TopologyByExample.RationallyAcyclicSpace (TopologyByExample.RealProjectivePlane × unitInterval) := by
  have h626 : (((ContractibleSpace unitInterval) → (TopologyByExample.RationallyAcyclicSpace TopologyByExample.RealProjectivePlane) → (TopologyByExample.RationallyAcyclicSpace (TopologyByExample.RealProjectivePlane × unitInterval))) ∧ ((ContractibleSpace unitInterval) → (TopologyByExample.RationallyAcyclicSpace (TopologyByExample.RealProjectivePlane × unitInterval)) → (TopologyByExample.RationallyAcyclicSpace TopologyByExample.RealProjectivePlane)) ∧ ((ContractibleSpace TopologyByExample.RealProjectivePlane) → (TopologyByExample.RationallyAcyclicSpace unitInterval) → (TopologyByExample.RationallyAcyclicSpace (TopologyByExample.RealProjectivePlane × unitInterval))) ∧ ((ContractibleSpace TopologyByExample.RealProjectivePlane) → (TopologyByExample.RationallyAcyclicSpace (TopologyByExample.RealProjectivePlane × unitInterval)) → (TopologyByExample.RationallyAcyclicSpace unitInterval))) := by
    clear * -
    let X : Type _ := TopologyByExample.RealProjectivePlane
    let Y : Type _ := unitInterval
    exact («conditional_rule.product-rationally-acyclic-contractible-factor» (X := X) (Y := Y) : ((ContractibleSpace unitInterval) → (TopologyByExample.RationallyAcyclicSpace TopologyByExample.RealProjectivePlane) → (TopologyByExample.RationallyAcyclicSpace (TopologyByExample.RealProjectivePlane × unitInterval))) ∧ ((ContractibleSpace unitInterval) → (TopologyByExample.RationallyAcyclicSpace (TopologyByExample.RealProjectivePlane × unitInterval)) → (TopologyByExample.RationallyAcyclicSpace TopologyByExample.RealProjectivePlane)) ∧ ((ContractibleSpace TopologyByExample.RealProjectivePlane) → (TopologyByExample.RationallyAcyclicSpace unitInterval) → (TopologyByExample.RationallyAcyclicSpace (TopologyByExample.RealProjectivePlane × unitInterval))) ∧ ((ContractibleSpace TopologyByExample.RealProjectivePlane) → (TopologyByExample.RationallyAcyclicSpace (TopologyByExample.RealProjectivePlane × unitInterval)) → (TopologyByExample.RationallyAcyclicSpace unitInterval)))
  have h625 : TopologyByExample.RationallyAcyclicSpace (TopologyByExample.RealProjectivePlane × unitInterval) := propLogic52 (ContractibleSpace TopologyByExample.RealProjectivePlane) (ContractibleSpace unitInterval) (TopologyByExample.RationallyAcyclicSpace TopologyByExample.RealProjectivePlane) (TopologyByExample.RationallyAcyclicSpace (TopologyByExample.RealProjectivePlane × unitInterval)) (TopologyByExample.RationallyAcyclicSpace unitInterval) fact387 fact388 h626
  exact h625

private theorem fact390 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance

private theorem fact391 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance

private theorem fact392 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily

private theorem fact393 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := by
  have h629 : (Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) → (FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := by
    clear * -
    let X : Type _ := TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily
    intro h1
    let : Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.first-countable.True» (X := X) : FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))
  have h628 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := propLogic6 (FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) fact392 h629
  exact h628

private theorem fact394 : ¬(TopologyByExample.SoberSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := by
  have h630 : (PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) → (T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) → (TopologyByExample.SoberSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) → (Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := by
    clear * -
    let X : Type _ := TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily
    intro h1 h2 h3
    let : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := h1
    let : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := h2
    let : TopologyByExample.SoberSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := h3
    exact («conditional_rule.hyperconnected-t1-sober-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))
  have h627 : ¬(TopologyByExample.SoberSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := propLogic33 (PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (TopologyByExample.SoberSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) fact390 fact391 fact393 h630
  exact h627

private theorem fact395 : TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := TopologyByExample.OpenProblemFrontierSpaces.vanDouwen_kcSpace

private theorem fact396 : TopologyByExample.WeakHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := by
  have h632 : (TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) → (TopologyByExample.WeakHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := by
    clear * -
    let X : Type _ := TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily
    intro h1
    let : TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := h1
    exact («conditional_rule.kc-space-implies-weak-hausdorff» (X := X) : TopologyByExample.WeakHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))
  have h631 : TopologyByExample.WeakHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := propLogic1 (TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (TopologyByExample.WeakHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) fact395 h632
  exact h631

/-- `omega-one` realizes `below-measurable cardinality-aleph-one`. -/
theorem face0120 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BelowMeasurable X) ∧ (Cardinal.mk X = Cardinal.aleph 1) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact1, fact2⟩
assert_standard_axioms face0120

/-- `omega-one` realizes `cardinality-aleph-one regular-hausdorff`. -/
theorem face0200 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (RegularSpace X ∧ T2Space X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact2, fact8⟩
assert_standard_axioms face0200

/-- `omega-one` realizes `cardinality-aleph-one t2`. -/
theorem face0201 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (T2Space X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact2, fact7⟩
assert_standard_axioms face0201

/-- `omega-one` realizes `cardinality-aleph-one totally-disconnected`. -/
theorem face0203 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact2, fact11⟩
assert_standard_axioms face0203

/-- `omega-one` realizes `cgwh ~finitely-generated-homology`. -/
theorem face0232 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∧ (¬(TopologyByExample.FinitelyGeneratedHomologySpace X)) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact16, fact20⟩
assert_standard_axioms face0232

/-- `omega-one` realizes `cgwh ~locally-arc-connected`. -/
theorem face0234 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∧ (¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact16, fact23⟩
assert_standard_axioms face0234

/-- `omega-one` realizes `cgwh ~locally-simply-connected`. -/
theorem face0235 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∧ (¬(TopologyByExample.LocalHomotopy.LocalSimple (X))) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact16, fact26⟩
assert_standard_axioms face0235

/-- `omega-one` realizes `core-compact ~polish`. -/
theorem face0302 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoreCompactSpace X) ∧ (¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact28, fact31⟩
assert_standard_axioms face0302

/-- `omega-one` realizes `countable-extent ~lindelof`. -/
theorem face0339 : ∃ (X : Type) (_ : TopologicalSpace X), (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∧ (¬(LindelofSpace X)) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact35, fact37⟩
assert_standard_axioms face0339

/-- `omega-one` realizes `countable-pi-character ~countable-pi-weight`. -/
theorem face0355 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountablePiCharacter X) ∧ (¬(TopologyByExample.CountablePiWeight X)) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact39, fact40⟩
assert_standard_axioms face0355

/-- `omega-one` realizes `countably-compact ~hemicompact`. -/
theorem face0404 : ∃ (X : Type) (_ : TopologicalSpace X), (CountablyCompactSpace X) ∧ (¬(TopologyByExample.CompactTests.Hemicompact X)) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact33, fact42⟩
assert_standard_axioms face0404

/-- `omega-one` realizes `countably-compact ~k-menger`. -/
theorem face0405 : ∃ (X : Type) (_ : TopologicalSpace X), (CountablyCompactSpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.OmegaOne) := (fun hx ↦ (@k2_1 (TopologyByExample.OmegaOne) inferInstance hx fact37))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.OmegaOne) := (fun hx ↦ d0 (@imp0121 (TopologyByExample.OmegaOne) inferInstance hx))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact33, d1⟩
assert_standard_axioms face0405

/-- `omega-one` realizes `countably-paracompact ~paracompact`. -/
theorem face0413 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountablyParacompactSpace X) ∧ (¬(ParacompactSpace X)) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact43, fact44⟩
assert_standard_axioms face0413

/-- `omega-one` realizes `frechet-urysohn ~lc-one`. -/
theorem face0534 : ∃ (X : Type) (_ : TopologicalSpace X), (FrechetUrysohnSpace X) ∧ (¬(TopologyByExample.LocalHomotopy.LCOne (X))) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact45, fact25⟩
assert_standard_axioms face0534

/-- `omega-one` realizes `go-space ~paracompact`. -/
theorem face0553 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.GeneralizedOrderedSpace X) ∧ (¬(ParacompactSpace X)) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact46, fact44⟩
assert_standard_axioms face0553

/-- `omega-one` realizes `has-isolated-point ~markov-k-menger`. -/
theorem face0585 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasIsolatedPoint X) ∧ (¬(TopologyByExample.CoverGames.Wins .compact .fin .current X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.OmegaOne) := (fun hx ↦ (@k2_1 (TopologyByExample.OmegaOne) inferInstance hx fact37))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.OmegaOne) := (fun hx ↦ d0 (@imp0121 (TopologyByExample.OmegaOne) inferInstance hx))
  have d2 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .history TopologyByExample.OmegaOne) := (fun hx ↦ d1 (@imp0120 (TopologyByExample.OmegaOne) inferInstance hx))
  have d3 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .current TopologyByExample.OmegaOne) := (fun hx ↦ d2 (@imp0119 (TopologyByExample.OmegaOne) inferInstance hx))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact49, d3⟩
assert_standard_axioms face0585

/-- `omega-one` realizes `has-isolated-point ~omega-menger`. -/
theorem face0586 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasIsolatedPoint X) ∧ (¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.OmegaOne) := (fun hx ↦ (@k2_2 (TopologyByExample.OmegaOne) inferInstance hx fact37))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.OmegaOne) := (fun hx ↦ d0 (@imp0092 (TopologyByExample.OmegaOne) inferInstance hx))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact49, d1⟩
assert_standard_axioms face0586

/-- `omega-one` realizes `has-isolated-point ~strategically-k-menger`. -/
theorem face0587 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasIsolatedPoint X) ∧ (¬(TopologyByExample.CoverGames.Wins .compact .fin .history X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.OmegaOne) := (fun hx ↦ (@k2_1 (TopologyByExample.OmegaOne) inferInstance hx fact37))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.OmegaOne) := (fun hx ↦ d0 (@imp0121 (TopologyByExample.OmegaOne) inferInstance hx))
  have d2 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .history TopologyByExample.OmegaOne) := (fun hx ↦ d1 (@imp0120 (TopologyByExample.OmegaOne) inferInstance hx))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact49, d2⟩
assert_standard_axioms face0587

/-- `omega-one` realizes `kc-square ~paracompact`. -/
theorem face0711 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.KCSquare X) ∧ (¬(ParacompactSpace X)) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact50, fact44⟩
assert_standard_axioms face0711

/-- `omega-one` realizes `linearly-orderable ~locally-arc-connected`. -/
theorem face0743 : ∃ (X : Type) (_ : TopologicalSpace X), (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧ (¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact6, fact23⟩
assert_standard_axioms face0743

/-- `omega-one` realizes `linearly-orderable ~separable-compression`. -/
theorem face0744 : ∃ (X : Type) (_ : TopologicalSpace X), (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧ (¬(TopologyByExample.SeparableCompression X)) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact6, fact54⟩
assert_standard_axioms face0744

/-- `omega-one` realizes `locally-countable t2`. -/
theorem face0749 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyCountableSpace X) ∧ (T2Space X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact55, fact7⟩
assert_standard_axioms face0749

/-- `omega-one` realizes `locally-metrizable ~van-douwen-d-space`. -/
theorem face0789 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyMetrizableSpace X) ∧ (¬(TopologyByExample.VanDouwenDSpace X)) := by
  have d0 : ¬(TopologyByExample.VanDouwenDSpace TopologyByExample.OmegaOne) := (fun hx ↦ (@k5_1 (TopologyByExample.OmegaOne) inferInstance fact35 hx fact37))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact56, d0⟩
assert_standard_axioms face0789

/-- `omega-one` realizes `nondegenerate totally-separated`. -/
theorem face0857 : ∃ (X : Type) (_ : TopologicalSpace X), (Nontrivial X) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact58, fact59⟩
assert_standard_axioms face0857

/-- `omega-one` realizes `omega-bounded ~omega-lindelof`. -/
theorem face0866 : ∃ (X : Type) (_ : TopologicalSpace X), (∀ s : Set X, s.Countable → IsCompact (closure s)) ∧ (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.OmegaOne) := (fun hx ↦ (@k2_2 (TopologyByExample.OmegaOne) inferInstance hx fact37))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact32, d0⟩
assert_standard_axioms face0866

/-- `omega-one` realizes `ordinal-space ~van-douwen-d-space`. -/
theorem face0902 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.OrdinalTopologySpace X) ∧ (¬(TopologyByExample.VanDouwenDSpace X)) := by
  have d0 : ¬(TopologyByExample.VanDouwenDSpace TopologyByExample.OmegaOne) := (fun hx ↦ (@k5_1 (TopologyByExample.OmegaOne) inferInstance fact35 hx fact37))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact60, d0⟩
assert_standard_axioms face0902

/-- `omega-one` realizes `regular ~sigma-compact`. -/
theorem face0943 : ∃ (X : Type) (_ : TopologicalSpace X), (RegularSpace X) ∧ (¬(SigmaCompactSpace X)) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact5, fact41⟩
assert_standard_axioms face0943

/-- `omega-one` realizes `regular ~strongly-paracompact`. -/
theorem face0944 : ∃ (X : Type) (_ : TopologicalSpace X), (RegularSpace X) ∧ (¬(TopologyByExample.StronglyParacompactSpace X)) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact5, fact61⟩
assert_standard_axioms face0944

/-- `omega-one` realizes `t1 ~van-douwen-d-space`. -/
theorem face1012 : ∃ (X : Type) (_ : TopologicalSpace X), (T1Space X) ∧ (¬(TopologyByExample.VanDouwenDSpace X)) := by
  have d0 : ¬(TopologyByExample.VanDouwenDSpace TopologyByExample.OmegaOne) := (fun hx ↦ (@k5_1 (TopologyByExample.OmegaOne) inferInstance fact35 hx fact37))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact10, d0⟩
assert_standard_axioms face1012

/-- `omega-one` realizes `totally-disconnected ~weakly-lindelof`. -/
theorem face1026 : ∃ (X : Type) (_ : TopologicalSpace X), (TotallyDisconnectedSpace X) ∧ (¬(TopologyByExample.WeaklyLindelofSpace X)) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact11, fact36⟩
assert_standard_axioms face1026

/-- `omega-one` realizes `totally-separated ~van-douwen-d-space`. -/
theorem face1035 : ∃ (X : Type) (_ : TopologicalSpace X), (TotallySeparatedSpace X) ∧ (¬(TopologyByExample.VanDouwenDSpace X)) := by
  have d0 : ¬(TopologyByExample.VanDouwenDSpace TopologyByExample.OmegaOne) := (fun hx ↦ (@k5_1 (TopologyByExample.OmegaOne) inferInstance fact35 hx fact37))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact59, d0⟩
assert_standard_axioms face1035

/-- `omega-one` realizes `zero-dimensional ~zero-set-f-space`. -/
theorem face1052 : ∃ (X : Type) (_ : TopologicalSpace X), (ZeroDimensionalSpace X) ∧ (¬(TopologyByExample.ZeroSetFSpace X)) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact62, fact66⟩
assert_standard_axioms face1052

/-- `omega-one` realizes `~abelian-homeomorphism-group punctiform`. -/
theorem face1064 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AbelianHomeomorphismGroup X)) ∧ (TopologyByExample.PunctiformSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact67, fact68⟩
assert_standard_axioms face1064

/-- `omega-one` realizes `~arc-connected completely-normal-hausdorff`. -/
theorem face1096 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.InjectivelyPathConnectedSpace X)) ∧ (CompletelyNormalSpace X ∧ T2Space X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact69, fact71⟩
assert_standard_axioms face1096

/-- `omega-one` realizes `~arc-connected totally-disconnected`. -/
theorem face1101 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.InjectivelyPathConnectedSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact69, fact11⟩
assert_standard_axioms face1101

/-- `omega-one` realizes `~b-space scattered`. -/
theorem face1115 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.BSpace X)) ∧ (TopologyByExample.ScatteredSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact75, fact9⟩
assert_standard_axioms face1115

/-- `omega-one` realizes `~b-space totally-separated`. -/
theorem face1117 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.BSpace X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact75, fact59⟩
assert_standard_axioms face1117

/-- `omega-one` realizes `~compact omega-bounded`. -/
theorem face1196 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactSpace X)) ∧ (∀ s : Set X, s.Countable → IsCompact (closure s)) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact18, fact32⟩
assert_standard_axioms face1196

/-- `omega-one` realizes `~compact pseudocompact`. -/
theorem face1197 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactSpace X)) ∧ (TopologyByExample.PseudocompactSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact18, fact76⟩
assert_standard_axioms face1197

/-- `omega-one` realizes `~countable totally-disconnected`. -/
theorem face1242 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Countable X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact77, fact11⟩
assert_standard_axioms face1242

/-- `omega-one` realizes `~countable-homeomorphism-group punctiform`. -/
theorem face1263 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableHomeomorphismGroup X)) ∧ (TopologyByExample.PunctiformSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact78, fact68⟩
assert_standard_axioms face1263

/-- `omega-one` realizes `~discrete totally-disconnected`. -/
theorem face1315 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(DiscreteTopology X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact22, fact11⟩
assert_standard_axioms face1315

/-- `omega-one` realizes `~finitely-many-orbits pseudocompact`. -/
theorem face1367 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FinitelyManyOrbitsSpace X)) ∧ (TopologyByExample.PseudocompactSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact79, fact76⟩
assert_standard_axioms face1367

/-- `omega-one` realizes `~finitely-many-orbits totally-separated`. -/
theorem face1369 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FinitelyManyOrbitsSpace X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact79, fact59⟩
assert_standard_axioms face1369

/-- `omega-one` realizes `~fully-t4 ordinal-space`. -/
theorem face1377 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FullyT4Space X)) ∧ (TopologyByExample.OrdinalTopologySpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact80, fact60⟩
assert_standard_axioms face1377

/-- `omega-one` realizes `~homogeneous zero-dimensional`. -/
theorem face1433 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HomogeneousSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact81, fact62⟩
assert_standard_axioms face1433

/-- `omega-one` realizes `~k-lindelof omega-bounded`. -/
theorem face1438 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.CountableSubcover .compact X)) ∧ (∀ s : Set X, s.Countable → IsCompact (closure s)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.OmegaOne) := (fun hx ↦ (@k2_1 (TopologyByExample.OmegaOne) inferInstance hx fact37))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, d0, fact32⟩
assert_standard_axioms face1438

/-- `omega-one` realizes `~k-lindelof pseudocompact`. -/
theorem face1439 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.CountableSubcover .compact X)) ∧ (TopologyByExample.PseudocompactSpace X) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.OmegaOne) := (fun hx ↦ (@k2_1 (TopologyByExample.OmegaOne) inferInstance hx fact37))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, d0, fact76⟩
assert_standard_axioms face1439

/-- `omega-one` realizes `~k-menger pseudocompact`. -/
theorem face1446 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) ∧ (TopologyByExample.PseudocompactSpace X) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.OmegaOne) := (fun hx ↦ (@k2_1 (TopologyByExample.OmegaOne) inferInstance hx fact37))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.OmegaOne) := (fun hx ↦ d0 (@imp0121 (TopologyByExample.OmegaOne) inferInstance hx))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, d1, fact76⟩
assert_standard_axioms face1446

/-- `omega-one` realizes `~k-menger sequentially-compact`. -/
theorem face1449 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) ∧ (SeqCompactSpace X) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.OmegaOne) := (fun hx ↦ (@k2_1 (TopologyByExample.OmegaOne) inferInstance hx fact37))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.OmegaOne) := (fun hx ↦ d0 (@imp0121 (TopologyByExample.OmegaOne) inferInstance hx))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, d1, fact82⟩
assert_standard_axioms face1449

/-- `omega-one` realizes `~k-omega-1-space w-space`. -/
theorem face1452 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.KOmega false X)) ∧ (TopologyByExample.WSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact83, fact84⟩
assert_standard_axioms face1452

/-- `omega-one` realizes `~lc proximal`. -/
theorem face1477 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(LocallyContractibleSpace (X))) ∧ (TopologyByExample.ProximalSpace X) := by
  have d0 : ¬(LocallyContractibleSpace (TopologyByExample.OmegaOne)) := (fun hx ↦ (@a5_3 (TopologyByExample.OmegaOne) inferInstance hx fact25))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, d0, fact85⟩
assert_standard_axioms face1477

/-- `omega-one` realizes `~locally-arc-connected totally-path-disconnected`. -/
theorem face1491 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact23, fact17⟩
assert_standard_axioms face1491

/-- `omega-one` realizes `~locally-contractible locally-orderable`. -/
theorem face1502 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocalHomotopy.LocalContractible (X))) ∧ (TopologyByExample.LocallyOrderableSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact86, fact87⟩
assert_standard_axioms face1502

/-- `omega-one` realizes `~locally-simply-connected zero-dimensional`. -/
theorem face1521 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocalHomotopy.LocalSimple (X))) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact26, fact62⟩
assert_standard_axioms face1521

/-- `omega-one` realizes `~markov-menger sequentially-compact`. -/
theorem face1524 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .point .fin .current X)) ∧ (SeqCompactSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact91, fact82⟩
assert_standard_axioms face1524

/-- `omega-one` realizes `~meta-lindelof totally-disconnected`. -/
theorem face1527 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.MetaLindelofSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact92, fact11⟩
assert_standard_axioms face1527

/-- `omega-one` realizes `~metacompact totally-path-disconnected`. -/
theorem face1530 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.MetacompactSpace X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact93, fact17⟩
assert_standard_axioms face1530

/-- `omega-one` realizes `~metacompact zero-dimensional`. -/
theorem face1531 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.MetacompactSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact93, fact62⟩
assert_standard_axioms face1531

/-- `omega-one` realizes `~omega-lindelof pseudocompact`. -/
theorem face1541 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) ∧ (TopologyByExample.PseudocompactSpace X) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.OmegaOne) := (fun hx ↦ (@k2_2 (TopologyByExample.OmegaOne) inferInstance hx fact37))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, d0, fact76⟩
assert_standard_axioms face1541

/-- `omega-one` realizes `~omega-lindelof sequentially-compact`. -/
theorem face1543 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) ∧ (SeqCompactSpace X) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.OmegaOne) := (fun hx ↦ (@k2_2 (TopologyByExample.OmegaOne) inferInstance hx fact37))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, d0, fact82⟩
assert_standard_axioms face1543

/-- `omega-one` realizes `~omega-menger ordinal-space`. -/
theorem face1548 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence X)) ∧ (TopologyByExample.OrdinalTopologySpace X) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.OmegaOne) := (fun hx ↦ (@k2_2 (TopologyByExample.OmegaOne) inferInstance hx fact37))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.OmegaOne) := (fun hx ↦ d0 (@imp0092 (TopologyByExample.OmegaOne) inferInstance hx))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, d1, fact60⟩
assert_standard_axioms face1548

/-- `omega-one` realizes `~open-orbits totally-separated`. -/
theorem face1556 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.OpenOrbitsSpace X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact94, fact59⟩
assert_standard_axioms face1556

/-- `omega-one` realizes `~p-space zero-dimensional`. -/
theorem face1558 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.PSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact95, fact62⟩
assert_standard_axioms face1558

/-- `omega-one` realizes `~para-lindelof totally-path-disconnected`. -/
theorem face1560 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ParaLindelofSpace X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact96, fact17⟩
assert_standard_axioms face1560

/-- `omega-one` realizes `~para-lindelof zero-dimensional`. -/
theorem face1562 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ParaLindelofSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact96, fact62⟩
assert_standard_axioms face1562

/-- `omega-one` realizes `~paracompact totally-disconnected`. -/
theorem face1564 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(ParacompactSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact44, fact11⟩
assert_standard_axioms face1564

/-- `omega-one` realizes `~realcompact totally-disconnected`. -/
theorem face1590 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.RealcompactSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact97, fact11⟩
assert_standard_axioms face1590

/-- `omega-one` realizes `~rigid totally-disconnected`. -/
theorem face1597 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.RigidSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact98, fact11⟩
assert_standard_axioms face1597

/-- `omega-one` realizes `~scott totally-separated`. -/
theorem face1601 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ScottTopologySpace X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact99, fact59⟩
assert_standard_axioms face1601

/-- `omega-one` realizes `~sigma-locally-finite-base zero-dimensional`. -/
theorem face1622 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SigmaLocallyFiniteBase X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact100, fact62⟩
assert_standard_axioms face1622

/-- `omega-one` realizes `~sigma-locally-finite-k-network totally-path-disconnected`. -/
theorem face1623 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SigmaLocallyFiniteKNetwork X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact104, fact17⟩
assert_standard_axioms face1623

/-- `omega-one` realizes `~sigma-locally-finite-k-network zero-dimensional`. -/
theorem face1625 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SigmaLocallyFiniteKNetwork X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact104, fact62⟩
assert_standard_axioms face1625

/-- `omega-one` realizes `~strategically-k-menger totally-disconnected`. -/
theorem face1631 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .compact .fin .history X)) ∧ (TotallyDisconnectedSpace X) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.OmegaOne) := (fun hx ↦ (@k2_1 (TopologyByExample.OmegaOne) inferInstance hx fact37))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.OmegaOne) := (fun hx ↦ d0 (@imp0121 (TopologyByExample.OmegaOne) inferInstance hx))
  have d2 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .history TopologyByExample.OmegaOne) := (fun hx ↦ d1 (@imp0120 (TopologyByExample.OmegaOne) inferInstance hx))
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, d2, fact11⟩
assert_standard_axioms face1631

/-- `omega-one` realizes `~strongly-paracompact zero-dimensional`. -/
theorem face1644 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.StronglyParacompactSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact61, fact62⟩
assert_standard_axioms face1644

/-- `omega-one` realizes `~submetacompact totally-disconnected`. -/
theorem face1646 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SubmetacompactSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact105, fact11⟩
assert_standard_axioms face1646

/-- `omega-one` realizes `~submetrizable totally-disconnected`. -/
theorem face1650 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SubmetrizableSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact53, fact11⟩
assert_standard_axioms face1650

/-- `omega-one` realizes `~subparacompact totally-separated`. -/
theorem face1651 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SubparacompactSpace X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact106, fact59⟩
assert_standard_axioms face1651

/-- `omega-one` realizes `~subparacompact zero-dimensional`. -/
theorem face1653 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SubparacompactSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact106, fact62⟩
assert_standard_axioms face1653

/-- `omega-one` realizes `~weakly-lindelof zero-dimensional`. -/
theorem face1673 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.WeaklyLindelofSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.OmegaOne), inferInstance, fact36, fact62⟩
assert_standard_axioms face1673

/-- `erdos-star` realizes `at-least-four-points biconnected`. -/
theorem face0094 : ∃ (X : Type) (_ : TopologicalSpace X), (4 ≤ Cardinal.mk X) ∧ (TopologyByExample.BiconnectedSpace X) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact116, fact111⟩
assert_standard_axioms face0094

/-- `erdos-star` realizes `biconnected cardinality-c`. -/
theorem face0123 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (Cardinal.mk X = Cardinal.continuum) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, fact127⟩
assert_standard_axioms face0123

/-- `erdos-star` realizes `biconnected ~compact`. -/
theorem face0135 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(CompactSpace X)) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, fact114⟩
assert_standard_axioms face0135

/-- `erdos-star` realizes `biconnected ~countable`. -/
theorem face0136 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(Countable X)) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, fact128⟩
assert_standard_axioms face0136

/-- `erdos-star` realizes `biconnected ~countable-dimensional`. -/
theorem face0139 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.CountableDimensionalSpace X)) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, fact132⟩
assert_standard_axioms face0139

/-- `erdos-star` realizes `biconnected ~finite-dimensional`. -/
theorem face0142 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.FiniteDimensionalSpace X)) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, fact135⟩
assert_standard_axioms face0142

/-- `erdos-star` realizes `biconnected ~finitely-many-open-sets`. -/
theorem face0143 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(Finite (TopologicalSpace.Opens X))) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, fact137⟩
assert_standard_axioms face0143

/-- `erdos-star` realizes `biconnected ~k-menger`. -/
theorem face0148 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.ErdosStar.Space) := (fun hx ↦ (@k11_1 (TopologyByExample.ErdosStar.Space) inferInstance fact138 hx fact141))
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, d0⟩
assert_standard_axioms face0148

/-- `erdos-star` realizes `biconnected ~k-omega-1-space`. -/
theorem face0149 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.CompactTests.KOmega false X)) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, fact143⟩
assert_standard_axioms face0149

/-- `erdos-star` realizes `biconnected ~lc`. -/
theorem face0150 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(LocallyContractibleSpace (X))) := by
  have d0 : ¬(LocallyContractibleSpace (TopologyByExample.ErdosStar.Space)) := (fun hx ↦ (@a5_3 (TopologyByExample.ErdosStar.Space) inferInstance hx fact146))
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, d0⟩
assert_standard_axioms face0150

/-- `erdos-star` realizes `biconnected ~locally-contractible`. -/
theorem face0151 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.LocalHomotopy.LocalContractible (X))) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, fact148⟩
assert_standard_axioms face0151

/-- `erdos-star` realizes `biconnected ~locally-simply-connected`. -/
theorem face0153 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.LocalHomotopy.LocalSimple (X))) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, fact147⟩
assert_standard_axioms face0153

/-- `erdos-star` realizes `biconnected ~omega-rothberger`. -/
theorem face0156 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.ErdosStar.Space) := (fun hx ↦ (@k13_4 (TopologyByExample.ErdosStar.Space) inferInstance hx fact150))
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, d0⟩
assert_standard_axioms face0156

/-- `erdos-star` realizes `biconnected ~path-connected`. -/
theorem face0157 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.PathPreconnectedSpace X)) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, fact152⟩
assert_standard_axioms face0157

/-- `erdos-star` realizes `biconnected ~sigma-compact`. -/
theorem face0161 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(SigmaCompactSpace X)) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, fact155⟩
assert_standard_axioms face0161

/-- `erdos-star` realizes `biconnected ~sigma-locally-compact`. -/
theorem face0162 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, fact156⟩
assert_standard_axioms face0162

/-- `erdos-star` realizes `biconnected ~strongly-zero-dimensional`. -/
theorem face0166 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.StronglyZeroDimensionalSpace X)) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, fact157⟩
assert_standard_axioms face0166

/-- `erdos-star` realizes `biconnected ~weakly-locally-compact`. -/
theorem face0171 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(WeaklyLocallyCompactSpace X)) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, fact140⟩
assert_standard_axioms face0171

/-- `erdos-star` realizes `biconnected ~zero-set-f-space`. -/
theorem face0172 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.ZeroSetFSpace X)) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact111, fact163⟩
assert_standard_axioms face0172

/-- `erdos-star` realizes `connected ~path-connected`. -/
theorem face0283 : ∃ (X : Type) (_ : TopologicalSpace X), (PreconnectedSpace X) ∧ (¬(TopologyByExample.PathPreconnectedSpace X)) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact123, fact152⟩
assert_standard_axioms face0283

/-- `erdos-star` realizes `fixed-point-property ~path-connected`. -/
theorem face0529 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FixedPointProperty X) ∧ (¬(TopologyByExample.PathPreconnectedSpace X)) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact119, fact152⟩
assert_standard_axioms face0529

/-- `erdos-star` realizes `fixed-point-property ~pseudocompact`. -/
theorem face0530 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FixedPointProperty X) ∧ (¬(TopologyByExample.PseudocompactSpace X)) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact119, fact167⟩
assert_standard_axioms face0530

/-- `erdos-star` realizes `has-dispersion-point ~lc-one`. -/
theorem face0570 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasDispersionPoint X) ∧ (¬(TopologyByExample.LocalHomotopy.LCOne (X))) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact110, fact146⟩
assert_standard_axioms face0570

/-- `erdos-star` realizes `has-dispersion-point ~locally-simply-connected`. -/
theorem face0571 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasDispersionPoint X) ∧ (¬(TopologyByExample.LocalHomotopy.LocalSimple (X))) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact110, fact147⟩
assert_standard_axioms face0571

/-- `erdos-star` realizes `nowhere-locally-compact ~strongly-zero-dimensional`. -/
theorem face0864 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.NowhereLocallyCompactSpace X) ∧ (¬(TopologyByExample.StronglyZeroDimensionalSpace X)) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact168, fact157⟩
assert_standard_axioms face0864

/-- `erdos-star` realizes `~countably-compact has-dispersion-point`. -/
theorem face1280 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CountablyCompactSpace X)) ∧ (TopologyByExample.HasDispersionPoint X) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact166, fact110⟩
assert_standard_axioms face1280

/-- `erdos-star` realizes `~dim-at-most-one has-dispersion-point`. -/
theorem face1309 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.DimAtMostOneSpace X)) ∧ (TopologyByExample.HasDispersionPoint X) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact169, fact110⟩
assert_standard_axioms face1309

/-- `erdos-star` realizes `~dispersion-free ~locally-contractible`. -/
theorem face1319 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(¬ TopologyByExample.HasDispersionPoint X)) ∧ (¬(TopologyByExample.LocalHomotopy.LocalContractible (X))) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact170, fact148⟩
assert_standard_axioms face1319

/-- `erdos-star` realizes `~dispersion-free ~pseudocompact`. -/
theorem face1321 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(¬ TopologyByExample.HasDispersionPoint X)) ∧ (¬(TopologyByExample.PseudocompactSpace X)) := by
  exact ⟨(TopologyByExample.ErdosStar.Space), inferInstance, fact170, fact167⟩
assert_standard_axioms face1321

/-- `chen-dcpo` realizes `acyclic ~second-category`. -/
theorem face0010 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AcyclicSpace X) ∧ (¬(¬ IsMeagre (Set.univ : Set X))) := by
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact175, fact178⟩
assert_standard_axioms face0010

/-- `chen-dcpo` realizes `compact ~strongly-choquet`. -/
theorem face0253 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactSpace X) ∧ (¬(TopologyByExample.StronglyChoquetSpace X)) := by
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact171, fact179⟩
assert_standard_axioms face0253

/-- `chen-dcpo` realizes `homeomorphism-fixed-point-property ~strongly-choquet`. -/
theorem face0609 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HomeomorphismFixedPointProperty X) ∧ (¬(TopologyByExample.StronglyChoquetSpace X)) := by
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact184, fact179⟩
assert_standard_axioms face0609

/-- `chen-dcpo` realizes `k-rothberger ~locally-compact`. -/
theorem face0693 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .one .sequence X) ∧ (¬(LocallyCompactSpace X)) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current TopologyByExample.ChenDcpo := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.ChenDcpo) inferInstance fact187 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .one .history TopologyByExample.ChenDcpo := (@imp0089 (TopologyByExample.ChenDcpo) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .one .sequence TopologyByExample.ChenDcpo := (@imp0090 (TopologyByExample.ChenDcpo) inferInstance d1)
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, d2, fact191⟩
assert_standard_axioms face0693

/-- `chen-dcpo` realizes `semilocally-contractible ~strongly-choquet`. -/
theorem face0964 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.SemiContractible (X)) ∧ (¬(TopologyByExample.StronglyChoquetSpace X)) := by
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact193, fact179⟩
assert_standard_axioms face0964

/-- `chen-dcpo` realizes `semilocally-contractible ~well-filtered`. -/
theorem face0968 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.SemiContractible (X)) ∧ (¬(TopologyByExample.WellFilteredSpace X)) := by
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact193, fact195⟩
assert_standard_axioms face0968

/-- `chen-dcpo` realizes `weakly-contractible ~well-filtered`. -/
theorem face1048 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.WeakContractible (X)) ∧ (¬(TopologyByExample.WellFilteredSpace X)) := by
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact196, fact195⟩
assert_standard_axioms face1048

/-- `chen-dcpo` realizes `weakly-locally-simply-connected ~well-filtered`. -/
theorem face1051 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ∧ (¬(TopologyByExample.WellFilteredSpace X)) := by
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact198, fact195⟩
assert_standard_axioms face1051

/-- `chen-dcpo` realizes `~baire weakly-contractible`. -/
theorem face1122 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(BaireSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact177, fact196⟩
assert_standard_axioms face1122

/-- `chen-dcpo` realizes `~coherent semilocally-contractible`. -/
theorem face1172 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoherentSpace X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact200, fact193⟩
assert_standard_axioms face1172

/-- `chen-dcpo` realizes `~coherent weakly-contractible`. -/
theorem face1174 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoherentSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact200, fact196⟩
assert_standard_axioms face1174

/-- `chen-dcpo` realizes `~coherent weakly-locally-simply-connected`. -/
theorem face1175 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoherentSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact200, fact198⟩
assert_standard_axioms face1175

/-- `chen-dcpo` realizes `~locally-compact markov-k-menger`. -/
theorem face1492 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(LocallyCompactSpace X)) ∧ (TopologyByExample.CoverGames.Wins .compact .fin .current X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current TopologyByExample.ChenDcpo := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.ChenDcpo) inferInstance fact187 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current TopologyByExample.ChenDcpo := (@imp0521 (TopologyByExample.ChenDcpo) inferInstance d0)
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact191, d1⟩
assert_standard_axioms face1492

/-- `chen-dcpo` realizes `~locally-compact strategically-k-menger`. -/
theorem face1496 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(LocallyCompactSpace X)) ∧ (TopologyByExample.CoverGames.Wins .compact .fin .history X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current TopologyByExample.ChenDcpo := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.ChenDcpo) inferInstance fact187 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current TopologyByExample.ChenDcpo := (@imp0521 (TopologyByExample.ChenDcpo) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .fin .history TopologyByExample.ChenDcpo := (@imp0119 (TopologyByExample.ChenDcpo) inferInstance d1)
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact191, d2⟩
assert_standard_axioms face1496

/-- `chen-dcpo` realizes `~quasi-sober weakly-contractible`. -/
theorem face1582 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(QuasiSober X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact201, fact196⟩
assert_standard_axioms face1582

/-- `chen-dcpo` realizes `~quasi-sober weakly-locally-contractible`. -/
theorem face1583 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(QuasiSober X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact201, fact192⟩
assert_standard_axioms face1583

/-- `chen-dcpo` realizes `~second-category simply-connected`. -/
theorem face1603 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(¬ IsMeagre (Set.univ : Set X))) ∧ (SimplyConnectedSpace X) := by
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact178, fact197⟩
assert_standard_axioms face1603

/-- `chen-dcpo` realizes `~second-category weakly-contractible`. -/
theorem face1606 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(¬ IsMeagre (Set.univ : Set X))) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.ChenDcpo), inferInstance, fact178, fact196⟩
assert_standard_axioms face1606

/-- `power-set-erdos-star` realizes `aleph-space cardinality-2-to-c`. -/
theorem face0018 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∧ (Cardinal.mk X = 2 ^ Cardinal.continuum) := by
  exact ⟨(TopologyByExample.PowerSetErdosStar), inferInstance, fact211, fact212⟩
assert_standard_axioms face0018

/-- `power-set-erdos-star` realizes `biconnected cardinality-2-to-c`. -/
theorem face0122 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (Cardinal.mk X = 2 ^ Cardinal.continuum) := by
  exact ⟨(TopologyByExample.PowerSetErdosStar), inferInstance, fact214, fact212⟩
assert_standard_axioms face0122

/-- `power-set-erdos-star` realizes `cardinality-2-to-c completely-metrizable`. -/
theorem face0175 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace X) := by
  exact ⟨(TopologyByExample.PowerSetErdosStar), inferInstance, fact212, fact207⟩
assert_standard_axioms face0175

/-- `power-set-erdos-star` realizes `cardinality-2-to-c locally-pseudometrizable`. -/
theorem face0185 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologyByExample.LocallyPseudoMetrizableSpace X) := by
  exact ⟨(TopologyByExample.PowerSetErdosStar), inferInstance, fact212, fact216⟩
assert_standard_axioms face0185

/-- `power-set-erdos-star` realizes `cardinality-2-to-c metrizable`. -/
theorem face0187 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologicalSpace.MetrizableSpace X) := by
  exact ⟨(TopologyByExample.PowerSetErdosStar), inferInstance, fact212, fact208⟩
assert_standard_axioms face0187

/-- `power-set-erdos-star` realizes `cardinality-2-to-c perfectly-normal-t1`. -/
theorem face0189 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (PerfectlyNormalSpace X ∧ T1Space X) := by
  exact ⟨(TopologyByExample.PowerSetErdosStar), inferInstance, fact212, fact219⟩
assert_standard_axioms face0189

/-- `power-set-erdos-star` realizes `cardinality-2-to-c semimetrizable`. -/
theorem face0191 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologyByExample.Develop.Semi X) := by
  exact ⟨(TopologyByExample.PowerSetErdosStar), inferInstance, fact212, fact221⟩
assert_standard_axioms face0191

/-- `power-set-erdos-star` realizes `cardinality-2-to-c sigma-space`. -/
theorem face0194 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) := by
  exact ⟨(TopologyByExample.PowerSetErdosStar), inferInstance, fact212, fact223⟩
assert_standard_axioms face0194

/-- `power-set-erdos-star` realizes `cardinality-2-to-c submetrizable`. -/
theorem face0197 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologyByExample.SubmetrizableSpace X) := by
  exact ⟨(TopologyByExample.PowerSetErdosStar), inferInstance, fact212, fact224⟩
assert_standard_axioms face0197

/-- `power-set-erdos-star` realizes `cardinality-2-to-c ~dispersion-free`. -/
theorem face0199 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (¬(¬ TopologyByExample.HasDispersionPoint X)) := by
  exact ⟨(TopologyByExample.PowerSetErdosStar), inferInstance, fact212, fact225⟩
assert_standard_axioms face0199

/-- `power-set-erdos-star` realizes `~countable-spread has-dispersion-point`. -/
theorem face1271 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableSpread X)) ∧ (TopologyByExample.HasDispersionPoint X) := by
  exact ⟨(TopologyByExample.PowerSetErdosStar), inferInstance, fact227, fact213⟩
assert_standard_axioms face1271

/-- `power-set-erdos-star` realizes `~dispersion-free ~omega-menger`. -/
theorem face1320 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(¬ TopologyByExample.HasDispersionPoint X)) ∧ (¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.PowerSetErdosStar) := (fun hx ↦ (@k2_2 (TopologyByExample.PowerSetErdosStar) inferInstance hx fact229))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.PowerSetErdosStar) := (fun hx ↦ d0 (@imp0092 (TopologyByExample.PowerSetErdosStar) inferInstance hx))
  exact ⟨(TopologyByExample.PowerSetErdosStar), inferInstance, fact225, d1⟩
assert_standard_axioms face1320

/-- `sequential-fan` realizes `~alpha-1 totally-disconnected`. -/
theorem face1066 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .one X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.SequentialFan), inferInstance, fact234, fact240⟩
assert_standard_axioms face1066

/-- `sequential-fan` realizes `~alpha-1-5 totally-separated`. -/
theorem face1072 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .half X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.SequentialFan), inferInstance, fact233, fact239⟩
assert_standard_axioms face1072

/-- `sequential-fan` realizes `~alpha-1-5 ultraparacompact`. -/
theorem face1073 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .half X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(TopologyByExample.SequentialFan), inferInstance, fact233, fact243⟩
assert_standard_axioms face1073

/-- `sequential-fan` realizes `~alpha-2 totally-disconnected`. -/
theorem face1080 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .two X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.SequentialFan), inferInstance, fact232, fact240⟩
assert_standard_axioms face1080

/-- `sequential-fan` realizes `~alpha-2 ultraparacompact`. -/
theorem face1081 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .two X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(TopologyByExample.SequentialFan), inferInstance, fact232, fact243⟩
assert_standard_axioms face1081

/-- `sequential-fan` realizes `~alpha-3 punctiform`. -/
theorem face1083 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .three X)) ∧ (TopologyByExample.PunctiformSpace X) := by
  exact ⟨(TopologyByExample.SequentialFan), inferInstance, fact231, fact244⟩
assert_standard_axioms face1083

/-- `sequential-fan` realizes `~alpha-3 totally-separated`. -/
theorem face1086 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .three X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.SequentialFan), inferInstance, fact231, fact239⟩
assert_standard_axioms face1086

/-- `sequential-fan` realizes `~alpha-4 punctiform`. -/
theorem face1091 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .four X)) ∧ (TopologyByExample.PunctiformSpace X) := by
  exact ⟨(TopologyByExample.SequentialFan), inferInstance, fact230, fact244⟩
assert_standard_axioms face1091

/-- `sequential-fan` realizes `~compact-open-homeo-group k-omega-3-space`. -/
theorem face1205 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactOpenHomeoGroup X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(TopologyByExample.SequentialFan), inferInstance, fact252, fact261⟩
assert_standard_axioms face1205

/-- `pseudocircle` realizes `alexandrov ~ultranormal`. -/
theorem face0041 : ∃ (X : Type) (_ : TopologicalSpace X), (AlexandrovDiscrete X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(TopologyByExample.Pseudocircle), inferInstance, fact262, fact264⟩
assert_standard_axioms face0041

/-- `pseudocircle` realizes `artinian ~ultranormal`. -/
theorem face0093 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArtinianSpace X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(TopologyByExample.Pseudocircle), inferInstance, fact267, fact264⟩
assert_standard_axioms face0093

/-- `pseudocircle` realizes `countable-endomorphisms ~hereditarily-collectionwise-normal`. -/
theorem face0333 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableEndomorphisms X) ∧ (¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace X)) := by
  exact ⟨(TopologyByExample.Pseudocircle), inferInstance, fact268, fact270⟩
assert_standard_axioms face0333

/-- `pseudocircle` realizes `countable-endomorphisms ~ultranormal`. -/
theorem face0336 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableEndomorphisms X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(TopologyByExample.Pseudocircle), inferInstance, fact268, fact264⟩
assert_standard_axioms face0336

/-- `pseudocircle` realizes `finitely-many-open-sets ~ultranormal`. -/
theorem face0517 : ∃ (X : Type) (_ : TopologicalSpace X), (Finite (TopologicalSpace.Opens X)) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(TopologyByExample.Pseudocircle), inferInstance, fact266, fact264⟩
assert_standard_axioms face0517

/-- `pseudocircle` realizes `locally-finite ~ultranormal`. -/
theorem face0778 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyFiniteSpace X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(TopologyByExample.Pseudocircle), inferInstance, fact271, fact264⟩
assert_standard_axioms face0778

/-- `balogh-dowker` realizes `completely-regular ~countably-metacompact`. -/
theorem face0278 : ∃ (X : Type) (_ : TopologicalSpace X), (CompletelyRegularSpace X) ∧ (¬(TopologyByExample.CountablyMetacompactSpace X)) := by
  exact ⟨(TopologyByExample.Balogh.Space), inferInstance, fact273, fact274⟩
assert_standard_axioms face0278

/-- `balogh-dowker` realizes `dowker totally-separated`. -/
theorem face0451 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DowkerSpace (X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.Balogh.Space), inferInstance, fact280, fact283⟩
assert_standard_axioms face0451

/-- `balogh-dowker` realizes `~countably-metacompact totally-disconnected`. -/
theorem face1284 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablyMetacompactSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.Balogh.Space), inferInstance, fact274, fact285⟩
assert_standard_axioms face1284

/-- `balogh-dowker` realizes `~countably-metacompact zero-dimensional`. -/
theorem face1286 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablyMetacompactSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.Balogh.Space), inferInstance, fact274, fact272⟩
assert_standard_axioms face1286

/-- `odd-even` realizes `at-least-three-points ~t0`. -/
theorem face0099 : ∃ (X : Type) (_ : TopologicalSpace X), (3 ≤ Cardinal.mk X) ∧ (¬(T0Space X)) := by
  exact ⟨(ℕ × WithTopology Bool ⊤), inferInstance, fact290, fact295⟩
assert_standard_axioms face0099

/-- `odd-even` realizes `~compact ~t0`. -/
theorem face1200 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactSpace X)) ∧ (¬(T0Space X)) := by
  exact ⟨(ℕ × WithTopology Bool ⊤), inferInstance, fact298, fact295⟩
assert_standard_axioms face1200

/-- `odd-even` realizes `~finite ~t0`. -/
theorem face1345 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Finite X)) ∧ (¬(T0Space X)) := by
  exact ⟨(ℕ × WithTopology Bool ⊤), inferInstance, fact299, fact295⟩
assert_standard_axioms face1345

/-- `odd-even` realizes `~hyperconnected ~t2`. -/
theorem face1435 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(PreirreducibleSpace X)) ∧ (¬(T2Space X)) := by
  exact ⟨(ℕ × WithTopology Bool ⊤), inferInstance, fact303, fact308⟩
assert_standard_axioms face1435

/-- `hawaiian-earring` realizes `~lc-one locally-path-connected`. -/
theorem face1478 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocalHomotopy.LCOne (X))) ∧ (LocallyPathConnectedSpace X) := by
  exact ⟨(TopologyByExample.HawaiianEarring), inferInstance, fact310, fact312⟩
assert_standard_axioms face1478

/-- `hawaiian-earring` realizes `~locally-contractible locally-path-connected`. -/
theorem face1503 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocalHomotopy.LocalContractible (X))) ∧ (LocallyPathConnectedSpace X) := by
  exact ⟨(TopologyByExample.HawaiianEarring), inferInstance, fact314, fact312⟩
assert_standard_axioms face1503

/-- `hawaiian-earring` realizes `~semilocally-simply-connected t2`. -/
theorem face1611 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocalHomotopy.SemiSimple (X))) ∧ (T2Space X) := by
  exact ⟨(TopologyByExample.HawaiianEarring), inferInstance, fact309, fact316⟩
assert_standard_axioms face1611

/-- `strong-ultrafilter` realizes `cardinality-2-to-c sigma-locally-finite-network`. -/
theorem face0193 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologyByExample.SigmaLocallyFiniteNetwork X) := by
  exact ⟨(TopologyByExample.StrongUltrafilter), inferInstance, fact317, fact318⟩
assert_standard_axioms face0193

/-- `strong-ultrafilter` realizes `countable-pi-weight ~weight-at-most-c`. -/
theorem face0357 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountablePiWeight X) ∧ (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  exact ⟨(TopologyByExample.StrongUltrafilter), inferInstance, fact321, fact325⟩
assert_standard_axioms face0357

/-- `strong-ultrafilter` realizes `~cardinality-less-than-2-to-c locally-countable`. -/
theorem face1155 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) ∧ (TopologyByExample.LocallyCountableSpace X) := by
  have d0 : ¬(Cardinal.mk TopologyByExample.StrongUltrafilter < 2 ^ Cardinal.continuum) := (fun hx ↦ (@c1_3 (TopologyByExample.StrongUltrafilter) fact317 hx))
  exact ⟨(TopologyByExample.StrongUltrafilter), inferInstance, d0, fact326⟩
assert_standard_axioms face1155

/-- `discrete-supercontinuum` realizes `ultrametrizable ~weight-at-most-c`. -/
theorem face1036 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.UltrametrizableSpace X) ∧ (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  exact ⟨(TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum), inferInstance, fact328, fact332⟩
assert_standard_axioms face1036

/-- `discrete-supercontinuum` realizes `~cardinality-at-most-c locally-finite`. -/
theorem face1146 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧ (TopologyByExample.LocallyFiniteSpace X) := by
  exact ⟨(TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum), inferInstance, fact331, fact333⟩
assert_standard_axioms face1146

/-- `kirch-space` realizes `strongly-connected ~unique-path-class`. -/
theorem face1007 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.StronglyConnectedSpace X) ∧ (¬(IsEmpty X ∨ SimplyConnectedSpace X)) := by
  exact ⟨(TopologyByExample.KirchSpace), inferInstance, fact336, fact342⟩
assert_standard_axioms face1007

/-- `kirch-space` realizes `~finitely-generated-homology strongly-connected`. -/
theorem face1359 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FinitelyGeneratedHomologySpace X)) ∧ (TopologyByExample.StronglyConnectedSpace X) := by
  exact ⟨(TopologyByExample.KirchSpace), inferInstance, fact347, fact336⟩
assert_standard_axioms face1359

/-- `second-limit-ordinal` realizes `hereditarily-lindelof ordinal-space`. -/
theorem face0600 : ∃ (X : Type) (_ : TopologicalSpace X), (HereditarilyLindelofSpace X) ∧ (TopologyByExample.OrdinalTopologySpace X) := by
  let smallEquiv := (equivShrink.{0} (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor)).symm
  let := smallEquiv.topologicalSpace
  exact ⟨Shrink.{0} (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor), inferInstance, (TopologyByExample.Homeomorph.hereditarilyLindelofSpace_iff smallEquiv.homeomorph).mpr fact349, (TopologyByExample.Homeomorph.ordinalTopology_iff smallEquiv.homeomorph).mpr fact350⟩
assert_standard_axioms face0600

/-- `second-limit-ordinal` realizes `omega-rothberger ordinal-space`. -/
theorem face0867 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∧ (TopologyByExample.OrdinalTopologySpace X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor) := Classical.byContradiction (fun hx ↦ (@k3_1 (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor) inferInstance fact348 hx))
  let smallEquiv := (equivShrink.{0} (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor)).symm
  let := smallEquiv.topologicalSpace
  exact ⟨Shrink.{0} (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor), inferInstance, (TopologyByExample.CoverGames.wins_iff smallEquiv.homeomorph).mpr d0, (TopologyByExample.Homeomorph.ordinalTopology_iff smallEquiv.homeomorph).mpr fact350⟩
assert_standard_axioms face0867

/-- `baire-space` realizes `~locally-compact ultrametrizable`. -/
theorem face1498 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(LocallyCompactSpace X)) ∧ (TopologyByExample.UltrametrizableSpace X) := by
  exact ⟨(ℕ → ℕ), inferInstance, fact351, fact352⟩
assert_standard_axioms face1498

/-- `cofinite-left-ray-omega-one` realizes `~locally-hausdorff punctiform`. -/
theorem face1506 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyHausdorffSpace X)) ∧ (TopologyByExample.PunctiformSpace X) := by
  exact ⟨(TopologyByExample.CofiniteLeftRayOmegaOne), inferInstance, fact353, fact357⟩
assert_standard_axioms face1506

/-- `double-pointed-reals` realizes `~omega-rothberger ~t0`. -/
theorem face1553 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X)) ∧ (¬(T0Space X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence (ℝ × WithTopology Bool ⊤)) := (fun hx ↦ (@k13_4 (ℝ × WithTopology Bool ⊤) inferInstance hx fact368))
  exact ⟨(ℝ × WithTopology Bool ⊤), inferInstance, d0, fact369⟩
assert_standard_axioms face1553

/-- `line-countably-many-origins` realizes `~finite-dimensional lc`. -/
theorem face1347 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FiniteDimensionalSpace X)) ∧ (LocallyContractibleSpace (X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible ((TopologyByExample.LineWithOrigins ℕ)) := Classical.byContradiction (fun hx ↦ (@a11_3 (TopologyByExample.LineWithOrigins ℕ) inferInstance fact373 hx))
  have d1 : LocallyContractibleSpace ((TopologyByExample.LineWithOrigins ℕ)) := (@imp0392 (TopologyByExample.LineWithOrigins ℕ) inferInstance d0)
  exact ⟨(TopologyByExample.LineWithOrigins ℕ), inferInstance, fact370, d1⟩
assert_standard_axioms face1347

/-- `particular-point-finite` realizes `~at-least-four-points ~ultranormal`. -/
theorem face1109 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(4 ≤ Cardinal.mk X)) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(TopologyByExample.ClosedExtension Bool), inferInstance, fact374, fact379⟩
assert_standard_axioms face1109

/-- `radial-interval` realizes `~alpha-1-5 cw-complex`. -/
theorem face1069 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Alpha.Space .half X)) ∧ (TopologyByExample.CWComplexSpace X) := by
  exact ⟨(TopologyByExample.RadialInterval), inferInstance, fact383, fact384⟩
assert_standard_axioms face1069

/-- `rp2-cylinder` realizes `~h-space rationally-acyclic`. -/
theorem face1396 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AdmitsHSpaceStructure X)) ∧ (TopologyByExample.RationallyAcyclicSpace X) := by
  exact ⟨(TopologyByExample.RealProjectivePlane × unitInterval), inferInstance, fact386, fact389⟩
assert_standard_axioms face1396

/-- `van-douwen-space` realizes `~sober weak-hausdorff`. -/
theorem face1629 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SoberSpace X)) ∧ (TopologyByExample.WeakHausdorffSpace X) := by
  exact ⟨(TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily), inferInstance, fact394, fact396⟩
assert_standard_axioms face1629

end TopologyByExample.ForbiddenTriples
