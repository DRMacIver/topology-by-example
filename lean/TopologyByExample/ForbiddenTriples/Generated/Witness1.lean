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
public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.DomainPowers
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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DispersionDoubleHomeomorphisms
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.JiaDcpo
public import TopologyByExample.Spaces.KatetovSubspace
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NaturalsContinuumPower
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PolSpace
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcScattered
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.BiconnectedStrong
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BridgeClassical
public import TopologyByExample.Theorems.BridgeTreeLiphamProfiles
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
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
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitExamples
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
public import TopologyByExample.Theorems.CountableOrdinalSpaces
public import TopologyByExample.Theorems.CountablyInfinite
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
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
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtensionHSpace
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedMore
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
public import TopologyByExample.Theorems.HomotopyMoreLong
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LongOrderArcs
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.MengerSquare
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MiscMorePol
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NoetherianValues
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathClasses
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PrespectralPower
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
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.SampleTrivialResolutions
public import TopologyByExample.Theorems.ScatteredZeroDimensional
public import TopologyByExample.Theorems.ScottCompleteLattice
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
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
public import TopologyByExample.Theorems.TailCleanup2MainClosures
public import TopologyByExample.Theorems.TriageBatch3Theorems
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WeightBounds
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

private theorem «construction_induced.subsingleton-characterisation.aleph-zero-space.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X := by
  have s1 : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableKNetwork Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_2 v_metrizable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Empty) → (T2Space Empty) → RegularSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Empty ∧ T2Space Empty)
    have v_regular_hausdorff : RegularSpace Empty ∧ T2Space Empty := (i_4 v_regular v_t2)
    have i_5 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_5 v_embeddable_in_real_line)
    have i_6 : (SecondCountableTopology Empty) → TopologyByExample.CountableKNetwork Empty := by
      intro h1
      exact (TopologyByExample.CountableKNetwork.of_secondCountable : TopologyByExample.CountableKNetwork Empty)
    have v_countable_k_network : TopologyByExample.CountableKNetwork Empty := (i_6 v_second_countable)
    have i_7 : (RegularSpace Empty ∧ T2Space Empty) → (TopologyByExample.CountableKNetwork Empty) → (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableKNetwork Empty := by
      intro h1 h2
      exact (TopologyByExample.Networks.AlephZero.intro h1 : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableKNetwork Empty)
    have v_aleph_zero_space : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableKNetwork Empty := (i_7 v_regular_hausdorff v_countable_k_network)
    exact v_aleph_zero_space
  have s2 : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.CountableKNetwork Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (CompletelyRegularSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_2 v_completely_regular)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Unit) → (T2Space Unit) → RegularSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Unit ∧ T2Space Unit)
    have v_regular_hausdorff : RegularSpace Unit ∧ T2Space Unit := (i_4 v_regular v_t2)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_5 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_5 v_embeddable_in_real_line)
    have i_6 : (SecondCountableTopology Unit) → TopologyByExample.CountableKNetwork Unit := by
      intro h1
      exact (TopologyByExample.CountableKNetwork.of_secondCountable : TopologyByExample.CountableKNetwork Unit)
    have v_countable_k_network : TopologyByExample.CountableKNetwork Unit := (i_6 v_second_countable)
    have i_7 : (RegularSpace Unit ∧ T2Space Unit) → (TopologyByExample.CountableKNetwork Unit) → (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.CountableKNetwork Unit := by
      intro h1 h2
      exact (TopologyByExample.Networks.AlephZero.intro h1 : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.CountableKNetwork Unit)
    have v_aleph_zero_space : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.CountableKNetwork Unit := (i_7 v_regular_hausdorff v_countable_k_network)
    exact v_aleph_zero_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Networks.AlephZero.invariant h.some).2 s1
  · exact (TopologyByExample.Networks.AlephZero.invariant h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.alexandrov.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    AlexandrovDiscrete X := by
  have s1 : AlexandrovDiscrete Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_1 v_cw_complex)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_2 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_2 v_embeddable_in_real_line v_nowhere_locally_compact)
    have i_3 : (LocallyConnectedSpace Empty) → (ZeroDimensionalSpace Empty) → AlexandrovDiscrete Empty := by
      intro h1 h2
      exact (TopologyByExample.alexandrovDiscrete_of_locallyConnectedSpace : AlexandrovDiscrete Empty)
    have v_alexandrov : AlexandrovDiscrete Empty := (i_3 v_locally_connected v_zero_dimensional)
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

private theorem «construction_induced.subsingleton-characterisation.anticompact.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AnticompactSpace X := by
  have s1 : TopologyByExample.AnticompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → TopologyByExample.AnticompactSpace Empty := by
      intro h1
      exact (TopologyByExample.AnticompactSpace.of_finite : TopologyByExample.AnticompactSpace Empty)
    have v_anticompact : TopologyByExample.AnticompactSpace Empty := (i_2 v_finite)
    exact v_anticompact
  have s2 : TopologyByExample.AnticompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → TopologyByExample.AnticompactSpace Unit := by
      intro h1
      exact (TopologyByExample.AnticompactSpace.of_finite : TopologyByExample.AnticompactSpace Unit)
    have v_anticompact : TopologyByExample.AnticompactSpace Unit := (i_2 v_finite)
    exact v_anticompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.anticompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.anticompactSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.arc-connected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.InjectivelyPathConnectedSpace X := by
  have s1 : TopologyByExample.InjectivelyPathConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.InjectivelyPathConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.InjectivelyPathConnectedSpace Empty)
    have v_arc_connected : TopologyByExample.InjectivelyPathConnectedSpace Empty := (i_1 v_subsingleton)
    exact v_arc_connected
  have s2 : TopologyByExample.InjectivelyPathConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.InjectivelyPathConnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.InjectivelyPathConnectedSpace Unit)
    have v_arc_connected : TopologyByExample.InjectivelyPathConnectedSpace Unit := (i_1 v_subsingleton)
    exact v_arc_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.injectivelyPathConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.injectivelyPathConnectedSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.artinian.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ArtinianSpace X := by
  have s1 : TopologyByExample.ArtinianSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Finite (TopologicalSpace.Opens Empty) := by
      intro h1
      exact (TopologyByExample.FiniteOpens.of_finite : Finite (TopologicalSpace.Opens Empty))
    have v_finitely_many_open_sets : Finite (TopologicalSpace.Opens Empty) := (i_2 v_finite)
    have i_3 : (Finite (TopologicalSpace.Opens Empty)) → TopologyByExample.ArtinianSpace Empty := by
      intro h1
      exact (TopologyByExample.FiniteOpens.artinian h1 : TopologyByExample.ArtinianSpace Empty)
    have v_artinian : TopologyByExample.ArtinianSpace Empty := (i_3 v_finitely_many_open_sets)
    exact v_artinian
  have s2 : TopologyByExample.ArtinianSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Finite (TopologicalSpace.Opens Unit) := by
      intro h1
      exact (TopologyByExample.FiniteOpens.of_finite : Finite (TopologicalSpace.Opens Unit))
    have v_finitely_many_open_sets : Finite (TopologicalSpace.Opens Unit) := (i_2 v_finite)
    have i_3 : (Finite (TopologicalSpace.Opens Unit)) → TopologyByExample.ArtinianSpace Unit := by
      intro h1
      exact (TopologyByExample.FiniteOpens.artinian h1 : TopologyByExample.ArtinianSpace Unit)
    have v_artinian : TopologyByExample.ArtinianSpace Unit := (i_3 v_finitely_many_open_sets)
    exact v_artinian
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.ArtinianSpace.invariant h.some).2 s1
  · exact (TopologyByExample.ArtinianSpace.invariant h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.at-least-four-points.False» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    ¬(4 ≤ Cardinal.mk X) := by
  have s1 : ¬(4 ≤ Cardinal.mk Empty) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (3 ≤ Cardinal.mk Empty) → ¬(Subsingleton Empty) := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.not_subsingleton h1 : ¬(Subsingleton Empty))
    have v_at_least_three_points : ¬(3 ≤ Cardinal.mk Empty) := fun hj ↦ (i_1 hj) v_subsingleton
    have i_2 : (4 ≤ Cardinal.mk Empty) → 3 ≤ Cardinal.mk Empty := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.three_of_four h1 : 3 ≤ Cardinal.mk Empty)
    have v_at_least_four_points : ¬(4 ≤ Cardinal.mk Empty) := fun hj ↦ v_at_least_three_points (i_2 hj)
    exact v_at_least_four_points
  have s2 : ¬(4 ≤ Cardinal.mk Unit) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (3 ≤ Cardinal.mk Unit) → ¬(Subsingleton Unit) := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.not_subsingleton h1 : ¬(Subsingleton Unit))
    have v_at_least_three_points : ¬(3 ≤ Cardinal.mk Unit) := fun hj ↦ (i_1 hj) v_subsingleton
    have i_2 : (4 ≤ Cardinal.mk Unit) → 3 ≤ Cardinal.mk Unit := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.three_of_four h1 : 3 ≤ Cardinal.mk Unit)
    have v_at_least_four_points : ¬(4 ≤ Cardinal.mk Unit) := fun hj ↦ v_at_least_three_points (i_2 hj)
    exact v_at_least_four_points
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.SmallCardinalities.four_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.SmallCardinalities.four_iff h.some).1 hx)

private theorem «construction_induced.subsingleton-characterisation.basically-disconnected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.BasicallyDisconnectedSpace X := by
  have s1 : TopologyByExample.BasicallyDisconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.BiconnectedSpace Empty) → (LocallyConnectedSpace Empty) → TopologyByExample.StronglyConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace : TopologyByExample.StronglyConnectedSpace Empty)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Empty := (i_3 v_biconnected v_locally_connected)
    have i_4 : (TopologyByExample.StronglyConnectedSpace Empty) → TopologyByExample.BasicallyDisconnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.stronglyConnected_basicallyDisconnected : TopologyByExample.BasicallyDisconnectedSpace Empty)
    have v_basically_disconnected : TopologyByExample.BasicallyDisconnectedSpace Empty := (i_4 v_strongly_connected)
    exact v_basically_disconnected
  have s2 : TopologyByExample.BasicallyDisconnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.BiconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Unit)
    have v_biconnected : TopologyByExample.BiconnectedSpace Unit := (i_1 v_subsingleton)
    have v_contractible : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
    have i_2 : (ContractibleSpace Unit) → TopologyByExample.PathPreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.contractible_pathPreconnected : TopologyByExample.PathPreconnectedSpace Unit)
    have v_path_connected : TopologyByExample.PathPreconnectedSpace Unit := (i_2 v_contractible)
    have i_3 : (TopologyByExample.BiconnectedSpace Unit) → (TopologyByExample.PathPreconnectedSpace Unit) → TopologyByExample.StronglyConnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_of_biconnectedSpace : TopologyByExample.StronglyConnectedSpace Unit)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Unit := (i_3 v_biconnected v_path_connected)
    have i_4 : (TopologyByExample.StronglyConnectedSpace Unit) → TopologyByExample.BasicallyDisconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.stronglyConnected_basicallyDisconnected : TopologyByExample.BasicallyDisconnectedSpace Unit)
    have v_basically_disconnected : TopologyByExample.BasicallyDisconnectedSpace Unit := (i_4 v_strongly_connected)
    exact v_basically_disconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.basicallyDisconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.basicallyDisconnectedSpace_iff h.some).2 s2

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

private theorem «construction_induced.subsingleton-characterisation.c-space.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CSpace X := by
  have s1 : TopologyByExample.CSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_1 v_cw_complex)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_2 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_2 v_embeddable_in_real_line v_nowhere_locally_compact)
    have i_3 : (LocallyConnectedSpace Empty) → (ZeroDimensionalSpace Empty) → AlexandrovDiscrete Empty := by
      intro h1 h2
      exact (TopologyByExample.alexandrovDiscrete_of_locallyConnectedSpace : AlexandrovDiscrete Empty)
    have v_alexandrov : AlexandrovDiscrete Empty := (i_3 v_locally_connected v_zero_dimensional)
    have i_4 : (AlexandrovDiscrete Empty) → TopologyByExample.BSpace Empty := by
      intro h1
      exact (TopologyByExample.bSpace_of_alexandrovDiscrete : TopologyByExample.BSpace Empty)
    have v_b_space : TopologyByExample.BSpace Empty := (i_4 v_alexandrov)
    have i_5 : (TopologyByExample.BSpace Empty) → TopologyByExample.CSpace Empty := by
      intro h1
      exact (TopologyByExample.cSpace_of_bSpace : TopologyByExample.CSpace Empty)
    have v_c_space : TopologyByExample.CSpace Empty := (i_5 v_b_space)
    exact v_c_space
  have s2 : TopologyByExample.CSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → AlexandrovDiscrete Unit := by
      intro h1
      exact (Finite.toAlexandrovDiscrete : AlexandrovDiscrete Unit)
    have v_alexandrov : AlexandrovDiscrete Unit := (i_2 v_finite)
    have i_3 : (AlexandrovDiscrete Unit) → TopologyByExample.BSpace Unit := by
      intro h1
      exact (TopologyByExample.bSpace_of_alexandrovDiscrete : TopologyByExample.BSpace Unit)
    have v_b_space : TopologyByExample.BSpace Unit := (i_3 v_alexandrov)
    have i_4 : (TopologyByExample.BSpace Unit) → TopologyByExample.CSpace Unit := by
      intro h1
      exact (TopologyByExample.cSpace_of_bSpace : TopologyByExample.CSpace Unit)
    have v_c_space : TopologyByExample.CSpace Unit := (i_4 v_b_space)
    exact v_c_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.cSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.cSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.cardinality-less-than-c.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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

private theorem «construction_induced.subsingleton-characterisation.cech-complete.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CechCompleteSpace X := by
  have s1 : TopologyByExample.CechCompleteSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologicalSpace.IsCompletelyMetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace Empty)
    have v_completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.IsCompletelyMetrizableSpace Empty) → TopologyByExample.CechCompleteSpace Empty := by
      intro h1
      exact (TopologyByExample.CechCompleteSpace.of_completelyMetrizable : TopologyByExample.CechCompleteSpace Empty)
    have v_cech_complete : TopologyByExample.CechCompleteSpace Empty := (i_3 v_completely_metrizable)
    exact v_cech_complete
  have s2 : TopologyByExample.CechCompleteSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologicalSpace.IsCompletelyMetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace Unit)
    have v_completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.IsCompletelyMetrizableSpace Unit) → TopologyByExample.CechCompleteSpace Unit := by
      intro h1
      exact (TopologyByExample.CechCompleteSpace.of_completelyMetrizable : TopologyByExample.CechCompleteSpace Unit)
    have v_cech_complete : TopologyByExample.CechCompleteSpace Unit := (i_3 v_completely_metrizable)
    exact v_cech_complete
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.cechComplete_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.cechComplete_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.cgwh.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X := by
  have s1 : CompactlyGeneratedSpace Empty ∧ TopologyByExample.WeakHausdorffSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → SequentialSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Empty)
    have v_sequential : SequentialSpace Empty := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Empty) → CompactlyGeneratedSpace Empty := by
      intro h1
      exact (TopologyByExample.compactlyGenerated_of_sequential : CompactlyGeneratedSpace Empty)
    have v_k2_space : CompactlyGeneratedSpace Empty := (i_2 v_sequential)
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (T2Space Empty) → TopologyByExample.KCSpace Empty := by
      intro h1
      exact (TopologyByExample.kcSpace_of_t2Space : TopologyByExample.KCSpace Empty)
    have v_kc_space : TopologyByExample.KCSpace Empty := (i_4 v_t2)
    have i_5 : (TopologyByExample.KCSpace Empty) → TopologyByExample.WeakHausdorffSpace Empty := by
      intro h1
      exact (TopologyByExample.weakHausdorff_of_kc : TopologyByExample.WeakHausdorffSpace Empty)
    have v_weak_hausdorff : TopologyByExample.WeakHausdorffSpace Empty := (i_5 v_kc_space)
    have i_6 : (CompactlyGeneratedSpace Empty) → (TopologyByExample.WeakHausdorffSpace Empty) → CompactlyGeneratedSpace Empty ∧ TopologyByExample.WeakHausdorffSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.cgwh_of_compactlyGenerated_weakHausdorff : CompactlyGeneratedSpace Empty ∧ TopologyByExample.WeakHausdorffSpace Empty)
    have v_cgwh : CompactlyGeneratedSpace Empty ∧ TopologyByExample.WeakHausdorffSpace Empty := (i_6 v_k2_space v_weak_hausdorff)
    exact v_cgwh
  have s2 : CompactlyGeneratedSpace Unit ∧ TopologyByExample.WeakHausdorffSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → SequentialSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Unit)
    have v_sequential : SequentialSpace Unit := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Unit) → CompactlyGeneratedSpace Unit := by
      intro h1
      exact (TopologyByExample.compactlyGenerated_of_sequential : CompactlyGeneratedSpace Unit)
    have v_k2_space : CompactlyGeneratedSpace Unit := (i_2 v_sequential)
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (T2Space Unit) → TopologyByExample.KCSpace Unit := by
      intro h1
      exact (TopologyByExample.kcSpace_of_t2Space : TopologyByExample.KCSpace Unit)
    have v_kc_space : TopologyByExample.KCSpace Unit := (i_4 v_t2)
    have i_5 : (TopologyByExample.KCSpace Unit) → TopologyByExample.WeakHausdorffSpace Unit := by
      intro h1
      exact (TopologyByExample.weakHausdorff_of_kc : TopologyByExample.WeakHausdorffSpace Unit)
    have v_weak_hausdorff : TopologyByExample.WeakHausdorffSpace Unit := (i_5 v_kc_space)
    have i_6 : (CompactlyGeneratedSpace Unit) → (TopologyByExample.WeakHausdorffSpace Unit) → CompactlyGeneratedSpace Unit ∧ TopologyByExample.WeakHausdorffSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.cgwh_of_compactlyGenerated_weakHausdorff : CompactlyGeneratedSpace Unit ∧ TopologyByExample.WeakHausdorffSpace Unit)
    have v_cgwh : CompactlyGeneratedSpace Unit ∧ TopologyByExample.WeakHausdorffSpace Unit := (i_6 v_k2_space v_weak_hausdorff)
    exact v_cgwh
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.cgwh_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.cgwh_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.collectionwise-normal.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CollectionwiseNormalSpace X := by
  have s1 : TopologyByExample.CollectionwiseNormalSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.MonotonicallyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace Empty)
    have v_monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Empty := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.MonotonicallyNormalSpace Empty) → TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty)
    have v_hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := (i_3 v_monotonically_normal)
    have i_4 : (TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty) → TopologyByExample.CollectionwiseNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.collectionwise_of_hereditary : TopologyByExample.CollectionwiseNormalSpace Empty)
    have v_collectionwise_normal : TopologyByExample.CollectionwiseNormalSpace Empty := (i_4 v_hereditarily_collectionwise_normal)
    exact v_collectionwise_normal
  have s2 : TopologyByExample.CollectionwiseNormalSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.MonotonicallyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace Unit)
    have v_monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Unit := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.MonotonicallyNormalSpace Unit) → TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit)
    have v_hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := (i_3 v_monotonically_normal)
    have i_4 : (TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit) → TopologyByExample.CollectionwiseNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.collectionwise_of_hereditary : TopologyByExample.CollectionwiseNormalSpace Unit)
    have v_collectionwise_normal : TopologyByExample.CollectionwiseNormalSpace Unit := (i_4 v_hereditarily_collectionwise_normal)
    exact v_collectionwise_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.collectionwiseNormal_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.collectionwiseNormal_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.completely-normal-hausdorff.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    CompletelyNormalSpace X ∧ T2Space X := by
  have s1 : CompletelyNormalSpace Empty ∧ T2Space Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Empty) → CompletelyNormalSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Empty)
    have v_completely_normal : CompletelyNormalSpace Empty := (i_2 v_perfectly_normal)
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (CompletelyNormalSpace Empty) → (T2Space Empty) → CompletelyNormalSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.intro : CompletelyNormalSpace Empty ∧ T2Space Empty)
    have v_completely_normal_hausdorff : CompletelyNormalSpace Empty ∧ T2Space Empty := (i_4 v_completely_normal v_t2)
    exact v_completely_normal_hausdorff
  have s2 : CompletelyNormalSpace Unit ∧ T2Space Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Unit) → CompletelyNormalSpace Unit := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Unit)
    have v_completely_normal : CompletelyNormalSpace Unit := (i_2 v_perfectly_normal)
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (CompletelyNormalSpace Unit) → (T2Space Unit) → CompletelyNormalSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.intro : CompletelyNormalSpace Unit ∧ T2Space Unit)
    have v_completely_normal_hausdorff : CompletelyNormalSpace Unit ∧ T2Space Unit := (i_4 v_completely_normal v_t2)
    exact v_completely_normal_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.invariant h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.completely-normal.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    CompletelyNormalSpace X := by
  have s1 : CompletelyNormalSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Empty) → CompletelyNormalSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Empty)
    have v_completely_normal : CompletelyNormalSpace Empty := (i_2 v_perfectly_normal)
    exact v_completely_normal
  have s2 : CompletelyNormalSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Unit) → CompletelyNormalSpace Unit := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Unit)
    have v_completely_normal : CompletelyNormalSpace Unit := (i_2 v_perfectly_normal)
    exact v_completely_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.completelyNormalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.completelyNormalSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.connected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → PreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_preconnected : PreconnectedSpace Unit)
    have v_connected : PreconnectedSpace Unit := (i_1 v_fixed_point_property)
    exact v_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.preconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.preconnectedSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.continuum-space.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X := by
  have s1 : CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_4 v_subsingleton)
    have i_5 : (TopologyByExample.BiconnectedSpace Empty) → PreconnectedSpace Empty := by
      intro h1
      exact (inferInstance : PreconnectedSpace Empty)
    have v_connected : PreconnectedSpace Empty := (i_5 v_biconnected)
    have i_6 : (CompactSpace Empty) → (T2Space Empty) → (PreconnectedSpace Empty) → CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty := by
      intro h1 h2 h3
      exact (TopologyByExample.PropertyCombinations.ContinuumSpace.intro : CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty)
    have v_continuum_space : CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty := (i_6 v_compact v_t2 v_connected)
    exact v_continuum_space
  have s2 : CompactSpace Unit ∧ T2Space Unit ∧ PreconnectedSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.FixedPointProperty Unit) → PreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_preconnected : PreconnectedSpace Unit)
    have v_connected : PreconnectedSpace Unit := (i_3 v_fixed_point_property)
    have i_4 : (CompactSpace Unit) → (T2Space Unit) → (PreconnectedSpace Unit) → CompactSpace Unit ∧ T2Space Unit ∧ PreconnectedSpace Unit := by
      intro h1 h2 h3
      exact (TopologyByExample.PropertyCombinations.ContinuumSpace.intro : CompactSpace Unit ∧ T2Space Unit ∧ PreconnectedSpace Unit)
    have v_continuum_space : CompactSpace Unit ∧ T2Space Unit ∧ PreconnectedSpace Unit := (i_4 v_compact v_t2 v_connected)
    exact v_continuum_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.ContinuumSpace.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.ContinuumSpace.invariant h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.corson-compact.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CorsonCompactSpace X := by
  have s1 : TopologyByExample.CorsonCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (Finite Empty) → (T2Space Empty) → TopologyByExample.EberleinCompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.finite_t2_eberleinCompact : TopologyByExample.EberleinCompactSpace Empty)
    have v_eberlein_compact : TopologyByExample.EberleinCompactSpace Empty := (i_3 v_finite v_t2)
    have i_4 : (TopologyByExample.EberleinCompactSpace Empty) → TopologyByExample.CorsonCompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact : TopologyByExample.CorsonCompactSpace Empty)
    have v_corson_compact : TopologyByExample.CorsonCompactSpace Empty := (i_4 v_eberlein_compact)
    exact v_corson_compact
  have s2 : TopologyByExample.CorsonCompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_2 v_embeddable_in_real_line)
    have i_3 : (CompactSpace Unit) → (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.EberleinCompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.compact_metrizable_eberleinCompact : TopologyByExample.EberleinCompactSpace Unit)
    have v_eberlein_compact : TopologyByExample.EberleinCompactSpace Unit := (i_3 v_compact v_metrizable)
    have i_4 : (TopologyByExample.EberleinCompactSpace Unit) → TopologyByExample.CorsonCompactSpace Unit := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact : TopologyByExample.CorsonCompactSpace Unit)
    have v_corson_compact : TopologyByExample.CorsonCompactSpace Unit := (i_4 v_eberlein_compact)
    exact v_corson_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.corsonCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.corsonCompactSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.cosmic.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X := by
  have s1 : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableNetwork Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_2 v_metrizable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Empty) → (T2Space Empty) → RegularSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Empty ∧ T2Space Empty)
    have v_regular_hausdorff : RegularSpace Empty ∧ T2Space Empty := (i_4 v_regular v_t2)
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_5 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_5 v_subsingleton)
    have i_6 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_6 v_finite)
    have i_7 : (Countable Empty) → TopologyByExample.CountableNetwork Empty := by
      intro h1
      exact (TopologyByExample.CountableNetwork.of_countable : TopologyByExample.CountableNetwork Empty)
    have v_countable_network : TopologyByExample.CountableNetwork Empty := (i_7 v_countable)
    have i_8 : (RegularSpace Empty ∧ T2Space Empty) → (TopologyByExample.CountableNetwork Empty) → (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableNetwork Empty := by
      intro h1 h2
      exact (TopologyByExample.Networks.Cosmic.intro h1 : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableNetwork Empty)
    have v_cosmic : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableNetwork Empty := (i_8 v_regular_hausdorff v_countable_network)
    exact v_cosmic
  have s2 : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.CountableNetwork Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (CompletelyRegularSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_2 v_completely_regular)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Unit) → (T2Space Unit) → RegularSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Unit ∧ T2Space Unit)
    have v_regular_hausdorff : RegularSpace Unit ∧ T2Space Unit := (i_4 v_regular v_t2)
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_5 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_5 v_subsingleton)
    have i_6 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_6 v_finite)
    have i_7 : (Countable Unit) → TopologyByExample.CountableNetwork Unit := by
      intro h1
      exact (TopologyByExample.CountableNetwork.of_countable : TopologyByExample.CountableNetwork Unit)
    have v_countable_network : TopologyByExample.CountableNetwork Unit := (i_7 v_countable)
    have i_8 : (RegularSpace Unit ∧ T2Space Unit) → (TopologyByExample.CountableNetwork Unit) → (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.CountableNetwork Unit := by
      intro h1 h2
      exact (TopologyByExample.Networks.Cosmic.intro h1 : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.CountableNetwork Unit)
    have v_cosmic : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.CountableNetwork Unit := (i_8 v_regular_hausdorff v_countable_network)
    exact v_cosmic
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Networks.Cosmic.invariant h.some).2 s1
  · exact (TopologyByExample.Networks.Cosmic.invariant h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.countable-endomorphisms.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableEndomorphisms X := by
  have s1 : TopologyByExample.CountableEndomorphisms Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → TopologyByExample.CountableEndomorphisms Empty := by
      intro h1
      exact (TopologyByExample.countableEndomorphisms_of_finite : TopologyByExample.CountableEndomorphisms Empty)
    have v_countable_endomorphisms : TopologyByExample.CountableEndomorphisms Empty := (i_2 v_finite)
    exact v_countable_endomorphisms
  have s2 : TopologyByExample.CountableEndomorphisms Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → TopologyByExample.CountableEndomorphisms Unit := by
      intro h1
      exact (TopologyByExample.countableEndomorphisms_of_finite : TopologyByExample.CountableEndomorphisms Unit)
    have v_countable_endomorphisms : TopologyByExample.CountableEndomorphisms Unit := (i_2 v_finite)
    exact v_countable_endomorphisms
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableEndomorphisms_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableEndomorphisms_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.countable-homeomorphism-group.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableHomeomorphismGroup X := by
  have s1 : TopologyByExample.CountableHomeomorphismGroup Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.CountableHomeomorphismGroup Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_countableHomeomorphismGroup : TopologyByExample.CountableHomeomorphismGroup Empty)
    have v_countable_homeomorphism_group : TopologyByExample.CountableHomeomorphismGroup Empty := (i_1 v_subsingleton)
    exact v_countable_homeomorphism_group
  have s2 : TopologyByExample.CountableHomeomorphismGroup Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.CountableHomeomorphismGroup Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_countableHomeomorphismGroup : TopologyByExample.CountableHomeomorphismGroup Unit)
    have v_countable_homeomorphism_group : TopologyByExample.CountableHomeomorphismGroup Unit := (i_1 v_subsingleton)
    exact v_countable_homeomorphism_group
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableHomeomorphismGroup_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableHomeomorphismGroup_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.countable-sets-closed.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableSetsClosed X := by
  have s1 : TopologyByExample.CountableSetsClosed Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_2 v_t2)
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_3 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_3 v_subsingleton)
    have i_4 : (DiscreteTopology Empty) → TopologyByExample.PSpace Empty := by
      intro h1
      exact (TopologyByExample.DiscreteTopology.pSpace : TopologyByExample.PSpace Empty)
    have v_p_space : TopologyByExample.PSpace Empty := (i_4 v_discrete)
    have i_5 : (T1Space Empty) → (TopologyByExample.PSpace Empty) → TopologyByExample.CountableSetsClosed Empty := by
      intro h1 h2
      exact (TopologyByExample.countableSetsClosed_of_t1_pSpace : TopologyByExample.CountableSetsClosed Empty)
    have v_countable_sets_closed : TopologyByExample.CountableSetsClosed Empty := (i_5 v_t1 v_p_space)
    exact v_countable_sets_closed
  have s2 : TopologyByExample.CountableSetsClosed Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_2 v_t2)
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_3 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_3 v_subsingleton)
    have i_4 : (DiscreteTopology Unit) → TopologyByExample.PSpace Unit := by
      intro h1
      exact (TopologyByExample.DiscreteTopology.pSpace : TopologyByExample.PSpace Unit)
    have v_p_space : TopologyByExample.PSpace Unit := (i_4 v_discrete)
    have i_5 : (T1Space Unit) → (TopologyByExample.PSpace Unit) → TopologyByExample.CountableSetsClosed Unit := by
      intro h1 h2
      exact (TopologyByExample.countableSetsClosed_of_t1_pSpace : TopologyByExample.CountableSetsClosed Unit)
    have v_countable_sets_closed : TopologyByExample.CountableSetsClosed Unit := (i_5 v_t1 v_p_space)
    exact v_countable_sets_closed
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableSetsClosed_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableSetsClosed_iff h.some).2 s2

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

private theorem «construction_induced.subsingleton-characterisation.countably-compact.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → CountablyCompactSpace Unit := by
      intro h1
      exact (inferInstance : CountablyCompactSpace Unit)
    have v_countably_compact : CountablyCompactSpace Unit := (i_2 v_compact)
    exact v_countably_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countablyCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countablyCompactSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.dieudonne-complete.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.DieudonneCompleteSpace X := by
  have s1 : TopologyByExample.DieudonneCompleteSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologicalSpace.IsCompletelyMetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace Empty)
    have v_completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.IsCompletelyMetrizableSpace Empty) → TopologyByExample.DieudonneCompleteSpace Empty := by
      intro h1
      exact (TopologyByExample.dieudonneComplete_of_completelyMetrizable : TopologyByExample.DieudonneCompleteSpace Empty)
    have v_dieudonne_complete : TopologyByExample.DieudonneCompleteSpace Empty := (i_3 v_completely_metrizable)
    exact v_dieudonne_complete
  have s2 : TopologyByExample.DieudonneCompleteSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologicalSpace.IsCompletelyMetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace Unit)
    have v_completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.IsCompletelyMetrizableSpace Unit) → TopologyByExample.DieudonneCompleteSpace Unit := by
      intro h1
      exact (TopologyByExample.dieudonneComplete_of_completelyMetrizable : TopologyByExample.DieudonneCompleteSpace Unit)
    have v_dieudonne_complete : TopologyByExample.DieudonneCompleteSpace Unit := (i_3 v_completely_metrizable)
    exact v_dieudonne_complete
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.dieudonneComplete_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.dieudonneComplete_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.discrete.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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

private theorem «construction_induced.subsingleton-characterisation.door.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.DoorSpace X := by
  have s1 : TopologyByExample.DoorSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.DoorSpace Empty := by
      intro h1
      exact (TopologyByExample.DoorSpace.of_discrete : TopologyByExample.DoorSpace Empty)
    have v_door : TopologyByExample.DoorSpace Empty := (i_2 v_discrete)
    exact v_door
  have s2 : TopologyByExample.DoorSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.DoorSpace Unit := by
      intro h1
      exact (TopologyByExample.DoorSpace.of_discrete : TopologyByExample.DoorSpace Unit)
    have v_door : TopologyByExample.DoorSpace Unit := (i_2 v_discrete)
    exact v_door
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.DoorSpace.invariant h.some).2 s1
  · exact (TopologyByExample.DoorSpace.invariant h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.dyadic.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.DyadicSpace X := by
  have s1 : TopologyByExample.DyadicSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (Finite Empty) → (T2Space Empty) → TopologyByExample.DyadicSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.finite_t2_dyadic : TopologyByExample.DyadicSpace Empty)
    have v_dyadic : TopologyByExample.DyadicSpace Empty := (i_3 v_finite v_t2)
    exact v_dyadic
  have s2 : TopologyByExample.DyadicSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_2 v_embeddable_in_real_line)
    have i_3 : (CompactSpace Unit) → (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.DyadicSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.compact_metrizable_dyadic : TopologyByExample.DyadicSpace Unit)
    have v_dyadic : TopologyByExample.DyadicSpace Unit := (i_3 v_compact v_metrizable)
    exact v_dyadic
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.dyadicSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.dyadicSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.eberlein-compact.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.EberleinCompactSpace X := by
  have s1 : TopologyByExample.EberleinCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (Finite Empty) → (T2Space Empty) → TopologyByExample.EberleinCompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.finite_t2_eberleinCompact : TopologyByExample.EberleinCompactSpace Empty)
    have v_eberlein_compact : TopologyByExample.EberleinCompactSpace Empty := (i_3 v_finite v_t2)
    exact v_eberlein_compact
  have s2 : TopologyByExample.EberleinCompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_2 v_embeddable_in_real_line)
    have i_3 : (CompactSpace Unit) → (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.EberleinCompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.compact_metrizable_eberleinCompact : TopologyByExample.EberleinCompactSpace Unit)
    have v_eberlein_compact : TopologyByExample.EberleinCompactSpace Unit := (i_3 v_compact v_metrizable)
    exact v_eberlein_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.eberleinCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.eberleinCompactSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.embedded-arc-connected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ArcConnectedSpace X := by
  have s1 : TopologyByExample.ArcConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.InjectivelyPathConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.InjectivelyPathConnectedSpace Empty)
    have v_arc_connected : TopologyByExample.InjectivelyPathConnectedSpace Empty := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.InjectivelyPathConnectedSpace Empty) → (T2Space Empty) → TopologyByExample.ArcConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.EmbeddedArcs.of_arc : TopologyByExample.ArcConnectedSpace Empty)
    have v_embedded_arc_connected : TopologyByExample.ArcConnectedSpace Empty := (i_3 v_arc_connected v_t2)
    exact v_embedded_arc_connected
  have s2 : TopologyByExample.ArcConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.InjectivelyPathConnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.InjectivelyPathConnectedSpace Unit)
    have v_arc_connected : TopologyByExample.InjectivelyPathConnectedSpace Unit := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.InjectivelyPathConnectedSpace Unit) → (T2Space Unit) → TopologyByExample.ArcConnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.EmbeddedArcs.of_arc : TopologyByExample.ArcConnectedSpace Unit)
    have v_embedded_arc_connected : TopologyByExample.ArcConnectedSpace Unit := (i_3 v_arc_connected v_t2)
    exact v_embedded_arc_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.EmbeddedArcs.connected_iff h.some).2 s1
  · exact (TopologyByExample.EmbeddedArcs.connected_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.extremally-disconnected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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

private theorem «construction_induced.subsingleton-characterisation.f-space.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FSpace X := by
  have s1 : TopologyByExample.FSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → TopologyByExample.FSpace Empty := by
      intro h1
      exact (TopologyByExample.finite_fSpace : TopologyByExample.FSpace Empty)
    have v_f_space : TopologyByExample.FSpace Empty := (i_2 v_finite)
    exact v_f_space
  have s2 : TopologyByExample.FSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → TopologyByExample.FSpace Unit := by
      intro h1
      exact (TopologyByExample.finite_fSpace : TopologyByExample.FSpace Unit)
    have v_f_space : TopologyByExample.FSpace Unit := (i_2 v_finite)
    exact v_f_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.fSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.fSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.finite-cantor-bendixson-rank.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X := by
  have s1 : TopologyByExample.FiniteCantorBendixsonRankSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.FiniteCantorBendixsonRankSpace Empty := by
      intro h1
      exact (TopologyByExample.finiteCantorBendixsonRankSpace_of_discreteTopology : TopologyByExample.FiniteCantorBendixsonRankSpace Empty)
    have v_finite_cantor_bendixson_rank : TopologyByExample.FiniteCantorBendixsonRankSpace Empty := (i_2 v_discrete)
    exact v_finite_cantor_bendixson_rank
  have s2 : TopologyByExample.FiniteCantorBendixsonRankSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.FiniteCantorBendixsonRankSpace Unit := by
      intro h1
      exact (TopologyByExample.finiteCantorBendixsonRankSpace_of_discreteTopology : TopologyByExample.FiniteCantorBendixsonRankSpace Unit)
    have v_finite_cantor_bendixson_rank : TopologyByExample.FiniteCantorBendixsonRankSpace Unit := (i_2 v_discrete)
    exact v_finite_cantor_bendixson_rank
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.finiteCantorBendixsonRankSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.finiteCantorBendixsonRankSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.finite-homeomorphism-group.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FiniteHomeomorphismGroup X := by
  have s1 : TopologyByExample.FiniteHomeomorphismGroup Empty := by
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_1 : (TopologyByExample.RigidSpace Empty) → TopologyByExample.FiniteHomeomorphismGroup Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.rigid_finiteHomeomorphismGroup : TopologyByExample.FiniteHomeomorphismGroup Empty)
    have v_finite_homeomorphism_group : TopologyByExample.FiniteHomeomorphismGroup Empty := (i_1 v_rigid)
    exact v_finite_homeomorphism_group
  have s2 : TopologyByExample.FiniteHomeomorphismGroup Unit := by
    have v_rigid : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
    have i_1 : (TopologyByExample.RigidSpace Unit) → TopologyByExample.FiniteHomeomorphismGroup Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.rigid_finiteHomeomorphismGroup : TopologyByExample.FiniteHomeomorphismGroup Unit)
    have v_finite_homeomorphism_group : TopologyByExample.FiniteHomeomorphismGroup Unit := (i_1 v_rigid)
    exact v_finite_homeomorphism_group
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.finiteHomeomorphismGroup_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.finiteHomeomorphismGroup_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.finitely-generated-homology.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X := by
  have s1 : TopologyByExample.FinitelyGeneratedHomologySpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.FinitelyGeneratedHomologySpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.subsingleton_finitelyGeneratedHomology : TopologyByExample.FinitelyGeneratedHomologySpace Empty)
    have v_finitely_generated_homology : TopologyByExample.FinitelyGeneratedHomologySpace Empty := (i_1 v_subsingleton)
    exact v_finitely_generated_homology
  have s2 : TopologyByExample.FinitelyGeneratedHomologySpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.FinitelyGeneratedHomologySpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.subsingleton_finitelyGeneratedHomology : TopologyByExample.FinitelyGeneratedHomologySpace Unit)
    have v_finitely_generated_homology : TopologyByExample.FinitelyGeneratedHomologySpace Unit := (i_1 v_subsingleton)
    exact v_finitely_generated_homology
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedHomologySpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedHomologySpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.finitely-many-open-sets.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    Finite (TopologicalSpace.Opens X) := by
  have s1 : Finite (TopologicalSpace.Opens Empty) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Finite (TopologicalSpace.Opens Empty) := by
      intro h1
      exact (TopologyByExample.FiniteOpens.of_finite : Finite (TopologicalSpace.Opens Empty))
    have v_finitely_many_open_sets : Finite (TopologicalSpace.Opens Empty) := (i_2 v_finite)
    exact v_finitely_many_open_sets
  have s2 : Finite (TopologicalSpace.Opens Unit) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Finite (TopologicalSpace.Opens Unit) := by
      intro h1
      exact (TopologyByExample.FiniteOpens.of_finite : Finite (TopologicalSpace.Opens Unit))
    have v_finitely_many_open_sets : Finite (TopologicalSpace.Opens Unit) := (i_2 v_finite)
    exact v_finitely_many_open_sets
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.FiniteOpens.invariant h.some).2 s1
  · exact (TopologyByExample.FiniteOpens.invariant h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.finitely-many-orbits.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FinitelyManyOrbitsSpace X := by
  have s1 : TopologyByExample.FinitelyManyOrbitsSpace Empty := by
    have v_homogeneous : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
    have i_1 : (TopologyByExample.HomogeneousSpace Empty) → TopologyByExample.FinitelyManyOrbitsSpace Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.homogeneous_finitelyManyOrbits : TopologyByExample.FinitelyManyOrbitsSpace Empty)
    have v_finitely_many_orbits : TopologyByExample.FinitelyManyOrbitsSpace Empty := (i_1 v_homogeneous)
    exact v_finitely_many_orbits
  have s2 : TopologyByExample.FinitelyManyOrbitsSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.FinitelyManyOrbitsSpace Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_finitelyManyOrbitsSpace : TopologyByExample.FinitelyManyOrbitsSpace Unit)
    have v_finitely_many_orbits : TopologyByExample.FinitelyManyOrbitsSpace Unit := (i_1 v_subsingleton)
    exact v_finitely_many_orbits
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.frechet-urysohn.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    FrechetUrysohnSpace X := by
  have s1 : FrechetUrysohnSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → FrechetUrysohnSpace Empty := by
      intro h1
      exact (inferInstance : FrechetUrysohnSpace Empty)
    have v_frechet_urysohn : FrechetUrysohnSpace Empty := (i_3 v_first_countable)
    exact v_frechet_urysohn
  have s2 : FrechetUrysohnSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → FrechetUrysohnSpace Unit := by
      intro h1
      exact (inferInstance : FrechetUrysohnSpace Unit)
    have v_frechet_urysohn : FrechetUrysohnSpace Unit := (i_3 v_first_countable)
    exact v_frechet_urysohn
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.fully-normal.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_4 v_t2)
    have i_5 : (TopologyByExample.FullyT4Space Empty) → (T1Space Empty) → TopologyByExample.FullyT4Space Empty ∧ T1Space Empty := by
      intro h1 h2
      exact (TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space : TopologyByExample.FullyT4Space Empty ∧ T1Space Empty)
    have v_fully_normal : TopologyByExample.FullyT4Space Empty ∧ T1Space Empty := (i_5 v_fully_t4 v_t1)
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
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_4 v_t2)
    have i_5 : (TopologyByExample.FullyT4Space Unit) → (T1Space Unit) → TopologyByExample.FullyT4Space Unit ∧ T1Space Unit := by
      intro h1 h2
      exact (TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space : TopologyByExample.FullyT4Space Unit ∧ T1Space Unit)
    have v_fully_normal : TopologyByExample.FullyT4Space Unit ∧ T1Space Unit := (i_5 v_fully_t4 v_t1)
    exact v_fully_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.fullyNormalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.fullyNormalSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.fully-t4.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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

private theorem «construction_induced.subsingleton-characterisation.functionally-hausdorff.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FunctionallyHausdorffSpace X := by
  have s1 : TopologyByExample.FunctionallyHausdorffSpace Empty := by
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
    have i_4 : (TotallySeparatedSpace Empty) → TopologyByExample.FunctionallyHausdorffSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.FunctionallyHausdorffSpace Empty)
    have v_functionally_hausdorff : TopologyByExample.FunctionallyHausdorffSpace Empty := (i_4 v_totally_separated)
    exact v_functionally_hausdorff
  have s2 : TopologyByExample.FunctionallyHausdorffSpace Unit := by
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
    exact v_functionally_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.functionallyHausdorffSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.functionallyHausdorffSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.gdelta-points.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    ∀ x : X, IsGδ ({x} : Set X) := by
  have s1 : ∀ x : Empty, IsGδ ({x} : Set Empty) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_3 v_t2)
    have i_4 : (PerfectlyNormalSpace Empty) → (T1Space Empty) → ∀ x : Empty, IsGδ ({x} : Set Empty) := by
      intro h1 h2
      exact (TopologyByExample.gdeltaPoints_of_perfectlyNormal : ∀ x : Empty, IsGδ ({x} : Set Empty))
    have v_gdelta_points : ∀ x : Empty, IsGδ ({x} : Set Empty) := (i_4 v_perfectly_normal v_t1)
    exact v_gdelta_points
  have s2 : ∀ x : Unit, IsGδ ({x} : Set Unit) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_3 v_t2)
    have i_4 : (PerfectlyNormalSpace Unit) → (T1Space Unit) → ∀ x : Unit, IsGδ ({x} : Set Unit) := by
      intro h1 h2
      exact (TopologyByExample.gdeltaPoints_of_perfectlyNormal : ∀ x : Unit, IsGδ ({x} : Set Unit))
    have v_gdelta_points : ∀ x : Unit, IsGδ ({x} : Set Unit) := (i_4 v_perfectly_normal v_t1)
    exact v_gdelta_points
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.gdeltaPoints_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.gdeltaPoints_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.has-cofinite-topology.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HasCofiniteTopology X := by
  have s1 : TopologyByExample.HasCofiniteTopology Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_2 v_subsingleton)
    have i_3 : (DiscreteTopology Empty) → (Finite Empty) → TopologyByExample.HasCofiniteTopology Empty := by
      intro h1 h2
      exact (TopologyByExample.HasCofiniteTopology.of_finite_discrete : TopologyByExample.HasCofiniteTopology Empty)
    have v_has_cofinite_topology : TopologyByExample.HasCofiniteTopology Empty := (i_3 v_discrete v_finite)
    exact v_has_cofinite_topology
  have s2 : TopologyByExample.HasCofiniteTopology Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_2 v_subsingleton)
    have i_3 : (DiscreteTopology Unit) → (Finite Unit) → TopologyByExample.HasCofiniteTopology Unit := by
      intro h1 h2
      exact (TopologyByExample.HasCofiniteTopology.of_finite_discrete : TopologyByExample.HasCofiniteTopology Unit)
    have v_has_cofinite_topology : TopologyByExample.HasCofiniteTopology Unit := (i_3 v_discrete v_finite)
    exact v_has_cofinite_topology
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.HasCofiniteTopology.invariant h.some).2 s1
  · exact (TopologyByExample.HasCofiniteTopology.invariant h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.has-nontrivial-convergent-sequence.False» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) := by
  have s1 : ¬(TopologyByExample.HasNontrivialConvergentSequence Empty) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → ¬(TopologyByExample.HasNontrivialConvergentSequence Empty) := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.finite_not_hasNontrivialConvergentSequence : ¬(TopologyByExample.HasNontrivialConvergentSequence Empty))
    have v_has_nontrivial_convergent_sequence : ¬(TopologyByExample.HasNontrivialConvergentSequence Empty) := (i_2 v_finite)
    exact v_has_nontrivial_convergent_sequence
  have s2 : ¬(TopologyByExample.HasNontrivialConvergentSequence Unit) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → ¬(TopologyByExample.HasNontrivialConvergentSequence Unit) := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.finite_not_hasNontrivialConvergentSequence : ¬(TopologyByExample.HasNontrivialConvergentSequence Unit))
    have v_has_nontrivial_convergent_sequence : ¬(TopologyByExample.HasNontrivialConvergentSequence Unit) := (i_2 v_finite)
    exact v_has_nontrivial_convergent_sequence
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.Homeomorph.hasNontrivialConvergentSequence_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.Homeomorph.hasNontrivialConvergentSequence_iff h.some).1 hx)

private theorem «construction_induced.subsingleton-characterisation.hemicompact.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactTests.Hemicompact X := by
  have s1 : TopologyByExample.CompactTests.Hemicompact Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → WeaklyLocallyCompactSpace Empty := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Empty)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Empty := (i_2 v_discrete)
    have i_3 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_3 v_subsingleton)
    have i_4 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_4 v_finite)
    have i_5 : (CompactSpace Empty) → SigmaCompactSpace Empty := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Empty)
    have v_sigma_compact : SigmaCompactSpace Empty := (i_5 v_compact)
    have i_6 : (WeaklyLocallyCompactSpace Empty) → (SigmaCompactSpace Empty) → TopologyByExample.CompactTests.Hemicompact Empty := by
      intro h1 h2
      exact (TopologyByExample.CompactTests.weak_sigma_hemi : TopologyByExample.CompactTests.Hemicompact Empty)
    have v_hemicompact : TopologyByExample.CompactTests.Hemicompact Empty := (i_6 v_weakly_locally_compact v_sigma_compact)
    exact v_hemicompact
  have s2 : TopologyByExample.CompactTests.Hemicompact Unit := by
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
    have i_3 : (CompactSpace Unit) → SigmaCompactSpace Unit := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Unit)
    have v_sigma_compact : SigmaCompactSpace Unit := (i_3 v_compact)
    have i_4 : (WeaklyLocallyCompactSpace Unit) → (SigmaCompactSpace Unit) → TopologyByExample.CompactTests.Hemicompact Unit := by
      intro h1 h2
      exact (TopologyByExample.CompactTests.weak_sigma_hemi : TopologyByExample.CompactTests.Hemicompact Unit)
    have v_hemicompact : TopologyByExample.CompactTests.Hemicompact Unit := (i_4 v_weakly_locally_compact v_sigma_compact)
    exact v_hemicompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CompactTests.hemi_iff h.some).2 s1
  · exact (TopologyByExample.CompactTests.hemi_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.hereditarily-collectionwise-normal.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X := by
  have s1 : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.MonotonicallyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace Empty)
    have v_monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Empty := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.MonotonicallyNormalSpace Empty) → TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty)
    have v_hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := (i_3 v_monotonically_normal)
    exact v_hereditarily_collectionwise_normal
  have s2 : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.MonotonicallyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace Unit)
    have v_monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Unit := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.MonotonicallyNormalSpace Unit) → TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit)
    have v_hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := (i_3 v_monotonically_normal)
    exact v_hereditarily_collectionwise_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hereditaryCollectionwise_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hereditaryCollectionwise_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.hereditarily-connected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_3 v_cw_complex)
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
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_3 v_cw_complex)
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

private theorem «construction_induced.subsingleton-characterisation.hereditarily-realcompact.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HereditarilyRealcompactSpace X := by
  have s1 : TopologyByExample.HereditarilyRealcompactSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → HereditarilyLindelofSpace Empty := by
      intro h1
      exact (inferInstance : HereditarilyLindelofSpace Empty)
    have v_hereditarily_lindelof : HereditarilyLindelofSpace Empty := (i_2 v_second_countable)
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_3 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_3 v_embeddable_in_real_line v_nowhere_locally_compact)
    have i_4 : (ZeroDimensionalSpace Empty) → CompletelyRegularSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyRegularSpace Empty)
    have v_completely_regular : CompletelyRegularSpace Empty := (i_4 v_zero_dimensional)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_5 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_5 v_cw_complex)
    have i_6 : (CompletelyRegularSpace Empty) → (T2Space Empty) → CompletelyRegularSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.Tychonoff.intro : CompletelyRegularSpace Empty ∧ T2Space Empty)
    have v_tychonoff_space : CompletelyRegularSpace Empty ∧ T2Space Empty := (i_6 v_completely_regular v_t2)
    have i_7 : (HereditarilyLindelofSpace Empty) → (CompletelyRegularSpace Empty ∧ T2Space Empty) → TopologyByExample.HereditarilyRealcompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.hereditarilyRealcompact_of_lindelof h2 : TopologyByExample.HereditarilyRealcompactSpace Empty)
    have v_hereditarily_realcompact : TopologyByExample.HereditarilyRealcompactSpace Empty := (i_7 v_hereditarily_lindelof v_tychonoff_space)
    exact v_hereditarily_realcompact
  have s2 : TopologyByExample.HereditarilyRealcompactSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → HereditarilyLindelofSpace Unit := by
      intro h1
      exact (inferInstance : HereditarilyLindelofSpace Unit)
    have v_hereditarily_lindelof : HereditarilyLindelofSpace Unit := (i_2 v_second_countable)
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_3 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_3 v_admits_topological_group_structure)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_4 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_4 v_cw_complex)
    have i_5 : (CompletelyRegularSpace Unit) → (T2Space Unit) → CompletelyRegularSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.Tychonoff.intro : CompletelyRegularSpace Unit ∧ T2Space Unit)
    have v_tychonoff_space : CompletelyRegularSpace Unit ∧ T2Space Unit := (i_5 v_completely_regular v_t2)
    have i_6 : (HereditarilyLindelofSpace Unit) → (CompletelyRegularSpace Unit ∧ T2Space Unit) → TopologyByExample.HereditarilyRealcompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.hereditarilyRealcompact_of_lindelof h2 : TopologyByExample.HereditarilyRealcompactSpace Unit)
    have v_hereditarily_realcompact : TopologyByExample.HereditarilyRealcompactSpace Unit := (i_6 v_hereditarily_lindelof v_tychonoff_space)
    exact v_hereditarily_realcompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hereditaryRealcompact_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hereditaryRealcompact_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.hereditarily-separable.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HereditarilySeparableSpace X := by
  have s1 : TopologyByExample.HereditarilySeparableSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologyByExample.HereditarilySeparableSpace Empty := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace Empty)
    have v_hereditarily_separable : TopologyByExample.HereditarilySeparableSpace Empty := (i_2 v_second_countable)
    exact v_hereditarily_separable
  have s2 : TopologyByExample.HereditarilySeparableSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → TopologyByExample.HereditarilySeparableSpace Unit := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace Unit)
    have v_hereditarily_separable : TopologyByExample.HereditarilySeparableSpace Unit := (i_2 v_second_countable)
    exact v_hereditarily_separable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hereditarilySeparableSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hereditarilySeparableSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.hyperconnected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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

private theorem «construction_induced.subsingleton-characterisation.k-omega-1-space.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactTests.KOmega false X := by
  have s1 : TopologyByExample.CompactTests.KOmega false Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → TopologyByExample.CompactTests.KOmega false Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false Empty)
    have v_k_omega_1_space : TopologyByExample.CompactTests.KOmega false Empty := (i_3 v_compact)
    exact v_k_omega_1_space
  have s2 : TopologyByExample.CompactTests.KOmega false Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → TopologyByExample.CompactTests.KOmega false Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false Unit)
    have v_k_omega_1_space : TopologyByExample.CompactTests.KOmega false Unit := (i_2 v_compact)
    exact v_k_omega_1_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 s1
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.k-omega-3-space.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactTests.KOmega true X := by
  have s1 : TopologyByExample.CompactTests.KOmega true Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → TopologyByExample.CompactTests.KOmega false Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false Empty)
    have v_k_omega_1_space : TopologyByExample.CompactTests.KOmega false Empty := (i_3 v_compact)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_4 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_4 v_cw_complex)
    have i_5 : (T2Space Empty) → TopologyByExample.CompactTests.KOneHausdorff Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff Empty)
    have v_k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff Empty := (i_5 v_t2)
    have i_6 : (TopologyByExample.CompactTests.KOmega false Empty) → (TopologyByExample.CompactTests.KOneHausdorff Empty) → TopologyByExample.CompactTests.KOmega true Empty := by
      intro h1 h2
      exact (TopologyByExample.CompactTests.omega_strong h1 : TopologyByExample.CompactTests.KOmega true Empty)
    have v_k_omega_3_space : TopologyByExample.CompactTests.KOmega true Empty := (i_6 v_k_omega_1_space v_k1_hausdorff)
    exact v_k_omega_3_space
  have s2 : TopologyByExample.CompactTests.KOmega true Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → TopologyByExample.CompactTests.KOmega false Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false Unit)
    have v_k_omega_1_space : TopologyByExample.CompactTests.KOmega false Unit := (i_2 v_compact)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (T2Space Unit) → TopologyByExample.CompactTests.KOneHausdorff Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff Unit)
    have v_k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff Unit := (i_4 v_t2)
    have i_5 : (TopologyByExample.CompactTests.KOmega false Unit) → (TopologyByExample.CompactTests.KOneHausdorff Unit) → TopologyByExample.CompactTests.KOmega true Unit := by
      intro h1 h2
      exact (TopologyByExample.CompactTests.omega_strong h1 : TopologyByExample.CompactTests.KOmega true Unit)
    have v_k_omega_3_space : TopologyByExample.CompactTests.KOmega true Unit := (i_5 v_k_omega_1_space v_k1_hausdorff)
    exact v_k_omega_3_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 s1
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.k2-hausdorff.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactTests.KTwoHausdorff X := by
  have s1 : TopologyByExample.CompactTests.KTwoHausdorff Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → TopologyByExample.CompactTests.KOneHausdorff Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff Empty)
    have v_k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff Empty := (i_2 v_t2)
    have i_3 : (TopologyByExample.CompactTests.KOneHausdorff Empty) → TopologyByExample.CompactTests.KTwoHausdorff Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.k1h_k2h : TopologyByExample.CompactTests.KTwoHausdorff Empty)
    have v_k2_hausdorff : TopologyByExample.CompactTests.KTwoHausdorff Empty := (i_3 v_k1_hausdorff)
    exact v_k2_hausdorff
  have s2 : TopologyByExample.CompactTests.KTwoHausdorff Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → TopologyByExample.CompactTests.KOneHausdorff Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff Unit)
    have v_k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff Unit := (i_2 v_t2)
    have i_3 : (TopologyByExample.CompactTests.KOneHausdorff Unit) → TopologyByExample.CompactTests.KTwoHausdorff Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.k1h_k2h : TopologyByExample.CompactTests.KTwoHausdorff Unit)
    have v_k2_hausdorff : TopologyByExample.CompactTests.KTwoHausdorff Unit := (i_3 v_k1_hausdorff)
    exact v_k2_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CompactTests.k2h_iff h.some).2 s1
  · exact (TopologyByExample.CompactTests.k2h_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.lindelof.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    LindelofSpace X := by
  have s1 : LindelofSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → LindelofSpace Empty := by
      intro h1
      exact (inferInstance : LindelofSpace Empty)
    have v_lindelof : LindelofSpace Empty := (i_2 v_second_countable)
    exact v_lindelof
  have s2 : LindelofSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → LindelofSpace Unit := by
      intro h1
      exact (inferInstance : LindelofSpace Unit)
    have v_lindelof : LindelofSpace Unit := (i_2 v_second_countable)
    exact v_lindelof
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.lindelofSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.lindelofSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.locally-arc-connected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X := by
  have s1 : TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty)
    have v_locally_arc_connected : TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty := (i_2 v_discrete)
    exact v_locally_arc_connected
  have s2 : TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit)
    have v_locally_arc_connected : TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit := (i_2 v_discrete)
    exact v_locally_arc_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyInjectivelyPathConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyInjectivelyPathConnectedSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.locally-connected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    LocallyConnectedSpace X := by
  have s1 : LocallyConnectedSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_1 v_cw_complex)
    exact v_locally_connected
  have s2 : LocallyConnectedSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → LocallyConnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Unit)
    have v_locally_connected : LocallyConnectedSpace Unit := (i_1 v_cw_complex)
    exact v_locally_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyConnectedSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.locally-countable.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyCountableSpace X := by
  have s1 : TopologyByExample.LocallyCountableSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → TopologyByExample.LocallyCountableSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyCountableSpace.of_countable : TopologyByExample.LocallyCountableSpace Empty)
    have v_locally_countable : TopologyByExample.LocallyCountableSpace Empty := (i_3 v_countable)
    exact v_locally_countable
  have s2 : TopologyByExample.LocallyCountableSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → TopologyByExample.LocallyCountableSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyCountableSpace.of_countable : TopologyByExample.LocallyCountableSpace Unit)
    have v_locally_countable : TopologyByExample.LocallyCountableSpace Unit := (i_3 v_countable)
    exact v_locally_countable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyCountableSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyCountableSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.locally-embedded-arc-connected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyArcConnectedSpace X := by
  have s1 : TopologyByExample.LocallyArcConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty)
    have v_locally_arc_connected : TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty := (i_2 v_discrete)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty) → (T2Space Empty) → TopologyByExample.LocallyArcConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.EmbeddedArcs.of_local_arc : TopologyByExample.LocallyArcConnectedSpace Empty)
    have v_locally_embedded_arc_connected : TopologyByExample.LocallyArcConnectedSpace Empty := (i_4 v_locally_arc_connected v_t2)
    exact v_locally_embedded_arc_connected
  have s2 : TopologyByExample.LocallyArcConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit)
    have v_locally_arc_connected : TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit := (i_2 v_discrete)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit) → (T2Space Unit) → TopologyByExample.LocallyArcConnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.EmbeddedArcs.of_local_arc : TopologyByExample.LocallyArcConnectedSpace Unit)
    have v_locally_embedded_arc_connected : TopologyByExample.LocallyArcConnectedSpace Unit := (i_4 v_locally_arc_connected v_t2)
    exact v_locally_embedded_arc_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.EmbeddedArcs.local_iff h.some).2 s1
  · exact (TopologyByExample.EmbeddedArcs.local_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.locally-finite.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyFiniteSpace X := by
  have s1 : TopologyByExample.LocallyFiniteSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.LocallyFiniteSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyFiniteSpace.of_discrete : TopologyByExample.LocallyFiniteSpace Empty)
    have v_locally_finite : TopologyByExample.LocallyFiniteSpace Empty := (i_2 v_discrete)
    exact v_locally_finite
  have s2 : TopologyByExample.LocallyFiniteSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.LocallyFiniteSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyFiniteSpace.of_discrete : TopologyByExample.LocallyFiniteSpace Unit)
    have v_locally_finite : TopologyByExample.LocallyFiniteSpace Unit := (i_2 v_discrete)
    exact v_locally_finite
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyFiniteSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyFiniteSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.locally-hausdorff.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyHausdorffSpace X := by
  have s1 : TopologyByExample.LocallyHausdorffSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → TopologyByExample.LocallyHausdorffSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyHausdorffSpace.of_t2 : TopologyByExample.LocallyHausdorffSpace Empty)
    have v_locally_hausdorff : TopologyByExample.LocallyHausdorffSpace Empty := (i_2 v_t2)
    exact v_locally_hausdorff
  have s2 : TopologyByExample.LocallyHausdorffSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → TopologyByExample.LocallyHausdorffSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyHausdorffSpace.of_t2 : TopologyByExample.LocallyHausdorffSpace Unit)
    have v_locally_hausdorff : TopologyByExample.LocallyHausdorffSpace Unit := (i_2 v_t2)
    exact v_locally_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyHausdorffSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyHausdorffSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.locally-path-connected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    LocallyPathConnectedSpace X := by
  have s1 : LocallyPathConnectedSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyPathConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyPathConnected : LocallyPathConnectedSpace Empty)
    have v_locally_path_connected : LocallyPathConnectedSpace Empty := (i_1 v_cw_complex)
    exact v_locally_path_connected
  have s2 : LocallyPathConnectedSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → LocallyPathConnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyPathConnected : LocallyPathConnectedSpace Unit)
    have v_locally_path_connected : LocallyPathConnectedSpace Unit := (i_1 v_cw_complex)
    exact v_locally_path_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyPathConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyPathConnectedSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.locally-pseudometrizable.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X := by
  have s1 : TopologyByExample.LocallyPseudoMetrizableSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.LocallyMetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyMetrizableSpace.of_metrizable : TopologyByExample.LocallyMetrizableSpace Empty)
    have v_locally_metrizable : TopologyByExample.LocallyMetrizableSpace Empty := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.LocallyMetrizableSpace Empty) → TopologyByExample.LocallyPseudoMetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable : TopologyByExample.LocallyPseudoMetrizableSpace Empty)
    have v_locally_pseudometrizable : TopologyByExample.LocallyPseudoMetrizableSpace Empty := (i_3 v_locally_metrizable)
    exact v_locally_pseudometrizable
  have s2 : TopologyByExample.LocallyPseudoMetrizableSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.LocallyMetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyMetrizableSpace.of_metrizable : TopologyByExample.LocallyMetrizableSpace Unit)
    have v_locally_metrizable : TopologyByExample.LocallyMetrizableSpace Unit := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.LocallyMetrizableSpace Unit) → TopologyByExample.LocallyPseudoMetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable : TopologyByExample.LocallyPseudoMetrizableSpace Unit)
    have v_locally_pseudometrizable : TopologyByExample.LocallyPseudoMetrizableSpace Unit := (i_3 v_locally_metrizable)
    exact v_locally_pseudometrizable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyPseudoMetrizable_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyPseudoMetrizable_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.markov-rothberger.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoverGames.Wins .point .one .current X := by
  have s1 : TopologyByExample.CoverGames.Wins .point .one .current Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → TopologyByExample.CoverGames.Wins .point .one .current Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Empty)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Empty := (i_3 v_countable)
    exact v_markov_rothberger
  have s2 : TopologyByExample.CoverGames.Wins .point .one .current Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → TopologyByExample.CoverGames.Wins .point .one .current Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Unit)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Unit := (i_3 v_countable)
    exact v_markov_rothberger
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s1
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.noetherian.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologicalSpace.NoetherianSpace X := by
  have s1 : TopologicalSpace.NoetherianSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → TopologicalSpace.NoetherianSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.NoetherianSpace Empty)
    have v_noetherian : TopologicalSpace.NoetherianSpace Empty := (i_2 v_finite)
    exact v_noetherian
  have s2 : TopologicalSpace.NoetherianSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → TopologicalSpace.NoetherianSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.NoetherianSpace Unit)
    have v_noetherian : TopologicalSpace.NoetherianSpace Unit := (i_2 v_finite)
    exact v_noetherian
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.noetherianSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.noetherianSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.normal-hausdorff.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    NormalSpace X ∧ T2Space X := by
  have s1 : NormalSpace Empty ∧ T2Space Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (ParacompactSpace Empty) → (T2Space Empty) → NormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_3 v_paracompact v_t2)
    have i_4 : (NormalSpace Empty) → (T2Space Empty) → NormalSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.NormalHausdorff.intro : NormalSpace Empty ∧ T2Space Empty)
    have v_normal_hausdorff : NormalSpace Empty ∧ T2Space Empty := (i_4 v_normal v_t2)
    exact v_normal_hausdorff
  have s2 : NormalSpace Unit ∧ T2Space Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → NormalSpace Unit := by
      intro h1 h2
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_3 v_compact v_t2)
    have i_4 : (NormalSpace Unit) → (T2Space Unit) → NormalSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.NormalHausdorff.intro : NormalSpace Unit ∧ T2Space Unit)
    have v_normal_hausdorff : NormalSpace Unit ∧ T2Space Unit := (i_4 v_normal v_t2)
    exact v_normal_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.NormalHausdorff.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.NormalHausdorff.invariant h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.normal.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    NormalSpace X := by
  have s1 : NormalSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (ParacompactSpace Empty) → (T2Space Empty) → NormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_3 v_paracompact v_t2)
    exact v_normal
  have s2 : NormalSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → NormalSpace Unit := by
      intro h1 h2
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_3 v_compact v_t2)
    exact v_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.normalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.normalSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.open-components.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) := by
  have s1 : TopologyByExample.LocalHomotopy.OpenComponents (Empty) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_1 v_cw_complex)
    have i_2 : (LocallyConnectedSpace Empty) → TopologyByExample.LocalHomotopy.OpenComponents (Empty) := by
      intro h1
      exact (TopologyByExample.LocalHomotopy.components_of_local : TopologyByExample.LocalHomotopy.OpenComponents (Empty))
    have v_open_components : TopologyByExample.LocalHomotopy.OpenComponents (Empty) := (i_2 v_locally_connected)
    exact v_open_components
  have s2 : TopologyByExample.LocalHomotopy.OpenComponents (Unit) := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → PreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_preconnected : PreconnectedSpace Unit)
    have v_connected : PreconnectedSpace Unit := (i_1 v_fixed_point_property)
    have i_2 : (PreconnectedSpace Unit) → TopologyByExample.LocalHomotopy.OpenComponents (Unit) := by
      intro h1
      exact (TopologyByExample.LocalHomotopy.components_of_connected : TopologyByExample.LocalHomotopy.OpenComponents (Unit))
    have v_open_components : TopologyByExample.LocalHomotopy.OpenComponents (Unit) := (i_2 v_connected)
    exact v_open_components
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.LocalHomotopy.OpenComponents.congr h.some).2 s1
  · exact (TopologyByExample.LocalHomotopy.OpenComponents.congr h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.open-orbits.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.OpenOrbitsSpace X := by
  have s1 : TopologyByExample.OpenOrbitsSpace Empty := by
    have v_homogeneous : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
    have i_1 : (TopologyByExample.HomogeneousSpace Empty) → TopologyByExample.OpenOrbitsSpace Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.homogeneous_openOrbits : TopologyByExample.OpenOrbitsSpace Empty)
    have v_open_orbits : TopologyByExample.OpenOrbitsSpace Empty := (i_1 v_homogeneous)
    exact v_open_orbits
  have s2 : TopologyByExample.OpenOrbitsSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.OpenOrbitsSpace Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_openOrbitsSpace : TopologyByExample.OpenOrbitsSpace Unit)
    have v_open_orbits : TopologyByExample.OpenOrbitsSpace Unit := (i_1 v_subsingleton)
    exact v_open_orbits
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.openOrbitsSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.openOrbitsSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.open-path-components.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) := by
  have s1 : TopologyByExample.LocalHomotopy.OpenPathComponents (Empty) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyPathConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyPathConnected : LocallyPathConnectedSpace Empty)
    have v_locally_path_connected : LocallyPathConnectedSpace Empty := (i_1 v_cw_complex)
    have i_2 : (LocallyPathConnectedSpace Empty) → TopologyByExample.LocalHomotopy.OpenPathComponents (Empty) := by
      intro h1
      exact (TopologyByExample.LocalHomotopy.paths_of_local : TopologyByExample.LocalHomotopy.OpenPathComponents (Empty))
    have v_open_path_components : TopologyByExample.LocalHomotopy.OpenPathComponents (Empty) := (i_2 v_locally_path_connected)
    exact v_open_path_components
  have s2 : TopologyByExample.LocalHomotopy.OpenPathComponents (Unit) := by
    have v_contractible : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
    have i_1 : (ContractibleSpace Unit) → TopologyByExample.PathPreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.contractible_pathPreconnected : TopologyByExample.PathPreconnectedSpace Unit)
    have v_path_connected : TopologyByExample.PathPreconnectedSpace Unit := (i_1 v_contractible)
    have i_2 : (TopologyByExample.PathPreconnectedSpace Unit) → TopologyByExample.LocalHomotopy.OpenPathComponents (Unit) := by
      intro h1
      exact (TopologyByExample.LocalHomotopy.paths_of_connected : TopologyByExample.LocalHomotopy.OpenPathComponents (Unit))
    have v_open_path_components : TopologyByExample.LocalHomotopy.OpenPathComponents (Unit) := (i_2 v_path_connected)
    exact v_open_path_components
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.LocalHomotopy.OpenPathComponents.congr h.some).2 s1
  · exact (TopologyByExample.LocalHomotopy.OpenPathComponents.congr h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.p-space.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.PSpace X := by
  have s1 : TopologyByExample.PSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.PSpace Empty := by
      intro h1
      exact (TopologyByExample.DiscreteTopology.pSpace : TopologyByExample.PSpace Empty)
    have v_p_space : TopologyByExample.PSpace Empty := (i_2 v_discrete)
    exact v_p_space
  have s2 : TopologyByExample.PSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.PSpace Unit := by
      intro h1
      exact (TopologyByExample.DiscreteTopology.pSpace : TopologyByExample.PSpace Unit)
    have v_p_space : TopologyByExample.PSpace Unit := (i_2 v_discrete)
    exact v_p_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.pSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.pSpace_iff h.some).2 s2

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

private theorem «construction_induced.subsingleton-characterisation.perfectly-normal-t1.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    PerfectlyNormalSpace X ∧ T1Space X := by
  have s1 : PerfectlyNormalSpace Empty ∧ T1Space Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_3 v_t2)
    have i_4 : (PerfectlyNormalSpace Empty) → (T1Space Empty) → PerfectlyNormalSpace Empty ∧ T1Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro : PerfectlyNormalSpace Empty ∧ T1Space Empty)
    have v_perfectly_normal_t1 : PerfectlyNormalSpace Empty ∧ T1Space Empty := (i_4 v_perfectly_normal v_t1)
    exact v_perfectly_normal_t1
  have s2 : PerfectlyNormalSpace Unit ∧ T1Space Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_3 v_t2)
    have i_4 : (PerfectlyNormalSpace Unit) → (T1Space Unit) → PerfectlyNormalSpace Unit ∧ T1Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro : PerfectlyNormalSpace Unit ∧ T1Space Unit)
    have v_perfectly_normal_t1 : PerfectlyNormalSpace Unit ∧ T1Space Unit := (i_4 v_perfectly_normal v_t1)
    exact v_perfectly_normal_t1
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.invariant h.some).2 s2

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

private theorem «construction_induced.subsingleton-characterisation.proximal.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ProximalSpace X := by
  have s1 : TopologyByExample.ProximalSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologicalSpace.PseudoMetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.PseudoMetrizableSpace Empty)
    have v_pseudometrizable : TopologicalSpace.PseudoMetrizableSpace Empty := (i_2 v_metrizable)
    have i_3 : (TopologicalSpace.PseudoMetrizableSpace Empty) → TopologyByExample.ProximalSpace Empty := by
      intro h1
      exact (TopologyByExample.ProximalSpace.of_pseudometrizable : TopologyByExample.ProximalSpace Empty)
    have v_proximal : TopologyByExample.ProximalSpace Empty := (i_3 v_pseudometrizable)
    exact v_proximal
  have s2 : TopologyByExample.ProximalSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologicalSpace.PseudoMetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.PseudoMetrizableSpace Unit)
    have v_pseudometrizable : TopologicalSpace.PseudoMetrizableSpace Unit := (i_2 v_metrizable)
    have i_3 : (TopologicalSpace.PseudoMetrizableSpace Unit) → TopologyByExample.ProximalSpace Unit := by
      intro h1
      exact (TopologyByExample.ProximalSpace.of_pseudometrizable : TopologyByExample.ProximalSpace Unit)
    have v_proximal : TopologyByExample.ProximalSpace Unit := (i_3 v_pseudometrizable)
    exact v_proximal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.ProximalSpace.invariant h.some).2 s1
  · exact (TopologyByExample.ProximalSpace.invariant h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.pseudocompact.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.PseudocompactSpace X := by
  have s1 : TopologyByExample.PseudocompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.BiconnectedSpace Empty) → (LocallyConnectedSpace Empty) → TopologyByExample.StronglyConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace : TopologyByExample.StronglyConnectedSpace Empty)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Empty := (i_3 v_biconnected v_locally_connected)
    have i_4 : (TopologyByExample.StronglyConnectedSpace Empty) → TopologyByExample.PseudocompactSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.PseudocompactSpace Empty)
    have v_pseudocompact : TopologyByExample.PseudocompactSpace Empty := (i_4 v_strongly_connected)
    exact v_pseudocompact
  have s2 : TopologyByExample.PseudocompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → CountablyCompactSpace Unit := by
      intro h1
      exact (inferInstance : CountablyCompactSpace Unit)
    have v_countably_compact : CountablyCompactSpace Unit := (i_2 v_compact)
    have i_3 : (CountablyCompactSpace Unit) → TopologyByExample.PseudocompactSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.PseudocompactSpace Unit)
    have v_pseudocompact : TopologyByExample.PseudocompactSpace Unit := (i_3 v_countably_compact)
    exact v_pseudocompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.pseudocompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.pseudocompactSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.pseudometrizable.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologicalSpace.PseudoMetrizableSpace X := by
  have s1 : TopologicalSpace.PseudoMetrizableSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologicalSpace.PseudoMetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.PseudoMetrizableSpace Empty)
    have v_pseudometrizable : TopologicalSpace.PseudoMetrizableSpace Empty := (i_2 v_metrizable)
    exact v_pseudometrizable
  have s2 : TopologicalSpace.PseudoMetrizableSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologicalSpace.PseudoMetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.PseudoMetrizableSpace Unit)
    have v_pseudometrizable : TopologicalSpace.PseudoMetrizableSpace Unit := (i_2 v_metrizable)
    exact v_pseudometrizable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.pseudoMetrizable_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.pseudoMetrizable_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.r0.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    R0Space X := by
  have s1 : R0Space Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Empty) → R0Space Empty := by
      intro h1
      exact (TopologyByExample.r0Space_of_perfectlyNormalSpace : R0Space Empty)
    have v_r0 : R0Space Empty := (i_2 v_perfectly_normal)
    exact v_r0
  have s2 : R0Space Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Unit) → R0Space Unit := by
      intro h1
      exact (TopologyByExample.r0Space_of_perfectlyNormalSpace : R0Space Unit)
    have v_r0 : R0Space Unit := (i_2 v_perfectly_normal)
    exact v_r0
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.r0Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.r0Space_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.realcompact.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RealcompactSpace X := by
  have s1 : TopologyByExample.RealcompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (CompactSpace Empty) → (T2Space Empty) → TopologyByExample.RealcompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.RealcompactSpace.of_compactSpace : TopologyByExample.RealcompactSpace Empty)
    have v_realcompact : TopologyByExample.RealcompactSpace Empty := (i_4 v_compact v_t2)
    exact v_realcompact
  have s2 : TopologyByExample.RealcompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → TopologyByExample.RealcompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.RealcompactSpace.of_compactSpace : TopologyByExample.RealcompactSpace Unit)
    have v_realcompact : TopologyByExample.RealcompactSpace Unit := (i_3 v_compact v_t2)
    exact v_realcompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.realcompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.realcompactSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.rothberger.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoverGames.Wins .point .one .sequence X := by
  have s1 : TopologyByExample.CoverGames.Wins .point .one .sequence Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → TopologyByExample.CoverGames.Wins .point .one .current Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Empty)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Empty := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Empty) → TopologyByExample.CoverGames.Wins .point .one .history Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .point .one .history Empty)
    have v_strategically_rothberger : TopologyByExample.CoverGames.Wins .point .one .history Empty := (i_4 v_markov_rothberger)
    have i_5 : (TopologyByExample.CoverGames.Wins .point .one .history Empty) → TopologyByExample.CoverGames.Wins .point .one .sequence Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .point .one .sequence Empty)
    have v_rothberger : TopologyByExample.CoverGames.Wins .point .one .sequence Empty := (i_5 v_strategically_rothberger)
    exact v_rothberger
  have s2 : TopologyByExample.CoverGames.Wins .point .one .sequence Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → TopologyByExample.CoverGames.Wins .point .one .current Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Unit)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Unit := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Unit) → TopologyByExample.CoverGames.Wins .point .one .history Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .point .one .history Unit)
    have v_strategically_rothberger : TopologyByExample.CoverGames.Wins .point .one .history Unit := (i_4 v_markov_rothberger)
    have i_5 : (TopologyByExample.CoverGames.Wins .point .one .history Unit) → TopologyByExample.CoverGames.Wins .point .one .sequence Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .point .one .sequence Unit)
    have v_rothberger : TopologyByExample.CoverGames.Wins .point .one .sequence Unit := (i_5 v_strategically_rothberger)
    exact v_rothberger
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s1
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.scattered.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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

private theorem «construction_induced.subsingleton-characterisation.second-countable.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    SecondCountableTopology X := by
  have s1 : SecondCountableTopology Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    exact v_second_countable
  have s2 : SecondCountableTopology Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    exact v_second_countable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.secondCountableTopology_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.secondCountableTopology_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.sequential.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    SequentialSpace X := by
  have s1 : SequentialSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → SequentialSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Empty)
    have v_sequential : SequentialSpace Empty := (i_1 v_cw_complex)
    exact v_sequential
  have s2 : SequentialSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → SequentialSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Unit)
    have v_sequential : SequentialSpace Unit := (i_1 v_cw_complex)
    exact v_sequential
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.sequentialSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.sequentialSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.sequentially-compact.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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

private theorem «construction_induced.subsingleton-characterisation.sequentially-discrete.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SequentiallyDiscreteSpace X := by
  have s1 : TopologyByExample.SequentiallyDiscreteSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → TopologyByExample.AnticompactSpace Empty := by
      intro h1
      exact (TopologyByExample.AnticompactSpace.of_finite : TopologyByExample.AnticompactSpace Empty)
    have v_anticompact : TopologyByExample.AnticompactSpace Empty := (i_2 v_finite)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_4 v_t2)
    have i_5 : (TopologyByExample.AnticompactSpace Empty) → (T1Space Empty) → TopologyByExample.SequentiallyDiscreteSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace : TopologyByExample.SequentiallyDiscreteSpace Empty)
    have v_sequentially_discrete : TopologyByExample.SequentiallyDiscreteSpace Empty := (i_5 v_anticompact v_t1)
    exact v_sequentially_discrete
  have s2 : TopologyByExample.SequentiallyDiscreteSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → TopologyByExample.AnticompactSpace Unit := by
      intro h1
      exact (TopologyByExample.AnticompactSpace.of_finite : TopologyByExample.AnticompactSpace Unit)
    have v_anticompact : TopologyByExample.AnticompactSpace Unit := (i_2 v_finite)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_4 v_t2)
    have i_5 : (TopologyByExample.AnticompactSpace Unit) → (T1Space Unit) → TopologyByExample.SequentiallyDiscreteSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace : TopologyByExample.SequentiallyDiscreteSpace Unit)
    have v_sequentially_discrete : TopologyByExample.SequentiallyDiscreteSpace Unit := (i_5 v_anticompact v_t1)
    exact v_sequentially_discrete
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.shrinking.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ShrinkingSpace X := by
  have s1 : TopologyByExample.ShrinkingSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (ParacompactSpace Empty) → (T2Space Empty) → NormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_3 v_paracompact v_t2)
    have i_4 : (NormalSpace Empty) → (ParacompactSpace Empty) → TopologyByExample.ShrinkingSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.shrinking_of_normal_paracompact : TopologyByExample.ShrinkingSpace Empty)
    have v_shrinking : TopologyByExample.ShrinkingSpace Empty := (i_4 v_normal v_paracompact)
    exact v_shrinking
  have s2 : TopologyByExample.ShrinkingSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → NormalSpace Unit := by
      intro h1 h2
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_3 v_compact v_t2)
    have i_4 : (TopologyByExample.CWComplexSpace Unit) → ParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Unit)
    have v_paracompact : ParacompactSpace Unit := (i_4 v_cw_complex)
    have i_5 : (NormalSpace Unit) → (ParacompactSpace Unit) → TopologyByExample.ShrinkingSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.shrinking_of_normal_paracompact : TopologyByExample.ShrinkingSpace Unit)
    have v_shrinking : TopologyByExample.ShrinkingSpace Unit := (i_5 v_normal v_paracompact)
    exact v_shrinking
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.shrinking_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.shrinking_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.sigma-connected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RadialMore.SigmaConnected X := by
  have s1 : TopologyByExample.RadialMore.SigmaConnected Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.InjectivelyPathConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.InjectivelyPathConnectedSpace Empty)
    have v_arc_connected : TopologyByExample.InjectivelyPathConnectedSpace Empty := (i_1 v_subsingleton)
    have i_2 : (TopologyByExample.InjectivelyPathConnectedSpace Empty) → TopologyByExample.PathPreconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.PathPreconnectedSpace Empty)
    have v_path_connected : TopologyByExample.PathPreconnectedSpace Empty := (i_2 v_arc_connected)
    have i_3 : (TopologyByExample.PathPreconnectedSpace Empty) → TopologyByExample.RadialMore.SigmaConnected Empty := by
      intro h1
      exact (TopologyByExample.RadialMore.path : TopologyByExample.RadialMore.SigmaConnected Empty)
    have v_sigma_connected : TopologyByExample.RadialMore.SigmaConnected Empty := (i_3 v_path_connected)
    exact v_sigma_connected
  have s2 : TopologyByExample.RadialMore.SigmaConnected Unit := by
    have v_contractible : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
    have i_1 : (ContractibleSpace Unit) → TopologyByExample.PathPreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.contractible_pathPreconnected : TopologyByExample.PathPreconnectedSpace Unit)
    have v_path_connected : TopologyByExample.PathPreconnectedSpace Unit := (i_1 v_contractible)
    have i_2 : (TopologyByExample.PathPreconnectedSpace Unit) → TopologyByExample.RadialMore.SigmaConnected Unit := by
      intro h1
      exact (TopologyByExample.RadialMore.path : TopologyByExample.RadialMore.SigmaConnected Unit)
    have v_sigma_connected : TopologyByExample.RadialMore.SigmaConnected Unit := (i_2 v_path_connected)
    exact v_sigma_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.RadialMore.sigma_iff h.some).2 s1
  · exact (TopologyByExample.RadialMore.sigma_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.stone-space.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X := by
  have s1 : CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_homogeneous : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
    have v_admits_topological_group_structure : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
    have i_4 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.HomogeneousSpace Empty) → (¬(TotallyDisconnectedSpace Empty)) → TopologyByExample.AdmitsTopologicalGroupStructure Empty := by
      intro h1 h2 h3
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_admitsTopologicalGroupStructure h3 : TopologyByExample.AdmitsTopologicalGroupStructure Empty)
    have v_totally_disconnected : TotallyDisconnectedSpace Empty := Classical.byContradiction fun hj ↦ v_admits_topological_group_structure (i_4 v_embeddable_in_real_line v_homogeneous hj)
    have i_5 : (CompactSpace Empty) → (T2Space Empty) → (TotallyDisconnectedSpace Empty) → CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty := by
      intro h1 h2 h3
      exact (TopologyByExample.PropertyCombinations.StoneSpace.intro : CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty)
    have v_stone_space : CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty := (i_5 v_compact v_t2 v_totally_disconnected)
    exact v_stone_space
  have s2 : CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have v_rigid : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
    have i_3 : (TopologyByExample.EmbeddableInRealLine Unit) → (¬(TopologyByExample.PunctiformSpace Unit)) → ¬(TopologyByExample.RigidSpace Unit) := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_not_punctiform_not_rigid h2 : ¬(TopologyByExample.RigidSpace Unit))
    have v_punctiform : TopologyByExample.PunctiformSpace Unit := Classical.byContradiction fun hj ↦ (i_3 v_embeddable_in_real_line hj) v_rigid
    have i_4 : (CompactSpace Unit) → (TopologyByExample.PunctiformSpace Unit) → TotallyDisconnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.compact_punctiform_totallyDisconnected : TotallyDisconnectedSpace Unit)
    have v_totally_disconnected : TotallyDisconnectedSpace Unit := (i_4 v_compact v_punctiform)
    have i_5 : (CompactSpace Unit) → (T2Space Unit) → (TotallyDisconnectedSpace Unit) → CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit := by
      intro h1 h2 h3
      exact (TopologyByExample.PropertyCombinations.StoneSpace.intro : CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit)
    have v_stone_space : CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit := (i_5 v_compact v_t2 v_totally_disconnected)
    exact v_stone_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.StoneSpace.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.StoneSpace.invariant h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.strategically-rothberger.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoverGames.Wins .point .one .history X := by
  have s1 : TopologyByExample.CoverGames.Wins .point .one .history Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → TopologyByExample.CoverGames.Wins .point .one .current Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Empty)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Empty := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Empty) → TopologyByExample.CoverGames.Wins .point .one .history Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .point .one .history Empty)
    have v_strategically_rothberger : TopologyByExample.CoverGames.Wins .point .one .history Empty := (i_4 v_markov_rothberger)
    exact v_strategically_rothberger
  have s2 : TopologyByExample.CoverGames.Wins .point .one .history Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → TopologyByExample.CoverGames.Wins .point .one .current Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Unit)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Unit := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Unit) → TopologyByExample.CoverGames.Wins .point .one .history Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .point .one .history Unit)
    have v_strategically_rothberger : TopologyByExample.CoverGames.Wins .point .one .history Unit := (i_4 v_markov_rothberger)
    exact v_strategically_rothberger
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s1
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.strongly-2-homogeneous.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X := by
  have s1 : TopologyByExample.StronglyTwoHomogeneousSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.StronglyTwoHomogeneousSpace Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_stronglyTwoHomogeneousSpace : TopologyByExample.StronglyTwoHomogeneousSpace Empty)
    have v_strongly_2_homogeneous : TopologyByExample.StronglyTwoHomogeneousSpace Empty := (i_1 v_subsingleton)
    exact v_strongly_2_homogeneous
  have s2 : TopologyByExample.StronglyTwoHomogeneousSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.StronglyTwoHomogeneousSpace Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_stronglyTwoHomogeneousSpace : TopologyByExample.StronglyTwoHomogeneousSpace Unit)
    have v_strongly_2_homogeneous : TopologyByExample.StronglyTwoHomogeneousSpace Unit := (i_1 v_subsingleton)
    exact v_strongly_2_homogeneous
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.stronglyTwoHomogeneousSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.stronglyTwoHomogeneousSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.strongly-connected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyConnectedSpace X := by
  have s1 : TopologyByExample.StronglyConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.BiconnectedSpace Empty) → (LocallyConnectedSpace Empty) → TopologyByExample.StronglyConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace : TopologyByExample.StronglyConnectedSpace Empty)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Empty := (i_3 v_biconnected v_locally_connected)
    exact v_strongly_connected
  have s2 : TopologyByExample.StronglyConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.BiconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Unit)
    have v_biconnected : TopologyByExample.BiconnectedSpace Unit := (i_1 v_subsingleton)
    have v_contractible : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
    have i_2 : (ContractibleSpace Unit) → TopologyByExample.PathPreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.contractible_pathPreconnected : TopologyByExample.PathPreconnectedSpace Unit)
    have v_path_connected : TopologyByExample.PathPreconnectedSpace Unit := (i_2 v_contractible)
    have i_3 : (TopologyByExample.BiconnectedSpace Unit) → (TopologyByExample.PathPreconnectedSpace Unit) → TopologyByExample.StronglyConnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_of_biconnectedSpace : TopologyByExample.StronglyConnectedSpace Unit)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Unit := (i_3 v_biconnected v_path_connected)
    exact v_strongly_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.stronglyConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.stronglyConnectedSpace_iff h.some).2 s2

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

private theorem «construction_induced.subsingleton-characterisation.totally-path-disconnected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TotallyPathDisconnectedSpace X := by
  have s1 : TopologyByExample.TotallyPathDisconnectedSpace Empty := by
    have v_punctiform : TopologyByExample.PunctiformSpace Empty := TopologyByExample.PolishSpaces.punctiform_of_isEmpty
    have i_1 : (TopologyByExample.PunctiformSpace Empty) → TopologyByExample.TotallyPathDisconnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.punctiform_totallyPathDisconnected : TopologyByExample.TotallyPathDisconnectedSpace Empty)
    have v_totally_path_disconnected : TopologyByExample.TotallyPathDisconnectedSpace Empty := (i_1 v_punctiform)
    exact v_totally_path_disconnected
  have s2 : TopologyByExample.TotallyPathDisconnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.BiconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Unit)
    have v_biconnected : TopologyByExample.BiconnectedSpace Unit := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.BiconnectedSpace Unit) → (T2Space Unit) → TopologyByExample.TotallyPathDisconnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.BiconnectedSpace.totallyPathDisconnectedSpace : TopologyByExample.TotallyPathDisconnectedSpace Unit)
    have v_totally_path_disconnected : TopologyByExample.TotallyPathDisconnectedSpace Unit := (i_3 v_biconnected v_t2)
    exact v_totally_path_disconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.totallyPathDisconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.totallyPathDisconnectedSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.totally-separated.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TotallySeparatedSpace X := by
  have s1 : TotallySeparatedSpace Empty := by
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
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_3 : (TopologyByExample.FixedPointProperty Unit) → T0Space Unit := by
      intro h1
      exact (TopologyByExample.fixedPointProperty_t0Space : T0Space Unit)
    have v_t0 : T0Space Unit := (i_3 v_fixed_point_property)
    have i_4 : (ZeroDimensionalSpace Unit) → (T0Space Unit) → TotallySeparatedSpace Unit := by
      intro h1 h2
      exact (inferInstance : TotallySeparatedSpace Unit)
    have v_totally_separated : TotallySeparatedSpace Unit := (i_4 v_zero_dimensional v_t0)
    exact v_totally_separated
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.totallySeparatedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.totallySeparatedSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.ultraconnected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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

private theorem «construction_induced.subsingleton-characterisation.ultrametrizable.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.UltrametrizableSpace X := by
  have s1 : TopologyByExample.UltrametrizableSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.UltrametrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.ultrametrizable_of_discrete : TopologyByExample.UltrametrizableSpace Empty)
    have v_ultrametrizable : TopologyByExample.UltrametrizableSpace Empty := (i_2 v_discrete)
    exact v_ultrametrizable
  have s2 : TopologyByExample.UltrametrizableSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.UltrametrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.ultrametrizable_of_discrete : TopologyByExample.UltrametrizableSpace Unit)
    have v_ultrametrizable : TopologyByExample.UltrametrizableSpace Unit := (i_2 v_discrete)
    exact v_ultrametrizable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.ultrametrizable_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.ultrametrizable_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.ultraparacompact.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.UltraparacompactSpace X := by
  have s1 : TopologyByExample.UltraparacompactSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_1 v_embeddable_in_real_line v_nowhere_locally_compact)
    have i_2 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_2 v_embeddable_in_real_line)
    have i_3 : (SecondCountableTopology Empty) → LindelofSpace Empty := by
      intro h1
      exact (inferInstance : LindelofSpace Empty)
    have v_lindelof : LindelofSpace Empty := (i_3 v_second_countable)
    have i_4 : (ZeroDimensionalSpace Empty) → (LindelofSpace Empty) → TopologyByExample.UltraparacompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.ultra_of_zero_lindelof : TopologyByExample.UltraparacompactSpace Empty)
    have v_ultraparacompact : TopologyByExample.UltraparacompactSpace Empty := (i_4 v_zero_dimensional v_lindelof)
    exact v_ultraparacompact
  have s2 : TopologyByExample.UltraparacompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ZeroDimensionalSpace Unit := by
      intro h1
      exact (inferInstance : ZeroDimensionalSpace Unit)
    have v_zero_dimensional : ZeroDimensionalSpace Unit := (i_2 v_discrete)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_3 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_3 v_embeddable_in_real_line)
    have i_4 : (SecondCountableTopology Unit) → LindelofSpace Unit := by
      intro h1
      exact (inferInstance : LindelofSpace Unit)
    have v_lindelof : LindelofSpace Unit := (i_4 v_second_countable)
    have i_5 : (ZeroDimensionalSpace Unit) → (LindelofSpace Unit) → TopologyByExample.UltraparacompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.ultra_of_zero_lindelof : TopologyByExample.UltraparacompactSpace Unit)
    have v_ultraparacompact : TopologyByExample.UltraparacompactSpace Unit := (i_5 v_zero_dimensional v_lindelof)
    exact v_ultraparacompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.ultra_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.ultra_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.unique-path-class.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    IsEmpty X ∨ SimplyConnectedSpace X := by
  have s1 : IsEmpty Empty ∨ SimplyConnectedSpace Empty := by
    have v_empty_space_property : IsEmpty Empty := inferInstance
    have i_1 : (IsEmpty Empty) → IsEmpty Empty ∨ SimplyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.uniquePathClass_of_isEmpty : IsEmpty Empty ∨ SimplyConnectedSpace Empty)
    have v_unique_path_class : IsEmpty Empty ∨ SimplyConnectedSpace Empty := (i_1 v_empty_space_property)
    exact v_unique_path_class
  have s2 : IsEmpty Unit ∨ SimplyConnectedSpace Unit := by
    have v_contractible : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
    have i_1 : (ContractibleSpace Unit) → SimplyConnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.contractible_simplyConnected : SimplyConnectedSpace Unit)
    have v_simply_connected : SimplyConnectedSpace Unit := (i_1 v_contractible)
    have i_2 : (SimplyConnectedSpace Unit) → IsEmpty Unit ∨ SimplyConnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.uniquePathClass_of_simplyConnectedSpace : IsEmpty Unit ∨ SimplyConnectedSpace Unit)
    have v_unique_path_class : IsEmpty Unit ∨ SimplyConnectedSpace Unit := (i_2 v_simply_connected)
    exact v_unique_path_class
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.uniquePathClass_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.uniquePathClass_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.uniquely-homogeneous.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.UniquelyHomogeneousSpace X := by
  have s1 : TopologyByExample.UniquelyHomogeneousSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.UniquelyHomogeneousSpace Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_uniquelyHomogeneousSpace : TopologyByExample.UniquelyHomogeneousSpace Empty)
    have v_uniquely_homogeneous : TopologyByExample.UniquelyHomogeneousSpace Empty := (i_1 v_subsingleton)
    exact v_uniquely_homogeneous
  have s2 : TopologyByExample.UniquelyHomogeneousSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.UniquelyHomogeneousSpace Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_uniquelyHomogeneousSpace : TopologyByExample.UniquelyHomogeneousSpace Unit)
    have v_uniquely_homogeneous : TopologyByExample.UniquelyHomogeneousSpace Unit := (i_1 v_subsingleton)
    exact v_uniquely_homogeneous
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.uniquelyHomogeneousSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.uniquelyHomogeneousSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.weakly-infinite-dimensional.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X := by
  have s1 : TopologyByExample.WeaklyInfiniteDimensionalSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (ParacompactSpace Empty) → (T2Space Empty) → NormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_3 v_paracompact v_t2)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_4 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologyByExample.DimAtMostOneSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne : TopologyByExample.DimAtMostOneSpace Empty)
    have v_dim_at_most_one : TopologyByExample.DimAtMostOneSpace Empty := (i_4 v_embeddable_in_real_line)
    have i_5 : (TopologyByExample.DimAtMostOneSpace Empty) → TopologyByExample.FiniteDimensionalSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional : TopologyByExample.FiniteDimensionalSpace Empty)
    have v_finite_dimensional : TopologyByExample.FiniteDimensionalSpace Empty := (i_5 v_dim_at_most_one)
    have i_6 : (NormalSpace Empty) → (TopologyByExample.FiniteDimensionalSpace Empty) → TopologyByExample.WeaklyInfiniteDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_of_normal_finiteDimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace Empty)
    have v_weakly_infinite_dimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace Empty := (i_6 v_normal v_finite_dimensional)
    exact v_weakly_infinite_dimensional
  have s2 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → NormalSpace Unit := by
      intro h1 h2
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_3 v_compact v_t2)
    have i_4 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologyByExample.DimAtMostOneSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne : TopologyByExample.DimAtMostOneSpace Unit)
    have v_dim_at_most_one : TopologyByExample.DimAtMostOneSpace Unit := (i_4 v_embeddable_in_real_line)
    have i_5 : (TopologyByExample.DimAtMostOneSpace Unit) → TopologyByExample.FiniteDimensionalSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional : TopologyByExample.FiniteDimensionalSpace Unit)
    have v_finite_dimensional : TopologyByExample.FiniteDimensionalSpace Unit := (i_5 v_dim_at_most_one)
    have i_6 : (NormalSpace Unit) → (TopologyByExample.FiniteDimensionalSpace Unit) → TopologyByExample.WeaklyInfiniteDimensionalSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_of_normal_finiteDimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit)
    have v_weakly_infinite_dimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit := (i_6 v_normal v_finite_dimensional)
    exact v_weakly_infinite_dimensional
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.weaklyInfiniteDimensionalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.weaklyInfiniteDimensionalSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.zero-dimensional.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    ZeroDimensionalSpace X := by
  have s1 : ZeroDimensionalSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_1 v_embeddable_in_real_line v_nowhere_locally_compact)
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

private theorem «construction_induced.subsingleton-characterisation.zero-set-f-space.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ZeroSetFSpace X := by
  have s1 : TopologyByExample.ZeroSetFSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (ParacompactSpace Empty) → (T2Space Empty) → NormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_3 v_paracompact v_t2)
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_4 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_4 v_subsingleton)
    have i_5 : (Finite Empty) → TopologyByExample.FSpace Empty := by
      intro h1
      exact (TopologyByExample.finite_fSpace : TopologyByExample.FSpace Empty)
    have v_f_space : TopologyByExample.FSpace Empty := (i_5 v_finite)
    have i_6 : (NormalSpace Empty) → (TopologyByExample.FSpace Empty) → TopologyByExample.ZeroSetFSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normal_fSpace_zeroSetF : TopologyByExample.ZeroSetFSpace Empty)
    have v_zero_set_f_space : TopologyByExample.ZeroSetFSpace Empty := (i_6 v_normal v_f_space)
    exact v_zero_set_f_space
  have s2 : TopologyByExample.ZeroSetFSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → NormalSpace Unit := by
      intro h1 h2
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_3 v_compact v_t2)
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_4 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_4 v_subsingleton)
    have i_5 : (Finite Unit) → TopologyByExample.FSpace Unit := by
      intro h1
      exact (TopologyByExample.finite_fSpace : TopologyByExample.FSpace Unit)
    have v_f_space : TopologyByExample.FSpace Unit := (i_5 v_finite)
    have i_6 : (NormalSpace Unit) → (TopologyByExample.FSpace Unit) → TopologyByExample.ZeroSetFSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.normal_fSpace_zeroSetF : TopologyByExample.ZeroSetFSpace Unit)
    have v_zero_set_f_space : TopologyByExample.ZeroSetFSpace Unit := (i_6 v_normal v_f_space)
    exact v_zero_set_f_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.zeroSetFSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.zeroSetFSpace_iff h.some).2 s2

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
private abbrev «conditional_rule.almost-discrete-implies-not-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] ↦ (TopologyByExample.AlmostDiscreteSpace.not_discreteTopology : ¬(DiscreteTopology X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.almost-discrete-implies-scattered» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] ↦ (TopologyByExample.SampleTrivialResolutions.scattered_of_almostDiscrete : TopologyByExample.ScatteredSpace X)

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
private abbrev «conditional_rule.bihomogeneous-implies-homogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] ↦ (TopologyByExample.PolishSpaces.bihomogeneous_homogeneous : TopologyByExample.HomogeneousSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-at-most-c-implies-cardinality-at-most-2-to-c» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) ↦ (TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_le_two_to_c h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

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
private abbrev «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.CountableDenseHomogeneousSpace X] ↦ (TopologyByExample.PolishSpaces.compact_embeddableInRealLine_cdh_totallyDisconnected : TotallyDisconnectedSpace X)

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
private abbrev «conditional_rule.compact-scattered-implies-sequentially-compact» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.OpenProblemTheorems.seqCompactSpace_of_compact_scattered : SeqCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] (h3 : Cardinal.mk X ≤ Cardinal.continuum) ↦ (TopologyByExample.CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight h3 : TopologyByExample.WeightAtMostContinuum X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-t2-scattered-first-countable-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] [FirstCountableTopology X] ↦ (TopologyByExample.CompactHausdorff.compact_t2_scattered_firstCountable_countable : Countable X)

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
private abbrev «conditional_rule.connected-implies-open-components» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] ↦ (TopologyByExample.LocalHomotopy.components_of_connected : TopologyByExample.LocalHomotopy.OpenComponents (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.connected-sequentially-compact-orderable-fixed-points» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [SeqCompactSpace X] (h3 : ¬(Subsingleton X)) (h4 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ↦ (TopologyByExample.fixedPoint_of_linearlyOrderable h3 h4 : TopologyByExample.FixedPointProperty X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.abelian-homeomorphism-group.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.abelian-homeomorphism-group.True» : TopologyByExample.AbelianHomeomorphismGroup X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.aleph-zero-space.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.aleph-zero-space.True» : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.alexandrov.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.alexandrov.True» : AlexandrovDiscrete X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.anticompact.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.anticompact.True» : TopologyByExample.AnticompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.arc-connected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.arc-connected.True» : TopologyByExample.InjectivelyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.artinian.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.artinian.True» : TopologyByExample.ArtinianSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.at-least-four-points.False» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.at-least-four-points.False» : ¬(4 ≤ Cardinal.mk X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.basically-disconnected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.basically-disconnected.True» : TopologyByExample.BasicallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.biconnected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.biconnected.True» : TopologyByExample.BiconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.c-space.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.c-space.True» : TopologyByExample.CSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.cardinality-less-than-c.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.cardinality-less-than-c.True» : Cardinal.mk X < Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.cech-complete.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.cech-complete.True» : TopologyByExample.CechCompleteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.cgwh.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.cgwh.True» : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.collectionwise-normal.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.collectionwise-normal.True» : TopologyByExample.CollectionwiseNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.completely-normal-hausdorff.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.completely-normal-hausdorff.True» : CompletelyNormalSpace X ∧ T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.completely-normal.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.completely-normal.True» : CompletelyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.connected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.connected.True» : PreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.continuum-space.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.continuum-space.True» : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.corson-compact.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.corson-compact.True» : TopologyByExample.CorsonCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.cosmic.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.cosmic.True» : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.countable-endomorphisms.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.countable-endomorphisms.True» : TopologyByExample.CountableEndomorphisms X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.countable-homeomorphism-group.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.countable-homeomorphism-group.True» : TopologyByExample.CountableHomeomorphismGroup X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.countable-sets-closed.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.countable-sets-closed.True» : TopologyByExample.CountableSetsClosed X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.countable.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.countable.True» : Countable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.countably-compact.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.countably-compact.True» : CountablyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.dieudonne-complete.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.dieudonne-complete.True» : TopologyByExample.DieudonneCompleteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.discrete.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.discrete.True» : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.door.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.door.True» : TopologyByExample.DoorSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.dyadic.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.dyadic.True» : TopologyByExample.DyadicSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.eberlein-compact.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.eberlein-compact.True» : TopologyByExample.EberleinCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.embedded-arc-connected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.embedded-arc-connected.True» : TopologyByExample.ArcConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.extremally-disconnected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.extremally-disconnected.True» : ExtremallyDisconnected X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.f-space.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.f-space.True» : TopologyByExample.FSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.finite-cantor-bendixson-rank.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.finite-cantor-bendixson-rank.True» : TopologyByExample.FiniteCantorBendixsonRankSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.finite-homeomorphism-group.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.finite-homeomorphism-group.True» : TopologyByExample.FiniteHomeomorphismGroup X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.finitely-generated-homology.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.finitely-generated-homology.True» : TopologyByExample.FinitelyGeneratedHomologySpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.finitely-many-open-sets.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.finitely-many-open-sets.True» : Finite (TopologicalSpace.Opens X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.finitely-many-orbits.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.finitely-many-orbits.True» : TopologyByExample.FinitelyManyOrbitsSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.frechet-urysohn.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.frechet-urysohn.True» : FrechetUrysohnSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.fully-normal.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.fully-normal.True» : TopologyByExample.FullyT4Space X ∧ T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.fully-t4.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.fully-t4.True» : TopologyByExample.FullyT4Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.functionally-hausdorff.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.functionally-hausdorff.True» : TopologyByExample.FunctionallyHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.gdelta-points.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.gdelta-points.True» : ∀ x : X, IsGδ ({x} : Set X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.has-cofinite-topology.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.has-cofinite-topology.True» : TopologyByExample.HasCofiniteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.has-nontrivial-convergent-sequence.False» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.has-nontrivial-convergent-sequence.False» : ¬(TopologyByExample.HasNontrivialConvergentSequence X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.hemicompact.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.hemicompact.True» : TopologyByExample.CompactTests.Hemicompact X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.hereditarily-collectionwise-normal.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.hereditarily-collectionwise-normal.True» : TopologyByExample.HereditarilyCollectionwiseNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.hereditarily-connected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.hereditarily-connected.True» : TopologyByExample.HereditarilyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.hereditarily-realcompact.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.hereditarily-realcompact.True» : TopologyByExample.HereditarilyRealcompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.hereditarily-separable.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.hereditarily-separable.True» : TopologyByExample.HereditarilySeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.hyperconnected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.hyperconnected.True» : PreirreducibleSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.k-omega-1-space.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.k-omega-1-space.True» : TopologyByExample.CompactTests.KOmega false X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.k-omega-3-space.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.k-omega-3-space.True» : TopologyByExample.CompactTests.KOmega true X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.k2-hausdorff.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.k2-hausdorff.True» : TopologyByExample.CompactTests.KTwoHausdorff X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.lindelof.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.lindelof.True» : LindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.locally-arc-connected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.locally-arc-connected.True» : TopologyByExample.LocallyInjectivelyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.locally-connected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.locally-connected.True» : LocallyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.locally-countable.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.locally-countable.True» : TopologyByExample.LocallyCountableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.locally-embedded-arc-connected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.locally-embedded-arc-connected.True» : TopologyByExample.LocallyArcConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.locally-finite.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.locally-finite.True» : TopologyByExample.LocallyFiniteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.locally-hausdorff.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.locally-hausdorff.True» : TopologyByExample.LocallyHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.locally-path-connected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.locally-path-connected.True» : LocallyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.locally-pseudometrizable.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.locally-pseudometrizable.True» : TopologyByExample.LocallyPseudoMetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.markov-rothberger.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.markov-rothberger.True» : TopologyByExample.CoverGames.Wins .point .one .current X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.noetherian.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.noetherian.True» : TopologicalSpace.NoetherianSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.normal-hausdorff.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.normal-hausdorff.True» : NormalSpace X ∧ T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.normal.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.normal.True» : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.open-components.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.open-components.True» : TopologyByExample.LocalHomotopy.OpenComponents (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.open-orbits.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.open-orbits.True» : TopologyByExample.OpenOrbitsSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.open-path-components.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.open-path-components.True» : TopologyByExample.LocalHomotopy.OpenPathComponents (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.p-space.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.p-space.True» : TopologyByExample.PSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.partition-topology.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.partition-topology.True» : TopologyByExample.PartitionTopologySpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.perfectly-normal-t1.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.perfectly-normal-t1.True» : PerfectlyNormalSpace X ∧ T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.perfectly-normal.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.perfectly-normal.True» : PerfectlyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.proximal.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.proximal.True» : TopologyByExample.ProximalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.pseudocompact.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.pseudocompact.True» : TopologyByExample.PseudocompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.pseudometrizable.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.pseudometrizable.True» : TopologicalSpace.PseudoMetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.r0.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.r0.True» : R0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.realcompact.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.realcompact.True» : TopologyByExample.RealcompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.rothberger.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.rothberger.True» : TopologyByExample.CoverGames.Wins .point .one .sequence X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.scattered.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.scattered.True» : TopologyByExample.ScatteredSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.second-countable.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.second-countable.True» : SecondCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.sequential.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.sequential.True» : SequentialSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.sequentially-compact.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.sequentially-compact.True» : SeqCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.sequentially-discrete.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.sequentially-discrete.True» : TopologyByExample.SequentiallyDiscreteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.shrinking.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.shrinking.True» : TopologyByExample.ShrinkingSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.sigma-connected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.sigma-connected.True» : TopologyByExample.RadialMore.SigmaConnected X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.stone-space.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.stone-space.True» : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.strategically-rothberger.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.strategically-rothberger.True» : TopologyByExample.CoverGames.Wins .point .one .history X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.strongly-2-homogeneous.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.strongly-2-homogeneous.True» : TopologyByExample.StronglyTwoHomogeneousSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.strongly-connected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.strongly-connected.True» : TopologyByExample.StronglyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.t1.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.t1.True» : T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.totally-disconnected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.totally-disconnected.True» : TotallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.totally-path-disconnected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.totally-path-disconnected.True» : TopologyByExample.TotallyPathDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.totally-separated.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.totally-separated.True» : TotallySeparatedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.ultraconnected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.ultraconnected.True» : TopologyByExample.UltraconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.ultrametrizable.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.ultrametrizable.True» : TopologyByExample.UltrametrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.ultraparacompact.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.ultraparacompact.True» : TopologyByExample.UltraparacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.unique-path-class.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.unique-path-class.True» : IsEmpty X ∨ SimplyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.uniquely-homogeneous.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.uniquely-homogeneous.True» : TopologyByExample.UniquelyHomogeneousSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.weakly-infinite-dimensional.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.weakly-infinite-dimensional.True» : TopologyByExample.WeaklyInfiniteDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.zero-dimensional.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.zero-dimensional.True» : ZeroDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.zero-set-f-space.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.zero-set-f-space.True» : TopologyByExample.ZeroSetFSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.continuum-space-implies-connected» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ↦ (TopologyByExample.PropertyCombinations.ContinuumSpace.toConnected h1 : PreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.contractible-implies-weakly-contractible» :=
  fun (X : Type _) [TopologicalSpace X] [ContractibleSpace X] ↦ (TopologyByExample.LocalHomotopy.weakContractible_of_contractible : TopologyByExample.LocalHomotopy.WeakContractible (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.corson-compact-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] ↦ (TopologyByExample.CompactHausdorff.corsonCompact_compact : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.corson-compact-implies-frechet-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] ↦ (TopologyByExample.CompactHausdorff.corsonCompact_frechetUrysohn : FrechetUrysohnSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.corson-compact-implies-proximal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] ↦ (TopologyByExample.PointGames.corson_proximal : TopologyByExample.ProximalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.corson-compact-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] ↦ (TopologyByExample.CompactHausdorff.corsonCompact_t2 : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-markov-rothberger» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-weight-at-most-c» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.countable_weightAtMostContinuum : TopologyByExample.WeightAtMostContinuum X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-infinite-implies-countably-infinite» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] (h2 : ¬(Finite X)) ↦ (TopologyByExample.cardinalityAleph0_of_countable_not_finite h2 : Cardinal.mk X = Cardinal.aleph0)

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
private abbrev «conditional_rule.countable-pi-weight-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] ↦ (TopologyByExample.CountablePiWeight.separable : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-compact» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.compactSpace_pi_nat_iff : (CompactSpace (ℕ → X)) ↔ (CompactSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-compact-open-basis» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (⟨fun h ↦ (TopologyByExample.prespectralSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.prespectralSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.prespectralSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩ : ((PrespectralSpace (ℕ → X)) → (PrespectralSpace X)) ∧ ((PrespectralSpace (ℕ → X)) → (CompactSpace X)) ∧ ((PrespectralSpace X) → (CompactSpace X) → (PrespectralSpace (ℕ → X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-completely-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.isCompletelyMetrizableSpace_pi_nat_iff : (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace X))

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
private abbrev «conditional_rule.countable-power-discrete» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (⟨TopologyByExample.discreteTopology_pi_nat_iff.1, TopologyByExample.discreteTopology_pi_nat_iff.2⟩ : ((DiscreteTopology (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (DiscreteTopology (ℕ → X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-discrete-ultrametrizable» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (fun h ↦ let _ := h; TopologyByExample.ultrametrizable_nat_power : ((DiscreteTopology X) → (TopologyByExample.UltrametrizableSpace (ℕ → X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-dyadic» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] ↦ (TopologyByExample.CompactHausdorff.countablePower_dyadic : TopologyByExample.DyadicSpace (ℕ → X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-eberlein-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] ↦ (TopologyByExample.CompactHausdorff.countablePower_eberleinCompact : TopologyByExample.EberleinCompactSpace (ℕ → X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-homogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] ↦ (TopologyByExample.PolishSpaces.piNat_homogeneous : TopologyByExample.HomogeneousSpace (ℕ → X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-indiscrete» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (⟨TopologyByExample.indiscrete_countablePower, TopologyByExample.indiscrete_of_pSpace_countablePower, TopologyByExample.indiscrete_of_noetherian_countablePower⟩ : ((IndiscreteTopology X) → (IndiscreteTopology (ℕ → X))) ∧ ((TopologyByExample.PSpace (ℕ → X)) → (IndiscreteTopology X)) ∧ ((TopologicalSpace.NoetherianSpace (ℕ → X)) → (IndiscreteTopology X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-locally-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (⟨fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩ : ((LocallyPathConnectedSpace (ℕ → X)) → (LocallyPathConnectedSpace X)) ∧ ((LocallyPathConnectedSpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((LocallyPathConnectedSpace X) → (TopologyByExample.PathPreconnectedSpace X) → (LocallyPathConnectedSpace (ℕ → X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.metrizableSpace_pi_nat_iff : (TopologicalSpace.MetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.MetrizableSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.pathPreconnectedSpace_pi_nat_iff : (TopologyByExample.PathPreconnectedSpace (ℕ → X)) ↔ (TopologyByExample.PathPreconnectedSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-regular» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.regularSpace_pi_nat_iff : (RegularSpace (ℕ → X)) ↔ (RegularSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-scott» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (⟨TopologyByExample.scott_of_countablePower, TopologyByExample.ultraconnected_of_scott_countablePower, TopologyByExample.scott_countablePower_of_firstCountable_cSpace⟩ : ((TopologyByExample.ScottTopologySpace (ℕ → X)) → (TopologyByExample.ScottTopologySpace X)) ∧ ((TopologyByExample.ScottTopologySpace (ℕ → X)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.ScottTopologySpace X) → (FirstCountableTopology X) → (TopologyByExample.CSpace X) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.ScottTopologySpace (ℕ → X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.secondCountableTopology_pi_nat_iff : (SecondCountableTopology (ℕ → X)) ↔ (SecondCountableTopology X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-separable» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.separableSpace_pi_nat_iff : (TopologicalSpace.SeparableSpace (ℕ → X)) ↔ (TopologicalSpace.SeparableSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-sequentially-compact» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.seqCompactSpace_pi_nat_iff : (SeqCompactSpace (ℕ → X)) ↔ (SeqCompactSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-sigma-compact» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (⟨TopologyByExample.sigmaCompactSpace_pi_nat_iff.1, TopologyByExample.sigmaCompactSpace_pi_nat_iff.2⟩ : ((SigmaCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (SigmaCompactSpace (ℕ → X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-sigma-locally-finite-base» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.CorePowerTransfers.sigmaLocallyFiniteBase_pi_nat_iff : (TopologyByExample.SigmaLocallyFiniteBase (ℕ → X)) ↔ (TopologyByExample.SigmaLocallyFiniteBase X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-t1» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.t1Space_pi_nat_iff : (T1Space (ℕ → X)) ↔ (T1Space X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-t2» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.t2Space_pi_nat_iff : (T2Space (ℕ → X)) ↔ (T2Space X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-totally-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.totallyDisconnectedSpace_pi_nat_iff : (TotallyDisconnectedSpace (ℕ → X)) ↔ (TotallyDisconnectedSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-totally-path-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.totallyPathDisconnectedSpace_pi_nat_iff : (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → X)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-totally-separated» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.totallySeparatedSpace_pi_nat_iff : (TotallySeparatedSpace (ℕ → X)) ↔ (TotallySeparatedSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-weakly-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (⟨TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff.1, TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff.2⟩ : ((WeaklyLocallyCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (WeaklyLocallyCompactSpace (ℕ → X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.zeroDimensionalSpace_pi_nat_iff : (ZeroDimensionalSpace (ℕ → X)) ↔ (ZeroDimensionalSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-scott-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.ScottTopologySpace X] ↦ (TopologyByExample.ScottCompleteLattice.sequential_of_countable_scott : SequentialSpace X)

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
private abbrev «conditional_rule.cw-complex-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] ↦ (TopologyByExample.CWComplexes.cw_t2 : T2Space X)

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
private abbrev «conditional_rule.discrete-finite-implies-has-cofinite-topology» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [Finite X] ↦ (TopologyByExample.HasCofiniteTopology.of_finite_discrete : TopologyByExample.HasCofiniteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-completely-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-countable-dense-homogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete : TopologyByExample.CountableDenseHomogeneousSpace X)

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
private abbrev «conditional_rule.discrete-implies-sigma-locally-finite-base» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : TopologyByExample.SigmaLocallyFiniteBase X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-strongly-2-homogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.HomeoGroups.discrete_stronglyTwoHomogeneous : TopologyByExample.StronglyTwoHomogeneousSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-weakly-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : WeaklyLocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : ZeroDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-indiscrete-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [IndiscreteTopology X] ↦ (subsingleton_iff_discrete_and_indiscrete.2 ⟨inferInstance, inferInstance⟩ : Subsingleton X)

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
private abbrev «conditional_rule.embedded-arc-connected-implies-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] ↦ (TopologyByExample.EmbeddedArcs.arc : TopologyByExample.InjectivelyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] ↦ (TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected : TopologyByExample.SequentiallyDiscreteSpace X)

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
private abbrev «conditional_rule.finite-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (inferInstance : SecondCountableTopology X)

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
private abbrev «conditional_rule.frechet-urysohn-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [FrechetUrysohnSpace X] ↦ (inferInstance : SequentialSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.functionally-hausdorff-implies-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] ↦ (inferInstance : T25Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.has-cofinite-topology-implies-t1» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] ↦ (TopologyByExample.HasCofiniteTopology.t1 : T1Space X)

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
private abbrev «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» :=
  fun (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] ↦ (TopologyByExample.countableChainCondition_of_hereditarilyLindelofSpace : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-paracompact-implies-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] ↦ (TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact : ParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.homogeneous-has-isolated-point-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasIsolatedPoint X] ↦ (TopologyByExample.PolishSpaces.homogeneous_hasIsolatedPoint_discrete : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.homogeneous-scattered-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.PolishSpaces.homogeneous_scattered_discrete : DiscreteTopology X)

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
private abbrev «conditional_rule.indiscrete-implies-noetherian» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (TopologyByExample.indiscrete_noetherianSpace : TopologicalSpace.NoetherianSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.isolated-point-implies-second-category» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HasIsolatedPoint X] ↦ (TopologyByExample.not_isMeagre_univ_of_hasIsolatedPoint : ¬ IsMeagre (Set.univ : Set X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] ↦ (TopologyByExample.CompactTests.omega_strong h1 : TopologyByExample.CompactTests.KOmega true X)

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
private abbrev «conditional_rule.lindelof-implies-weakly-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [LindelofSpace X] ↦ (TopologyByExample.WeaklyLindelofSpace.of_lindelof : TopologyByExample.WeaklyLindelofSpace X)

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
private abbrev «conditional_rule.locally-arc-connected-scattered-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_scatteredSpace : DiscreteTopology X)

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
private abbrev «conditional_rule.locally-contractible-implies-locally-simply-connected» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) ↦ (TopologyByExample.LocalHomotopy.simple_of_local h1 : TopologyByExample.LocalHomotopy.LocalSimple (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-countable-lindelof-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [LindelofSpace X] ↦ (TopologyByExample.LocallyCountableSpace.countable : Countable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-embedded-arc-connected-implies-locally-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] ↦ (TopologyByExample.EmbeddedArcs.local_arc : TopologyByExample.LocallyInjectivelyPathConnectedSpace X)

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
private abbrev «conditional_rule.locally-n-euclidean-half-space-t2-second-countable-implies-topological-manifold-with-boundary» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [T2Space X] [SecondCountableTopology X] ↦ (TopologyByExample.LocalModels.manifold h1 : TopologyByExample.LocalModels.Manifold true X)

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
private abbrev «conditional_rule.metacompact-implies-meta-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] ↦ (TopologyByExample.meta_of_metacompact : TopologyByExample.MetaLindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metrizable-implies-developable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable X)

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
private abbrev «conditional_rule.noetherian-implies-compact-open-basis» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] ↦ (inferInstance : PrespectralSpace X)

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
private abbrev «conditional_rule.omega-menger-implies-omega-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) ↦ (TopologyByExample.CoverGames.Wins.countable h1 : TopologyByExample.CoverGames.CountableSubcover .omega X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-compact» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (inferInstance : ((CompactSpace (OnePoint X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-scattered» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.scatteredSpace_onePoint_iff : (TopologyByExample.ScatteredSpace (OnePoint X)) ↔ (TopologyByExample.ScatteredSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-t1» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.t1Space_onePoint_iff : (T1Space (OnePoint X)) ↔ (T1Space X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-t2» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (⟨fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).1, fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.t2Space_onePoint_iff.2 ⟨h₁, h₂⟩⟩ : ((T2Space (OnePoint X)) → (T2Space X)) ∧ ((T2Space (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (T2Space (OnePoint X))))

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
private abbrev «conditional_rule.perfectly-normal-implies-gdelta-space» :=
  fun (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] ↦ (TopologyByExample.GDeltaSpace.of_perfectlyNormal : TopologyByExample.GDeltaSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.perfectly-normal-t1-implies-perfectly-normal» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : PerfectlyNormalSpace X ∧ T1Space X) ↦ (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.toPerfectlyNormal h1 : PerfectlyNormalSpace X)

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
private abbrev «conditional_rule.product-hereditarily-realcompact-factors» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (⟨fun h ↦ (@TopologyByExample.hereditaryRealcompact_factors X Y _ _ _ _ h).1, fun h ↦ (@TopologyByExample.hereditaryRealcompact_factors X Y _ _ _ _ h).2⟩ : ((TopologyByExample.HereditarilyRealcompactSpace (X × Y)) → (TopologyByExample.HereditarilyRealcompactSpace X)) ∧ ((TopologyByExample.HereditarilyRealcompactSpace (X × Y)) → (TopologyByExample.HereditarilyRealcompactSpace Y)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-line-and-half-line-charts» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.LocalModels.prod_half : ((TopologyByExample.LocalModels.Charts X ℝ) → (TopologyByExample.LocalModels.Charts Y (Set.Ici (0 : ℝ))) → (TopologyByExample.LocalModels.Fixed true (X × Y))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-pseudocompact-first-factor» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] ↦ (fun _ ↦ TopologyByExample.pseudocompactSpace_of_prod_left (Y := Y) : ((TopologyByExample.PseudocompactSpace (X × Y)) → (TopologyByExample.PseudocompactSpace X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-second-countable» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [SecondCountableTopology X] [SecondCountableTopology Y] ↦ (inferInstance : SecondCountableTopology (X × Y))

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
private abbrev «conditional_rule.product-totally-disconnected» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.totallyDisconnectedSpace_prod_iff : (TotallyDisconnectedSpace (X × Y)) ↔ (TotallyDisconnectedSpace X) ∧ (TotallyDisconnectedSpace Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-totally-disconnected.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TotallyDisconnectedSpace X] [TotallyDisconnectedSpace Y] ↦ (inferInstance : TotallyDisconnectedSpace (X × Y))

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
private abbrev «conditional_rule.regular-hausdorff-sigma-locally-finite-network-implies-sigma-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.SigmaLocallyFiniteNetwork X] ↦ (TopologyByExample.Networks.Sigma.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-implies-r0» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] ↦ (TopologyByExample.r0Space_of_regularSpace : R0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.rigid-implies-finite-homeomorphism-group» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RigidSpace X] ↦ (TopologyByExample.HomeoGroups.rigid_finiteHomeomorphismGroup : TopologyByExample.FiniteHomeomorphismGroup X)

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
private abbrev «conditional_rule.second-countable-implies-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (inferInstance : LindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (inferInstance : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-implies-weight-at-most-c» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (TopologyByExample.CompactHausdorff.secondCountable_weightAtMostContinuum : TopologyByExample.WeightAtMostContinuum X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.semimetrizable-implies-symmetrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] ↦ (TopologyByExample.Develop.symm : TopologyByExample.Develop.Symmetrizable X)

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
private abbrev «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» :=
  fun (X : Type _) [TopologicalSpace X] [SeqCompactSpace X] (h2 : ¬(Finite X)) ↦ (TopologyByExample.CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence h2 : TopologyByExample.HasNontrivialConvergentSequence X)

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
private abbrev «conditional_rule.simply-connected-implies-weakly-locally-simply-connected» :=
  fun (X : Type _) [TopologicalSpace X] [SimplyConnectedSpace X] ↦ (TopologyByExample.LocalHomotopy.weak_of_simple : TopologyByExample.LocalHomotopy.WeakLocalSimple (X))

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
private abbrev «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(PreconnectedSpace X)) ↦ (TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_not_connected_totallySeparated h2 : TotallySeparatedSpace X)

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
private abbrev «conditional_rule.submetrizable-implies-functionally-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] ↦ (TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace : TopologyByExample.FunctionallyHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.subsingleton-h-space-implies-contractible» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.AdmitsHSpaceStructure X] ↦ (TopologyByExample.CWComplexes.subsingleton_admitsHSpaceStructure_contractible : ContractibleSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.subsingleton-hfpp-implies-admits-group» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.HomeomorphismFixedPointProperty X] ↦ (TopologyByExample.HomeoGroups.subsingleton_hfpp_admitsGroup : TopologyByExample.AdmitsTopologicalGroupStructure X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.subsingleton-not-contractible-implies-euler-characteristic-zero» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] (h2 : ¬(ContractibleSpace X)) ↦ (TopologyByExample.CWComplexes.subsingleton_not_contractible_eulerCharacteristicZero h2 : TopologyByExample.EulerCharacteristicZeroSpace X)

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
private abbrev «conditional_rule.toronto-almost-discrete-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] [TopologyByExample.AlmostDiscreteSpace X] ↦ (TopologyByExample.TorontoSpace.finite_of_almostDiscrete : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-disconnected-implies-countable-dispersion-set» :=
  fun (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] ↦ (inferInstance : TopologyByExample.HasCountableDispersionSet X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-disconnected-implies-totally-path-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] ↦ (inferInstance : TopologyByExample.TotallyPathDisconnectedSpace X)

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
private abbrev «conditional_rule.ultraconnected-closed-point-implies-h-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] ↦ (TopologyByExample.ultraconnected_hasClosedPoint_admitsHSpace : TopologyByExample.AdmitsHSpaceStructure X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.ultraconnected-implies-limit-point-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] ↦ (TopologyByExample.limitPointCompact_of_ultraconnectedSpace : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.ultraconnected-implies-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] ↦ (inferInstance : TopologyByExample.PathPreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.ultraconnected-implies-strongly-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] ↦ (inferInstance : TopologyByExample.StronglyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.ultrametrizable-implies-ultranormal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltrametrizableSpace X] ↦ (TopologyByExample.ultranormal_of_ultrametrizable : TopologyByExample.UltranormalSpace X)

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
private abbrev «conditional_rule.urysohn-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [T25Space X] ↦ (inferInstance : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.w-space-implies-frechet-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.WSpace X] ↦ (TopologyByExample.WSpace.frechet : FrechetUrysohnSpace X)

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
private abbrev «conditional_rule.well-based-countable-tightness-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialMore.WellBased X] [TopologyByExample.CountablyTightSpace X] ↦ (TopologyByExample.RadialMore.tight : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» :=
  fun (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] ↦ (TopologyByExample.ultra_of_zero_lindelof : TopologyByExample.UltraparacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.zero-dimensional-t0-implies-totally-separated» :=
  fun (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] ↦ (inferInstance : TotallySeparatedSpace X)


private theorem propLogic0 (P1 P2 : Prop) : (P2) → ((P2) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic1 (P1 P2 : Prop) : (P1) → ((P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic2 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (¬(P1)) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic3 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic4 (P1 P2 : Prop) : (¬(P2)) → ((P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic5 (P1 P2 : Prop) : (P2) → ((P2) → (¬(P1))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic6 (P1 P2 P3 : Prop) : (P2) → (P1) → ((((P3) → (P2)) ∧ ((P3) → (P1)) ∧ ((P2) → (P1) → (P3)))) → (P3) := by
  classical
  tauto

private theorem propLogic7 (P1 P2 : Prop) : (P1) → (((P2) ↔ (P1))) → (P2) := by
  classical
  tauto

private theorem propLogic8 (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic9 (P1 P2 P3 : Prop) : (P3) → (P2) → ((P3) → (P2) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic10 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic11 (P1 P2 : Prop) : (¬(P2)) → ((((P1) → (P2)) ∧ ((P2) → (P1)))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic12 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic13 (P1 P2 : Prop) : (¬(P1)) → ((P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic14 (P1 P2 P3 : Prop) : (¬(P3)) → ((((P2) → (P1)) ∧ ((P2) → (P3)) ∧ ((P1) → (P3) → (P2)))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic15 (P1 P2 : Prop) : (P1) → ((((P1) → (P2)))) → (P2) := by
  classical
  tauto

private theorem propLogic16 (P1 P2 P3 : Prop) : (P1) → (P2) → ((P1) → (P2) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic17 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (P2) → ((P1) → (P3) → (P2) → (P4)) → (P4) := by
  classical
  tauto

private theorem propLogic18 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (P4) → ((P1) → (P3) → (P4) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic19 (P1 P2 : Prop) : (P1) → ((((P2) → (P1)) ∧ ((P1) → (P2)))) → (P2) := by
  classical
  tauto

private theorem propLogic20 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (¬(P1)) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic21 (P1 P2 : Prop) : (¬(P1)) → (((P2) ↔ (P1))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic22 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic23 (P1 P2 P3 P4 : Prop) : (¬(P1)) → ((((P1) → (P2)) ∧ ((P4) → (P1)) ∧ ((P3) → (P1)))) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic24 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic25 (P1 P2 P3 P4 P5 : Prop) : (¬(P5)) → ((((P4) → (P3)) ∧ ((P4) → (P5)) ∧ ((P3) → (P2) → (P1) → (P5) → (P4)))) → (¬(P4)) := by
  classical
  tauto

private theorem propLogic26 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic27 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P4) → (¬(P5)) → (P3) → ((P1) → (P4) → (¬(P5)) → (P3) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic28 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic29 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic30 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P5) → (P4) → (¬(P2)) → ((P1) → (P5) → (P4) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic31 (P1 P2 : Prop) : (P1) → ((P1) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic32 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic33 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (¬(P4)) → ((P2) → (P3) → (P1) → (P4)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic34 (P1 P2 P3 : Prop) : (P2) → (P3) → ((P2) → (P3) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic35 (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic36 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (¬(P3)) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic37 (P1 P2 P3 : Prop) : (¬(P1)) → (((P3) ↔ (P2) ∧ (P1))) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic38 (P1 P2 P3 : Prop) : (P3) → (P1) → ((((P3) → (P1) → (P2)))) → (P2) := by
  classical
  tauto

private theorem propLogic39 (P1 P2 : Prop) : (¬(P1)) → ((((P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic40 (P1 P2 P3 : Prop) : (¬(P1)) → ((((P2) → (P1)) ∧ ((P2) → (P3)))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic41 (P1 : Prop) : ((((P1)))) → (P1) := by
  classical
  tauto

private theorem propLogic42 (P1 P2 P3 : Prop) : (P2) → (P3) → ((((P1) → (P2)) ∧ ((P1) → (P3)) ∧ ((P2) → (P3) → (P1)))) → (P1) := by
  classical
  tauto

private theorem propLogic43 (P1 P2 : Prop) : (P2) → (((P1) ↔ (P2))) → (P1) := by
  classical
  tauto



private theorem fact0 : Subsingleton Empty := inferInstance

private theorem fact1 : TopologyByExample.AbelianHomeomorphismGroup Empty := by
  have h2 : (Subsingleton Empty) → (TopologyByExample.AbelianHomeomorphismGroup Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.abelian-homeomorphism-group.True» (X := X) : TopologyByExample.AbelianHomeomorphismGroup Empty)
  have h1 : TopologyByExample.AbelianHomeomorphismGroup Empty := propLogic0 (TopologyByExample.AbelianHomeomorphismGroup Empty) (Subsingleton Empty) fact0 h2
  exact h1

private theorem fact2 : TopologyByExample.StronglyTwoHomogeneousSpace Empty := by
  have h4 : (Subsingleton Empty) → (TopologyByExample.StronglyTwoHomogeneousSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.strongly-2-homogeneous.True» (X := X) : TopologyByExample.StronglyTwoHomogeneousSpace Empty)
  have h3 : TopologyByExample.StronglyTwoHomogeneousSpace Empty := propLogic0 (TopologyByExample.StronglyTwoHomogeneousSpace Empty) (Subsingleton Empty) fact0 h4
  exact h3

private theorem fact3 : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableKNetwork Empty := by
  have h6 : (Subsingleton Empty) → ((RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableKNetwork Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.aleph-zero-space.True» (X := X) : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableKNetwork Empty)
  have h5 : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableKNetwork Empty := propLogic0 ((RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableKNetwork Empty) (Subsingleton Empty) fact0 h6
  exact h5

private theorem fact4 : TopologyByExample.ScatteredSpace Empty := by
  have h8 : (Subsingleton Empty) → (TopologyByExample.ScatteredSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.scattered.True» (X := X) : TopologyByExample.ScatteredSpace Empty)
  have h7 : TopologyByExample.ScatteredSpace Empty := propLogic0 (TopologyByExample.ScatteredSpace Empty) (Subsingleton Empty) fact0 h8
  exact h7

private theorem fact5 : AlexandrovDiscrete Empty := by
  have h10 : (Subsingleton Empty) → (AlexandrovDiscrete Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.alexandrov.True» (X := X) : AlexandrovDiscrete Empty)
  have h9 : AlexandrovDiscrete Empty := propLogic0 (AlexandrovDiscrete Empty) (Subsingleton Empty) fact0 h10
  exact h9

private theorem fact6 : TopologyByExample.DieudonneCompleteSpace Empty := by
  have h12 : (Subsingleton Empty) → (TopologyByExample.DieudonneCompleteSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.dieudonne-complete.True» (X := X) : TopologyByExample.DieudonneCompleteSpace Empty)
  have h11 : TopologyByExample.DieudonneCompleteSpace Empty := propLogic0 (TopologyByExample.DieudonneCompleteSpace Empty) (Subsingleton Empty) fact0 h12
  exact h11

private theorem fact7 : SecondCountableTopology Empty := by
  have h14 : (Subsingleton Empty) → (SecondCountableTopology Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.second-countable.True» (X := X) : SecondCountableTopology Empty)
  have h13 : SecondCountableTopology Empty := propLogic0 (SecondCountableTopology Empty) (Subsingleton Empty) fact0 h14
  exact h13

private theorem fact8 : TopologyByExample.AnticompactSpace Empty := by
  have h16 : (Subsingleton Empty) → (TopologyByExample.AnticompactSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.anticompact.True» (X := X) : TopologyByExample.AnticompactSpace Empty)
  have h15 : TopologyByExample.AnticompactSpace Empty := propLogic0 (TopologyByExample.AnticompactSpace Empty) (Subsingleton Empty) fact0 h16
  exact h15

private theorem fact9 : ∀ x : Empty, IsGδ ({x} : Set Empty) := by
  have h18 : (Subsingleton Empty) → (∀ x : Empty, IsGδ ({x} : Set Empty)) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.gdelta-points.True» (X := X) : ∀ x : Empty, IsGδ ({x} : Set Empty))
  have h17 : ∀ x : Empty, IsGδ ({x} : Set Empty) := propLogic0 (∀ x : Empty, IsGδ ({x} : Set Empty)) (Subsingleton Empty) fact0 h18
  exact h17

private theorem fact10 : TopologyByExample.CompactTests.KOmega false Empty := by
  have h20 : (Subsingleton Empty) → (TopologyByExample.CompactTests.KOmega false Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.k-omega-1-space.True» (X := X) : TopologyByExample.CompactTests.KOmega false Empty)
  have h19 : TopologyByExample.CompactTests.KOmega false Empty := propLogic0 (TopologyByExample.CompactTests.KOmega false Empty) (Subsingleton Empty) fact0 h20
  exact h19

private theorem fact11 : Countable Empty := by
  have h22 : (Subsingleton Empty) → (Countable Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.countable.True» (X := X) : Countable Empty)
  have h21 : Countable Empty := propLogic0 (Countable Empty) (Subsingleton Empty) fact0 h22
  exact h21

private theorem fact12 : TopologyByExample.CompactTests.KTwoHausdorff Empty := by
  have h24 : (Subsingleton Empty) → (TopologyByExample.CompactTests.KTwoHausdorff Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.k2-hausdorff.True» (X := X) : TopologyByExample.CompactTests.KTwoHausdorff Empty)
  have h23 : TopologyByExample.CompactTests.KTwoHausdorff Empty := propLogic0 (TopologyByExample.CompactTests.KTwoHausdorff Empty) (Subsingleton Empty) fact0 h24
  exact h23

private theorem fact13 : TopologyByExample.LocallyHausdorffSpace Empty := by
  have h26 : (Subsingleton Empty) → (TopologyByExample.LocallyHausdorffSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.locally-hausdorff.True» (X := X) : TopologyByExample.LocallyHausdorffSpace Empty)
  have h25 : TopologyByExample.LocallyHausdorffSpace Empty := propLogic0 (TopologyByExample.LocallyHausdorffSpace Empty) (Subsingleton Empty) fact0 h26
  exact h25

private theorem fact14 : TopologyByExample.LocallyPseudoMetrizableSpace Empty := by
  have h28 : (Subsingleton Empty) → (TopologyByExample.LocallyPseudoMetrizableSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.locally-pseudometrizable.True» (X := X) : TopologyByExample.LocallyPseudoMetrizableSpace Empty)
  have h27 : TopologyByExample.LocallyPseudoMetrizableSpace Empty := propLogic0 (TopologyByExample.LocallyPseudoMetrizableSpace Empty) (Subsingleton Empty) fact0 h28
  exact h27

private theorem fact15 : TopologyByExample.CompactTests.Hemicompact Empty := by
  have h30 : (Subsingleton Empty) → (TopologyByExample.CompactTests.Hemicompact Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.hemicompact.True» (X := X) : TopologyByExample.CompactTests.Hemicompact Empty)
  have h29 : TopologyByExample.CompactTests.Hemicompact Empty := propLogic0 (TopologyByExample.CompactTests.Hemicompact Empty) (Subsingleton Empty) fact0 h30
  exact h29

private theorem fact16 : TopologyByExample.SequentiallyDiscreteSpace Empty := by
  have h32 : (Subsingleton Empty) → (TopologyByExample.SequentiallyDiscreteSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.sequentially-discrete.True» (X := X) : TopologyByExample.SequentiallyDiscreteSpace Empty)
  have h31 : TopologyByExample.SequentiallyDiscreteSpace Empty := propLogic0 (TopologyByExample.SequentiallyDiscreteSpace Empty) (Subsingleton Empty) fact0 h32
  exact h31

private theorem fact17 : TopologyByExample.InjectivelyPathConnectedSpace Empty := by
  have h34 : (Subsingleton Empty) → (TopologyByExample.InjectivelyPathConnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.arc-connected.True» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace Empty)
  have h33 : TopologyByExample.InjectivelyPathConnectedSpace Empty := propLogic0 (TopologyByExample.InjectivelyPathConnectedSpace Empty) (Subsingleton Empty) fact0 h34
  exact h33

private theorem fact18 : TopologyByExample.CountableSetsClosed Empty := by
  have h36 : (Subsingleton Empty) → (TopologyByExample.CountableSetsClosed Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.countable-sets-closed.True» (X := X) : TopologyByExample.CountableSetsClosed Empty)
  have h35 : TopologyByExample.CountableSetsClosed Empty := propLogic0 (TopologyByExample.CountableSetsClosed Empty) (Subsingleton Empty) fact0 h36
  exact h35

private theorem fact19 : ZeroDimensionalSpace Empty := by
  have h38 : (Subsingleton Empty) → (ZeroDimensionalSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.zero-dimensional.True» (X := X) : ZeroDimensionalSpace Empty)
  have h37 : ZeroDimensionalSpace Empty := propLogic1 (Subsingleton Empty) (ZeroDimensionalSpace Empty) fact0 h38
  exact h37

private theorem fact20 : TopologyByExample.ArtinianSpace Empty := by
  have h40 : (Subsingleton Empty) → (TopologyByExample.ArtinianSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.artinian.True» (X := X) : TopologyByExample.ArtinianSpace Empty)
  have h39 : TopologyByExample.ArtinianSpace Empty := propLogic0 (TopologyByExample.ArtinianSpace Empty) (Subsingleton Empty) fact0 h40
  exact h39

private theorem fact21 : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := by
  have h42 : (Subsingleton Empty) → (TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.hereditarily-collectionwise-normal.True» (X := X) : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty)
  have h41 : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := propLogic0 (TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty) (Subsingleton Empty) fact0 h42
  exact h41

private theorem fact22 : TopologyByExample.BasicallyDisconnectedSpace Empty := by
  have h44 : (Subsingleton Empty) → (TopologyByExample.BasicallyDisconnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.basically-disconnected.True» (X := X) : TopologyByExample.BasicallyDisconnectedSpace Empty)
  have h43 : TopologyByExample.BasicallyDisconnectedSpace Empty := propLogic0 (TopologyByExample.BasicallyDisconnectedSpace Empty) (Subsingleton Empty) fact0 h44
  exact h43

private theorem fact23 : CompletelyNormalSpace Empty ∧ T2Space Empty := by
  have h46 : (Subsingleton Empty) → (CompletelyNormalSpace Empty ∧ T2Space Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.completely-normal-hausdorff.True» (X := X) : CompletelyNormalSpace Empty ∧ T2Space Empty)
  have h45 : CompletelyNormalSpace Empty ∧ T2Space Empty := propLogic0 (CompletelyNormalSpace Empty ∧ T2Space Empty) (Subsingleton Empty) fact0 h46
  exact h45

private theorem fact24 : CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty := by
  have h48 : (Subsingleton Empty) → (CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.continuum-space.True» (X := X) : CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty)
  have h47 : CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty := propLogic0 (CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty) (Subsingleton Empty) fact0 h48
  exact h47

private theorem fact25 : TopologyByExample.FullyT4Space Empty ∧ T1Space Empty := by
  have h50 : (Subsingleton Empty) → (TopologyByExample.FullyT4Space Empty ∧ T1Space Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.fully-normal.True» (X := X) : TopologyByExample.FullyT4Space Empty ∧ T1Space Empty)
  have h49 : TopologyByExample.FullyT4Space Empty ∧ T1Space Empty := propLogic0 (TopologyByExample.FullyT4Space Empty ∧ T1Space Empty) (Subsingleton Empty) fact0 h50
  exact h49

private theorem fact26 : TopologyByExample.HereditarilyRealcompactSpace Empty := by
  have h52 : (Subsingleton Empty) → (TopologyByExample.HereditarilyRealcompactSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.hereditarily-realcompact.True» (X := X) : TopologyByExample.HereditarilyRealcompactSpace Empty)
  have h51 : TopologyByExample.HereditarilyRealcompactSpace Empty := propLogic0 (TopologyByExample.HereditarilyRealcompactSpace Empty) (Subsingleton Empty) fact0 h52
  exact h51

private theorem fact27 : TopologyByExample.CompactTests.KOmega true Empty := by
  have h54 : (Subsingleton Empty) → (TopologyByExample.CompactTests.KOmega true Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.k-omega-3-space.True» (X := X) : TopologyByExample.CompactTests.KOmega true Empty)
  have h53 : TopologyByExample.CompactTests.KOmega true Empty := propLogic0 (TopologyByExample.CompactTests.KOmega true Empty) (Subsingleton Empty) fact0 h54
  exact h53

private theorem fact28 : NormalSpace Empty ∧ T2Space Empty := by
  have h56 : (Subsingleton Empty) → (NormalSpace Empty ∧ T2Space Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.normal-hausdorff.True» (X := X) : NormalSpace Empty ∧ T2Space Empty)
  have h55 : NormalSpace Empty ∧ T2Space Empty := propLogic0 (NormalSpace Empty ∧ T2Space Empty) (Subsingleton Empty) fact0 h56
  exact h55

private theorem fact29 : TopologyByExample.LocalHomotopy.OpenComponents (Empty) := by
  have h58 : (Subsingleton Empty) → (TopologyByExample.LocalHomotopy.OpenComponents (Empty)) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.open-components.True» (X := X) : TopologyByExample.LocalHomotopy.OpenComponents (Empty))
  have h57 : TopologyByExample.LocalHomotopy.OpenComponents (Empty) := propLogic0 (TopologyByExample.LocalHomotopy.OpenComponents (Empty)) (Subsingleton Empty) fact0 h58
  exact h57

private theorem fact30 : PerfectlyNormalSpace Empty := by
  have h60 : (Subsingleton Empty) → (PerfectlyNormalSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.perfectly-normal.True» (X := X) : PerfectlyNormalSpace Empty)
  have h59 : PerfectlyNormalSpace Empty := propLogic0 (PerfectlyNormalSpace Empty) (Subsingleton Empty) fact0 h60
  exact h59

private theorem fact31 : TopologyByExample.RealcompactSpace Empty := by
  have h62 : (Subsingleton Empty) → (TopologyByExample.RealcompactSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.realcompact.True» (X := X) : TopologyByExample.RealcompactSpace Empty)
  have h61 : TopologyByExample.RealcompactSpace Empty := propLogic0 (TopologyByExample.RealcompactSpace Empty) (Subsingleton Empty) fact0 h62
  exact h61

private theorem fact32 : TopologyByExample.BiconnectedSpace Empty := by
  have h64 : (Subsingleton Empty) → (TopologyByExample.BiconnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.biconnected.True» (X := X) : TopologyByExample.BiconnectedSpace Empty)
  have h63 : TopologyByExample.BiconnectedSpace Empty := propLogic0 (TopologyByExample.BiconnectedSpace Empty) (Subsingleton Empty) fact0 h64
  exact h63

private theorem fact33 : TopologyByExample.HereditarilyConnectedSpace Empty := by
  have h66 : (Subsingleton Empty) → (TopologyByExample.HereditarilyConnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.hereditarily-connected.True» (X := X) : TopologyByExample.HereditarilyConnectedSpace Empty)
  have h65 : TopologyByExample.HereditarilyConnectedSpace Empty := propLogic0 (TopologyByExample.HereditarilyConnectedSpace Empty) (Subsingleton Empty) fact0 h66
  exact h65

private theorem fact34 : TopologyByExample.UltraconnectedSpace Empty := by
  have h68 : (Subsingleton Empty) → (TopologyByExample.UltraconnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.ultraconnected.True» (X := X) : TopologyByExample.UltraconnectedSpace Empty)
  have h67 : TopologyByExample.UltraconnectedSpace Empty := propLogic1 (Subsingleton Empty) (TopologyByExample.UltraconnectedSpace Empty) fact0 h68
  exact h67

private theorem fact35 : TopologyByExample.UltrametrizableSpace Empty := by
  have h70 : (Subsingleton Empty) → (TopologyByExample.UltrametrizableSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.ultrametrizable.True» (X := X) : TopologyByExample.UltrametrizableSpace Empty)
  have h69 : TopologyByExample.UltrametrizableSpace Empty := propLogic1 (Subsingleton Empty) (TopologyByExample.UltrametrizableSpace Empty) fact0 h70
  exact h69

private theorem fact36 : TopologyByExample.CSpace Empty := by
  have h72 : (Subsingleton Empty) → (TopologyByExample.CSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.c-space.True» (X := X) : TopologyByExample.CSpace Empty)
  have h71 : TopologyByExample.CSpace Empty := propLogic0 (TopologyByExample.CSpace Empty) (Subsingleton Empty) fact0 h72
  exact h71

private theorem fact37 : T1Space Empty := by
  have h74 : (Subsingleton Empty) → (T1Space Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.t1.True» (X := X) : T1Space Empty)
  have h73 : T1Space Empty := propLogic1 (Subsingleton Empty) (T1Space Empty) fact0 h74
  exact h73

private theorem fact38 : Cardinal.mk Empty < Cardinal.continuum := by
  have h76 : (Subsingleton Empty) → (Cardinal.mk Empty < Cardinal.continuum) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.cardinality-less-than-c.True» (X := X) : Cardinal.mk Empty < Cardinal.continuum)
  have h75 : Cardinal.mk Empty < Cardinal.continuum := propLogic0 (Cardinal.mk Empty < Cardinal.continuum) (Subsingleton Empty) fact0 h76
  exact h75

private theorem fact39 : TopologyByExample.CechCompleteSpace Empty := by
  have h78 : (Subsingleton Empty) → (TopologyByExample.CechCompleteSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.cech-complete.True» (X := X) : TopologyByExample.CechCompleteSpace Empty)
  have h77 : TopologyByExample.CechCompleteSpace Empty := propLogic0 (TopologyByExample.CechCompleteSpace Empty) (Subsingleton Empty) fact0 h78
  exact h77

private theorem fact40 : TopologyByExample.CoverGames.Wins .point .one .current Empty := by
  have h80 : (Subsingleton Empty) → (TopologyByExample.CoverGames.Wins .point .one .current Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.markov-rothberger.True» (X := X) : TopologyByExample.CoverGames.Wins .point .one .current Empty)
  have h79 : TopologyByExample.CoverGames.Wins .point .one .current Empty := propLogic0 (TopologyByExample.CoverGames.Wins .point .one .current Empty) (Subsingleton Empty) fact0 h80
  exact h79

private theorem fact41 : CompactlyGeneratedSpace Empty ∧ TopologyByExample.WeakHausdorffSpace Empty := by
  have h82 : (Subsingleton Empty) → (CompactlyGeneratedSpace Empty ∧ TopologyByExample.WeakHausdorffSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.cgwh.True» (X := X) : CompactlyGeneratedSpace Empty ∧ TopologyByExample.WeakHausdorffSpace Empty)
  have h81 : CompactlyGeneratedSpace Empty ∧ TopologyByExample.WeakHausdorffSpace Empty := propLogic0 (CompactlyGeneratedSpace Empty ∧ TopologyByExample.WeakHausdorffSpace Empty) (Subsingleton Empty) fact0 h82
  exact h81

private theorem fact42 : TopologicalSpace.NoetherianSpace Empty := by
  have h84 : (Subsingleton Empty) → (TopologicalSpace.NoetherianSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.noetherian.True» (X := X) : TopologicalSpace.NoetherianSpace Empty)
  have h83 : TopologicalSpace.NoetherianSpace Empty := propLogic0 (TopologicalSpace.NoetherianSpace Empty) (Subsingleton Empty) fact0 h84
  exact h83

private theorem fact43 : TopologyByExample.CollectionwiseNormalSpace Empty := by
  have h86 : (Subsingleton Empty) → (TopologyByExample.CollectionwiseNormalSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.collectionwise-normal.True» (X := X) : TopologyByExample.CollectionwiseNormalSpace Empty)
  have h85 : TopologyByExample.CollectionwiseNormalSpace Empty := propLogic0 (TopologyByExample.CollectionwiseNormalSpace Empty) (Subsingleton Empty) fact0 h86
  exact h85

private theorem fact44 : ExtremallyDisconnected Empty := by
  have h88 : (Subsingleton Empty) → (ExtremallyDisconnected Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.extremally-disconnected.True» (X := X) : ExtremallyDisconnected Empty)
  have h87 : ExtremallyDisconnected Empty := propLogic0 (ExtremallyDisconnected Empty) (Subsingleton Empty) fact0 h88
  exact h87

private theorem fact45 : CompletelyNormalSpace Empty := by
  have h90 : (Subsingleton Empty) → (CompletelyNormalSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.completely-normal.True» (X := X) : CompletelyNormalSpace Empty)
  have h89 : CompletelyNormalSpace Empty := propLogic0 (CompletelyNormalSpace Empty) (Subsingleton Empty) fact0 h90
  exact h89

private theorem fact46 : Finite (TopologicalSpace.Opens Empty) := by
  have h92 : (Subsingleton Empty) → (Finite (TopologicalSpace.Opens Empty)) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.finitely-many-open-sets.True» (X := X) : Finite (TopologicalSpace.Opens Empty))
  have h91 : Finite (TopologicalSpace.Opens Empty) := propLogic0 (Finite (TopologicalSpace.Opens Empty)) (Subsingleton Empty) fact0 h92
  exact h91

private theorem fact47 : TopologyByExample.StronglyConnectedSpace Empty := by
  have h94 : (Subsingleton Empty) → (TopologyByExample.StronglyConnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.strongly-connected.True» (X := X) : TopologyByExample.StronglyConnectedSpace Empty)
  have h93 : TopologyByExample.StronglyConnectedSpace Empty := propLogic0 (TopologyByExample.StronglyConnectedSpace Empty) (Subsingleton Empty) fact0 h94
  exact h93

private theorem fact48 : PreconnectedSpace Empty := by
  have h96 : (Subsingleton Empty) → (PreconnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.connected.True» (X := X) : PreconnectedSpace Empty)
  have h95 : PreconnectedSpace Empty := propLogic0 (PreconnectedSpace Empty) (Subsingleton Empty) fact0 h96
  exact h95

private theorem fact49 : TopologyByExample.UltraparacompactSpace Empty := by
  have h98 : (Subsingleton Empty) → (TopologyByExample.UltraparacompactSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.ultraparacompact.True» (X := X) : TopologyByExample.UltraparacompactSpace Empty)
  have h97 : TopologyByExample.UltraparacompactSpace Empty := propLogic1 (Subsingleton Empty) (TopologyByExample.UltraparacompactSpace Empty) fact0 h98
  exact h97

private theorem fact50 : TopologyByExample.CorsonCompactSpace Empty := by
  have h100 : (Subsingleton Empty) → (TopologyByExample.CorsonCompactSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.corson-compact.True» (X := X) : TopologyByExample.CorsonCompactSpace Empty)
  have h99 : TopologyByExample.CorsonCompactSpace Empty := propLogic0 (TopologyByExample.CorsonCompactSpace Empty) (Subsingleton Empty) fact0 h100
  exact h99

private theorem fact51 : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableNetwork Empty := by
  have h102 : (Subsingleton Empty) → ((RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableNetwork Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.cosmic.True» (X := X) : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableNetwork Empty)
  have h101 : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableNetwork Empty := propLogic0 ((RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableNetwork Empty) (Subsingleton Empty) fact0 h102
  exact h101

private theorem fact52 : TopologyByExample.FiniteCantorBendixsonRankSpace Empty := by
  have h104 : (Subsingleton Empty) → (TopologyByExample.FiniteCantorBendixsonRankSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.finite-cantor-bendixson-rank.True» (X := X) : TopologyByExample.FiniteCantorBendixsonRankSpace Empty)
  have h103 : TopologyByExample.FiniteCantorBendixsonRankSpace Empty := propLogic0 (TopologyByExample.FiniteCantorBendixsonRankSpace Empty) (Subsingleton Empty) fact0 h104
  exact h103

private theorem fact53 : TopologyByExample.CountableEndomorphisms Empty := by
  have h106 : (Subsingleton Empty) → (TopologyByExample.CountableEndomorphisms Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.countable-endomorphisms.True» (X := X) : TopologyByExample.CountableEndomorphisms Empty)
  have h105 : TopologyByExample.CountableEndomorphisms Empty := propLogic0 (TopologyByExample.CountableEndomorphisms Empty) (Subsingleton Empty) fact0 h106
  exact h105

private theorem fact54 : TopologyByExample.CountableHomeomorphismGroup Empty := by
  have h108 : (Subsingleton Empty) → (TopologyByExample.CountableHomeomorphismGroup Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.countable-homeomorphism-group.True» (X := X) : TopologyByExample.CountableHomeomorphismGroup Empty)
  have h107 : TopologyByExample.CountableHomeomorphismGroup Empty := propLogic0 (TopologyByExample.CountableHomeomorphismGroup Empty) (Subsingleton Empty) fact0 h108
  exact h107

private theorem fact55 : TopologyByExample.OpenOrbitsSpace Empty := by
  have h110 : (Subsingleton Empty) → (TopologyByExample.OpenOrbitsSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.open-orbits.True» (X := X) : TopologyByExample.OpenOrbitsSpace Empty)
  have h109 : TopologyByExample.OpenOrbitsSpace Empty := propLogic0 (TopologyByExample.OpenOrbitsSpace Empty) (Subsingleton Empty) fact0 h110
  exact h109

private theorem fact56 : TopologyByExample.DyadicSpace Empty := by
  have h112 : (Subsingleton Empty) → (TopologyByExample.DyadicSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.dyadic.True» (X := X) : TopologyByExample.DyadicSpace Empty)
  have h111 : TopologyByExample.DyadicSpace Empty := propLogic0 (TopologyByExample.DyadicSpace Empty) (Subsingleton Empty) fact0 h112
  exact h111

private theorem fact57 : ¬(ContractibleSpace Empty) := TopologyByExample.PolishSpaces.empty_not_contractible

private theorem fact58 : TopologyByExample.EulerCharacteristicZeroSpace Empty := by
  have h114 : (Subsingleton Empty) → (¬(ContractibleSpace Empty)) → (TopologyByExample.EulerCharacteristicZeroSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1 h2
    let : Subsingleton Empty := h1
    exact («conditional_rule.subsingleton-not-contractible-implies-euler-characteristic-zero» (X := X) (h2 := h2) : TopologyByExample.EulerCharacteristicZeroSpace Empty)
  have h113 : TopologyByExample.EulerCharacteristicZeroSpace Empty := propLogic2 (ContractibleSpace Empty) (TopologyByExample.EulerCharacteristicZeroSpace Empty) (Subsingleton Empty) fact0 fact57 h114
  exact h113

private theorem fact59 : TopologyByExample.FinitelyGeneratedHomologySpace Empty := by
  have h116 : (Subsingleton Empty) → (TopologyByExample.FinitelyGeneratedHomologySpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.finitely-generated-homology.True» (X := X) : TopologyByExample.FinitelyGeneratedHomologySpace Empty)
  have h115 : TopologyByExample.FinitelyGeneratedHomologySpace Empty := propLogic0 (TopologyByExample.FinitelyGeneratedHomologySpace Empty) (Subsingleton Empty) fact0 h116
  exact h115

private theorem fact60 : FrechetUrysohnSpace Empty := by
  have h118 : (Subsingleton Empty) → (FrechetUrysohnSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.frechet-urysohn.True» (X := X) : FrechetUrysohnSpace Empty)
  have h117 : FrechetUrysohnSpace Empty := propLogic0 (FrechetUrysohnSpace Empty) (Subsingleton Empty) fact0 h118
  exact h117

private theorem fact61 : TopologyByExample.HereditarilySeparableSpace Empty := by
  have h120 : (Subsingleton Empty) → (TopologyByExample.HereditarilySeparableSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.hereditarily-separable.True» (X := X) : TopologyByExample.HereditarilySeparableSpace Empty)
  have h119 : TopologyByExample.HereditarilySeparableSpace Empty := propLogic0 (TopologyByExample.HereditarilySeparableSpace Empty) (Subsingleton Empty) fact0 h120
  exact h119

private theorem fact62 : LocallyPathConnectedSpace Empty := by
  have h122 : (Subsingleton Empty) → (LocallyPathConnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.locally-path-connected.True» (X := X) : LocallyPathConnectedSpace Empty)
  have h121 : LocallyPathConnectedSpace Empty := propLogic0 (LocallyPathConnectedSpace Empty) (Subsingleton Empty) fact0 h122
  exact h121

private theorem fact63 : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty

private theorem fact64 : TopologyByExample.ProximalSpace Empty := by
  have h124 : (Subsingleton Empty) → (TopologyByExample.ProximalSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.proximal.True» (X := X) : TopologyByExample.ProximalSpace Empty)
  have h123 : TopologyByExample.ProximalSpace Empty := propLogic0 (TopologyByExample.ProximalSpace Empty) (Subsingleton Empty) fact0 h124
  exact h123

private theorem fact65 : SequentialSpace Empty := by
  have h126 : (Subsingleton Empty) → (SequentialSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.sequential.True» (X := X) : SequentialSpace Empty)
  have h125 : SequentialSpace Empty := propLogic0 (SequentialSpace Empty) (Subsingleton Empty) fact0 h126
  exact h125

private theorem fact66 : SeqCompactSpace Empty := by
  have h128 : (Subsingleton Empty) → (SeqCompactSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.sequentially-compact.True» (X := X) : SeqCompactSpace Empty)
  have h127 : SeqCompactSpace Empty := propLogic0 (SeqCompactSpace Empty) (Subsingleton Empty) fact0 h128
  exact h127

private theorem fact67 : IsEmpty Empty ∨ SimplyConnectedSpace Empty := by
  have h130 : (Subsingleton Empty) → (IsEmpty Empty ∨ SimplyConnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.unique-path-class.True» (X := X) : IsEmpty Empty ∨ SimplyConnectedSpace Empty)
  have h129 : IsEmpty Empty ∨ SimplyConnectedSpace Empty := propLogic1 (Subsingleton Empty) (IsEmpty Empty ∨ SimplyConnectedSpace Empty) fact0 h130
  exact h129

private theorem fact68 : ¬(TopologyByExample.AdmitsHSpaceStructure Empty) := by
  have h132 : (Subsingleton Empty) → (TopologyByExample.AdmitsHSpaceStructure Empty) → (ContractibleSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1 h2
    let : Subsingleton Empty := h1
    let : TopologyByExample.AdmitsHSpaceStructure Empty := h2
    exact («conditional_rule.subsingleton-h-space-implies-contractible» (X := X) : ContractibleSpace Empty)
  have h131 : ¬(TopologyByExample.AdmitsHSpaceStructure Empty) := propLogic3 (ContractibleSpace Empty) (TopologyByExample.AdmitsHSpaceStructure Empty) (Subsingleton Empty) fact0 fact57 h132
  exact h131

private theorem fact69 : ¬(TopologyByExample.HasClosedPoint Empty) := by
  have h134 : (TopologyByExample.UltraconnectedSpace Empty) → (TopologyByExample.HasClosedPoint Empty) → (TopologyByExample.AdmitsHSpaceStructure Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1 h2
    let : TopologyByExample.UltraconnectedSpace Empty := h1
    let : TopologyByExample.HasClosedPoint Empty := h2
    exact («conditional_rule.ultraconnected-closed-point-implies-h-space» (X := X) : TopologyByExample.AdmitsHSpaceStructure Empty)
  have h133 : ¬(TopologyByExample.HasClosedPoint Empty) := propLogic3 (TopologyByExample.AdmitsHSpaceStructure Empty) (TopologyByExample.HasClosedPoint Empty) (TopologyByExample.UltraconnectedSpace Empty) fact34 fact68 h134
  exact h133

private theorem fact70 : ¬(¬ IsMeagre (Set.univ : Set Empty)) := TopologyByExample.EmptySpace.not_not_isMeagre_univ

private theorem fact71 : ¬(TopologyByExample.HasIsolatedPoint Empty) := by
  have h136 : (TopologyByExample.HasIsolatedPoint Empty) → (¬ IsMeagre (Set.univ : Set Empty)) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : TopologyByExample.HasIsolatedPoint Empty := h1
    exact («conditional_rule.isolated-point-implies-second-category» (X := X) : ¬ IsMeagre (Set.univ : Set Empty))
  have h135 : ¬(TopologyByExample.HasIsolatedPoint Empty) := propLogic4 (TopologyByExample.HasIsolatedPoint Empty) (¬ IsMeagre (Set.univ : Set Empty)) fact70 h136
  exact h135

private theorem fact72 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure

private theorem fact73 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Empty) := by
  have h138 : (Subsingleton Empty) → (TopologyByExample.HomeomorphismFixedPointProperty Empty) → (TopologyByExample.AdmitsTopologicalGroupStructure Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1 h2
    let : Subsingleton Empty := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty Empty := h2
    exact («conditional_rule.subsingleton-hfpp-implies-admits-group» (X := X) : TopologyByExample.AdmitsTopologicalGroupStructure Empty)
  have h137 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Empty) := propLogic3 (TopologyByExample.AdmitsTopologicalGroupStructure Empty) (TopologyByExample.HomeomorphismFixedPointProperty Empty) (Subsingleton Empty) fact0 fact72 h138
  exact h137

private theorem fact74 : CountablyCompactSpace Empty := by
  have h140 : (Subsingleton Empty) → (CountablyCompactSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.countably-compact.True» (X := X) : CountablyCompactSpace Empty)
  have h139 : CountablyCompactSpace Empty := propLogic0 (CountablyCompactSpace Empty) (Subsingleton Empty) fact0 h140
  exact h139

private theorem fact75 : TopologyByExample.PartitionTopologySpace Empty := by
  have h142 : (Subsingleton Empty) → (TopologyByExample.PartitionTopologySpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.partition-topology.True» (X := X) : TopologyByExample.PartitionTopologySpace Empty)
  have h141 : TopologyByExample.PartitionTopologySpace Empty := propLogic0 (TopologyByExample.PartitionTopologySpace Empty) (Subsingleton Empty) fact0 h142
  exact h141

private theorem fact76 : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace

private theorem fact77 : DiscreteTopology Empty := by
  have h144 : (Subsingleton Empty) → (DiscreteTopology Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.discrete.True» (X := X) : DiscreteTopology Empty)
  have h143 : DiscreteTopology Empty := propLogic0 (DiscreteTopology Empty) (Subsingleton Empty) fact0 h144
  exact h143

private theorem fact78 : LindelofSpace Empty := by
  have h146 : (Subsingleton Empty) → (LindelofSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.lindelof.True» (X := X) : LindelofSpace Empty)
  have h145 : LindelofSpace Empty := propLogic0 (LindelofSpace Empty) (Subsingleton Empty) fact0 h146
  exact h145

private theorem fact79 : TopologyByExample.PseudocompactSpace Empty := by
  have h148 : (Subsingleton Empty) → (TopologyByExample.PseudocompactSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.pseudocompact.True» (X := X) : TopologyByExample.PseudocompactSpace Empty)
  have h147 : TopologyByExample.PseudocompactSpace Empty := propLogic0 (TopologyByExample.PseudocompactSpace Empty) (Subsingleton Empty) fact0 h148
  exact h147

private theorem fact80 : TopologyByExample.DoorSpace Empty := by
  have h150 : (Subsingleton Empty) → (TopologyByExample.DoorSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.door.True» (X := X) : TopologyByExample.DoorSpace Empty)
  have h149 : TopologyByExample.DoorSpace Empty := propLogic0 (TopologyByExample.DoorSpace Empty) (Subsingleton Empty) fact0 h150
  exact h149

private theorem fact81 : TopologyByExample.EberleinCompactSpace Empty := by
  have h152 : (Subsingleton Empty) → (TopologyByExample.EberleinCompactSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.eberlein-compact.True» (X := X) : TopologyByExample.EberleinCompactSpace Empty)
  have h151 : TopologyByExample.EberleinCompactSpace Empty := propLogic0 (TopologyByExample.EberleinCompactSpace Empty) (Subsingleton Empty) fact0 h152
  exact h151

private theorem fact82 : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty

private theorem fact83 : TopologyByExample.ArcConnectedSpace Empty := by
  have h154 : (Subsingleton Empty) → (TopologyByExample.ArcConnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.embedded-arc-connected.True» (X := X) : TopologyByExample.ArcConnectedSpace Empty)
  have h153 : TopologyByExample.ArcConnectedSpace Empty := propLogic0 (TopologyByExample.ArcConnectedSpace Empty) (Subsingleton Empty) fact0 h154
  exact h153

private theorem fact84 : TopologyByExample.ShrinkingSpace Empty := by
  have h156 : (Subsingleton Empty) → (TopologyByExample.ShrinkingSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.shrinking.True» (X := X) : TopologyByExample.ShrinkingSpace Empty)
  have h155 : TopologyByExample.ShrinkingSpace Empty := propLogic0 (TopologyByExample.ShrinkingSpace Empty) (Subsingleton Empty) fact0 h156
  exact h155

private theorem fact85 : TopologyByExample.WeaklyInfiniteDimensionalSpace Empty := by
  have h158 : (Subsingleton Empty) → (TopologyByExample.WeaklyInfiniteDimensionalSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.weakly-infinite-dimensional.True» (X := X) : TopologyByExample.WeaklyInfiniteDimensionalSpace Empty)
  have h157 : TopologyByExample.WeaklyInfiniteDimensionalSpace Empty := propLogic1 (Subsingleton Empty) (TopologyByExample.WeaklyInfiniteDimensionalSpace Empty) fact0 h158
  exact h157

private theorem fact86 : TopologyByExample.FSpace Empty := by
  have h160 : (Subsingleton Empty) → (TopologyByExample.FSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.f-space.True» (X := X) : TopologyByExample.FSpace Empty)
  have h159 : TopologyByExample.FSpace Empty := propLogic0 (TopologyByExample.FSpace Empty) (Subsingleton Empty) fact0 h160
  exact h159

private theorem fact87 : TopologyByExample.FunctionallyHausdorffSpace Empty := by
  have h162 : (Subsingleton Empty) → (TopologyByExample.FunctionallyHausdorffSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.functionally-hausdorff.True» (X := X) : TopologyByExample.FunctionallyHausdorffSpace Empty)
  have h161 : TopologyByExample.FunctionallyHausdorffSpace Empty := propLogic0 (TopologyByExample.FunctionallyHausdorffSpace Empty) (Subsingleton Empty) fact0 h162
  exact h161

private theorem fact88 : PerfectlyNormalSpace Empty ∧ T1Space Empty := by
  have h164 : (Subsingleton Empty) → (PerfectlyNormalSpace Empty ∧ T1Space Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.perfectly-normal-t1.True» (X := X) : PerfectlyNormalSpace Empty ∧ T1Space Empty)
  have h163 : PerfectlyNormalSpace Empty ∧ T1Space Empty := propLogic0 (PerfectlyNormalSpace Empty ∧ T1Space Empty) (Subsingleton Empty) fact0 h164
  exact h163

private theorem fact89 : TopologicalSpace.PseudoMetrizableSpace Empty := by
  have h166 : (Subsingleton Empty) → (TopologicalSpace.PseudoMetrizableSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.pseudometrizable.True» (X := X) : TopologicalSpace.PseudoMetrizableSpace Empty)
  have h165 : TopologicalSpace.PseudoMetrizableSpace Empty := propLogic0 (TopologicalSpace.PseudoMetrizableSpace Empty) (Subsingleton Empty) fact0 h166
  exact h165

private theorem fact90 : TopologyByExample.FiniteHomeomorphismGroup Empty := by
  have h168 : (Subsingleton Empty) → (TopologyByExample.FiniteHomeomorphismGroup Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.finite-homeomorphism-group.True» (X := X) : TopologyByExample.FiniteHomeomorphismGroup Empty)
  have h167 : TopologyByExample.FiniteHomeomorphismGroup Empty := propLogic0 (TopologyByExample.FiniteHomeomorphismGroup Empty) (Subsingleton Empty) fact0 h168
  exact h167

private theorem fact91 : TopologyByExample.FinitelyManyOrbitsSpace Empty := by
  have h170 : (Subsingleton Empty) → (TopologyByExample.FinitelyManyOrbitsSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.finitely-many-orbits.True» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace Empty)
  have h169 : TopologyByExample.FinitelyManyOrbitsSpace Empty := propLogic0 (TopologyByExample.FinitelyManyOrbitsSpace Empty) (Subsingleton Empty) fact0 h170
  exact h169

private theorem fact92 : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty

private theorem fact93 : TopologyByExample.FullyT4Space Empty := by
  have h172 : (Subsingleton Empty) → (TopologyByExample.FullyT4Space Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.fully-t4.True» (X := X) : TopologyByExample.FullyT4Space Empty)
  have h171 : TopologyByExample.FullyT4Space Empty := propLogic0 (TopologyByExample.FullyT4Space Empty) (Subsingleton Empty) fact0 h172
  exact h171

private theorem fact94 : TopologyByExample.HasCofiniteTopology Empty := by
  have h174 : (Subsingleton Empty) → (TopologyByExample.HasCofiniteTopology Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.has-cofinite-topology.True» (X := X) : TopologyByExample.HasCofiniteTopology Empty)
  have h173 : TopologyByExample.HasCofiniteTopology Empty := propLogic0 (TopologyByExample.HasCofiniteTopology Empty) (Subsingleton Empty) fact0 h174
  exact h173

private theorem fact95 : TopologyByExample.LocalHomotopy.OpenPathComponents (Empty) := by
  have h176 : (Subsingleton Empty) → (TopologyByExample.LocalHomotopy.OpenPathComponents (Empty)) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.open-path-components.True» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents (Empty))
  have h175 : TopologyByExample.LocalHomotopy.OpenPathComponents (Empty) := propLogic0 (TopologyByExample.LocalHomotopy.OpenPathComponents (Empty)) (Subsingleton Empty) fact0 h176
  exact h175

private theorem fact96 : PreirreducibleSpace Empty := by
  have h178 : (Subsingleton Empty) → (PreirreducibleSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.hyperconnected.True» (X := X) : PreirreducibleSpace Empty)
  have h177 : PreirreducibleSpace Empty := propLogic0 (PreirreducibleSpace Empty) (Subsingleton Empty) fact0 h178
  exact h177

private theorem fact97 : TopologyByExample.LocallyCountableSpace Empty := by
  have h180 : (Subsingleton Empty) → (TopologyByExample.LocallyCountableSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.locally-countable.True» (X := X) : TopologyByExample.LocallyCountableSpace Empty)
  have h179 : TopologyByExample.LocallyCountableSpace Empty := propLogic0 (TopologyByExample.LocallyCountableSpace Empty) (Subsingleton Empty) fact0 h180
  exact h179

private theorem fact98 : TopologyByExample.LocallyFiniteSpace Empty := by
  have h182 : (Subsingleton Empty) → (TopologyByExample.LocallyFiniteSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.locally-finite.True» (X := X) : TopologyByExample.LocallyFiniteSpace Empty)
  have h181 : TopologyByExample.LocallyFiniteSpace Empty := propLogic0 (TopologyByExample.LocallyFiniteSpace Empty) (Subsingleton Empty) fact0 h182
  exact h181

private theorem fact99 : TopologyByExample.CoverGames.Wins .point .one .sequence Empty := by
  have h184 : (Subsingleton Empty) → (TopologyByExample.CoverGames.Wins .point .one .sequence Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.rothberger.True» (X := X) : TopologyByExample.CoverGames.Wins .point .one .sequence Empty)
  have h183 : TopologyByExample.CoverGames.Wins .point .one .sequence Empty := propLogic0 (TopologyByExample.CoverGames.Wins .point .one .sequence Empty) (Subsingleton Empty) fact0 h184
  exact h183

private theorem fact100 : TopologyByExample.CoverGames.Wins .point .one .history Empty := by
  have h186 : (Subsingleton Empty) → (TopologyByExample.CoverGames.Wins .point .one .history Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.strategically-rothberger.True» (X := X) : TopologyByExample.CoverGames.Wins .point .one .history Empty)
  have h185 : TopologyByExample.CoverGames.Wins .point .one .history Empty := propLogic0 (TopologyByExample.CoverGames.Wins .point .one .history Empty) (Subsingleton Empty) fact0 h186
  exact h185

private theorem fact101 : TopologyByExample.ZeroSetFSpace Empty := by
  have h188 : (Subsingleton Empty) → (TopologyByExample.ZeroSetFSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.zero-set-f-space.True» (X := X) : TopologyByExample.ZeroSetFSpace Empty)
  have h187 : TopologyByExample.ZeroSetFSpace Empty := propLogic1 (Subsingleton Empty) (TopologyByExample.ZeroSetFSpace Empty) fact0 h188
  exact h187

private theorem fact102 : TotallyDisconnectedSpace Empty := by
  have h190 : (Subsingleton Empty) → (TotallyDisconnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.totally-disconnected.True» (X := X) : TotallyDisconnectedSpace Empty)
  have h189 : TotallyDisconnectedSpace Empty := propLogic1 (Subsingleton Empty) (TotallyDisconnectedSpace Empty) fact0 h190
  exact h189

private theorem fact103 : TopologyByExample.TotallyPathDisconnectedSpace Empty := by
  have h192 : (Subsingleton Empty) → (TopologyByExample.TotallyPathDisconnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.totally-path-disconnected.True» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace Empty)
  have h191 : TopologyByExample.TotallyPathDisconnectedSpace Empty := propLogic1 (Subsingleton Empty) (TopologyByExample.TotallyPathDisconnectedSpace Empty) fact0 h192
  exact h191

private theorem fact104 : TotallySeparatedSpace Empty := by
  have h194 : (Subsingleton Empty) → (TotallySeparatedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.totally-separated.True» (X := X) : TotallySeparatedSpace Empty)
  have h193 : TotallySeparatedSpace Empty := propLogic1 (Subsingleton Empty) (TotallySeparatedSpace Empty) fact0 h194
  exact h193

private theorem fact105 : TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty := by
  have h196 : (Subsingleton Empty) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.locally-arc-connected.True» (X := X) : TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty)
  have h195 : TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty := propLogic0 (TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty) (Subsingleton Empty) fact0 h196
  exact h195

private theorem fact106 : LocallyConnectedSpace Empty := by
  have h198 : (Subsingleton Empty) → (LocallyConnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.locally-connected.True» (X := X) : LocallyConnectedSpace Empty)
  have h197 : LocallyConnectedSpace Empty := propLogic0 (LocallyConnectedSpace Empty) (Subsingleton Empty) fact0 h198
  exact h197

private theorem fact107 : TopologyByExample.LocallyArcConnectedSpace Empty := by
  have h200 : (Subsingleton Empty) → (TopologyByExample.LocallyArcConnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.locally-embedded-arc-connected.True» (X := X) : TopologyByExample.LocallyArcConnectedSpace Empty)
  have h199 : TopologyByExample.LocallyArcConnectedSpace Empty := propLogic0 (TopologyByExample.LocallyArcConnectedSpace Empty) (Subsingleton Empty) fact0 h200
  exact h199

private theorem fact108 : R0Space Empty := by
  have h202 : (Subsingleton Empty) → (R0Space Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.r0.True» (X := X) : R0Space Empty)
  have h201 : R0Space Empty := propLogic0 (R0Space Empty) (Subsingleton Empty) fact0 h202
  exact h201

private theorem fact109 : TopologyByExample.PSpace Empty := by
  have h204 : (Subsingleton Empty) → (TopologyByExample.PSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.p-space.True» (X := X) : TopologyByExample.PSpace Empty)
  have h203 : TopologyByExample.PSpace Empty := propLogic0 (TopologyByExample.PSpace Empty) (Subsingleton Empty) fact0 h204
  exact h203

private theorem fact110 : TopologyByExample.RadialMore.SigmaConnected Empty := by
  have h206 : (Subsingleton Empty) → (TopologyByExample.RadialMore.SigmaConnected Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.sigma-connected.True» (X := X) : TopologyByExample.RadialMore.SigmaConnected Empty)
  have h205 : TopologyByExample.RadialMore.SigmaConnected Empty := propLogic0 (TopologyByExample.RadialMore.SigmaConnected Empty) (Subsingleton Empty) fact0 h206
  exact h205

private theorem fact111 : CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty := by
  have h208 : (Subsingleton Empty) → (CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.stone-space.True» (X := X) : CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty)
  have h207 : CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty := propLogic0 (CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty) (Subsingleton Empty) fact0 h208
  exact h207

private theorem fact112 : TopologyByExample.PunctiformSpace Empty := TopologyByExample.PolishSpaces.punctiform_of_isEmpty

private theorem fact113 : TopologyByExample.UniquelyHomogeneousSpace Empty := by
  have h210 : (Subsingleton Empty) → (TopologyByExample.UniquelyHomogeneousSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.uniquely-homogeneous.True» (X := X) : TopologyByExample.UniquelyHomogeneousSpace Empty)
  have h209 : TopologyByExample.UniquelyHomogeneousSpace Empty := propLogic1 (Subsingleton Empty) (TopologyByExample.UniquelyHomogeneousSpace Empty) fact0 h210
  exact h209

private theorem fact114 : ¬(4 ≤ Cardinal.mk Empty) := by
  have h212 : (Subsingleton Empty) → (¬(4 ≤ Cardinal.mk Empty)) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.at-least-four-points.False» (X := X) : ¬(4 ≤ Cardinal.mk Empty))
  have h211 : ¬(4 ≤ Cardinal.mk Empty) := propLogic5 (4 ≤ Cardinal.mk Empty) (Subsingleton Empty) fact0 h212
  exact h211

private theorem fact115 : NormalSpace Empty := by
  have h214 : (Subsingleton Empty) → (NormalSpace Empty) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.normal.True» (X := X) : NormalSpace Empty)
  have h213 : NormalSpace Empty := propLogic0 (NormalSpace Empty) (Subsingleton Empty) fact0 h214
  exact h213

private theorem fact116 : ¬(TopologyByExample.HasNontrivialConvergentSequence Empty) := by
  have h216 : (Subsingleton Empty) → (¬(TopologyByExample.HasNontrivialConvergentSequence Empty)) := by
    clear * -
    let X : Type _ := Empty
    intro h1
    let : Subsingleton Empty := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.has-nontrivial-convergent-sequence.False» (X := X) : ¬(TopologyByExample.HasNontrivialConvergentSequence Empty))
  have h215 : ¬(TopologyByExample.HasNontrivialConvergentSequence Empty) := propLogic5 (TopologyByExample.HasNontrivialConvergentSequence Empty) (Subsingleton Empty) fact0 h216
  exact h215

private theorem fact117 : Finite Bool := by
  have h221 : Finite Bool := inferInstance
  let : Finite Bool := h221
  have h220 : Finite Bool := (by
    let X := Bool
    let h_finite := h221
    exact (inferInstance))
  exact h220

private theorem fact118 : TopologicalSpace.NoetherianSpace Bool := by
  have h222 : (Finite Bool) → (TopologicalSpace.NoetherianSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : Finite Bool := h1
    exact («conditional_rule.finite-implies-noetherian» (X := X) : TopologicalSpace.NoetherianSpace Bool)
  have h219 : TopologicalSpace.NoetherianSpace Bool := propLogic1 (Finite Bool) (TopologicalSpace.NoetherianSpace Bool) fact117 h222
  exact h219

private theorem fact119 : PrespectralSpace Bool := by
  have h223 : (TopologicalSpace.NoetherianSpace Bool) → (PrespectralSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologicalSpace.NoetherianSpace Bool := h1
    exact («conditional_rule.noetherian-implies-compact-open-basis» (X := X) : PrespectralSpace Bool)
  have h218 : PrespectralSpace Bool := propLogic0 (PrespectralSpace Bool) (TopologicalSpace.NoetherianSpace Bool) fact118 h223
  exact h218

private theorem fact120 : CompactSpace Bool := by
  have h225 : (Finite Bool) → (CompactSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : Finite Bool := h1
    exact («conditional_rule.finite-implies-compact» (X := X) : CompactSpace Bool)
  have h224 : CompactSpace Bool := propLogic0 (CompactSpace Bool) (Finite Bool) fact117 h225
  exact h224

private theorem fact121 : PrespectralSpace (ℕ → Bool) := by
  have h226 : (((PrespectralSpace (ℕ → Bool)) → (PrespectralSpace Bool)) ∧ ((PrespectralSpace (ℕ → Bool)) → (CompactSpace Bool)) ∧ ((PrespectralSpace Bool) → (CompactSpace Bool) → (PrespectralSpace (ℕ → Bool)))) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-compact-open-basis» (X := X) : ((PrespectralSpace (ℕ → Bool)) → (PrespectralSpace Bool)) ∧ ((PrespectralSpace (ℕ → Bool)) → (CompactSpace Bool)) ∧ ((PrespectralSpace Bool) → (CompactSpace Bool) → (PrespectralSpace (ℕ → Bool))))
  have h217 : PrespectralSpace (ℕ → Bool) := propLogic6 (CompactSpace Bool) (PrespectralSpace Bool) (PrespectralSpace (ℕ → Bool)) fact119 fact120 h226
  exact h217

private theorem fact122 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure

private theorem fact123 : CompletelyRegularSpace Bool := by
  have h232 : (TopologyByExample.AdmitsTopologicalGroupStructure Bool) → (CompletelyRegularSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure Bool := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace Bool)
  have h231 : CompletelyRegularSpace Bool := propLogic1 (TopologyByExample.AdmitsTopologicalGroupStructure Bool) (CompletelyRegularSpace Bool) fact122 h232
  exact h231

private theorem fact124 : RegularSpace Bool := by
  have h233 : (CompletelyRegularSpace Bool) → (RegularSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : CompletelyRegularSpace Bool := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace Bool)
  have h230 : RegularSpace Bool := propLogic1 (CompletelyRegularSpace Bool) (RegularSpace Bool) fact123 h233
  exact h230

private theorem fact125 : RegularSpace (ℕ → Bool) := by
  have h234 : ((RegularSpace (ℕ → Bool)) ↔ (RegularSpace Bool)) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-regular» (X := X) : (RegularSpace (ℕ → Bool)) ↔ (RegularSpace Bool))
  have h229 : RegularSpace (ℕ → Bool) := propLogic7 (RegularSpace Bool) (RegularSpace (ℕ → Bool)) fact124 h234
  exact h229

private theorem fact126 : DiscreteTopology Bool := by
  have h238 : DiscreteTopology Bool := (by
    let X := Bool
    exact (inferInstance))
  exact h238

private theorem fact127 : TopologicalSpace.MetrizableSpace Bool := by
  have h239 : (DiscreteTopology Bool) → (TopologicalSpace.MetrizableSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : DiscreteTopology Bool := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace Bool)
  have h237 : TopologicalSpace.MetrizableSpace Bool := propLogic1 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) fact126 h239
  exact h237

private theorem fact128 : T2Space Bool := by
  have h240 : (TopologicalSpace.MetrizableSpace Bool) → (T2Space Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologicalSpace.MetrizableSpace Bool := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space Bool)
  have h236 : T2Space Bool := propLogic1 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) fact127 h240
  exact h236

private theorem fact129 : T2Space (ℕ → Bool) := by
  have h241 : ((T2Space (ℕ → Bool)) ↔ (T2Space Bool)) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-t2» (X := X) : (T2Space (ℕ → Bool)) ↔ (T2Space Bool))
  have h235 : T2Space (ℕ → Bool) := propLogic7 (T2Space Bool) (T2Space (ℕ → Bool)) fact128 h241
  exact h235

private theorem fact130 : RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) := by
  have h242 : (RegularSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1 h2
    let : RegularSpace (ℕ → Bool) := h1
    let : T2Space (ℕ → Bool) := h2
    exact («conditional_rule.conditions-imply-regular-hausdorff» (X := X) : RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool))
  have h228 : RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) := propLogic8 (RegularSpace (ℕ → Bool)) (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) (T2Space (ℕ → Bool)) fact125 fact129 h242
  exact h228

private theorem fact131 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine

private theorem fact132 : SecondCountableTopology Bool := by
  have h247 : (TopologyByExample.EmbeddableInRealLine Bool) → (SecondCountableTopology Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.EmbeddableInRealLine Bool := h1
    exact («conditional_rule.embeddable-in-real-line-implies-second-countable» (X := X) : SecondCountableTopology Bool)
  have h246 : SecondCountableTopology Bool := propLogic1 (TopologyByExample.EmbeddableInRealLine Bool) (SecondCountableTopology Bool) fact131 h247
  exact h246

private theorem fact133 : SecondCountableTopology (ℕ → Bool) := by
  have h248 : ((SecondCountableTopology (ℕ → Bool)) ↔ (SecondCountableTopology Bool)) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-second-countable» (X := X) : (SecondCountableTopology (ℕ → Bool)) ↔ (SecondCountableTopology Bool))
  have h245 : SecondCountableTopology (ℕ → Bool) := propLogic7 (SecondCountableTopology Bool) (SecondCountableTopology (ℕ → Bool)) fact132 h248
  exact h245

private theorem fact134 : TopologyByExample.CountableKNetwork (ℕ → Bool) := by
  have h249 : (SecondCountableTopology (ℕ → Bool)) → (TopologyByExample.CountableKNetwork (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : SecondCountableTopology (ℕ → Bool) := h1
    exact («conditional_rule.second-countable-implies-countable-k-network» (X := X) : TopologyByExample.CountableKNetwork (ℕ → Bool))
  have h244 : TopologyByExample.CountableKNetwork (ℕ → Bool) := propLogic0 (TopologyByExample.CountableKNetwork (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) fact133 h249
  exact h244

private theorem fact135 : TopologyByExample.CountableNetwork (ℕ → Bool) := by
  have h250 : (TopologyByExample.CountableKNetwork (ℕ → Bool)) → (TopologyByExample.CountableNetwork (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : TopologyByExample.CountableKNetwork (ℕ → Bool) := h1
    exact («conditional_rule.countable-k-network-implies-countable-network» (X := X) : TopologyByExample.CountableNetwork (ℕ → Bool))
  have h243 : TopologyByExample.CountableNetwork (ℕ → Bool) := propLogic1 (TopologyByExample.CountableKNetwork (ℕ → Bool)) (TopologyByExample.CountableNetwork (ℕ → Bool)) fact134 h250
  exact h243

private theorem fact136 : (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.CountableNetwork (ℕ → Bool) := by
  have h251 : (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) → (TopologyByExample.CountableNetwork (ℕ → Bool)) → ((RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.CountableNetwork (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1 h2
    let : TopologyByExample.CountableNetwork (ℕ → Bool) := h2
    exact («conditional_rule.regular-hausdorff-countable-network-implies-cosmic» (X := X) (h1 := h1) : (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.CountableNetwork (ℕ → Bool))
  have h227 : (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.CountableNetwork (ℕ → Bool) := propLogic9 ((RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.CountableNetwork (ℕ → Bool)) (TopologyByExample.CountableNetwork (ℕ → Bool)) (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) fact130 fact135 h251
  exact h227

private theorem fact137 : CompactSpace (ℕ → Bool) := by
  have h254 : ((CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool)) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-compact» (X := X) : (CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool))
  have h253 : CompactSpace (ℕ → Bool) := propLogic7 (CompactSpace Bool) (CompactSpace (ℕ → Bool)) fact120 h254
  exact h253

private theorem fact138 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable

private theorem condition139 : Nonempty (ℕ → Bool) := by
  have h255 : Nonempty (ℕ → Bool) := inferInstance
  exact h255

private theorem fact140 : ∃ o : CompleteLinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) inferInstance o.toLinearOrder.toPartialOrder.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h256 : Nonempty (ℕ → Bool) := condition139
    have h257 : (CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : CompleteLinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) inferInstance o.toLinearOrder.toPartialOrder.toPreorder) := by
      clear * - h256
      let X : Type _ := ℕ → Bool
      let : Nonempty (ℕ → Bool) := h256
      intro h1 h2
      let : CompactSpace (ℕ → Bool) := h1
      first
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := h2) : ∃ o : CompleteLinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) inferInstance o.toLinearOrder.toPartialOrder.toPreorder)
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : ∃ o : CompleteLinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) inferInstance o.toLinearOrder.toPartialOrder.toPreorder)
    have h252 : ∃ o : CompleteLinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) inferInstance o.toLinearOrder.toPartialOrder.toPreorder := propLogic8 (CompactSpace (ℕ → Bool)) (∃ o : CompleteLinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) inferInstance o.toLinearOrder.toPartialOrder.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact137 fact138 h257
    exact h252

private theorem fact141 : TopologyByExample.SigmaLocallyFiniteBase Bool := by
  have h262 : (DiscreteTopology Bool) → (TopologyByExample.SigmaLocallyFiniteBase Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : DiscreteTopology Bool := h1
    exact («conditional_rule.discrete-implies-sigma-locally-finite-base» (X := X) : TopologyByExample.SigmaLocallyFiniteBase Bool)
  have h261 : TopologyByExample.SigmaLocallyFiniteBase Bool := propLogic1 (DiscreteTopology Bool) (TopologyByExample.SigmaLocallyFiniteBase Bool) fact126 h262
  exact h261

private theorem fact142 : TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool) := by
  have h263 : ((TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool)) ↔ (TopologyByExample.SigmaLocallyFiniteBase Bool)) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-sigma-locally-finite-base» (X := X) : (TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool)) ↔ (TopologyByExample.SigmaLocallyFiniteBase Bool))
  have h260 : TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool) := propLogic7 (TopologyByExample.SigmaLocallyFiniteBase Bool) (TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool)) fact141 h263
  exact h260

private theorem fact143 : TopologyByExample.SigmaLocallyFiniteKNetwork (ℕ → Bool) := by
  have h264 : (TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool)) → (TopologyByExample.SigmaLocallyFiniteKNetwork (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool) := h1
    exact («conditional_rule.sigma-locally-finite-base-implies-sigma-locally-finite-k-network» (X := X) : TopologyByExample.SigmaLocallyFiniteKNetwork (ℕ → Bool))
  have h259 : TopologyByExample.SigmaLocallyFiniteKNetwork (ℕ → Bool) := propLogic1 (TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool)) (TopologyByExample.SigmaLocallyFiniteKNetwork (ℕ → Bool)) fact142 h264
  exact h259

private theorem fact144 : TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool) := by
  have h265 : (TopologyByExample.SigmaLocallyFiniteKNetwork (ℕ → Bool)) → (TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteKNetwork (ℕ → Bool) := h1
    exact («conditional_rule.sigma-locally-finite-k-network-implies-sigma-locally-finite-network» (X := X) : TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool))
  have h258 : TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool) := propLogic1 (TopologyByExample.SigmaLocallyFiniteKNetwork (ℕ → Bool)) (TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool)) fact143 h265
  exact h258

private theorem fact145 : ZeroDimensionalSpace Bool := by
  have h269 : (DiscreteTopology Bool) → (ZeroDimensionalSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : DiscreteTopology Bool := h1
    exact («conditional_rule.discrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace Bool)
  have h268 : ZeroDimensionalSpace Bool := propLogic1 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) fact126 h269
  exact h268

private theorem fact146 : ZeroDimensionalSpace (ℕ → Bool) := by
  have h270 : ((ZeroDimensionalSpace (ℕ → Bool)) ↔ (ZeroDimensionalSpace Bool)) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-zero-dimensional» (X := X) : (ZeroDimensionalSpace (ℕ → Bool)) ↔ (ZeroDimensionalSpace Bool))
  have h267 : ZeroDimensionalSpace (ℕ → Bool) := propLogic7 (ZeroDimensionalSpace Bool) (ZeroDimensionalSpace (ℕ → Bool)) fact145 h270
  exact h267

private theorem fact147 : LindelofSpace (ℕ → Bool) := by
  have h272 : (SecondCountableTopology (ℕ → Bool)) → (LindelofSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : SecondCountableTopology (ℕ → Bool) := h1
    exact («conditional_rule.second-countable-implies-lindelof» (X := X) : LindelofSpace (ℕ → Bool))
  have h271 : LindelofSpace (ℕ → Bool) := propLogic0 (LindelofSpace (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) fact133 h272
  exact h271

private theorem fact148 : TopologyByExample.UltraparacompactSpace (ℕ → Bool) := by
  have h273 : (ZeroDimensionalSpace (ℕ → Bool)) → (LindelofSpace (ℕ → Bool)) → (TopologyByExample.UltraparacompactSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1 h2
    let : ZeroDimensionalSpace (ℕ → Bool) := h1
    let : LindelofSpace (ℕ → Bool) := h2
    exact («conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := X) : TopologyByExample.UltraparacompactSpace (ℕ → Bool))
  have h266 : TopologyByExample.UltraparacompactSpace (ℕ → Bool) := propLogic10 (LindelofSpace (ℕ → Bool)) (TopologyByExample.UltraparacompactSpace (ℕ → Bool)) (ZeroDimensionalSpace (ℕ → Bool)) fact146 fact147 h273
  exact h266

private theorem fact149 : TopologyByExample.BihomogeneousSpace Bool := by
  have h278 : (TopologyByExample.AdmitsTopologicalGroupStructure Bool) → (TopologyByExample.BihomogeneousSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure Bool := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace Bool)
  have h277 : TopologyByExample.BihomogeneousSpace Bool := propLogic1 (TopologyByExample.AdmitsTopologicalGroupStructure Bool) (TopologyByExample.BihomogeneousSpace Bool) fact122 h278
  exact h277

private theorem fact150 : TopologyByExample.HomogeneousSpace Bool := by
  have h279 : (TopologyByExample.BihomogeneousSpace Bool) → (TopologyByExample.HomogeneousSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.BihomogeneousSpace Bool := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace Bool)
  have h276 : TopologyByExample.HomogeneousSpace Bool := propLogic1 (TopologyByExample.BihomogeneousSpace Bool) (TopologyByExample.HomogeneousSpace Bool) fact149 h279
  exact h276

private theorem fact151 : TopologyByExample.HomogeneousSpace (ℕ → Bool) := by
  have h280 : (TopologyByExample.HomogeneousSpace Bool) → (TopologyByExample.HomogeneousSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.HomogeneousSpace Bool := h1
    exact («conditional_rule.countable-power-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (ℕ → Bool))
  have h275 : TopologyByExample.HomogeneousSpace (ℕ → Bool) := propLogic1 (TopologyByExample.HomogeneousSpace Bool) (TopologyByExample.HomogeneousSpace (ℕ → Bool)) fact150 h280
  exact h275

private theorem fact152 : ¬(Subsingleton Bool) := by
  have h283 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h283
  have h282 : ¬(Subsingleton Bool) := (by
    let X := Bool
    let h_nontrivial := h283
    exact (not_subsingleton X))
  exact h282

private theorem fact153 : ¬(DiscreteTopology (ℕ → Bool)) := by
  have h284 : (((DiscreteTopology (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (DiscreteTopology (ℕ → Bool)))) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-discrete» (X := X) : ((DiscreteTopology (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (DiscreteTopology (ℕ → Bool))))
  have h281 : ¬(DiscreteTopology (ℕ → Bool)) := propLogic11 (DiscreteTopology (ℕ → Bool)) (Subsingleton Bool) fact152 h284
  exact h281

private theorem fact154 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) := by
  have h285 : (TopologyByExample.HomogeneousSpace (ℕ → Bool)) → (TopologyByExample.HasIsolatedPoint (ℕ → Bool)) → (DiscreteTopology (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (ℕ → Bool) := h1
    let : TopologyByExample.HasIsolatedPoint (ℕ → Bool) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (ℕ → Bool))
  have h274 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) := propLogic3 (DiscreteTopology (ℕ → Bool)) (TopologyByExample.HasIsolatedPoint (ℕ → Bool)) (TopologyByExample.HomogeneousSpace (ℕ → Bool)) fact151 fact153 h285
  exact h274

private theorem fact155 : ¬(PreconnectedSpace Bool) := by
  have h290 : (DiscreteTopology Bool) → (PreconnectedSpace Bool) → (Subsingleton Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1 h2
    let : DiscreteTopology Bool := h1
    let : PreconnectedSpace Bool := h2
    exact («conditional_rule.discrete-connected-implies-subsingleton» (X := X) : Subsingleton Bool)
  have h289 : ¬(PreconnectedSpace Bool) := propLogic12 (PreconnectedSpace Bool) (DiscreteTopology Bool) (Subsingleton Bool) fact126 fact152 h290
  exact h289

private theorem fact156 : ¬(TopologyByExample.PathPreconnectedSpace Bool) := by
  have h291 : (TopologyByExample.PathPreconnectedSpace Bool) → (PreconnectedSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.PathPreconnectedSpace Bool := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace Bool)
  have h288 : ¬(TopologyByExample.PathPreconnectedSpace Bool) := propLogic13 (PreconnectedSpace Bool) (TopologyByExample.PathPreconnectedSpace Bool) fact155 h291
  exact h288

private theorem fact157 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) := by
  have h292 : (((LocallyPathConnectedSpace (ℕ → Bool)) → (LocallyPathConnectedSpace Bool)) ∧ ((LocallyPathConnectedSpace (ℕ → Bool)) → (TopologyByExample.PathPreconnectedSpace Bool)) ∧ ((LocallyPathConnectedSpace Bool) → (TopologyByExample.PathPreconnectedSpace Bool) → (LocallyPathConnectedSpace (ℕ → Bool)))) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-locally-path-connected» (X := X) : ((LocallyPathConnectedSpace (ℕ → Bool)) → (LocallyPathConnectedSpace Bool)) ∧ ((LocallyPathConnectedSpace (ℕ → Bool)) → (TopologyByExample.PathPreconnectedSpace Bool)) ∧ ((LocallyPathConnectedSpace Bool) → (TopologyByExample.PathPreconnectedSpace Bool) → (LocallyPathConnectedSpace (ℕ → Bool))))
  have h287 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) := propLogic14 (LocallyPathConnectedSpace Bool) (LocallyPathConnectedSpace (ℕ → Bool)) (TopologyByExample.PathPreconnectedSpace Bool) fact156 h292
  exact h287

private theorem fact158 : ¬(TopologyByExample.LocalHomotopy.LCOne ((ℕ → Bool))) := by
  have h293 : (TopologyByExample.LocalHomotopy.LCOne ((ℕ → Bool))) → (LocallyPathConnectedSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    exact («conditional_rule.lc-one-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (ℕ → Bool))
  have h286 : ¬(TopologyByExample.LocalHomotopy.LCOne ((ℕ → Bool))) := propLogic4 (TopologyByExample.LocalHomotopy.LCOne ((ℕ → Bool))) (LocallyPathConnectedSpace (ℕ → Bool)) fact157 h293
  exact h286

private theorem fact159 : TopologicalSpace.IsCompletelyMetrizableSpace Bool := by
  have h296 : (DiscreteTopology Bool) → (TopologicalSpace.IsCompletelyMetrizableSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : DiscreteTopology Bool := h1
    exact («conditional_rule.discrete-implies-completely-metrizable» (X := X) : TopologicalSpace.IsCompletelyMetrizableSpace Bool)
  have h295 : TopologicalSpace.IsCompletelyMetrizableSpace Bool := propLogic0 (TopologicalSpace.IsCompletelyMetrizableSpace Bool) (DiscreteTopology Bool) fact126 h296
  exact h295

private theorem fact160 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) := by
  have h297 : ((TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace Bool)) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-completely-metrizable» (X := X) : (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace Bool))
  have h294 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) := propLogic7 (TopologicalSpace.IsCompletelyMetrizableSpace Bool) (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool)) fact159 h297
  exact h294

private theorem fact161 : TopologyByExample.EberleinCompactSpace Bool := by
  have h301 : (CompactSpace Bool) → (TopologicalSpace.MetrizableSpace Bool) → (TopologyByExample.EberleinCompactSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1 h2
    let : CompactSpace Bool := h1
    let : TopologicalSpace.MetrizableSpace Bool := h2
    exact («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := X) : TopologyByExample.EberleinCompactSpace Bool)
  have h300 : TopologyByExample.EberleinCompactSpace Bool := propLogic8 (CompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (TopologicalSpace.MetrizableSpace Bool) fact120 fact127 h301
  exact h300

private theorem fact162 : TopologyByExample.CorsonCompactSpace Bool := by
  have h302 : (TopologyByExample.EberleinCompactSpace Bool) → (TopologyByExample.CorsonCompactSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.EberleinCompactSpace Bool := h1
    exact («conditional_rule.eberlein-compact-implies-corson-compact» (X := X) : TopologyByExample.CorsonCompactSpace Bool)
  have h299 : TopologyByExample.CorsonCompactSpace Bool := propLogic0 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) fact161 h302
  exact h299

private theorem fact163 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) := by
  have h303 : (TopologyByExample.CorsonCompactSpace Bool) → (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.CorsonCompactSpace Bool := h1
    exact («conditional_rule.countable-power-corson-compact» (X := X) : TopologyByExample.CorsonCompactSpace (ℕ → Bool))
  have h298 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) := propLogic1 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) fact162 h303
  exact h298

private theorem fact164 : TopologicalSpace.SeparableSpace Bool := by
  have h307 : (SecondCountableTopology Bool) → (TopologicalSpace.SeparableSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : SecondCountableTopology Bool := h1
    exact («conditional_rule.second-countable-implies-separable» (X := X) : TopologicalSpace.SeparableSpace Bool)
  have h306 : TopologicalSpace.SeparableSpace Bool := propLogic1 (SecondCountableTopology Bool) (TopologicalSpace.SeparableSpace Bool) fact132 h307
  exact h306

private theorem fact165 : TopologicalSpace.SeparableSpace (ℕ → Bool) := by
  have h308 : ((TopologicalSpace.SeparableSpace (ℕ → Bool)) ↔ (TopologicalSpace.SeparableSpace Bool)) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-separable» (X := X) : (TopologicalSpace.SeparableSpace (ℕ → Bool)) ↔ (TopologicalSpace.SeparableSpace Bool))
  have h305 : TopologicalSpace.SeparableSpace (ℕ → Bool) := propLogic7 (TopologicalSpace.SeparableSpace Bool) (TopologicalSpace.SeparableSpace (ℕ → Bool)) fact164 h308
  exact h305

private theorem fact166 : TopologyByExample.Cardinals.density (ℕ → Bool) ≤ Cardinal.continuum := by
  have h309 : (TopologicalSpace.SeparableSpace (ℕ → Bool)) → (TopologyByExample.Cardinals.density (ℕ → Bool) ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : TopologicalSpace.SeparableSpace (ℕ → Bool) := h1
    exact («conditional_rule.separable-implies-density-at-most-c» (X := X) : TopologyByExample.Cardinals.density (ℕ → Bool) ≤ Cardinal.continuum)
  have h304 : TopologyByExample.Cardinals.density (ℕ → Bool) ≤ Cardinal.continuum := propLogic0 (TopologyByExample.Cardinals.density (ℕ → Bool) ≤ Cardinal.continuum) (TopologicalSpace.SeparableSpace (ℕ → Bool)) fact165 h309
  exact h304

private theorem fact167 : TopologyByExample.UltrametrizableSpace (ℕ → Bool) := by
  have h311 : (((DiscreteTopology Bool) → (TopologyByExample.UltrametrizableSpace (ℕ → Bool)))) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-discrete-ultrametrizable» (X := X) : ((DiscreteTopology Bool) → (TopologyByExample.UltrametrizableSpace (ℕ → Bool))))
  have h310 : TopologyByExample.UltrametrizableSpace (ℕ → Bool) := propLogic15 (DiscreteTopology Bool) (TopologyByExample.UltrametrizableSpace (ℕ → Bool)) fact126 h311
  exact h310

private theorem fact168 : TopologyByExample.DyadicSpace Bool := by
  have h314 : (CompactSpace Bool) → (TopologicalSpace.MetrizableSpace Bool) → (TopologyByExample.DyadicSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1 h2
    let : CompactSpace Bool := h1
    let : TopologicalSpace.MetrizableSpace Bool := h2
    exact («conditional_rule.compact-metrizable-implies-dyadic» (X := X) : TopologyByExample.DyadicSpace Bool)
  have h313 : TopologyByExample.DyadicSpace Bool := propLogic8 (CompactSpace Bool) (TopologyByExample.DyadicSpace Bool) (TopologicalSpace.MetrizableSpace Bool) fact120 fact127 h314
  exact h313

private theorem fact169 : TopologyByExample.DyadicSpace (ℕ → Bool) := by
  have h315 : (TopologyByExample.DyadicSpace Bool) → (TopologyByExample.DyadicSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.DyadicSpace Bool := h1
    exact («conditional_rule.countable-power-dyadic» (X := X) : TopologyByExample.DyadicSpace (ℕ → Bool))
  have h312 : TopologyByExample.DyadicSpace (ℕ → Bool) := propLogic1 (TopologyByExample.DyadicSpace Bool) (TopologyByExample.DyadicSpace (ℕ → Bool)) fact168 h315
  exact h312

private theorem fact170 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace (ℕ → Bool)) := by
  have h317 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace (ℕ → Bool)) → (LocallyPathConnectedSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace (ℕ → Bool) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (ℕ → Bool))
  have h316 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace (ℕ → Bool)) := propLogic4 (TopologyByExample.LocallyInjectivelyPathConnectedSpace (ℕ → Bool)) (LocallyPathConnectedSpace (ℕ → Bool)) fact157 h317
  exact h316

private theorem fact171 : TopologyByExample.EberleinCompactSpace (ℕ → Bool) := by
  have h319 : (TopologyByExample.EberleinCompactSpace Bool) → (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.EberleinCompactSpace Bool := h1
    exact («conditional_rule.countable-power-eberlein-compact» (X := X) : TopologyByExample.EberleinCompactSpace (ℕ → Bool))
  have h318 : TopologyByExample.EberleinCompactSpace (ℕ → Bool) := propLogic1 (TopologyByExample.EberleinCompactSpace Bool) (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) fact161 h319
  exact h318

private theorem fact172 : TopologyByExample.ScatteredSpace Bool := by
  have h324 : (DiscreteTopology Bool) → (TopologyByExample.ScatteredSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : DiscreteTopology Bool := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace Bool)
  have h323 : TopologyByExample.ScatteredSpace Bool := propLogic1 (DiscreteTopology Bool) (TopologyByExample.ScatteredSpace Bool) fact126 h324
  exact h323

private theorem fact173 : SeqCompactSpace Bool := by
  have h325 : (CompactSpace Bool) → (TopologyByExample.ScatteredSpace Bool) → (SeqCompactSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1 h2
    let : CompactSpace Bool := h1
    let : TopologyByExample.ScatteredSpace Bool := h2
    exact («conditional_rule.compact-scattered-implies-sequentially-compact» (X := X) : SeqCompactSpace Bool)
  have h322 : SeqCompactSpace Bool := propLogic16 (CompactSpace Bool) (TopologyByExample.ScatteredSpace Bool) (SeqCompactSpace Bool) fact120 fact172 h325
  exact h322

private theorem fact174 : SeqCompactSpace (ℕ → Bool) := by
  have h326 : ((SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool)) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-sequentially-compact» (X := X) : (SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool))
  have h321 : SeqCompactSpace (ℕ → Bool) := propLogic7 (SeqCompactSpace Bool) (SeqCompactSpace (ℕ → Bool)) fact173 h326
  exact h321

private theorem fact175 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable

private theorem fact176 : ¬(Finite (ℕ → Bool)) := by
  have h328 : (Finite (ℕ → Bool)) → (Countable (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : Finite (ℕ → Bool) := h1
    exact («conditional_rule.finite-implies-countable» (X := X) : Countable (ℕ → Bool))
  have h327 : ¬(Finite (ℕ → Bool)) := propLogic13 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) fact175 h328
  exact h327

private theorem fact177 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) := by
  have h329 : (SeqCompactSpace (ℕ → Bool)) → (¬(Finite (ℕ → Bool))) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1 h2
    let : SeqCompactSpace (ℕ → Bool) := h1
    exact («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := X) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))
  have h320 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) := propLogic2 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) fact174 fact176 h329
  exact h320

private theorem fact178 : TopologyByExample.CountableDenseHomogeneousSpace Bool := by
  have h334 : (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : DiscreteTopology Bool := h1
    exact («conditional_rule.discrete-implies-countable-dense-homogeneous» (X := X) : TopologyByExample.CountableDenseHomogeneousSpace Bool)
  have h333 : TopologyByExample.CountableDenseHomogeneousSpace Bool := propLogic0 (TopologyByExample.CountableDenseHomogeneousSpace Bool) (DiscreteTopology Bool) fact126 h334
  exact h333

private theorem fact179 : TotallyDisconnectedSpace Bool := by
  have h335 : (CompactSpace Bool) → (TopologyByExample.EmbeddableInRealLine Bool) → (TopologyByExample.CountableDenseHomogeneousSpace Bool) → (TotallyDisconnectedSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1 h2 h3
    let : CompactSpace Bool := h1
    let : TopologyByExample.EmbeddableInRealLine Bool := h2
    let : TopologyByExample.CountableDenseHomogeneousSpace Bool := h3
    exact («conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := X) : TotallyDisconnectedSpace Bool)
  have h332 : TotallyDisconnectedSpace Bool := propLogic17 (CompactSpace Bool) (TopologyByExample.CountableDenseHomogeneousSpace Bool) (TopologyByExample.EmbeddableInRealLine Bool) (TotallyDisconnectedSpace Bool) fact120 fact131 fact178 h335
  exact h332

private theorem fact180 : TotallyDisconnectedSpace (ℕ → Bool) := by
  have h336 : ((TotallyDisconnectedSpace (ℕ → Bool)) ↔ (TotallyDisconnectedSpace Bool)) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-totally-disconnected» (X := X) : (TotallyDisconnectedSpace (ℕ → Bool)) ↔ (TotallyDisconnectedSpace Bool))
  have h331 : TotallyDisconnectedSpace (ℕ → Bool) := propLogic7 (TotallyDisconnectedSpace Bool) (TotallyDisconnectedSpace (ℕ → Bool)) fact179 h336
  exact h331

private theorem fact181 : CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧ TotallyDisconnectedSpace (ℕ → Bool) := by
  have h337 : (CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (TotallyDisconnectedSpace (ℕ → Bool)) → (CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧ TotallyDisconnectedSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1 h2 h3
    let : CompactSpace (ℕ → Bool) := h1
    let : T2Space (ℕ → Bool) := h2
    let : TotallyDisconnectedSpace (ℕ → Bool) := h3
    exact («conditional_rule.conditions-imply-stone-space» (X := X) : CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧ TotallyDisconnectedSpace (ℕ → Bool))
  have h330 : CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧ TotallyDisconnectedSpace (ℕ → Bool) := propLogic18 (CompactSpace (ℕ → Bool)) (CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧ TotallyDisconnectedSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (TotallyDisconnectedSpace (ℕ → Bool)) fact137 fact129 fact180 h337
  exact h330

private theorem fact182 : WeaklyLocallyCompactSpace (ℕ → Bool) := by
  have h340 : (((WeaklyLocallyCompactSpace (ℕ → Bool)) → (CompactSpace Bool)) ∧ ((CompactSpace Bool) → (WeaklyLocallyCompactSpace (ℕ → Bool)))) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-weakly-locally-compact» (X := X) : ((WeaklyLocallyCompactSpace (ℕ → Bool)) → (CompactSpace Bool)) ∧ ((CompactSpace Bool) → (WeaklyLocallyCompactSpace (ℕ → Bool))))
  have h339 : WeaklyLocallyCompactSpace (ℕ → Bool) := propLogic19 (CompactSpace Bool) (WeaklyLocallyCompactSpace (ℕ → Bool)) fact120 h340
  exact h339

private theorem fact183 : SigmaCompactSpace (ℕ → Bool) := by
  have h342 : (((SigmaCompactSpace (ℕ → Bool)) → (CompactSpace Bool)) ∧ ((CompactSpace Bool) → (SigmaCompactSpace (ℕ → Bool)))) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-sigma-compact» (X := X) : ((SigmaCompactSpace (ℕ → Bool)) → (CompactSpace Bool)) ∧ ((CompactSpace Bool) → (SigmaCompactSpace (ℕ → Bool))))
  have h341 : SigmaCompactSpace (ℕ → Bool) := propLogic19 (CompactSpace Bool) (SigmaCompactSpace (ℕ → Bool)) fact120 h342
  exact h341

private theorem fact184 : TopologyByExample.CompactTests.Hemicompact (ℕ → Bool) := by
  have h343 : (WeaklyLocallyCompactSpace (ℕ → Bool)) → (SigmaCompactSpace (ℕ → Bool)) → (TopologyByExample.CompactTests.Hemicompact (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1 h2
    let : WeaklyLocallyCompactSpace (ℕ → Bool) := h1
    let : SigmaCompactSpace (ℕ → Bool) := h2
    exact («conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X := X) : TopologyByExample.CompactTests.Hemicompact (ℕ → Bool))
  have h338 : TopologyByExample.CompactTests.Hemicompact (ℕ → Bool) := propLogic9 (TopologyByExample.CompactTests.Hemicompact (ℕ → Bool)) (SigmaCompactSpace (ℕ → Bool)) (WeaklyLocallyCompactSpace (ℕ → Bool)) fact182 fact183 h343
  exact h338

private theorem fact185 : TopologyByExample.CompactTests.KOmega false (ℕ → Bool) := by
  have h345 : (CompactSpace (ℕ → Bool)) → (TopologyByExample.CompactTests.KOmega false (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : CompactSpace (ℕ → Bool) := h1
    exact («conditional_rule.compact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false (ℕ → Bool))
  have h344 : TopologyByExample.CompactTests.KOmega false (ℕ → Bool) := propLogic1 (CompactSpace (ℕ → Bool)) (TopologyByExample.CompactTests.KOmega false (ℕ → Bool)) fact137 h345
  exact h344

private theorem fact186 : TopologyByExample.StronglyTwoHomogeneousSpace Bool := by
  have h349 : (DiscreteTopology Bool) → (TopologyByExample.StronglyTwoHomogeneousSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : DiscreteTopology Bool := h1
    exact («conditional_rule.discrete-implies-strongly-2-homogeneous» (X := X) : TopologyByExample.StronglyTwoHomogeneousSpace Bool)
  have h348 : TopologyByExample.StronglyTwoHomogeneousSpace Bool := propLogic1 (DiscreteTopology Bool) (TopologyByExample.StronglyTwoHomogeneousSpace Bool) fact126 h349
  exact h348

private theorem fact187 : TotallySeparatedSpace Bool := by
  have h350 : (TopologyByExample.StronglyTwoHomogeneousSpace Bool) → (¬(PreconnectedSpace Bool)) → (TotallySeparatedSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace Bool := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace Bool)
  have h347 : TotallySeparatedSpace Bool := propLogic20 (PreconnectedSpace Bool) (TopologyByExample.StronglyTwoHomogeneousSpace Bool) (TotallySeparatedSpace Bool) fact186 fact155 h350
  exact h347

private theorem fact188 : TotallySeparatedSpace (ℕ → Bool) := by
  have h351 : ((TotallySeparatedSpace (ℕ → Bool)) ↔ (TotallySeparatedSpace Bool)) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-totally-separated» (X := X) : (TotallySeparatedSpace (ℕ → Bool)) ↔ (TotallySeparatedSpace Bool))
  have h346 : TotallySeparatedSpace (ℕ → Bool) := propLogic7 (TotallySeparatedSpace Bool) (TotallySeparatedSpace (ℕ → Bool)) fact187 h351
  exact h346

private theorem fact189 : TopologyByExample.CompactTests.KOneHausdorff (ℕ → Bool) := by
  have h354 : (T2Space (ℕ → Bool)) → (TopologyByExample.CompactTests.KOneHausdorff (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : T2Space (ℕ → Bool) := h1
    exact («conditional_rule.t2-implies-k1-hausdorff» (X := X) : TopologyByExample.CompactTests.KOneHausdorff (ℕ → Bool))
  have h353 : TopologyByExample.CompactTests.KOneHausdorff (ℕ → Bool) := propLogic0 (TopologyByExample.CompactTests.KOneHausdorff (ℕ → Bool)) (T2Space (ℕ → Bool)) fact129 h354
  exact h353

private theorem fact190 : TopologyByExample.CompactTests.KOmega true (ℕ → Bool) := by
  have h355 : (TopologyByExample.CompactTests.KOmega false (ℕ → Bool)) → (TopologyByExample.CompactTests.KOneHausdorff (ℕ → Bool)) → (TopologyByExample.CompactTests.KOmega true (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1 h2
    let : TopologyByExample.CompactTests.KOneHausdorff (ℕ → Bool) := h2
    exact («conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» (X := X) (h1 := h1) : TopologyByExample.CompactTests.KOmega true (ℕ → Bool))
  have h352 : TopologyByExample.CompactTests.KOmega true (ℕ → Bool) := propLogic8 (TopologyByExample.CompactTests.KOmega false (ℕ → Bool)) (TopologyByExample.CompactTests.KOmega true (ℕ → Bool)) (TopologyByExample.CompactTests.KOneHausdorff (ℕ → Bool)) fact185 fact189 h355
  exact h352

private theorem fact191 : TopologyByExample.UltranormalSpace (ℕ → Bool) := by
  have h358 : (TopologyByExample.UltrametrizableSpace (ℕ → Bool)) → (TopologyByExample.UltranormalSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : TopologyByExample.UltrametrizableSpace (ℕ → Bool) := h1
    exact («conditional_rule.ultrametrizable-implies-ultranormal» (X := X) : TopologyByExample.UltranormalSpace (ℕ → Bool))
  have h357 : TopologyByExample.UltranormalSpace (ℕ → Bool) := propLogic1 (TopologyByExample.UltrametrizableSpace (ℕ → Bool)) (TopologyByExample.UltranormalSpace (ℕ → Bool)) fact167 h358
  exact h357

private theorem fact192 : TopologyByExample.StronglyZeroDimensionalSpace (ℕ → Bool) := by
  have h359 : (TopologyByExample.UltranormalSpace (ℕ → Bool)) → (TopologyByExample.StronglyZeroDimensionalSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : TopologyByExample.UltranormalSpace (ℕ → Bool) := h1
    exact («conditional_rule.ultranormal-implies-strongly-zero-dimensional» (X := X) : TopologyByExample.StronglyZeroDimensionalSpace (ℕ → Bool))
  have h356 : TopologyByExample.StronglyZeroDimensionalSpace (ℕ → Bool) := propLogic0 (TopologyByExample.StronglyZeroDimensionalSpace (ℕ → Bool)) (TopologyByExample.UltranormalSpace (ℕ → Bool)) fact191 h359
  exact h356

private theorem fact193 : ¬(TopologyByExample.LocalHomotopy.LocalSimple ((ℕ → Bool))) := by
  have h362 : (TopologyByExample.LocalHomotopy.LocalSimple ((ℕ → Bool))) → (TopologyByExample.LocalHomotopy.LCOne ((ℕ → Bool))) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    exact («conditional_rule.locally-simply-connected-implies-lc-one» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LCOne ((ℕ → Bool)))
  have h361 : ¬(TopologyByExample.LocalHomotopy.LocalSimple ((ℕ → Bool))) := propLogic13 (TopologyByExample.LocalHomotopy.LCOne ((ℕ → Bool))) (TopologyByExample.LocalHomotopy.LocalSimple ((ℕ → Bool))) fact158 h362
  exact h361

private theorem fact194 : ¬(TopologyByExample.LocalHomotopy.LocalContractible ((ℕ → Bool))) := by
  have h363 : (TopologyByExample.LocalHomotopy.LocalContractible ((ℕ → Bool))) → (TopologyByExample.LocalHomotopy.LocalSimple ((ℕ → Bool))) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    exact («conditional_rule.locally-contractible-implies-locally-simply-connected» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LocalSimple ((ℕ → Bool)))
  have h360 : ¬(TopologyByExample.LocalHomotopy.LocalContractible ((ℕ → Bool))) := propLogic4 (TopologyByExample.LocalHomotopy.LocalContractible ((ℕ → Bool))) (TopologyByExample.LocalHomotopy.LocalSimple ((ℕ → Bool))) fact193 h363
  exact h360

private theorem fact195 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) := by
  have h365 : (TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool) := h1
    exact («conditional_rule.locally-embedded-arc-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyInjectivelyPathConnectedSpace (ℕ → Bool))
  have h364 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) := propLogic13 (TopologyByExample.LocallyInjectivelyPathConnectedSpace (ℕ → Bool)) (TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) fact170 h365
  exact h364

private theorem fact196 : TopologicalSpace.MetrizableSpace (ℕ → Bool) := by
  have h369 : ((TopologicalSpace.MetrizableSpace (ℕ → Bool)) ↔ (TopologicalSpace.MetrizableSpace Bool)) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-metrizable» (X := X) : (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ↔ (TopologicalSpace.MetrizableSpace Bool))
  have h368 : TopologicalSpace.MetrizableSpace (ℕ → Bool) := propLogic7 (TopologicalSpace.MetrizableSpace Bool) (TopologicalSpace.MetrizableSpace (ℕ → Bool)) fact127 h369
  exact h368

private theorem fact197 : PerfectlyNormalSpace (ℕ → Bool) := by
  have h370 : (TopologicalSpace.MetrizableSpace (ℕ → Bool)) → (PerfectlyNormalSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : TopologicalSpace.MetrizableSpace (ℕ → Bool) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (ℕ → Bool))
  have h367 : PerfectlyNormalSpace (ℕ → Bool) := propLogic1 (TopologicalSpace.MetrizableSpace (ℕ → Bool)) (PerfectlyNormalSpace (ℕ → Bool)) fact196 h370
  exact h367

private theorem fact198 : TopologyByExample.HasCofiniteTopology Bool := by
  have h374 : (DiscreteTopology Bool) → (Finite Bool) → (TopologyByExample.HasCofiniteTopology Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1 h2
    let : DiscreteTopology Bool := h1
    let : Finite Bool := h2
    exact («conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := X) : TopologyByExample.HasCofiniteTopology Bool)
  have h373 : TopologyByExample.HasCofiniteTopology Bool := propLogic16 (DiscreteTopology Bool) (Finite Bool) (TopologyByExample.HasCofiniteTopology Bool) fact126 fact117 h374
  exact h373

private theorem fact199 : T1Space Bool := by
  have h375 : (TopologyByExample.HasCofiniteTopology Bool) → (T1Space Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.HasCofiniteTopology Bool := h1
    exact («conditional_rule.has-cofinite-topology-implies-t1» (X := X) : T1Space Bool)
  have h372 : T1Space Bool := propLogic1 (TopologyByExample.HasCofiniteTopology Bool) (T1Space Bool) fact198 h375
  exact h372

private theorem fact200 : T1Space (ℕ → Bool) := by
  have h376 : ((T1Space (ℕ → Bool)) ↔ (T1Space Bool)) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-t1» (X := X) : (T1Space (ℕ → Bool)) ↔ (T1Space Bool))
  have h371 : T1Space (ℕ → Bool) := propLogic7 (T1Space Bool) (T1Space (ℕ → Bool)) fact199 h376
  exact h371

private theorem fact201 : PerfectlyNormalSpace (ℕ → Bool) ∧ T1Space (ℕ → Bool) := by
  have h377 : (PerfectlyNormalSpace (ℕ → Bool)) → (T1Space (ℕ → Bool)) → (PerfectlyNormalSpace (ℕ → Bool) ∧ T1Space (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1 h2
    let : PerfectlyNormalSpace (ℕ → Bool) := h1
    let : T1Space (ℕ → Bool) := h2
    exact («conditional_rule.conditions-imply-perfectly-normal-t1» (X := X) : PerfectlyNormalSpace (ℕ → Bool) ∧ T1Space (ℕ → Bool))
  have h366 : PerfectlyNormalSpace (ℕ → Bool) ∧ T1Space (ℕ → Bool) := propLogic8 (PerfectlyNormalSpace (ℕ → Bool)) (PerfectlyNormalSpace (ℕ → Bool) ∧ T1Space (ℕ → Bool)) (T1Space (ℕ → Bool)) fact197 fact200 h377
  exact h366

private theorem fact202 : SpectralSpace (ℕ → Bool) := by
  have h379 : (CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧ TotallyDisconnectedSpace (ℕ → Bool)) → (SpectralSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    exact («conditional_rule.stone-space-implies-spectral» (X := X) (h1 := h1) : SpectralSpace (ℕ → Bool))
  have h378 : SpectralSpace (ℕ → Bool) := propLogic0 (SpectralSpace (ℕ → Bool)) (CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧ TotallyDisconnectedSpace (ℕ → Bool)) fact181 h379
  exact h378

private theorem fact203 : TopologicalSpace.SeparableSpace (ℕ → Bool) ∧ TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) := by
  have h381 : (TopologicalSpace.SeparableSpace (ℕ → Bool)) → (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool)) → (TopologicalSpace.SeparableSpace (ℕ → Bool) ∧ TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1 h2
    let : TopologicalSpace.SeparableSpace (ℕ → Bool) := h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) := h2
    exact («conditional_rule.conditions-imply-polish» (X := X) : TopologicalSpace.SeparableSpace (ℕ → Bool) ∧ TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool))
  have h380 : TopologicalSpace.SeparableSpace (ℕ → Bool) ∧ TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) := propLogic10 (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool)) (TopologicalSpace.SeparableSpace (ℕ → Bool) ∧ TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool)) (TopologicalSpace.SeparableSpace (ℕ → Bool)) fact165 fact160 h381
  exact h380

private theorem fact204 : TopologyByExample.Develop.Developable (ℕ → Bool) := by
  have h384 : (TopologicalSpace.MetrizableSpace (ℕ → Bool)) → (TopologyByExample.Develop.Developable (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : TopologicalSpace.MetrizableSpace (ℕ → Bool) := h1
    exact («conditional_rule.metrizable-implies-developable» (X := X) : TopologyByExample.Develop.Developable (ℕ → Bool))
  have h383 : TopologyByExample.Develop.Developable (ℕ → Bool) := propLogic0 (TopologyByExample.Develop.Developable (ℕ → Bool)) (TopologicalSpace.MetrizableSpace (ℕ → Bool)) fact196 h384
  exact h383

private theorem fact205 : TopologyByExample.Develop.Semi (ℕ → Bool) := by
  have h385 : (TopologyByExample.Develop.Developable (ℕ → Bool)) → (T1Space (ℕ → Bool)) → (TopologyByExample.Develop.Semi (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1 h2
    let : TopologyByExample.Develop.Developable (ℕ → Bool) := h1
    let : T1Space (ℕ → Bool) := h2
    exact («conditional_rule.developable-t1-implies-semimetrizable» (X := X) : TopologyByExample.Develop.Semi (ℕ → Bool))
  have h382 : TopologyByExample.Develop.Semi (ℕ → Bool) := propLogic8 (TopologyByExample.Develop.Developable (ℕ → Bool)) (TopologyByExample.Develop.Semi (ℕ → Bool)) (T1Space (ℕ → Bool)) fact204 fact200 h385
  exact h382

private theorem fact206 : (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool) := by
  have h387 : (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) → (TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool)) → ((RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1 h2
    let : TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool) := h2
    exact («conditional_rule.regular-hausdorff-sigma-locally-finite-network-implies-sigma-space» (X := X) (h1 := h1) : (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool))
  have h386 : (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool) := propLogic16 (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) (TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool)) ((RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool)) fact130 fact144 h387
  exact h386

private theorem fact207 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion

private theorem fact208 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) := by
  have h390 : ((TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) ↔ (TopologyByExample.PathPreconnectedSpace Bool)) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-path-connected» (X := X) : (TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) ↔ (TopologyByExample.PathPreconnectedSpace Bool))
  have h389 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) := propLogic21 (TopologyByExample.PathPreconnectedSpace Bool) (TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) fact156 h390
  exact h389

private theorem fact209 : ¬(TopologyByExample.InjectivelyPathConnectedSpace (ℕ → Bool)) := by
  have h391 : (TopologyByExample.InjectivelyPathConnectedSpace (ℕ → Bool)) → (TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : TopologyByExample.InjectivelyPathConnectedSpace (ℕ → Bool) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (ℕ → Bool))
  have h388 : ¬(TopologyByExample.InjectivelyPathConnectedSpace (ℕ → Bool)) := propLogic4 (TopologyByExample.InjectivelyPathConnectedSpace (ℕ → Bool)) (TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) fact208 h391
  exact h388

private theorem fact210 : ¬(PreconnectedSpace (ℕ → Bool)) := by
  have h394 : ((PreconnectedSpace (ℕ → Bool)) ↔ (PreconnectedSpace Bool)) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-connected» (X := X) : (PreconnectedSpace (ℕ → Bool)) ↔ (PreconnectedSpace Bool))
  have h393 : ¬(PreconnectedSpace (ℕ → Bool)) := propLogic21 (PreconnectedSpace Bool) (PreconnectedSpace (ℕ → Bool)) fact155 h394
  exact h393

private theorem fact211 : ¬(CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧ PreconnectedSpace (ℕ → Bool)) := by
  have h395 : (CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧ PreconnectedSpace (ℕ → Bool)) → (PreconnectedSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    exact («conditional_rule.continuum-space-implies-connected» (X := X) (h1 := h1) : PreconnectedSpace (ℕ → Bool))
  have h392 : ¬(CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧ PreconnectedSpace (ℕ → Bool)) := propLogic13 (PreconnectedSpace (ℕ → Bool)) (CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧ PreconnectedSpace (ℕ → Bool)) fact210 h395
  exact h392

private theorem fact212 : ¬(TopologyByExample.ArcConnectedSpace (ℕ → Bool)) := by
  have h397 : (TopologyByExample.ArcConnectedSpace (ℕ → Bool)) → (TopologyByExample.InjectivelyPathConnectedSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    let : TopologyByExample.ArcConnectedSpace (ℕ → Bool) := h1
    exact («conditional_rule.embedded-arc-connected-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace (ℕ → Bool))
  have h396 : ¬(TopologyByExample.ArcConnectedSpace (ℕ → Bool)) := propLogic13 (TopologyByExample.InjectivelyPathConnectedSpace (ℕ → Bool)) (TopologyByExample.ArcConnectedSpace (ℕ → Bool)) fact209 h397
  exact h396

private theorem fact213 : ¬(IndiscreteTopology Bool) := by
  have h401 : (DiscreteTopology Bool) → (IndiscreteTopology Bool) → (Subsingleton Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1 h2
    let : DiscreteTopology Bool := h1
    let : IndiscreteTopology Bool := h2
    exact («conditional_rule.discrete-indiscrete-implies-subsingleton» (X := X) : Subsingleton Bool)
  have h400 : ¬(IndiscreteTopology Bool) := propLogic22 (DiscreteTopology Bool) (IndiscreteTopology Bool) (Subsingleton Bool) fact126 fact152 h401
  exact h400

private theorem fact214 : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) := by
  have h402 : (((IndiscreteTopology Bool) → (IndiscreteTopology (ℕ → Bool))) ∧ ((TopologyByExample.PSpace (ℕ → Bool)) → (IndiscreteTopology Bool)) ∧ ((TopologicalSpace.NoetherianSpace (ℕ → Bool)) → (IndiscreteTopology Bool))) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-indiscrete» (X := X) : ((IndiscreteTopology Bool) → (IndiscreteTopology (ℕ → Bool))) ∧ ((TopologyByExample.PSpace (ℕ → Bool)) → (IndiscreteTopology Bool)) ∧ ((TopologicalSpace.NoetherianSpace (ℕ → Bool)) → (IndiscreteTopology Bool)))
  have h399 : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) := propLogic23 (IndiscreteTopology Bool) (IndiscreteTopology (ℕ → Bool)) (TopologicalSpace.NoetherianSpace (ℕ → Bool)) (TopologyByExample.PSpace (ℕ → Bool)) fact213 h402
  exact h399

private theorem fact215 : ¬(Finite (TopologicalSpace.Opens (ℕ → Bool))) := by
  have h403 : (Finite (TopologicalSpace.Opens (ℕ → Bool))) → (TopologicalSpace.NoetherianSpace (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1
    exact («conditional_rule.finitely-many-open-sets-implies-noetherian» (X := X) (h1 := h1) : TopologicalSpace.NoetherianSpace (ℕ → Bool))
  have h398 : ¬(Finite (TopologicalSpace.Opens (ℕ → Bool))) := propLogic4 (Finite (TopologicalSpace.Opens (ℕ → Bool))) (TopologicalSpace.NoetherianSpace (ℕ → Bool)) fact214 h403
  exact h398

private theorem fact216 : ¬(TopologyByExample.LocallyCountableSpace (ℕ → Bool)) := by
  have h405 : (TopologyByExample.LocallyCountableSpace (ℕ → Bool)) → (LindelofSpace (ℕ → Bool)) → (Countable (ℕ → Bool)) := by
    clear * -
    let X : Type _ := ℕ → Bool
    intro h1 h2
    let : TopologyByExample.LocallyCountableSpace (ℕ → Bool) := h1
    let : LindelofSpace (ℕ → Bool) := h2
    exact («conditional_rule.locally-countable-lindelof-implies-countable» (X := X) : Countable (ℕ → Bool))
  have h404 : ¬(TopologyByExample.LocallyCountableSpace (ℕ → Bool)) := propLogic24 (Countable (ℕ → Bool)) (LindelofSpace (ℕ → Bool)) (TopologyByExample.LocallyCountableSpace (ℕ → Bool)) fact147 fact175 h405
  exact h404

private theorem fact217 : TopologyByExample.TotallyPathDisconnectedSpace Bool := by
  have h408 : (TotallyDisconnectedSpace Bool) → (TopologyByExample.TotallyPathDisconnectedSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TotallyDisconnectedSpace Bool := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace Bool)
  have h407 : TopologyByExample.TotallyPathDisconnectedSpace Bool := propLogic1 (TotallyDisconnectedSpace Bool) (TopologyByExample.TotallyPathDisconnectedSpace Bool) fact179 h408
  exact h407

private theorem fact218 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) := by
  have h409 : ((TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace Bool)) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-totally-path-disconnected» (X := X) : (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace Bool))
  have h406 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) := propLogic7 (TopologyByExample.TotallyPathDisconnectedSpace Bool) (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool)) fact217 h409
  exact h406

private theorem fact219 : ¬(TopologyByExample.UltraconnectedSpace Bool) := by
  have h412 : (TopologyByExample.UltraconnectedSpace Bool) → (TopologyByExample.PathPreconnectedSpace Bool) := by
    clear * -
    let X : Type _ := Bool
    intro h1
    let : TopologyByExample.UltraconnectedSpace Bool := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace Bool)
  have h411 : ¬(TopologyByExample.UltraconnectedSpace Bool) := propLogic13 (TopologyByExample.PathPreconnectedSpace Bool) (TopologyByExample.UltraconnectedSpace Bool) fact156 h412
  exact h411

private theorem fact220 : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) := by
  have h413 : (((TopologyByExample.ScottTopologySpace (ℕ → Bool)) → (TopologyByExample.ScottTopologySpace Bool)) ∧ ((TopologyByExample.ScottTopologySpace (ℕ → Bool)) → (TopologyByExample.UltraconnectedSpace Bool)) ∧ ((TopologyByExample.ScottTopologySpace Bool) → (FirstCountableTopology Bool) → (TopologyByExample.CSpace Bool) → (TopologyByExample.UltraconnectedSpace Bool) → (TopologyByExample.ScottTopologySpace (ℕ → Bool)))) := by
    clear * -
    let X : Type _ := Bool
    exact («conditional_rule.countable-power-scott» (X := X) : ((TopologyByExample.ScottTopologySpace (ℕ → Bool)) → (TopologyByExample.ScottTopologySpace Bool)) ∧ ((TopologyByExample.ScottTopologySpace (ℕ → Bool)) → (TopologyByExample.UltraconnectedSpace Bool)) ∧ ((TopologyByExample.ScottTopologySpace Bool) → (FirstCountableTopology Bool) → (TopologyByExample.CSpace Bool) → (TopologyByExample.UltraconnectedSpace Bool) → (TopologyByExample.ScottTopologySpace (ℕ → Bool))))
  have h410 : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) := propLogic25 (TopologyByExample.CSpace Bool) (FirstCountableTopology Bool) (TopologyByExample.ScottTopologySpace Bool) (TopologyByExample.ScottTopologySpace (ℕ → Bool)) (TopologyByExample.UltraconnectedSpace Bool) fact219 h413
  exact h410

private theorem fact221 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology

private theorem fact222 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h417 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h416 : T2Space TopologyByExample.LongRay := propLogic1 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact221 h417
    exact h416

private theorem fact223 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace

private theorem fact224 : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.LongRay := by
  have h418 : (T2Space TopologyByExample.LongRay) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay) → (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1 h2
    let : T2Space TopologyByExample.LongRay := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.LongRay)
  have h415 : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.LongRay := propLogic9 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.LongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay) (T2Space TopologyByExample.LongRay) fact222 fact223 h418
  exact h415

private theorem fact225 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongRay := by
  have h419 : (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.LongRay) → (T2Space TopologyByExample.LongRay) → (TopologyByExample.ArcConnectedSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1 h2
    let : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.LongRay := h1
    let : T2Space TopologyByExample.LongRay := h2
    exact («conditional_rule.arc-connected-t2-implies-embedded-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace TopologyByExample.LongRay)
  have h414 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongRay := propLogic8 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.LongRay) (TopologyByExample.ArcConnectedSpace TopologyByExample.LongRay) (T2Space TopologyByExample.LongRay) fact224 fact222 h419
  exact h414

private theorem fact226 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace

private theorem fact227 : CountablyCompactSpace TopologyByExample.LongRay := by
  have h423 : (SeqCompactSpace TopologyByExample.LongRay) → (CountablyCompactSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : SeqCompactSpace TopologyByExample.LongRay := h1
    exact («conditional_rule.sequentially-compact-implies-countably-compact» (X := X) : CountablyCompactSpace TopologyByExample.LongRay)
  have h422 : CountablyCompactSpace TopologyByExample.LongRay := propLogic0 (CountablyCompactSpace TopologyByExample.LongRay) (SeqCompactSpace TopologyByExample.LongRay) fact226 h423
  exact h422

private theorem fact228 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace

private theorem fact229 : ¬(ParacompactSpace TopologyByExample.LongRay) := by
  have h424 : (ParacompactSpace TopologyByExample.LongRay) → (CountablyCompactSpace TopologyByExample.LongRay) → (CompactSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1 h2
    let : ParacompactSpace TopologyByExample.LongRay := h1
    let : CountablyCompactSpace TopologyByExample.LongRay := h2
    exact («conditional_rule.paracompact-countably-compact-implies-compact» (X := X) : CompactSpace TopologyByExample.LongRay)
  have h421 : ¬(ParacompactSpace TopologyByExample.LongRay) := propLogic24 (CompactSpace TopologyByExample.LongRay) (CountablyCompactSpace TopologyByExample.LongRay) (ParacompactSpace TopologyByExample.LongRay) fact227 fact228 h424
  exact h421

private theorem fact230 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LongRay) := by
  have h425 : (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LongRay) → (ParacompactSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LongRay := h1
    exact («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.LongRay)
  have h420 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LongRay) := propLogic4 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LongRay) (ParacompactSpace TopologyByExample.LongRay) fact229 h425
  exact h420

private theorem fact231 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.LongRay.bddAbove_of_countable

private theorem fact232 : ¬(LindelofSpace TopologyByExample.LongRay) := by
  have h427 : (LindelofSpace TopologyByExample.LongRay) → (TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : LindelofSpace TopologyByExample.LongRay := h1
    exact («conditional_rule.lindelof-implies-weakly-lindelof» (X := X) : TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay)
  have h426 : ¬(LindelofSpace TopologyByExample.LongRay) := propLogic4 (LindelofSpace TopologyByExample.LongRay) (TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) fact231 h427
  exact h426

private theorem fact233 : TopologyByExample.LocalModels.Charts TopologyByExample.LongRay (Set.Ici (0 : ℝ)) := TopologyByExample.LocalModels.long_ray

private theorem fact234 : TopologyByExample.LocalModels.Fixed true TopologyByExample.LongRay := by
  have h430 : (TopologyByExample.LocalModels.Charts TopologyByExample.LongRay (Set.Ici (0 : ℝ))) → (TopologyByExample.LocalModels.Fixed true TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    exact («conditional_rule.locally-half-line-implies-locally-n-euclidean-half-space» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Fixed true TopologyByExample.LongRay)
  have h429 : TopologyByExample.LocalModels.Fixed true TopologyByExample.LongRay := propLogic1 (TopologyByExample.LocalModels.Charts TopologyByExample.LongRay (Set.Ici (0 : ℝ))) (TopologyByExample.LocalModels.Fixed true TopologyByExample.LongRay) fact233 h430
  exact h429

private theorem fact235 : TopologyByExample.LocalModels.Variable true TopologyByExample.LongRay := by
  have h431 : (TopologyByExample.LocalModels.Fixed true TopologyByExample.LongRay) → (TopologyByExample.LocalModels.Variable true TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    exact («conditional_rule.locally-n-euclidean-half-space-implies-locally-euclidean-half-space» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Variable true TopologyByExample.LongRay)
  have h428 : TopologyByExample.LocalModels.Variable true TopologyByExample.LongRay := propLogic0 (TopologyByExample.LocalModels.Variable true TopologyByExample.LongRay) (TopologyByExample.LocalModels.Fixed true TopologyByExample.LongRay) fact234 h431
  exact h428

private theorem fact236 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.LongRay) := by
  have h433 : (TopologyByExample.MetacompactSpace TopologyByExample.LongRay) → (CountablyCompactSpace TopologyByExample.LongRay) → (CompactSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1 h2
    let : TopologyByExample.MetacompactSpace TopologyByExample.LongRay := h1
    let : CountablyCompactSpace TopologyByExample.LongRay := h2
    exact («conditional_rule.metacompact-countably-compact-implies-compact» (X := X) : CompactSpace TopologyByExample.LongRay)
  have h432 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.LongRay) := propLogic24 (CompactSpace TopologyByExample.LongRay) (CountablyCompactSpace TopologyByExample.LongRay) (TopologyByExample.MetacompactSpace TopologyByExample.LongRay) fact227 fact228 h433
  exact h432

private theorem fact237 : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.LongRay) := by
  have h436 : (CountablyCompactSpace TopologyByExample.LongRay) → (TopologyByExample.MetaLindelofSpace TopologyByExample.LongRay) → (CompactSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.LongRay := h1
    let : TopologyByExample.MetaLindelofSpace TopologyByExample.LongRay := h2
    exact («conditional_rule.countably-compact-meta-lindelof-implies-compact» (X := X) : CompactSpace TopologyByExample.LongRay)
  have h435 : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.LongRay) := propLogic26 (CompactSpace TopologyByExample.LongRay) (CountablyCompactSpace TopologyByExample.LongRay) (TopologyByExample.MetaLindelofSpace TopologyByExample.LongRay) fact227 fact228 h436
  exact h435

private theorem fact238 : ¬(TopologyByExample.ParaLindelofSpace TopologyByExample.LongRay) := by
  have h437 : (TopologyByExample.ParaLindelofSpace TopologyByExample.LongRay) → (TopologyByExample.MetaLindelofSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : TopologyByExample.ParaLindelofSpace TopologyByExample.LongRay := h1
    exact («conditional_rule.para-lindelof-implies-meta-lindelof» (X := X) : TopologyByExample.MetaLindelofSpace TopologyByExample.LongRay)
  have h434 : ¬(TopologyByExample.ParaLindelofSpace TopologyByExample.LongRay) := propLogic13 (TopologyByExample.MetaLindelofSpace TopologyByExample.LongRay) (TopologyByExample.ParaLindelofSpace TopologyByExample.LongRay) fact237 h437
  exact h434

private theorem fact239 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition

private theorem fact240 : ¬(HereditarilyLindelofSpace TopologyByExample.LongRay) := by
  have h442 : (HereditarilyLindelofSpace TopologyByExample.LongRay) → (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : HereditarilyLindelofSpace TopologyByExample.LongRay := h1
    exact («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h441 : ¬(HereditarilyLindelofSpace TopologyByExample.LongRay) := propLogic13 (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.LongRay) fact239 h442
  exact h441

private theorem fact241 : ¬(TopologyByExample.CountableNetwork TopologyByExample.LongRay) := by
  have h443 : (TopologyByExample.CountableNetwork TopologyByExample.LongRay) → (HereditarilyLindelofSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : TopologyByExample.CountableNetwork TopologyByExample.LongRay := h1
    exact («conditional_rule.countable-network-implies-hereditarily-lindelof» (X := X) : HereditarilyLindelofSpace TopologyByExample.LongRay)
  have h440 : ¬(TopologyByExample.CountableNetwork TopologyByExample.LongRay) := propLogic4 (TopologyByExample.CountableNetwork TopologyByExample.LongRay) (HereditarilyLindelofSpace TopologyByExample.LongRay) fact240 h443
  exact h440

private theorem fact242 : ¬(TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.LongRay) := by
  have h444 : (CountablyCompactSpace TopologyByExample.LongRay) → (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.LongRay) → (TopologyByExample.CountableNetwork TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.LongRay := h1
    let : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.LongRay := h2
    exact («conditional_rule.countably-compact-sigma-locally-finite-network-implies-countable-network» (X := X) : TopologyByExample.CountableNetwork TopologyByExample.LongRay)
  have h439 : ¬(TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.LongRay) := propLogic26 (TopologyByExample.CountableNetwork TopologyByExample.LongRay) (CountablyCompactSpace TopologyByExample.LongRay) (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.LongRay) fact227 fact241 h444
  exact h439

private theorem fact243 : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.LongRay) := by
  have h445 : (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.LongRay) → (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.LongRay := h1
    exact («conditional_rule.sigma-locally-finite-k-network-implies-sigma-locally-finite-network» (X := X) : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.LongRay)
  have h438 : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.LongRay) := propLogic4 (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.LongRay) (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.LongRay) fact242 h445
  exact h438

private theorem fact244 : ¬(SigmaCompactSpace TopologyByExample.LongRay) := by
  have h448 : (SigmaCompactSpace TopologyByExample.LongRay) → (LindelofSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : SigmaCompactSpace TopologyByExample.LongRay := h1
    exact («conditional_rule.sigma-compact-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.LongRay)
  have h447 : ¬(SigmaCompactSpace TopologyByExample.LongRay) := propLogic13 (LindelofSpace TopologyByExample.LongRay) (SigmaCompactSpace TopologyByExample.LongRay) fact232 h448
  exact h447

private theorem fact245 : ¬(SigmaCompactSpace TopologyByExample.LongRay ∧ WeaklyLocallyCompactSpace TopologyByExample.LongRay) := by
  have h449 : (SigmaCompactSpace TopologyByExample.LongRay ∧ WeaklyLocallyCompactSpace TopologyByExample.LongRay) → (SigmaCompactSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    exact («conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := X) (h1 := h1) : SigmaCompactSpace TopologyByExample.LongRay)
  have h446 : ¬(SigmaCompactSpace TopologyByExample.LongRay ∧ WeaklyLocallyCompactSpace TopologyByExample.LongRay) := propLogic13 (SigmaCompactSpace TopologyByExample.LongRay) (SigmaCompactSpace TopologyByExample.LongRay ∧ WeaklyLocallyCompactSpace TopologyByExample.LongRay) fact244 h449
  exact h446

private theorem fact246 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace

private theorem fact247 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) := by
  have h451 : (TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) → (PerfectlyNormalSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.LongRay := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.LongRay)
  have h450 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) := propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) (PerfectlyNormalSpace TopologyByExample.LongRay) fact246 h451
  exact h450

private theorem fact248 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) := by
  have h454 : (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) → (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.LongRay := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h453 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) := propLogic13 (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) fact239 h454
  exact h453

private theorem fact249 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay ∧ TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LongRay) := by
  have h455 : (TopologicalSpace.SeparableSpace TopologyByExample.LongRay ∧ TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LongRay) → (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    exact («conditional_rule.polish-implies-separable» (X := X) (h1 := h1) : TopologicalSpace.SeparableSpace TopologyByExample.LongRay)
  have h452 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay ∧ TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LongRay) := propLogic4 (TopologicalSpace.SeparableSpace TopologyByExample.LongRay ∧ TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LongRay) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) fact248 h455
  exact h452

private theorem fact250 : ¬(SecondCountableTopology TopologyByExample.LongRay) := by
  have h457 : (SecondCountableTopology TopologyByExample.LongRay) → (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : SecondCountableTopology TopologyByExample.LongRay := h1
    exact («conditional_rule.second-countable-implies-separable» (X := X) : TopologicalSpace.SeparableSpace TopologyByExample.LongRay)
  have h456 : ¬(SecondCountableTopology TopologyByExample.LongRay) := propLogic4 (SecondCountableTopology TopologyByExample.LongRay) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) fact248 h457
  exact h456

private theorem fact251 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.LongRay) := by
  have h459 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay) → (TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.LongRay)) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := h1
    exact («conditional_rule.path-connected-implies-open-path-components» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.LongRay))
  have h458 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.LongRay) := propLogic0 (TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.LongRay)) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay) fact223 h459
  exact h458

private theorem fact252 : ¬(TopologyByExample.SubmetacompactSpace TopologyByExample.LongRay) := by
  have h461 : (CountablyCompactSpace TopologyByExample.LongRay) → (TopologyByExample.SubmetacompactSpace TopologyByExample.LongRay) → (CompactSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.LongRay := h1
    let : TopologyByExample.SubmetacompactSpace TopologyByExample.LongRay := h2
    exact («conditional_rule.countably-compact-submetacompact-implies-compact» (X := X) : CompactSpace TopologyByExample.LongRay)
  have h460 : ¬(TopologyByExample.SubmetacompactSpace TopologyByExample.LongRay) := propLogic26 (CompactSpace TopologyByExample.LongRay) (CountablyCompactSpace TopologyByExample.LongRay) (TopologyByExample.SubmetacompactSpace TopologyByExample.LongRay) fact227 fact228 h461
  exact h460

private theorem fact253 : PreconnectedSpace TopologyByExample.LongRay := by
  have h464 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay) → (PreconnectedSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.LongRay)
  have h463 : PreconnectedSpace TopologyByExample.LongRay := propLogic0 (PreconnectedSpace TopologyByExample.LongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay) fact223 h464
  exact h463

private theorem fact254 : ¬(Subsingleton TopologyByExample.LongRay) := by
  have h466 : (Subsingleton TopologyByExample.LongRay) → (PerfectlyNormalSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : Subsingleton TopologyByExample.LongRay := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.perfectly-normal.True» (X := X) : PerfectlyNormalSpace TopologyByExample.LongRay)
  have h465 : ¬(Subsingleton TopologyByExample.LongRay) := propLogic13 (PerfectlyNormalSpace TopologyByExample.LongRay) (Subsingleton TopologyByExample.LongRay) fact246 h466
  exact h465

private theorem fact255 : TopologyByExample.FixedPointProperty TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h467 : (PreconnectedSpace TopologyByExample.LongRay) → (SeqCompactSpace TopologyByExample.LongRay) → (¬(Subsingleton TopologyByExample.LongRay)) → (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (TopologyByExample.FixedPointProperty TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1 h2 h3 h4
      let : PreconnectedSpace TopologyByExample.LongRay := h1
      let : SeqCompactSpace TopologyByExample.LongRay := h2
      first
      | exact («conditional_rule.connected-sequentially-compact-orderable-fixed-points» (X := X) (h3 := h3) (h4 := h4) : TopologyByExample.FixedPointProperty TopologyByExample.LongRay)
      | exact («conditional_rule.connected-sequentially-compact-orderable-fixed-points» (X := X) (h3 := h3) (h4 := ⟨inferInstance, h4.choose_spec⟩) : TopologyByExample.FixedPointProperty TopologyByExample.LongRay)
    have h462 : TopologyByExample.FixedPointProperty TopologyByExample.LongRay := propLogic27 (PreconnectedSpace TopologyByExample.LongRay) (TopologyByExample.FixedPointProperty TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (SeqCompactSpace TopologyByExample.LongRay) (Subsingleton TopologyByExample.LongRay) fact253 fact226 fact254 fact221 h467
    exact h462

private theorem fact256 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.LongRay) := by
  have h469 : (TopologyByExample.CompactTests.Hemicompact TopologyByExample.LongRay) → (SigmaCompactSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : TopologyByExample.CompactTests.Hemicompact TopologyByExample.LongRay := h1
    exact («conditional_rule.hemicompact-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.LongRay)
  have h468 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.LongRay) := propLogic4 (TopologyByExample.CompactTests.Hemicompact TopologyByExample.LongRay) (SigmaCompactSpace TopologyByExample.LongRay) fact244 h469
  exact h468

private theorem fact257 : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyInjectivelyPathConnectedSpace

private theorem fact258 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := by
  have h471 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.LongRay) → (T2Space TopologyByExample.LongRay) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1 h2
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.LongRay := h1
    let : T2Space TopologyByExample.LongRay := h2
    exact («conditional_rule.locally-arc-connected-t2-implies-locally-embedded-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay)
  have h470 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := propLogic8 (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.LongRay) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay) (T2Space TopologyByExample.LongRay) fact257 fact222 h471
  exact h470

private theorem fact259 : SimplyConnectedSpace TopologyByExample.LongRay := TopologyByExample.HomotopyMore.longRaySimple

private theorem fact260 : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.LongRay) := by
  have h473 : (SimplyConnectedSpace TopologyByExample.LongRay) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.LongRay)) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : SimplyConnectedSpace TopologyByExample.LongRay := h1
    exact («conditional_rule.simply-connected-implies-weakly-locally-simply-connected» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.LongRay))
  have h472 : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.LongRay) := propLogic1 (SimplyConnectedSpace TopologyByExample.LongRay) (TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.LongRay)) fact259 h473
  exact h472

private theorem fact261 : Countable TopologyByExample.JiaDcpo := inferInstance

private theorem fact262 : PreirreducibleSpace TopologyByExample.JiaDcpo := inferInstance

private theorem fact263 : TopologyByExample.StronglyConnectedSpace TopologyByExample.JiaDcpo := by
  have h477 : (PreirreducibleSpace TopologyByExample.JiaDcpo) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : PreirreducibleSpace TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace TopologyByExample.JiaDcpo)
  have h476 : TopologyByExample.StronglyConnectedSpace TopologyByExample.JiaDcpo := propLogic1 (PreirreducibleSpace TopologyByExample.JiaDcpo) (TopologyByExample.StronglyConnectedSpace TopologyByExample.JiaDcpo) fact262 h477
  exact h476

private theorem fact264 : ¬(∀ s : Set TopologyByExample.JiaDcpo, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.Theorems.MediumCluster9MainClosures.jiaDcpo_not_limitPointCompact

private theorem fact265 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.JiaDcpo) := by
  have h479 : (TopologyByExample.UltraconnectedSpace TopologyByExample.JiaDcpo) → (∀ s : Set TopologyByExample.JiaDcpo, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.ultraconnected-implies-limit-point-compact» (X := X) : ∀ s : Set TopologyByExample.JiaDcpo, s.Infinite → ∃ x, AccPt x (𝓟 s))
  have h478 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.JiaDcpo) := propLogic13 (∀ s : Set TopologyByExample.JiaDcpo, s.Infinite → ∃ x, AccPt x (𝓟 s)) (TopologyByExample.UltraconnectedSpace TopologyByExample.JiaDcpo) fact264 h479
  exact h478

private theorem fact266 : ¬(NormalSpace TopologyByExample.JiaDcpo) := by
  have h480 : (NormalSpace TopologyByExample.JiaDcpo) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.JiaDcpo) → (TopologyByExample.UltraconnectedSpace TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1 h2
    let : NormalSpace TopologyByExample.JiaDcpo := h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.JiaDcpo := h2
    exact («conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace TopologyByExample.JiaDcpo)
  have h475 : ¬(NormalSpace TopologyByExample.JiaDcpo) := propLogic28 (NormalSpace TopologyByExample.JiaDcpo) (TopologyByExample.StronglyConnectedSpace TopologyByExample.JiaDcpo) (TopologyByExample.UltraconnectedSpace TopologyByExample.JiaDcpo) fact263 fact265 h480
  exact h475

private theorem fact267 : ¬(TopologyByExample.UltranormalSpace TopologyByExample.JiaDcpo) := by
  have h481 : (TopologyByExample.UltranormalSpace TopologyByExample.JiaDcpo) → (NormalSpace TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : TopologyByExample.UltranormalSpace TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.ultranormal-implies-normal» (X := X) : NormalSpace TopologyByExample.JiaDcpo)
  have h474 : ¬(TopologyByExample.UltranormalSpace TopologyByExample.JiaDcpo) := propLogic13 (NormalSpace TopologyByExample.JiaDcpo) (TopologyByExample.UltranormalSpace TopologyByExample.JiaDcpo) fact266 h481
  exact h474

private theorem fact268 : ExtremallyDisconnected TopologyByExample.JiaDcpo := by
  have h483 : (PreirreducibleSpace TopologyByExample.JiaDcpo) → (ExtremallyDisconnected TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : PreirreducibleSpace TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.hyperconnected-implies-extremally-disconnected» (X := X) : ExtremallyDisconnected TopologyByExample.JiaDcpo)
  have h482 : ExtremallyDisconnected TopologyByExample.JiaDcpo := propLogic0 (ExtremallyDisconnected TopologyByExample.JiaDcpo) (PreirreducibleSpace TopologyByExample.JiaDcpo) fact262 h483
  exact h482

private theorem fact269 : TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.JiaDcpo := by
  have h485 : (Countable TopologyByExample.JiaDcpo) → (TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : Countable TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.countable-implies-markov-rothberger» (X := X) : TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.JiaDcpo)
  have h484 : TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.JiaDcpo := propLogic1 (Countable TopologyByExample.JiaDcpo) (TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.JiaDcpo) fact261 h485
  exact h484

private theorem fact270 : ¬(FrechetUrysohnSpace TopologyByExample.JiaDcpo) := TopologyByExample.Theorems.MediumCluster9MainClosures.jiaDcpo_not_frechetUrysohnSpace

private theorem fact271 : ¬(FirstCountableTopology TopologyByExample.JiaDcpo) := by
  have h488 : (FirstCountableTopology TopologyByExample.JiaDcpo) → (FrechetUrysohnSpace TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : FirstCountableTopology TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.first-countable-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace TopologyByExample.JiaDcpo)
  have h487 : ¬(FirstCountableTopology TopologyByExample.JiaDcpo) := propLogic4 (FirstCountableTopology TopologyByExample.JiaDcpo) (FrechetUrysohnSpace TopologyByExample.JiaDcpo) fact270 h488
  exact h487

private theorem fact272 : ¬(SecondCountableTopology TopologyByExample.JiaDcpo) := by
  have h489 : (SecondCountableTopology TopologyByExample.JiaDcpo) → (FirstCountableTopology TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : SecondCountableTopology TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.second-countable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.JiaDcpo)
  have h486 : ¬(SecondCountableTopology TopologyByExample.JiaDcpo) := propLogic13 (FirstCountableTopology TopologyByExample.JiaDcpo) (SecondCountableTopology TopologyByExample.JiaDcpo) fact271 h489
  exact h486

private theorem fact273 : TopologyByExample.ScottTopologySpace TopologyByExample.JiaDcpo := inferInstance

private theorem fact274 : SequentialSpace TopologyByExample.JiaDcpo := by
  have h493 : (Countable TopologyByExample.JiaDcpo) → (TopologyByExample.ScottTopologySpace TopologyByExample.JiaDcpo) → (SequentialSpace TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1 h2
    let : Countable TopologyByExample.JiaDcpo := h1
    let : TopologyByExample.ScottTopologySpace TopologyByExample.JiaDcpo := h2
    exact («conditional_rule.countable-scott-implies-sequential» (X := X) : SequentialSpace TopologyByExample.JiaDcpo)
  have h492 : SequentialSpace TopologyByExample.JiaDcpo := propLogic16 (Countable TopologyByExample.JiaDcpo) (TopologyByExample.ScottTopologySpace TopologyByExample.JiaDcpo) (SequentialSpace TopologyByExample.JiaDcpo) fact261 fact273 h493
  exact h492

private theorem fact275 : TopologyByExample.CountablyTightSpace TopologyByExample.JiaDcpo := by
  have h494 : (SequentialSpace TopologyByExample.JiaDcpo) → (TopologyByExample.CountablyTightSpace TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : SequentialSpace TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.sequential-implies-countable-tightness» (X := X) : TopologyByExample.CountablyTightSpace TopologyByExample.JiaDcpo)
  have h491 : TopologyByExample.CountablyTightSpace TopologyByExample.JiaDcpo := propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.JiaDcpo) (SequentialSpace TopologyByExample.JiaDcpo) fact274 h494
  exact h491

private theorem fact276 : ¬(TopologyByExample.RadialMore.WellBased TopologyByExample.JiaDcpo) := by
  have h495 : (TopologyByExample.RadialMore.WellBased TopologyByExample.JiaDcpo) → (TopologyByExample.CountablyTightSpace TopologyByExample.JiaDcpo) → (FirstCountableTopology TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1 h2
    let : TopologyByExample.RadialMore.WellBased TopologyByExample.JiaDcpo := h1
    let : TopologyByExample.CountablyTightSpace TopologyByExample.JiaDcpo := h2
    exact («conditional_rule.well-based-countable-tightness-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.JiaDcpo)
  have h490 : ¬(TopologyByExample.RadialMore.WellBased TopologyByExample.JiaDcpo) := propLogic29 (TopologyByExample.CountablyTightSpace TopologyByExample.JiaDcpo) (FirstCountableTopology TopologyByExample.JiaDcpo) (TopologyByExample.RadialMore.WellBased TopologyByExample.JiaDcpo) fact275 fact271 h495
  exact h490

private theorem fact277 : LocallyPathConnectedSpace TopologyByExample.JiaDcpo := TopologyByExample.Theorems.MediumCluster9MainClosures.jiaDcpo_locallyPathConnectedSpace

private theorem fact278 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.JiaDcpo) := by
  have h497 : (LocallyPathConnectedSpace TopologyByExample.JiaDcpo) → (TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.JiaDcpo)) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : LocallyPathConnectedSpace TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.locally-path-connected-implies-open-path-components» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.JiaDcpo))
  have h496 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.JiaDcpo) := propLogic1 (LocallyPathConnectedSpace TopologyByExample.JiaDcpo) (TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.JiaDcpo)) fact277 h497
  exact h496

private theorem fact279 : ¬(WeaklyLocallyCompactSpace TopologyByExample.JiaDcpo) := TopologyByExample.Theorems.MediumCluster9MainClosures.jiaDcpo_not_weaklyLocallyCompactSpace

private theorem fact280 : TopologyByExample.RadialMore.Pseudo TopologyByExample.JiaDcpo := by
  have h499 : (SequentialSpace TopologyByExample.JiaDcpo) → (TopologyByExample.RadialMore.Pseudo TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : SequentialSpace TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.sequential-implies-pseudoradial» (X := X) : TopologyByExample.RadialMore.Pseudo TopologyByExample.JiaDcpo)
  have h498 : TopologyByExample.RadialMore.Pseudo TopologyByExample.JiaDcpo := propLogic0 (TopologyByExample.RadialMore.Pseudo TopologyByExample.JiaDcpo) (SequentialSpace TopologyByExample.JiaDcpo) fact274 h499
  exact h498

private theorem fact281 : ¬(TopologyByExample.RadialSpace TopologyByExample.JiaDcpo) := by
  have h501 : (TopologyByExample.RadialSpace TopologyByExample.JiaDcpo) → (TopologyByExample.CountablyTightSpace TopologyByExample.JiaDcpo) → (FrechetUrysohnSpace TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1 h2
    let : TopologyByExample.RadialSpace TopologyByExample.JiaDcpo := h1
    let : TopologyByExample.CountablyTightSpace TopologyByExample.JiaDcpo := h2
    exact («conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace TopologyByExample.JiaDcpo)
  have h500 : ¬(TopologyByExample.RadialSpace TopologyByExample.JiaDcpo) := propLogic29 (TopologyByExample.CountablyTightSpace TopologyByExample.JiaDcpo) (FrechetUrysohnSpace TopologyByExample.JiaDcpo) (TopologyByExample.RadialSpace TopologyByExample.JiaDcpo) fact275 fact270 h501
  exact h500

private theorem fact282 : ¬(TopologyByExample.WSpace TopologyByExample.JiaDcpo) := by
  have h503 : (TopologyByExample.WSpace TopologyByExample.JiaDcpo) → (FrechetUrysohnSpace TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : TopologyByExample.WSpace TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.w-space-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace TopologyByExample.JiaDcpo)
  have h502 : ¬(TopologyByExample.WSpace TopologyByExample.JiaDcpo) := propLogic13 (FrechetUrysohnSpace TopologyByExample.JiaDcpo) (TopologyByExample.WSpace TopologyByExample.JiaDcpo) fact270 h503
  exact h502

private theorem fact283 : ¬(TopologyByExample.CollectionwiseNormalSpace TopologyByExample.JiaDcpo) := by
  have h505 : (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.JiaDcpo) → (NormalSpace TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.collectionwise-normal-implies-normal» (X := X) : NormalSpace TopologyByExample.JiaDcpo)
  have h504 : ¬(TopologyByExample.CollectionwiseNormalSpace TopologyByExample.JiaDcpo) := propLogic4 (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.JiaDcpo) (NormalSpace TopologyByExample.JiaDcpo) fact266 h505
  exact h504

private theorem fact284 : TopologyByExample.PseudocompactSpace TopologyByExample.JiaDcpo := by
  have h507 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.JiaDcpo) → (TopologyByExample.PseudocompactSpace TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.strongly-connected-implies-pseudocompact» (X := X) : TopologyByExample.PseudocompactSpace TopologyByExample.JiaDcpo)
  have h506 : TopologyByExample.PseudocompactSpace TopologyByExample.JiaDcpo := propLogic0 (TopologyByExample.PseudocompactSpace TopologyByExample.JiaDcpo) (TopologyByExample.StronglyConnectedSpace TopologyByExample.JiaDcpo) fact263 h507
  exact h506

private theorem fact285 : ¬(TopologyByExample.Develop.Developable TopologyByExample.JiaDcpo) := by
  have h509 : (TopologyByExample.Develop.Developable TopologyByExample.JiaDcpo) → (FirstCountableTopology TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : TopologyByExample.Develop.Developable TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.developable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.JiaDcpo)
  have h508 : ¬(TopologyByExample.Develop.Developable TopologyByExample.JiaDcpo) := propLogic4 (TopologyByExample.Develop.Developable TopologyByExample.JiaDcpo) (FirstCountableTopology TopologyByExample.JiaDcpo) fact271 h509
  exact h508

private theorem fact286 : ¬(LocallyCompactSpace TopologyByExample.JiaDcpo) := by
  have h511 : (LocallyCompactSpace TopologyByExample.JiaDcpo) → (WeaklyLocallyCompactSpace TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : LocallyCompactSpace TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.locally-compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.JiaDcpo)
  have h510 : ¬(LocallyCompactSpace TopologyByExample.JiaDcpo) := propLogic4 (LocallyCompactSpace TopologyByExample.JiaDcpo) (WeaklyLocallyCompactSpace TopologyByExample.JiaDcpo) fact279 h511
  exact h510

private theorem fact287 : LocallyConnectedSpace TopologyByExample.JiaDcpo := by
  have h514 : (LocallyPathConnectedSpace TopologyByExample.JiaDcpo) → (LocallyConnectedSpace TopologyByExample.JiaDcpo) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : LocallyPathConnectedSpace TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.JiaDcpo)
  have h513 : LocallyConnectedSpace TopologyByExample.JiaDcpo := propLogic0 (LocallyConnectedSpace TopologyByExample.JiaDcpo) (LocallyPathConnectedSpace TopologyByExample.JiaDcpo) fact277 h514
  exact h513

private theorem fact288 : TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.JiaDcpo) := by
  have h515 : (LocallyConnectedSpace TopologyByExample.JiaDcpo) → (TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.JiaDcpo)) := by
    clear * -
    let X : Type _ := TopologyByExample.JiaDcpo
    intro h1
    let : LocallyConnectedSpace TopologyByExample.JiaDcpo := h1
    exact («conditional_rule.locally-connected-implies-open-components» (X := X) : TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.JiaDcpo))
  have h512 : TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.JiaDcpo) := propLogic1 (LocallyConnectedSpace TopologyByExample.JiaDcpo) (TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.JiaDcpo)) fact287 h515
  exact h512

private theorem fact289 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace

private theorem fact290 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space := by
  have h517 : (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.eberlein-compact-implies-corson-compact» (X := X) : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space)
  have h516 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space := propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) fact289 h517
  exact h516

private theorem fact291 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space := by
  have h522 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) → (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.corson-compact-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space)
  have h521 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space := propLogic1 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) fact290 h522
  exact h521

private theorem fact292 : SequentialSpace TopologyByExample.FortTwoToC.Space := by
  have h523 : (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) → (SequentialSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace TopologyByExample.FortTwoToC.Space)
  have h520 : SequentialSpace TopologyByExample.FortTwoToC.Space := propLogic1 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) fact291 h523
  exact h520

private theorem fact293 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := by
  have h524 : (SequentialSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : SequentialSpace TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.sequential-implies-countable-tightness» (X := X) : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)
  have h519 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) fact292 h524
  exact h519

private theorem fact294 : CompactSpace TopologyByExample.FortTwoToC.Space := by
  have h527 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.corson-compact-implies-compact» (X := X) : CompactSpace TopologyByExample.FortTwoToC.Space)
  have h526 : CompactSpace TopologyByExample.FortTwoToC.Space := propLogic0 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) fact290 h527
  exact h526

private theorem fact295 : T2Space TopologyByExample.FortTwoToC.Space := by
  have h529 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.corson-compact-implies-t2» (X := X) : T2Space TopologyByExample.FortTwoToC.Space)
  have h528 : T2Space TopologyByExample.FortTwoToC.Space := propLogic1 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) fact290 h529
  exact h528

private theorem fact296 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace

private theorem fact297 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum

private theorem fact298 : ¬(Countable TopologyByExample.FortTwoToC.Space) := by
  have h531 : (Countable TopologyByExample.FortTwoToC.Space) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : Countable TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.countable-implies-weight-at-most-c» (X := X) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)
  have h530 : ¬(Countable TopologyByExample.FortTwoToC.Space) := propLogic4 (Countable TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) fact297 h531
  exact h530

private theorem fact299 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
  have h532 : (CompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) → (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) → (Countable TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2 h3 h4
    let : CompactSpace TopologyByExample.FortTwoToC.Space := h1
    let : T2Space TopologyByExample.FortTwoToC.Space := h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := h3
    let : FirstCountableTopology TopologyByExample.FortTwoToC.Space := h4
    exact («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := X) : Countable TopologyByExample.FortTwoToC.Space)
  have h525 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) := propLogic30 (CompactSpace TopologyByExample.FortTwoToC.Space) (Countable TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) fact294 fact295 fact296 fact298 h532
  exact h525

private theorem fact300 : ¬(TopologyByExample.RadialMore.WellBased TopologyByExample.FortTwoToC.Space) := by
  have h533 : (TopologyByExample.RadialMore.WellBased TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.RadialMore.WellBased TopologyByExample.FortTwoToC.Space := h1
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    exact («conditional_rule.well-based-countable-tightness-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h518 : ¬(TopologyByExample.RadialMore.WellBased TopologyByExample.FortTwoToC.Space) := propLogic29 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.RadialMore.WellBased TopologyByExample.FortTwoToC.Space) fact293 fact299 h533
  exact h518

private theorem fact301 : TopologyByExample.CompactTests.KOmega false TopologyByExample.FortTwoToC.Space := by
  have h535 : (CompactSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CompactTests.KOmega false TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : CompactSpace TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.compact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false TopologyByExample.FortTwoToC.Space)
  have h534 : TopologyByExample.CompactTests.KOmega false TopologyByExample.FortTwoToC.Space := propLogic1 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CompactTests.KOmega false TopologyByExample.FortTwoToC.Space) fact294 h535
  exact h534

private theorem fact302 : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.FortTwoToC.Space := by
  have h538 : (T2Space TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : T2Space TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.t2-implies-k1-hausdorff» (X := X) : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.FortTwoToC.Space)
  have h537 : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.FortTwoToC.Space := propLogic0 (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) fact295 h538
  exact h537

private theorem fact303 : TopologyByExample.CompactTests.KOmega true TopologyByExample.FortTwoToC.Space := by
  have h539 : (TopologyByExample.CompactTests.KOmega false TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CompactTests.KOmega true TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.FortTwoToC.Space := h2
    exact («conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» (X := X) (h1 := h1) : TopologyByExample.CompactTests.KOmega true TopologyByExample.FortTwoToC.Space)
  have h536 : TopologyByExample.CompactTests.KOmega true TopologyByExample.FortTwoToC.Space := propLogic8 (TopologyByExample.CompactTests.KOmega false TopologyByExample.FortTwoToC.Space) (TopologyByExample.CompactTests.KOmega true TopologyByExample.FortTwoToC.Space) (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.FortTwoToC.Space) fact301 fact302 h539
  exact h536

private theorem fact304 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete

private theorem fact305 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) := by
  have h543 : (SecondCountableTopology TopologyByExample.FortTwoToC.Space) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : SecondCountableTopology TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.second-countable-implies-weight-at-most-c» (X := X) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)
  have h542 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) := propLogic4 (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) fact297 h543
  exact h542

private theorem fact306 : ¬(Finite TopologyByExample.FortTwoToC.Space) := by
  have h544 : (Finite TopologyByExample.FortTwoToC.Space) → (SecondCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : Finite TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.finite-implies-second-countable» (X := X) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)
  have h541 : ¬(Finite TopologyByExample.FortTwoToC.Space) := propLogic4 (Finite TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) fact305 h544
  exact h541

private theorem fact307 : ¬(TopologyByExample.TorontoSpace TopologyByExample.FortTwoToC.Space) := by
  have h545 : (TopologyByExample.TorontoSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space) → (Finite TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.TorontoSpace TopologyByExample.FortTwoToC.Space := h1
    let : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := h2
    exact («conditional_rule.toronto-almost-discrete-implies-finite» (X := X) : Finite TopologyByExample.FortTwoToC.Space)
  have h540 : ¬(TopologyByExample.TorontoSpace TopologyByExample.FortTwoToC.Space) := propLogic29 (TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space) (Finite TopologyByExample.FortTwoToC.Space) (TopologyByExample.TorontoSpace TopologyByExample.FortTwoToC.Space) fact304 fact306 h545
  exact h540

private theorem fact308 : TopologyByExample.ProximalSpace TopologyByExample.FortTwoToC.Space := by
  have h547 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.ProximalSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.corson-compact-implies-proximal» (X := X) : TopologyByExample.ProximalSpace TopologyByExample.FortTwoToC.Space)
  have h546 : TopologyByExample.ProximalSpace TopologyByExample.FortTwoToC.Space := propLogic1 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ProximalSpace TopologyByExample.FortTwoToC.Space) fact290 h547
  exact h546

private theorem fact309 : T1Space TopologyByExample.FortTwoToC.Space := by
  have h551 : (T2Space TopologyByExample.FortTwoToC.Space) → (T1Space TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : T2Space TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.FortTwoToC.Space)
  have h550 : T1Space TopologyByExample.FortTwoToC.Space := propLogic0 (T1Space TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) fact295 h551
  exact h550

private theorem fact310 : TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space := by
  have h552 : (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) → (T1Space TopologyByExample.FortTwoToC.Space) → (TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := h1
    let : T1Space TopologyByExample.FortTwoToC.Space := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space)
  have h549 : TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space := propLogic16 (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T1Space TopologyByExample.FortTwoToC.Space) (TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space) fact296 fact309 h552
  exact h549

private theorem fact311 : CompactSpace TopologyByExample.FortTwoToC.Space ∧ T2Space TopologyByExample.FortTwoToC.Space ∧ TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space := by
  have h553 : (CompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) → (TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace TopologyByExample.FortTwoToC.Space ∧ T2Space TopologyByExample.FortTwoToC.Space ∧ TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.FortTwoToC.Space := h1
    let : T2Space TopologyByExample.FortTwoToC.Space := h2
    let : TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space := h3
    exact («conditional_rule.conditions-imply-stone-space» (X := X) : CompactSpace TopologyByExample.FortTwoToC.Space ∧ T2Space TopologyByExample.FortTwoToC.Space ∧ TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space)
  have h548 : CompactSpace TopologyByExample.FortTwoToC.Space ∧ T2Space TopologyByExample.FortTwoToC.Space ∧ TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space := propLogic18 (CompactSpace TopologyByExample.FortTwoToC.Space) (CompactSpace TopologyByExample.FortTwoToC.Space ∧ T2Space TopologyByExample.FortTwoToC.Space ∧ TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space) fact294 fact295 fact310 h553
  exact h548

private theorem fact312 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) := by
  have h557 : (TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space) → (¬(DiscreteTopology TopologyByExample.FortTwoToC.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.almost-discrete-implies-not-discrete» (X := X) : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space))
  have h556 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) := propLogic31 (TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space) (DiscreteTopology TopologyByExample.FortTwoToC.Space) fact304 h557
  exact h556

private theorem fact313 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space) := by
  have h558 : (TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) → (DiscreteTopology TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := h2
    exact («conditional_rule.homogeneous-scattered-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.FortTwoToC.Space)
  have h555 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space) := propLogic32 (DiscreteTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) fact296 fact312 h558
  exact h555

private theorem fact314 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FortTwoToC.Space) := by
  have h559 : (TopologyByExample.BihomogeneousSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space)
  have h554 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FortTwoToC.Space) := propLogic4 (TopologyByExample.BihomogeneousSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space) fact313 h559
  exact h554

private theorem fact315 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) := by
  have h561 : (CompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) → (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.FortTwoToC.Space := h1
    let : T2Space TopologyByExample.FortTwoToC.Space := h2
    exact («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := X) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)
  have h560 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) := propLogic33 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) fact294 fact295 fact297 h561
  exact h560

private theorem fact316 : CompactlyGeneratedSpace TopologyByExample.FortTwoToC.Space := by
  have h564 : (SequentialSpace TopologyByExample.FortTwoToC.Space) → (CompactlyGeneratedSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : SequentialSpace TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.sequential-implies-k2-space» (X := X) : CompactlyGeneratedSpace TopologyByExample.FortTwoToC.Space)
  have h563 : CompactlyGeneratedSpace TopologyByExample.FortTwoToC.Space := propLogic0 (CompactlyGeneratedSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) fact292 h564
  exact h563

private theorem fact317 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space := by
  have h567 : (T2Space TopologyByExample.FortTwoToC.Space) → (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : T2Space TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space)
  have h566 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space := propLogic0 (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) fact295 h567
  exact h566

private theorem fact318 : TopologyByExample.WeakHausdorffSpace TopologyByExample.FortTwoToC.Space := by
  have h568 : (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.WeakHausdorffSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1
    let : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space := h1
    exact («conditional_rule.kc-space-implies-weak-hausdorff» (X := X) : TopologyByExample.WeakHausdorffSpace TopologyByExample.FortTwoToC.Space)
  have h565 : TopologyByExample.WeakHausdorffSpace TopologyByExample.FortTwoToC.Space := propLogic1 (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeakHausdorffSpace TopologyByExample.FortTwoToC.Space) fact317 h568
  exact h565

private theorem fact319 : CompactlyGeneratedSpace TopologyByExample.FortTwoToC.Space ∧ TopologyByExample.WeakHausdorffSpace TopologyByExample.FortTwoToC.Space := by
  have h569 : (CompactlyGeneratedSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.WeakHausdorffSpace TopologyByExample.FortTwoToC.Space) → (CompactlyGeneratedSpace TopologyByExample.FortTwoToC.Space ∧ TopologyByExample.WeakHausdorffSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : CompactlyGeneratedSpace TopologyByExample.FortTwoToC.Space := h1
    let : TopologyByExample.WeakHausdorffSpace TopologyByExample.FortTwoToC.Space := h2
    exact («conditional_rule.k2-space-weak-hausdorff-implies-cgwh» (X := X) : CompactlyGeneratedSpace TopologyByExample.FortTwoToC.Space ∧ TopologyByExample.WeakHausdorffSpace TopologyByExample.FortTwoToC.Space)
  have h562 : CompactlyGeneratedSpace TopologyByExample.FortTwoToC.Space ∧ TopologyByExample.WeakHausdorffSpace TopologyByExample.FortTwoToC.Space := propLogic34 (CompactlyGeneratedSpace TopologyByExample.FortTwoToC.Space ∧ TopologyByExample.WeakHausdorffSpace TopologyByExample.FortTwoToC.Space) (CompactlyGeneratedSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeakHausdorffSpace TopologyByExample.FortTwoToC.Space) fact316 fact318 h569
  exact h562

private theorem fact320 : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.Plank := TopologyByExample.BridgeProfiles.Plank.biconnectedSpace

private theorem fact321 : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.Plank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BiconnectedBridgeTree.not_ccc

private theorem fact322 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.Plank) := TopologyByExample.BridgeProfiles.Plank.not_separableSpace

private theorem fact323 : ¬(TopologyByExample.CountablePiWeight TopologyByExample.BridgeProfiles.Plank) := by
  have h571 : (TopologyByExample.CountablePiWeight TopologyByExample.BridgeProfiles.Plank) → (TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.Plank) := by
    clear * -
    let X : Type _ := TopologyByExample.BridgeProfiles.Plank
    intro h1
    let : TopologyByExample.CountablePiWeight TopologyByExample.BridgeProfiles.Plank := h1
    exact («conditional_rule.countable-pi-weight-implies-separable» (X := X) : TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.Plank)
  have h570 : ¬(TopologyByExample.CountablePiWeight TopologyByExample.BridgeProfiles.Plank) := propLogic4 (TopologyByExample.CountablePiWeight TopologyByExample.BridgeProfiles.Plank) (TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.Plank) fact322 h571
  exact h570

private theorem fact324 : ¬(LindelofSpace TopologyByExample.BridgeProfiles.Plank) := TopologyByExample.BridgeProfiles.Plank.not_lindelofSpace

private theorem fact325 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.BridgeProfiles.Plank) := by
  have h577 : (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.BridgeProfiles.Plank) → (LindelofSpace TopologyByExample.BridgeProfiles.Plank) := by
    clear * -
    let X : Type _ := TopologyByExample.BridgeProfiles.Plank
    intro h1
    exact («conditional_rule.menger-implies-lindelof» (X := X) (h1 := h1) : LindelofSpace TopologyByExample.BridgeProfiles.Plank)
  have h576 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.BridgeProfiles.Plank) := propLogic13 (LindelofSpace TopologyByExample.BridgeProfiles.Plank) (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.BridgeProfiles.Plank) fact324 h577
  exact h576

private theorem fact326 : ¬(TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.BridgeProfiles.Plank) := by
  have h578 : (TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.BridgeProfiles.Plank) → (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.BridgeProfiles.Plank) := by
    clear * -
    let X : Type _ := TopologyByExample.BridgeProfiles.Plank
    intro h1
    exact («conditional_rule.strategically-menger-implies-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.BridgeProfiles.Plank)
  have h575 : ¬(TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.BridgeProfiles.Plank) := propLogic13 (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.BridgeProfiles.Plank) (TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.BridgeProfiles.Plank) fact325 h578
  exact h575

private theorem fact327 : ¬(TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.BridgeProfiles.Plank) := by
  have h579 : (TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.BridgeProfiles.Plank) → (TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.BridgeProfiles.Plank) := by
    clear * -
    let X : Type _ := TopologyByExample.BridgeProfiles.Plank
    intro h1
    exact («conditional_rule.2-markov-menger-implies-strategically-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.BridgeProfiles.Plank)
  have h574 : ¬(TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.BridgeProfiles.Plank) := propLogic4 (TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.BridgeProfiles.Plank) (TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.BridgeProfiles.Plank) fact326 h579
  exact h574

private theorem fact328 : ¬(TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.BridgeProfiles.Plank) := by
  have h580 : (TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.BridgeProfiles.Plank) → (TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.BridgeProfiles.Plank) := by
    clear * -
    let X : Type _ := TopologyByExample.BridgeProfiles.Plank
    intro h1
    exact («conditional_rule.markov-menger-implies-2-markov-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.BridgeProfiles.Plank)
  have h573 : ¬(TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.BridgeProfiles.Plank) := propLogic13 (TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.BridgeProfiles.Plank) (TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.BridgeProfiles.Plank) fact327 h580
  exact h573

private theorem fact329 : ¬(TopologyByExample.CoverGames.SigmaRelative TopologyByExample.BridgeProfiles.Plank) := by
  have h581 : (TopologyByExample.CoverGames.SigmaRelative TopologyByExample.BridgeProfiles.Plank) → (TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.BridgeProfiles.Plank) := by
    clear * -
    let X : Type _ := TopologyByExample.BridgeProfiles.Plank
    intro h1
    let : TopologyByExample.CoverGames.SigmaRelative TopologyByExample.BridgeProfiles.Plank := h1
    exact («conditional_rule.sigma-relatively-compact-implies-markov-menger» (X := X) : TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.BridgeProfiles.Plank)
  have h572 : ¬(TopologyByExample.CoverGames.SigmaRelative TopologyByExample.BridgeProfiles.Plank) := propLogic13 (TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.BridgeProfiles.Plank) (TopologyByExample.CoverGames.SigmaRelative TopologyByExample.BridgeProfiles.Plank) fact328 h581
  exact h572

private theorem fact330 : ParacompactSpace TopologyByExample.BridgeProfiles.Plank := TopologyByExample.BridgeProfiles.Plank.paracompactSpace

private theorem fact331 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.BridgeProfiles.Plank) := by
  have h583 : (TopologyByExample.WeaklyLindelofSpace TopologyByExample.BridgeProfiles.Plank) → (ParacompactSpace TopologyByExample.BridgeProfiles.Plank) → (LindelofSpace TopologyByExample.BridgeProfiles.Plank) := by
    clear * -
    let X : Type _ := TopologyByExample.BridgeProfiles.Plank
    intro h1 h2
    let : TopologyByExample.WeaklyLindelofSpace TopologyByExample.BridgeProfiles.Plank := h1
    let : ParacompactSpace TopologyByExample.BridgeProfiles.Plank := h2
    exact («conditional_rule.weakly-lindelof-paracompact-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.BridgeProfiles.Plank)
  have h582 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.BridgeProfiles.Plank) := propLogic24 (LindelofSpace TopologyByExample.BridgeProfiles.Plank) (ParacompactSpace TopologyByExample.BridgeProfiles.Plank) (TopologyByExample.WeaklyLindelofSpace TopologyByExample.BridgeProfiles.Plank) fact330 fact324 h583
  exact h582

private theorem fact332 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace

private theorem fact333 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance

private theorem fact334 : RegularSpace TopologyByExample.MetricFan := by
  have h586 : (TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan) → (RegularSpace TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace TopologyByExample.MetricFan)
  have h585 : RegularSpace TopologyByExample.MetricFan := propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan) (RegularSpace TopologyByExample.MetricFan) fact333 h586
  exact h585

private theorem fact335 : R0Space TopologyByExample.MetricFan := by
  have h587 : (RegularSpace TopologyByExample.MetricFan) → (R0Space TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1
    let : RegularSpace TopologyByExample.MetricFan := h1
    exact («conditional_rule.regular-implies-r0» (X := X) : R0Space TopologyByExample.MetricFan)
  have h584 : R0Space TopologyByExample.MetricFan := propLogic0 (R0Space TopologyByExample.MetricFan) (RegularSpace TopologyByExample.MetricFan) fact334 h587
  exact h584

private theorem fact336 : TopologyByExample.Develop.Developable TopologyByExample.MetricFan := by
  have h591 : (TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan) → (TopologyByExample.Develop.Developable TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := h1
    exact («conditional_rule.metrizable-implies-developable» (X := X) : TopologyByExample.Develop.Developable TopologyByExample.MetricFan)
  have h590 : TopologyByExample.Develop.Developable TopologyByExample.MetricFan := propLogic0 (TopologyByExample.Develop.Developable TopologyByExample.MetricFan) (TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan) fact333 h591
  exact h590

private theorem fact337 : T2Space TopologyByExample.MetricFan := by
  have h594 : (TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan) → (T2Space TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.MetricFan)
  have h593 : T2Space TopologyByExample.MetricFan := propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan) (T2Space TopologyByExample.MetricFan) fact333 h594
  exact h593

private theorem fact338 : T1Space TopologyByExample.MetricFan := by
  have h595 : (T2Space TopologyByExample.MetricFan) → (T1Space TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1
    let : T2Space TopologyByExample.MetricFan := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.MetricFan)
  have h592 : T1Space TopologyByExample.MetricFan := propLogic0 (T1Space TopologyByExample.MetricFan) (T2Space TopologyByExample.MetricFan) fact337 h595
  exact h592

private theorem fact339 : TopologyByExample.Develop.Semi TopologyByExample.MetricFan := by
  have h596 : (TopologyByExample.Develop.Developable TopologyByExample.MetricFan) → (T1Space TopologyByExample.MetricFan) → (TopologyByExample.Develop.Semi TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1 h2
    let : TopologyByExample.Develop.Developable TopologyByExample.MetricFan := h1
    let : T1Space TopologyByExample.MetricFan := h2
    exact («conditional_rule.developable-t1-implies-semimetrizable» (X := X) : TopologyByExample.Develop.Semi TopologyByExample.MetricFan)
  have h589 : TopologyByExample.Develop.Semi TopologyByExample.MetricFan := propLogic8 (TopologyByExample.Develop.Developable TopologyByExample.MetricFan) (TopologyByExample.Develop.Semi TopologyByExample.MetricFan) (T1Space TopologyByExample.MetricFan) fact336 fact338 h596
  exact h589

private theorem fact340 : TopologyByExample.Develop.Symmetrizable TopologyByExample.MetricFan := by
  have h597 : (TopologyByExample.Develop.Semi TopologyByExample.MetricFan) → (TopologyByExample.Develop.Symmetrizable TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1
    let : TopologyByExample.Develop.Semi TopologyByExample.MetricFan := h1
    exact («conditional_rule.semimetrizable-implies-symmetrizable» (X := X) : TopologyByExample.Develop.Symmetrizable TopologyByExample.MetricFan)
  have h588 : TopologyByExample.Develop.Symmetrizable TopologyByExample.MetricFan := propLogic1 (TopologyByExample.Develop.Semi TopologyByExample.MetricFan) (TopologyByExample.Develop.Symmetrizable TopologyByExample.MetricFan) fact339 h597
  exact h588

private theorem fact341 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan := by
  have h601 : (TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan) → (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1
    let : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := h1
    exact («conditional_rule.almost-discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan)
  have h600 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan := propLogic1 (TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan) (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) fact332 h601
  exact h600

private theorem fact342 : ZeroDimensionalSpace TopologyByExample.MetricFan := by
  have h602 : (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) → (TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan) → (ZeroDimensionalSpace TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan := h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := h2
    exact («conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.MetricFan)
  have h599 : ZeroDimensionalSpace TopologyByExample.MetricFan := propLogic35 (TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan) (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) (ZeroDimensionalSpace TopologyByExample.MetricFan) fact341 fact333 h602
  exact h599

private theorem fact343 : T0Space TopologyByExample.MetricFan := by
  have h604 : (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) → (T0Space TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space TopologyByExample.MetricFan)
  have h603 : T0Space TopologyByExample.MetricFan := propLogic1 (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) (T0Space TopologyByExample.MetricFan) fact341 h604
  exact h603

private theorem fact344 : TotallySeparatedSpace TopologyByExample.MetricFan := by
  have h605 : (ZeroDimensionalSpace TopologyByExample.MetricFan) → (T0Space TopologyByExample.MetricFan) → (TotallySeparatedSpace TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.MetricFan := h1
    let : T0Space TopologyByExample.MetricFan := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.MetricFan)
  have h598 : TotallySeparatedSpace TopologyByExample.MetricFan := propLogic10 (T0Space TopologyByExample.MetricFan) (TotallySeparatedSpace TopologyByExample.MetricFan) (ZeroDimensionalSpace TopologyByExample.MetricFan) fact342 fact343 h605
  exact h598

private theorem fact345 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace

private theorem fact346 : ¬(DiscreteTopology TopologyByExample.MetricFan) := by
  have h612 : (DiscreteTopology TopologyByExample.MetricFan) → (WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1
    let : DiscreteTopology TopologyByExample.MetricFan := h1
    exact («conditional_rule.discrete-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.MetricFan)
  have h611 : ¬(DiscreteTopology TopologyByExample.MetricFan) := propLogic4 (DiscreteTopology TopologyByExample.MetricFan) (WeaklyLocallyCompactSpace TopologyByExample.MetricFan) fact345 h612
  exact h611

private theorem fact347 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.MetricFan) := by
  have h613 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.MetricFan) → (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) → (DiscreteTopology TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1 h2
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.MetricFan := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan := h2
    exact («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.MetricFan)
  have h610 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.MetricFan) := propLogic32 (DiscreteTopology TopologyByExample.MetricFan) (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.MetricFan) (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) fact341 fact346 h613
  exact h610

private theorem fact348 : ¬(LocallyPathConnectedSpace TopologyByExample.MetricFan) := by
  have h614 : (T2Space TopologyByExample.MetricFan) → (LocallyPathConnectedSpace TopologyByExample.MetricFan) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1 h2
    let : T2Space TopologyByExample.MetricFan := h1
    let : LocallyPathConnectedSpace TopologyByExample.MetricFan := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.MetricFan)
  have h609 : ¬(LocallyPathConnectedSpace TopologyByExample.MetricFan) := propLogic3 (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.MetricFan) (LocallyPathConnectedSpace TopologyByExample.MetricFan) (T2Space TopologyByExample.MetricFan) fact337 fact347 h614
  exact h609

private theorem fact349 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.MetricFan)) := by
  have h615 : (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.MetricFan)) → (LocallyPathConnectedSpace TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1
    exact («conditional_rule.lc-one-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.MetricFan)
  have h608 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.MetricFan)) := propLogic4 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.MetricFan)) (LocallyPathConnectedSpace TopologyByExample.MetricFan) fact348 h615
  exact h608

private theorem fact350 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.MetricFan)) := by
  have h616 : (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.MetricFan)) → (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.MetricFan)) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1
    exact («conditional_rule.locally-simply-connected-implies-lc-one» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.MetricFan))
  have h607 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.MetricFan)) := propLogic13 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.MetricFan)) (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.MetricFan)) fact349 h616
  exact h607

private theorem fact351 : ¬(TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.MetricFan)) := by
  have h617 : (TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.MetricFan)) → (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.MetricFan)) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1
    exact («conditional_rule.locally-contractible-implies-locally-simply-connected» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.MetricFan))
  have h606 : ¬(TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.MetricFan)) := propLogic4 (TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.MetricFan)) (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.MetricFan)) fact350 h617
  exact h606

private theorem fact352 : ¬(CompactSpace TopologyByExample.MetricFan) := by
  have h621 : (CompactSpace TopologyByExample.MetricFan) → (WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1
    let : CompactSpace TopologyByExample.MetricFan := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.MetricFan)
  have h620 : ¬(CompactSpace TopologyByExample.MetricFan) := propLogic4 (CompactSpace TopologyByExample.MetricFan) (WeaklyLocallyCompactSpace TopologyByExample.MetricFan) fact345 h621
  exact h620

private theorem fact353 : ¬(Finite TopologyByExample.MetricFan) := by
  have h622 : (Finite TopologyByExample.MetricFan) → (CompactSpace TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1
    let : Finite TopologyByExample.MetricFan := h1
    exact («conditional_rule.finite-implies-compact» (X := X) : CompactSpace TopologyByExample.MetricFan)
  have h619 : ¬(Finite TopologyByExample.MetricFan) := propLogic13 (CompactSpace TopologyByExample.MetricFan) (Finite TopologyByExample.MetricFan) fact352 h622
  exact h619

private theorem fact354 : ¬(TopologyByExample.TorontoSpace TopologyByExample.MetricFan) := by
  have h623 : (TopologyByExample.TorontoSpace TopologyByExample.MetricFan) → (TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan) → (Finite TopologyByExample.MetricFan) := by
    clear * -
    let X : Type _ := TopologyByExample.MetricFan
    intro h1 h2
    let : TopologyByExample.TorontoSpace TopologyByExample.MetricFan := h1
    let : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := h2
    exact («conditional_rule.toronto-almost-discrete-implies-finite» (X := X) : Finite TopologyByExample.MetricFan)
  have h618 : ¬(TopologyByExample.TorontoSpace TopologyByExample.MetricFan) := propLogic29 (TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan) (Finite TopologyByExample.MetricFan) (TopologyByExample.TorontoSpace TopologyByExample.MetricFan) fact332 fact353 h623
  exact h618

private theorem fact355 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable

private theorem fact356 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IntegerBroom) := TopologyByExample.NoetherianValues.broom

private theorem fact357 : ¬(Finite TopologyByExample.IntegerBroom) := by
  have h626 : (Finite TopologyByExample.IntegerBroom) → (TopologicalSpace.NoetherianSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : Finite TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.finite-implies-noetherian» (X := X) : TopologicalSpace.NoetherianSpace TopologyByExample.IntegerBroom)
  have h625 : ¬(Finite TopologyByExample.IntegerBroom) := propLogic4 (Finite TopologyByExample.IntegerBroom) (TopologicalSpace.NoetherianSpace TopologyByExample.IntegerBroom) fact356 h626
  exact h625

private theorem fact358 : Cardinal.mk TopologyByExample.IntegerBroom = Cardinal.aleph0 := by
  have h627 : (Countable TopologyByExample.IntegerBroom) → (¬(Finite TopologyByExample.IntegerBroom)) → (Cardinal.mk TopologyByExample.IntegerBroom = Cardinal.aleph0) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1 h2
    let : Countable TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.countable-infinite-implies-countably-infinite» (X := X) (h2 := h2) : Cardinal.mk TopologyByExample.IntegerBroom = Cardinal.aleph0)
  have h624 : Cardinal.mk TopologyByExample.IntegerBroom = Cardinal.aleph0 := propLogic36 (Countable TopologyByExample.IntegerBroom) (Cardinal.mk TopologyByExample.IntegerBroom = Cardinal.aleph0) (Finite TopologyByExample.IntegerBroom) fact355 fact357 h627
  exact h624

private theorem fact359 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace

private theorem fact360 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace

private theorem condition361 : Nonempty TopologyByExample.IntegerBroom := by
  have h630 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h630

private theorem fact362 : ContractibleSpace TopologyByExample.IntegerBroom := by
  have h631 : Nonempty TopologyByExample.IntegerBroom := condition361
  have h632 : (CompactSpace TopologyByExample.IntegerBroom) → (TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom) → (ContractibleSpace TopologyByExample.IntegerBroom) := by
    clear * - h631
    let X : Type _ := TopologyByExample.IntegerBroom
    let : Nonempty TopologyByExample.IntegerBroom := h631
    intro h1 h2
    let : CompactSpace TopologyByExample.IntegerBroom := h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := h2
    exact («conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := X) : ContractibleSpace TopologyByExample.IntegerBroom)
  have h629 : ContractibleSpace TopologyByExample.IntegerBroom := propLogic8 (CompactSpace TopologyByExample.IntegerBroom) (ContractibleSpace TopologyByExample.IntegerBroom) (TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom) fact359 fact360 h632
  exact h629

private theorem fact363 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.IntegerBroom) := by
  have h633 : (ContractibleSpace TopologyByExample.IntegerBroom) → (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.IntegerBroom)) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : ContractibleSpace TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.IntegerBroom))
  have h628 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.IntegerBroom) := propLogic1 (ContractibleSpace TopologyByExample.IntegerBroom) (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.IntegerBroom)) fact362 h633
  exact h628

private theorem fact364 : TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom := by
  have h636 : (TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.ultraconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom)
  have h635 : TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom := propLogic0 (TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom) (TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom) fact360 h636
  exact h635

private theorem fact365 : TopologyByExample.FSpace TopologyByExample.IntegerBroom := by
  have h637 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.FSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.strongly-connected-implies-f-space» (X := X) : TopologyByExample.FSpace TopologyByExample.IntegerBroom)
  have h634 : TopologyByExample.FSpace TopologyByExample.IntegerBroom := propLogic0 (TopologyByExample.FSpace TopologyByExample.IntegerBroom) (TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom) fact364 h637
  exact h634

private theorem fact366 : TopologyByExample.HasCutPoint TopologyByExample.IntegerBroom := TopologyByExample.CutMore.integerBroom

private theorem fact367 : TopologyByExample.HasFocalPoint TopologyByExample.IntegerBroom := by
  have h639 : Nonempty TopologyByExample.IntegerBroom := condition361
  have h640 : (CompactSpace TopologyByExample.IntegerBroom) → (TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom) → (TopologyByExample.HasFocalPoint TopologyByExample.IntegerBroom) := by
    clear * - h639
    let X : Type _ := TopologyByExample.IntegerBroom
    let : Nonempty TopologyByExample.IntegerBroom := h639
    intro h1 h2
    let : CompactSpace TopologyByExample.IntegerBroom := h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := h2
    exact («conditional_rule.compact-ultraconnected-implies-has-focal-point» (X := X) : TopologyByExample.HasFocalPoint TopologyByExample.IntegerBroom)
  have h638 : TopologyByExample.HasFocalPoint TopologyByExample.IntegerBroom := propLogic8 (CompactSpace TopologyByExample.IntegerBroom) (TopologyByExample.HasFocalPoint TopologyByExample.IntegerBroom) (TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom) fact359 fact360 h640
  exact h638

private theorem fact368 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace

private theorem fact369 : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) := by
  have h643 : (LocallyPathConnectedSpace TopologyByExample.IntegerBroom) → (LocallyConnectedSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    let : LocallyPathConnectedSpace TopologyByExample.IntegerBroom := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.IntegerBroom)
  have h642 : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) := propLogic13 (LocallyConnectedSpace TopologyByExample.IntegerBroom) (LocallyPathConnectedSpace TopologyByExample.IntegerBroom) fact368 h643
  exact h642

private theorem fact370 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.IntegerBroom)) := by
  have h644 : (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.IntegerBroom)) → (LocallyPathConnectedSpace TopologyByExample.IntegerBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    exact («conditional_rule.lc-one-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.IntegerBroom)
  have h641 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.IntegerBroom)) := propLogic4 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.IntegerBroom)) (LocallyPathConnectedSpace TopologyByExample.IntegerBroom) fact369 h644
  exact h641

private theorem fact371 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.IntegerBroom)) := by
  have h646 : (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.IntegerBroom)) → (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.IntegerBroom)) := by
    clear * -
    let X : Type _ := TopologyByExample.IntegerBroom
    intro h1
    exact («conditional_rule.locally-simply-connected-implies-lc-one» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.IntegerBroom))
  have h645 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.IntegerBroom)) := propLogic13 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.IntegerBroom)) (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.IntegerBroom)) fact370 h646
  exact h645

private theorem fact372 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.submetrizableSpace

private theorem fact373 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedRadius := by
  have h652 : (TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedRadius) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedRadius) := by
    clear * -
    let X : Type _ := TopologyByExample.DeletedRadius
    intro h1
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedRadius := h1
    exact («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedRadius)
  have h651 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedRadius := propLogic0 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedRadius) (TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedRadius) fact372 h652
  exact h651

private theorem fact374 : T25Space TopologyByExample.DeletedRadius := by
  have h653 : (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedRadius) → (T25Space TopologyByExample.DeletedRadius) := by
    clear * -
    let X : Type _ := TopologyByExample.DeletedRadius
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedRadius := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space TopologyByExample.DeletedRadius)
  have h650 : T25Space TopologyByExample.DeletedRadius := propLogic1 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedRadius) (T25Space TopologyByExample.DeletedRadius) fact373 h653
  exact h650

private theorem fact375 : T2Space TopologyByExample.DeletedRadius := by
  have h654 : (T25Space TopologyByExample.DeletedRadius) → (T2Space TopologyByExample.DeletedRadius) := by
    clear * -
    let X : Type _ := TopologyByExample.DeletedRadius
    intro h1
    let : T25Space TopologyByExample.DeletedRadius := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space TopologyByExample.DeletedRadius)
  have h649 : T2Space TopologyByExample.DeletedRadius := propLogic0 (T2Space TopologyByExample.DeletedRadius) (T25Space TopologyByExample.DeletedRadius) fact374 h654
  exact h649

private theorem fact376 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.pathPreconnectedSpace

private theorem fact377 : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.DeletedRadius := by
  have h655 : (T2Space TopologyByExample.DeletedRadius) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedRadius) → (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.DeletedRadius) := by
    clear * -
    let X : Type _ := TopologyByExample.DeletedRadius
    intro h1 h2
    let : T2Space TopologyByExample.DeletedRadius := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedRadius := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.DeletedRadius)
  have h648 : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.DeletedRadius := propLogic9 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.DeletedRadius) (TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedRadius) (T2Space TopologyByExample.DeletedRadius) fact375 fact376 h655
  exact h648

private theorem fact378 : TopologyByExample.ArcConnectedSpace TopologyByExample.DeletedRadius := by
  have h656 : (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.DeletedRadius) → (T2Space TopologyByExample.DeletedRadius) → (TopologyByExample.ArcConnectedSpace TopologyByExample.DeletedRadius) := by
    clear * -
    let X : Type _ := TopologyByExample.DeletedRadius
    intro h1 h2
    let : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.DeletedRadius := h1
    let : T2Space TopologyByExample.DeletedRadius := h2
    exact («conditional_rule.arc-connected-t2-implies-embedded-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace TopologyByExample.DeletedRadius)
  have h647 : TopologyByExample.ArcConnectedSpace TopologyByExample.DeletedRadius := propLogic8 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.DeletedRadius) (TopologyByExample.ArcConnectedSpace TopologyByExample.DeletedRadius) (T2Space TopologyByExample.DeletedRadius) fact377 fact375 h656
  exact h647

private theorem fact379 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.DeletedRadius) := TopologyByExample.MengerMore.deleted_omega

private theorem fact380 : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.DeletedRadius) := by
  have h658 : (TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.DeletedRadius) → (TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.DeletedRadius) := by
    clear * -
    let X : Type _ := TopologyByExample.DeletedRadius
    intro h1
    exact («conditional_rule.omega-menger-implies-omega-lindelof» (X := X) (h1 := h1) : TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.DeletedRadius)
  have h657 : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.DeletedRadius) := propLogic13 (TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.DeletedRadius) (TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.DeletedRadius) fact379 h658
  exact h657

private theorem fact381 : TopologyByExample.RadialMore.SigmaConnected TopologyByExample.DeletedRadius := by
  have h660 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedRadius) → (TopologyByExample.RadialMore.SigmaConnected TopologyByExample.DeletedRadius) := by
    clear * -
    let X : Type _ := TopologyByExample.DeletedRadius
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedRadius := h1
    exact («conditional_rule.path-connected-implies-sigma-connected» (X := X) : TopologyByExample.RadialMore.SigmaConnected TopologyByExample.DeletedRadius)
  have h659 : TopologyByExample.RadialMore.SigmaConnected TopologyByExample.DeletedRadius := propLogic1 (TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedRadius) (TopologyByExample.RadialMore.SigmaConnected TopologyByExample.DeletedRadius) fact376 h660
  exact h659

private theorem fact382 : NormalSpace TopologyByExample.RudinArcSpace := inferInstance

private theorem fact383 : T2Space TopologyByExample.RudinArcSpace := inferInstance

private theorem fact384 : NormalSpace TopologyByExample.RudinArcSpace ∧ T2Space TopologyByExample.RudinArcSpace := by
  have h663 : (NormalSpace TopologyByExample.RudinArcSpace) → (T2Space TopologyByExample.RudinArcSpace) → (NormalSpace TopologyByExample.RudinArcSpace ∧ T2Space TopologyByExample.RudinArcSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1 h2
    let : NormalSpace TopologyByExample.RudinArcSpace := h1
    let : T2Space TopologyByExample.RudinArcSpace := h2
    exact («conditional_rule.conditions-imply-normal-hausdorff» (X := X) : NormalSpace TopologyByExample.RudinArcSpace ∧ T2Space TopologyByExample.RudinArcSpace)
  have h662 : NormalSpace TopologyByExample.RudinArcSpace ∧ T2Space TopologyByExample.RudinArcSpace := propLogic8 (NormalSpace TopologyByExample.RudinArcSpace) (NormalSpace TopologyByExample.RudinArcSpace ∧ T2Space TopologyByExample.RudinArcSpace) (T2Space TopologyByExample.RudinArcSpace) fact382 fact383 h663
  exact h662

private theorem fact385 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace

private theorem fact386 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) := by
  have h665 : (TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1
    let : TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace)
  have h664 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) := propLogic13 (TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) (TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) fact385 h665
  exact h664

private theorem fact387 : TopologyByExample.DowkerSpace (TopologyByExample.RudinArcSpace) := by
  have h666 : (NormalSpace TopologyByExample.RudinArcSpace ∧ T2Space TopologyByExample.RudinArcSpace) → (¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace)) → (TopologyByExample.DowkerSpace (TopologyByExample.RudinArcSpace)) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1 h2
    exact («conditional_rule.normal-hausdorff-not-countably-paracompact-implies-dowker» (X := X) (h1 := h1) (h2 := h2) : TopologyByExample.DowkerSpace (TopologyByExample.RudinArcSpace))
  have h661 : TopologyByExample.DowkerSpace (TopologyByExample.RudinArcSpace) := propLogic2 (TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) (TopologyByExample.DowkerSpace (TopologyByExample.RudinArcSpace)) (NormalSpace TopologyByExample.RudinArcSpace ∧ T2Space TopologyByExample.RudinArcSpace) fact384 fact386 h666
  exact h661

private theorem fact388 : PreconnectedSpace TopologyByExample.RudinArcSpace := inferInstance

private theorem fact389 : TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.RudinArcSpace) := by
  have h668 : (PreconnectedSpace TopologyByExample.RudinArcSpace) → (TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.RudinArcSpace)) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1
    let : PreconnectedSpace TopologyByExample.RudinArcSpace := h1
    exact («conditional_rule.connected-implies-open-components» (X := X) : TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.RudinArcSpace))
  have h667 : TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.RudinArcSpace) := propLogic1 (PreconnectedSpace TopologyByExample.RudinArcSpace) (TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.RudinArcSpace)) fact388 h668
  exact h667

private theorem fact390 : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance

private theorem fact391 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.RudinArcSpace) := by
  have h670 : (LocallyPathConnectedSpace TopologyByExample.RudinArcSpace) → (TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.RudinArcSpace)) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1
    let : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := h1
    exact («conditional_rule.locally-path-connected-implies-open-path-components» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.RudinArcSpace))
  have h669 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.RudinArcSpace) := propLogic1 (LocallyPathConnectedSpace TopologyByExample.RudinArcSpace) (TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.RudinArcSpace)) fact390 h670
  exact h669

private theorem fact392 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_hasCountableDispersionSet

private theorem fact393 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) := by
  have h673 : (TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) → (TopologyByExample.HasCountableDispersionSet TopologyByExample.RudinArcSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.RudinArcSpace := h1
    exact («conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := X) : TopologyByExample.HasCountableDispersionSet TopologyByExample.RudinArcSpace)
  have h672 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) := propLogic13 (TopologyByExample.HasCountableDispersionSet TopologyByExample.RudinArcSpace) (TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) fact392 h673
  exact h672

private theorem fact394 : ¬(TotallySeparatedSpace TopologyByExample.RudinArcSpace) := by
  have h674 : (TotallySeparatedSpace TopologyByExample.RudinArcSpace) → (TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1
    let : TotallySeparatedSpace TopologyByExample.RudinArcSpace := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.RudinArcSpace)
  have h671 : ¬(TotallySeparatedSpace TopologyByExample.RudinArcSpace) := propLogic13 (TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) (TotallySeparatedSpace TopologyByExample.RudinArcSpace) fact393 h674
  exact h671

private theorem fact395 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace

private theorem condition396 : Nonempty ℝ := by
  have h676 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h676

private theorem condition397 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h678 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h678

private theorem fact398 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) := by
  have h677 : Nonempty ℝ := condition396
  have h679 : Nonempty (Set.Ico (0 : ℝ) 1) := condition397
  have h680 : ((CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ↔ (CompactSpace ℝ) ∧ (CompactSpace (Set.Ico (0 : ℝ) 1))) := by
    clear * - h677 h679
    let X : Type _ := ℝ
    let Y : Type _ := Set.Ico (0 : ℝ) 1
    let : Nonempty ℝ := h677
    let : Nonempty (Set.Ico (0 : ℝ) 1) := h679
    exact («conditional_rule.product-compact» (X := X) (Y := Y) : (CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ↔ (CompactSpace ℝ) ∧ (CompactSpace (Set.Ico (0 : ℝ) 1)))
  have h675 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) := propLogic37 (CompactSpace (Set.Ico (0 : ℝ) 1)) (CompactSpace ℝ) (CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) fact395 h680
  exact h675

private theorem fact399 : TopologyByExample.LocalModels.Charts ℝ ℝ := TopologyByExample.LocalModels.line

private theorem fact400 : TopologyByExample.LocalModels.Charts (Set.Ico (0 : ℝ) 1) (Set.Ici (0 : ℝ)) := TopologyByExample.LocalModels.half_open

private theorem fact401 : TopologyByExample.LocalModels.Fixed true (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h683 : (((TopologyByExample.LocalModels.Charts ℝ ℝ) → (TopologyByExample.LocalModels.Charts (Set.Ico (0 : ℝ) 1) (Set.Ici (0 : ℝ))) → (TopologyByExample.LocalModels.Fixed true (ℝ × Set.Ico (0 : ℝ) 1)))) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := Set.Ico (0 : ℝ) 1
    exact («conditional_rule.product-line-and-half-line-charts» (X := X) (Y := Y) : ((TopologyByExample.LocalModels.Charts ℝ ℝ) → (TopologyByExample.LocalModels.Charts (Set.Ico (0 : ℝ) 1) (Set.Ici (0 : ℝ))) → (TopologyByExample.LocalModels.Fixed true (ℝ × Set.Ico (0 : ℝ) 1))))
  have h682 : TopologyByExample.LocalModels.Fixed true (ℝ × Set.Ico (0 : ℝ) 1) := propLogic38 (TopologyByExample.LocalModels.Charts (Set.Ico (0 : ℝ) 1) (Set.Ici (0 : ℝ))) (TopologyByExample.LocalModels.Fixed true (ℝ × Set.Ico (0 : ℝ) 1)) (TopologyByExample.LocalModels.Charts ℝ ℝ) fact399 fact400 h683
  exact h682

private theorem fact402 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace

private theorem fact403 : T2Space ℝ := by
  have h686 : (TopologyByExample.CWComplexSpace ℝ) → (T2Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.CWComplexSpace ℝ := h1
    exact («conditional_rule.cw-complex-implies-t2» (X := X) : T2Space ℝ)
  have h685 : T2Space ℝ := propLogic1 (TopologyByExample.CWComplexSpace ℝ) (T2Space ℝ) fact402 h686
  exact h685

private theorem fact404 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace

private theorem fact405 : T2Space (Set.Ico (0 : ℝ) 1) := by
  have h688 : (TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1)) → (T2Space (Set.Ico (0 : ℝ) 1)) := by
    clear * -
    let X : Type _ := Set.Ico (0 : ℝ) 1
    intro h1
    let : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (Set.Ico (0 : ℝ) 1))
  have h687 : T2Space (Set.Ico (0 : ℝ) 1) := propLogic1 (TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1)) (T2Space (Set.Ico (0 : ℝ) 1)) fact404 h688
  exact h687

private theorem fact406 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h689 : (T2Space ℝ) → (T2Space (Set.Ico (0 : ℝ) 1)) → (T2Space (ℝ × Set.Ico (0 : ℝ) 1)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := Set.Ico (0 : ℝ) 1
    intro h1 h2
    let : T2Space ℝ := h1
    let : T2Space (Set.Ico (0 : ℝ) 1) := h2
    exact («conditional_rule.product-t2.forward» (X := X) (Y := Y) : T2Space (ℝ × Set.Ico (0 : ℝ) 1))
  have h684 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) := propLogic35 (T2Space (Set.Ico (0 : ℝ) 1)) (T2Space ℝ) (T2Space (ℝ × Set.Ico (0 : ℝ) 1)) fact403 fact405 h689
  exact h684

private theorem fact407 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine

private theorem fact408 : SecondCountableTopology ℝ := by
  have h692 : (TopologyByExample.EmbeddableInRealLine ℝ) → (SecondCountableTopology ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.EmbeddableInRealLine ℝ := h1
    exact («conditional_rule.embeddable-in-real-line-implies-second-countable» (X := X) : SecondCountableTopology ℝ)
  have h691 : SecondCountableTopology ℝ := propLogic1 (TopologyByExample.EmbeddableInRealLine ℝ) (SecondCountableTopology ℝ) fact407 h692
  exact h691

private theorem fact409 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine

private theorem fact410 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) := by
  have h694 : (TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1)) → (SecondCountableTopology (Set.Ico (0 : ℝ) 1)) := by
    clear * -
    let X : Type _ := Set.Ico (0 : ℝ) 1
    intro h1
    let : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := h1
    exact («conditional_rule.embeddable-in-real-line-implies-second-countable» (X := X) : SecondCountableTopology (Set.Ico (0 : ℝ) 1))
  have h693 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) := propLogic1 (TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1)) (SecondCountableTopology (Set.Ico (0 : ℝ) 1)) fact409 h694
  exact h693

private theorem fact411 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h695 : (SecondCountableTopology ℝ) → (SecondCountableTopology (Set.Ico (0 : ℝ) 1)) → (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := Set.Ico (0 : ℝ) 1
    intro h1 h2
    let : SecondCountableTopology ℝ := h1
    let : SecondCountableTopology (Set.Ico (0 : ℝ) 1) := h2
    exact («conditional_rule.product-second-countable» (X := X) (Y := Y) : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1))
  have h690 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) := propLogic35 (SecondCountableTopology (Set.Ico (0 : ℝ) 1)) (SecondCountableTopology ℝ) (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) fact408 fact410 h695
  exact h690

private theorem fact412 : TopologyByExample.LocalModels.Manifold true (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h696 : (TopologyByExample.LocalModels.Fixed true (ℝ × Set.Ico (0 : ℝ) 1)) → (T2Space (ℝ × Set.Ico (0 : ℝ) 1)) → (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) → (TopologyByExample.LocalModels.Manifold true (ℝ × Set.Ico (0 : ℝ) 1)) := by
    clear * -
    let X : Type _ := ℝ × Set.Ico (0 : ℝ) 1
    intro h1 h2 h3
    let : T2Space (ℝ × Set.Ico (0 : ℝ) 1) := h2
    let : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) := h3
    exact («conditional_rule.locally-n-euclidean-half-space-t2-second-countable-implies-topological-manifold-with-boundary» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Manifold true (ℝ × Set.Ico (0 : ℝ) 1))
  have h681 : TopologyByExample.LocalModels.Manifold true (ℝ × Set.Ico (0 : ℝ) 1) := propLogic17 (TopologyByExample.LocalModels.Fixed true (ℝ × Set.Ico (0 : ℝ) 1)) (SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1)) (T2Space (ℝ × Set.Ico (0 : ℝ) 1)) (TopologyByExample.LocalModels.Manifold true (ℝ × Set.Ico (0 : ℝ) 1)) fact401 fact406 fact411 h696
  exact h681

private theorem fact413 : TopologyByExample.RealcompactSpace ℝ := inferInstance

private theorem fact414 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace

private theorem fact415 : ¬(TopologyByExample.PseudocompactSpace ℝ) := by
  have h699 : (TopologyByExample.RealcompactSpace ℝ) → (TopologyByExample.PseudocompactSpace ℝ) → (CompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.RealcompactSpace ℝ := h1
    let : TopologyByExample.PseudocompactSpace ℝ := h2
    exact («conditional_rule.realcompact-pseudocompact-implies-compact» (X := X) : CompactSpace ℝ)
  have h698 : ¬(TopologyByExample.PseudocompactSpace ℝ) := propLogic3 (CompactSpace ℝ) (TopologyByExample.PseudocompactSpace ℝ) (TopologyByExample.RealcompactSpace ℝ) fact413 fact414 h699
  exact h698

private theorem fact416 : ¬(TopologyByExample.PseudocompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) := by
  have h700 : Nonempty (Set.Ico (0 : ℝ) 1) := condition397
  have h701 : (((TopologyByExample.PseudocompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) → (TopologyByExample.PseudocompactSpace ℝ))) := by
    clear * - h700
    let X : Type _ := ℝ
    let Y : Type _ := Set.Ico (0 : ℝ) 1
    let : Nonempty (Set.Ico (0 : ℝ) 1) := h700
    exact («conditional_rule.product-pseudocompact-first-factor» (X := X) (Y := Y) : ((TopologyByExample.PseudocompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) → (TopologyByExample.PseudocompactSpace ℝ)))
  have h697 : ¬(TopologyByExample.PseudocompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) := propLogic39 (TopologyByExample.PseudocompactSpace ℝ) (TopologyByExample.PseudocompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) fact415 h701
  exact h697

private theorem fact417 : ¬(Cardinal.mk (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) ≤ 2 ^ Cardinal.continuum) := TopologyByExample.SizeTwoGapResolutions.indiscreteSuperContinuum_not_cardinalityAtMostTwoToContinuum

private theorem fact418 : ¬(Cardinal.mk (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) ≤ Cardinal.continuum) := by
  have h703 : (Cardinal.mk (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) ≤ Cardinal.continuum) → (Cardinal.mk (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) ≤ 2 ^ Cardinal.continuum) := by
    clear * -
    let X : Type _ := WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤
    intro h1
    exact («conditional_rule.cardinality-at-most-c-implies-cardinality-at-most-2-to-c» (X := X) (h1 := h1) : Cardinal.mk (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) ≤ 2 ^ Cardinal.continuum)
  have h702 : ¬(Cardinal.mk (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) ≤ Cardinal.continuum) := propLogic13 (Cardinal.mk (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) ≤ 2 ^ Cardinal.continuum) (Cardinal.mk (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) ≤ Cardinal.continuum) fact417 h703
  exact h702

private theorem fact419 : SecondCountableTopology (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) := by
  have h706 : SecondCountableTopology (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) := (by
    let X := WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤
    exact (inferInstance))
  exact h706

private theorem fact420 : TopologyByExample.CountableKNetwork (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) := by
  have h707 : (SecondCountableTopology (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤)) → (TopologyByExample.CountableKNetwork (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤)) := by
    clear * -
    let X : Type _ := WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤
    intro h1
    let : SecondCountableTopology (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) := h1
    exact («conditional_rule.second-countable-implies-countable-k-network» (X := X) : TopologyByExample.CountableKNetwork (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤))
  have h705 : TopologyByExample.CountableKNetwork (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) := propLogic0 (TopologyByExample.CountableKNetwork (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤)) (SecondCountableTopology (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤)) fact419 h707
  exact h705

private theorem fact421 : TopologyByExample.CountableNetwork (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) := by
  have h708 : (TopologyByExample.CountableKNetwork (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤)) → (TopologyByExample.CountableNetwork (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤)) := by
    clear * -
    let X : Type _ := WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤
    intro h1
    let : TopologyByExample.CountableKNetwork (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) := h1
    exact («conditional_rule.countable-k-network-implies-countable-network» (X := X) : TopologyByExample.CountableNetwork (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤))
  have h704 : TopologyByExample.CountableNetwork (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) := propLogic1 (TopologyByExample.CountableKNetwork (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤)) (TopologyByExample.CountableNetwork (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤)) fact420 h708
  exact h704

private theorem fact422 : IndiscreteTopology (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) := by
  have h710 : IndiscreteTopology (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) := (by
    let X := WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤
    exact (inferInstance))
  exact h710

private theorem fact423 : TopologicalSpace.NoetherianSpace (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) := by
  have h711 : (IndiscreteTopology (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤)) → (TopologicalSpace.NoetherianSpace (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤)) := by
    clear * -
    let X : Type _ := WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤
    intro h1
    let : IndiscreteTopology (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) := h1
    exact («conditional_rule.indiscrete-implies-noetherian» (X := X) : TopologicalSpace.NoetherianSpace (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤))
  have h709 : TopologicalSpace.NoetherianSpace (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) := propLogic1 (IndiscreteTopology (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤)) (TopologicalSpace.NoetherianSpace (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤)) fact422 h711
  exact h709

private theorem fact424 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace

private theorem fact425 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidRealPower := by
  have h713 : (TopologyByExample.RigidSpace TopologyByExample.RigidRealPower) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidRealPower) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidRealPower
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidRealPower)
  have h712 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidRealPower := propLogic0 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidRealPower) (TopologyByExample.RigidSpace TopologyByExample.RigidRealPower) fact424 h713
  exact h712

private theorem fact426 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace

private theorem fact427 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower := by
  have h716 : (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower) → (TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidRealPower
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower)
  have h715 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower := propLogic1 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower) (TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower) fact426 h716
  exact h715

private theorem fact428 : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.RigidRealPower := by
  have h717 : (TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower) → (TopologicalSpace.PseudoMetrizableSpace TopologyByExample.RigidRealPower) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidRealPower
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower := h1
    exact («conditional_rule.metrizable-implies-pseudometrizable» (X := X) : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.RigidRealPower)
  have h714 : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.RigidRealPower := propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower) (TopologicalSpace.PseudoMetrizableSpace TopologyByExample.RigidRealPower) fact427 h717
  exact h714

private theorem fact429 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace

private theorem fact430 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.RigidRealPower) := by
  have h719 : (TopologyByExample.CompactTests.Hemicompact TopologyByExample.RigidRealPower) → (SigmaCompactSpace TopologyByExample.RigidRealPower) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidRealPower
    intro h1
    let : TopologyByExample.CompactTests.Hemicompact TopologyByExample.RigidRealPower := h1
    exact («conditional_rule.hemicompact-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.RigidRealPower)
  have h718 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.RigidRealPower) := propLogic4 (TopologyByExample.CompactTests.Hemicompact TopologyByExample.RigidRealPower) (SigmaCompactSpace TopologyByExample.RigidRealPower) fact429 h719
  exact h718

private theorem fact431 : Cardinal.mk TopologyByExample.UncountableBouquet = Cardinal.continuum := TopologyByExample.TailCleanup2MainClosures.uncountableBouquet_cardinalityContinuum

private theorem fact432 : ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.UncountableBouquet) := TopologyByExample.UncountableBouquet.not_finitelyGeneratedFundamentalGroupSpace

private theorem fact433 : TopologyByExample.CWComplexSpace TopologyByExample.UncountableBouquet := TopologyByExample.UncountableBouquet.cwComplexSpace

private theorem fact434 : T2Space TopologyByExample.UncountableBouquet := by
  have h721 : (TopologyByExample.CWComplexSpace TopologyByExample.UncountableBouquet) → (T2Space TopologyByExample.UncountableBouquet) := by
    clear * -
    let X : Type _ := TopologyByExample.UncountableBouquet
    intro h1
    let : TopologyByExample.CWComplexSpace TopologyByExample.UncountableBouquet := h1
    exact («conditional_rule.cw-complex-implies-t2» (X := X) : T2Space TopologyByExample.UncountableBouquet)
  have h720 : T2Space TopologyByExample.UncountableBouquet := propLogic1 (TopologyByExample.CWComplexSpace TopologyByExample.UncountableBouquet) (T2Space TopologyByExample.UncountableBouquet) fact433 h721
  exact h720

private theorem fact435 : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space := TopologyByExample.CantorCubeOmegaOne.separableSpace

private theorem fact436 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DispersionDouble.Space) := TopologyByExample.DispersionDouble.not_compactOpenHomeoGroup

private theorem fact437 : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionDouble.Space := inferInstance

private theorem fact438 : TopologicalSpace.SeparableSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) := TopologyByExample.KatetovSubspace.separableSpace_hyperfilter

private theorem fact439 : ∀ S : Set (Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have h724 : (TopologicalSpace.SeparableSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) → (∀ S : Set (Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)
    intro h1
    let : TopologicalSpace.SeparableSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h723 : ∀ S : Set (Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := propLogic0 (∀ S : Set (Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) fact438 h724
  exact h723

private theorem fact440 : ∃ s : Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.KatetovSubspace.exists_closed_discrete_continuum_le_hyperfilter

private theorem fact441 : ¬(∀ s : Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  have h726 : (∃ s : Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (¬(∀ s : Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)), ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) := by
    clear * -
    let X : Type _ := TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)
    intro h1
    exact («conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := X) (h1 := h1) : ¬(∀ s : Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)))
  have h725 : ¬(∀ s : Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := propLogic31 (∃ s : Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (∀ s : Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) fact440 h726
  exact h725

private theorem fact442 : ¬(TopologyByExample.CollectionwiseHausdorffSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) := by
  have h727 : (TopologyByExample.CollectionwiseHausdorffSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) → (∀ S : Set (Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ s : Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)
    intro h1 h2
    let : TopologyByExample.CollectionwiseHausdorffSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) := h1
    exact («conditional_rule.collectionwise-hausdorff-countable-chain-condition-implies-countable-extent» (X := X) (h2 := h2) : ∀ s : Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)), ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  have h722 : ¬(TopologyByExample.CollectionwiseHausdorffSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) := propLogic28 (TopologyByExample.CollectionwiseHausdorffSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) (∀ S : Set (Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (∀ s : Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) fact439 fact441 h727
  exact h722

private theorem fact443 : ExtremallyDisconnected (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) := TopologyByExample.KatetovSubspace.extremallyDisconnected_hyperfilter

private theorem fact444 : TotallySeparatedSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) := TopologyByExample.KatetovSubspace.totallySeparatedSpace_hyperfilter

private theorem fact445 : T2Space (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) := by
  have h730 : (TotallySeparatedSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) → (T2Space (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)))
  have h729 : T2Space (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) := propLogic0 (T2Space (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) (TotallySeparatedSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) fact444 h730
  exact h729

private theorem fact446 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) := by
  have h731 : (ExtremallyDisconnected (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) → (T2Space (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) → (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)
    intro h1 h2
    let : ExtremallyDisconnected (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) := h1
    let : T2Space (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) := h2
    exact («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := X) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)))
  have h728 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) := propLogic8 (ExtremallyDisconnected (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) (T2Space (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) fact443 fact445 h731
  exact h728

private theorem fact447 : ¬(TopologyByExample.RadialMore.Pseudo TopologyByExample.NaturalsContinuumPower) := TopologyByExample.RadialMore.power

private theorem fact448 : ZeroDimensionalSpace TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.zeroDimensionalSpace

private theorem fact449 : T2Space TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.t2Space

private theorem fact450 : T1Space TopologyByExample.NaturalsContinuumPower := by
  have h735 : (T2Space TopologyByExample.NaturalsContinuumPower) → (T1Space TopologyByExample.NaturalsContinuumPower) := by
    clear * -
    let X : Type _ := TopologyByExample.NaturalsContinuumPower
    intro h1
    let : T2Space TopologyByExample.NaturalsContinuumPower := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.NaturalsContinuumPower)
  have h734 : T1Space TopologyByExample.NaturalsContinuumPower := propLogic0 (T1Space TopologyByExample.NaturalsContinuumPower) (T2Space TopologyByExample.NaturalsContinuumPower) fact449 h735
  exact h734

private theorem fact451 : T0Space TopologyByExample.NaturalsContinuumPower := by
  have h736 : (T1Space TopologyByExample.NaturalsContinuumPower) → (T0Space TopologyByExample.NaturalsContinuumPower) := by
    clear * -
    let X : Type _ := TopologyByExample.NaturalsContinuumPower
    intro h1
    let : T1Space TopologyByExample.NaturalsContinuumPower := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.NaturalsContinuumPower)
  have h733 : T0Space TopologyByExample.NaturalsContinuumPower := propLogic0 (T0Space TopologyByExample.NaturalsContinuumPower) (T1Space TopologyByExample.NaturalsContinuumPower) fact450 h736
  exact h733

private theorem fact452 : TotallySeparatedSpace TopologyByExample.NaturalsContinuumPower := by
  have h737 : (ZeroDimensionalSpace TopologyByExample.NaturalsContinuumPower) → (T0Space TopologyByExample.NaturalsContinuumPower) → (TotallySeparatedSpace TopologyByExample.NaturalsContinuumPower) := by
    clear * -
    let X : Type _ := TopologyByExample.NaturalsContinuumPower
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.NaturalsContinuumPower := h1
    let : T0Space TopologyByExample.NaturalsContinuumPower := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.NaturalsContinuumPower)
  have h732 : TotallySeparatedSpace TopologyByExample.NaturalsContinuumPower := propLogic10 (T0Space TopologyByExample.NaturalsContinuumPower) (TotallySeparatedSpace TopologyByExample.NaturalsContinuumPower) (ZeroDimensionalSpace TopologyByExample.NaturalsContinuumPower) fact448 fact451 h737
  exact h732

private theorem fact453 : PerfectlyNormalSpace TopologyByExample.Pol.Space ∧ T1Space TopologyByExample.Pol.Space := TopologyByExample.Pol.perfectlyNormalT1

private theorem fact454 : PerfectlyNormalSpace TopologyByExample.Pol.Space := by
  have h740 : (PerfectlyNormalSpace TopologyByExample.Pol.Space ∧ T1Space TopologyByExample.Pol.Space) → (PerfectlyNormalSpace TopologyByExample.Pol.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Pol.Space
    intro h1
    exact («conditional_rule.perfectly-normal-t1-implies-perfectly-normal» (X := X) (h1 := h1) : PerfectlyNormalSpace TopologyByExample.Pol.Space)
  have h739 : PerfectlyNormalSpace TopologyByExample.Pol.Space := propLogic0 (PerfectlyNormalSpace TopologyByExample.Pol.Space) (PerfectlyNormalSpace TopologyByExample.Pol.Space ∧ T1Space TopologyByExample.Pol.Space) fact453 h740
  exact h739

private theorem fact455 : TopologyByExample.GDeltaSpace TopologyByExample.Pol.Space := by
  have h741 : (PerfectlyNormalSpace TopologyByExample.Pol.Space) → (TopologyByExample.GDeltaSpace TopologyByExample.Pol.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Pol.Space
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.Pol.Space := h1
    exact («conditional_rule.perfectly-normal-implies-gdelta-space» (X := X) : TopologyByExample.GDeltaSpace TopologyByExample.Pol.Space)
  have h738 : TopologyByExample.GDeltaSpace TopologyByExample.Pol.Space := propLogic0 (TopologyByExample.GDeltaSpace TopologyByExample.Pol.Space) (PerfectlyNormalSpace TopologyByExample.Pol.Space) fact454 h741
  exact h738

private theorem fact456 : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.Pol.Space) := TopologyByExample.Pol.not_meta

private theorem fact457 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Pol.Space) := by
  have h743 : (TopologyByExample.MetacompactSpace TopologyByExample.Pol.Space) → (TopologyByExample.MetaLindelofSpace TopologyByExample.Pol.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Pol.Space
    intro h1
    let : TopologyByExample.MetacompactSpace TopologyByExample.Pol.Space := h1
    exact («conditional_rule.metacompact-implies-meta-lindelof» (X := X) : TopologyByExample.MetaLindelofSpace TopologyByExample.Pol.Space)
  have h742 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Pol.Space) := propLogic13 (TopologyByExample.MetaLindelofSpace TopologyByExample.Pol.Space) (TopologyByExample.MetacompactSpace TopologyByExample.Pol.Space) fact456 h743
  exact h742

private theorem fact458 : ¬(Countable (Topology.WithUpper ℝ)) := TopologyByExample.CardinalitySpaceCoverage.rightOrderReals_not_countable

private theorem fact459 : TopologyByExample.CoverGames.Wins .point .one .current (Topology.WithUpper ℝ) := by
  have h745 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h745
  have h746 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h745
    exact (inferInstance))
  let : Nonempty ℝ := h746
  have h747 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h748 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h745
    let h_nonempty := h746
    let h_embeds_in_reals := h747
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  have h744 : TopologyByExample.CoverGames.Wins .point .one .current (Topology.WithUpper ℝ) := (by
    let X := ℝ
    let h_nontrivial := h745
    let h_nonempty := h746
    let h_embeds_in_reals := h747
    let h_countable_coinitial := h748
    exact (TopologyByExample.CoverGames.upper h_countable_coinitial))
  exact h744

private theorem fact460 : ¬(TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_hereditarilyRealcompact

private theorem condition461 : Nonempty (OnePoint TopologyByExample.OmegaOne) := by
  have h750 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  exact h750

private theorem condition462 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h753 : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
  have h752 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_above_omega := h753
    exact (⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩))
  exact h752

private theorem fact463 : ¬(TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h751 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition461
  have h754 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := condition462
  have h755 : (((TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ ((TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (TopologyByExample.HereditarilyRealcompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))))) := by
    clear * - h751 h754
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    let : Nonempty (OnePoint TopologyByExample.OmegaOne) := h751
    let : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h754
    exact («conditional_rule.product-hereditarily-realcompact-factors» (X := X) (Y := Y) : ((TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ ((TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (TopologyByExample.HereditarilyRealcompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))))
  have h749 : ¬(TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic40 (TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TopologyByExample.HereditarilyRealcompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) fact460 h755
  exact h749

private theorem fact464 : CompactSpace (OnePoint TopologyByExample.OmegaOne) := by
  have h759 : (((CompactSpace (OnePoint TopologyByExample.OmegaOne)))) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.one-point-compactification-compact» (X := X) : ((CompactSpace (OnePoint TopologyByExample.OmegaOne))))
  have h758 : CompactSpace (OnePoint TopologyByExample.OmegaOne) := propLogic41 (CompactSpace (OnePoint TopologyByExample.OmegaOne)) h759
  exact h758

private theorem fact465 : CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h761 : ¬Order.IsSuccLimit ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.not_isSuccLimit_omega0_add_one
  have h760 : CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    let h_successor := h761
    exact (TopologyByExample.OrdinalSpace.compactSpace h_successor))
  exact h760

private theorem fact466 : CompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h762 : (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (CompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : CompactSpace (OnePoint TopologyByExample.OmegaOne) := h1
    let : CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-compact.forward» (X := X) (Y := Y) : CompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h757 : CompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic8 (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (CompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (CompactSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) fact464 fact465 h762
  exact h757

private theorem fact467 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology

private theorem fact468 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h766 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h765 : T2Space TopologyByExample.OmegaOne := propLogic1 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact467 h766
    exact h765

private theorem fact469 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace

private theorem fact470 : T2Space (OnePoint TopologyByExample.OmegaOne) := by
  have h767 : (((T2Space (OnePoint TopologyByExample.OmegaOne)) → (T2Space TopologyByExample.OmegaOne)) ∧ ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne)) ∧ ((T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (T2Space (OnePoint TopologyByExample.OmegaOne)))) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.one-point-compactification-t2» (X := X) : ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (T2Space TopologyByExample.OmegaOne)) ∧ ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne)) ∧ ((T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (T2Space (OnePoint TopologyByExample.OmegaOne))))
  have h764 : T2Space (OnePoint TopologyByExample.OmegaOne) := propLogic42 (T2Space (OnePoint TopologyByExample.OmegaOne)) (T2Space TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) fact468 fact469 h767
  exact h764

private theorem fact471 : ∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), @OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h769 : ∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), @OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) _ o.toPreorder := (by
      let α := (Ordinal.omega0 + 1 : Ordinal.{0})
      exact (TopologyByExample.OrdinalSpace.linearlyOrderable))
    exact h769

private theorem fact472 : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  first
  | infer_instance
  |
    have h770 : (∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), @OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) _ o.toPreorder) → (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
      clear * -
      let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
    have h768 : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic1 (∃ o : LinearOrder (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))), @OrderTopology (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) _ o.toPreorder) (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) fact471 h770
    exact h768

private theorem fact473 : T2Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h771 : (T2Space (OnePoint TopologyByExample.OmegaOne)) → (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T2Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : T2Space (OnePoint TopologyByExample.OmegaOne) := h1
    let : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-t2.forward» (X := X) (Y := Y) : T2Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h763 : T2Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic8 (T2Space (OnePoint TopologyByExample.OmegaOne)) (T2Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) fact470 fact472 h771
  exact h763

private theorem fact474 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace

private theorem fact475 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) := by
  have h775 : ((TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.one-point-compactification-scattered» (X := X) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne))
  have h774 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) := propLogic43 (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) fact474 h775
  exact h774

private theorem fact476 : T1Space TopologyByExample.OmegaOne := by
  have h778 : (T2Space TopologyByExample.OmegaOne) → (T1Space TopologyByExample.OmegaOne) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    let : T2Space TopologyByExample.OmegaOne := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.OmegaOne)
  have h777 : T1Space TopologyByExample.OmegaOne := propLogic0 (T1Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) fact468 h778
  exact h777

private theorem fact477 : T1Space (OnePoint TopologyByExample.OmegaOne) := by
  have h779 : ((T1Space (OnePoint TopologyByExample.OmegaOne)) ↔ (T1Space TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.one-point-compactification-t1» (X := X) : (T1Space (OnePoint TopologyByExample.OmegaOne)) ↔ (T1Space TopologyByExample.OmegaOne))
  have h776 : T1Space (OnePoint TopologyByExample.OmegaOne) := propLogic43 (T1Space (OnePoint TopologyByExample.OmegaOne)) (T1Space TopologyByExample.OmegaOne) fact476 h779
  exact h776

private theorem fact478 : TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne) := by
  have h780 : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) → (T1Space (OnePoint TopologyByExample.OmegaOne)) → (TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) := h1
    let : T1Space (OnePoint TopologyByExample.OmegaOne) := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne))
  have h773 : TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne) := propLogic16 (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) (T1Space (OnePoint TopologyByExample.OmegaOne)) (TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne)) fact475 fact477 h780
  exact h773

private theorem fact479 : TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h782 : TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
    let α := (Ordinal.omega0 + 1 : Ordinal.{0})
    exact (TopologyByExample.OrdinalSpace.scatteredSpace))
  exact h782

private theorem fact480 : T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h784 : (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1
    let : T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h783 : T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic0 (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T2Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) fact472 h784
  exact h783

private theorem fact481 : TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := by
  have h785 : (TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    let : T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))))
  have h781 : TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := propLogic16 (TopologyByExample.ScatteredSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (T1Space (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) (TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) fact479 fact480 h785
  exact h781

private theorem fact482 : TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h786 : (TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne)) → (TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    let : TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne) := h1
    let : TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h2
    exact («conditional_rule.product-totally-disconnected.forward» (X := X) (Y := Y) : TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h772 : TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic8 (TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne)) (TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TotallyDisconnectedSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) fact478 fact481 h786
  exact h772

private theorem fact483 : CompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ∧ T2Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ∧ TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  have h787 : (CompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (T2Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) → (CompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ∧ T2Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ∧ TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    intro h1 h2 h3
    let : CompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := h1
    let : T2Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := h2
    let : TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := h3
    exact («conditional_rule.conditions-imply-stone-space» (X := X) : CompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ∧ T2Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ∧ TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))
  have h756 : CompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ∧ T2Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ∧ TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := propLogic18 (CompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (CompactSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ∧ T2Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ∧ TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (T2Space (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) (TotallyDisconnectedSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) fact466 fact473 fact482 h787
  exact h756

/-- `empty-space` realizes `abelian-homeomorphism-group strongly-2-homogeneous`. -/
theorem face0004 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AbelianHomeomorphismGroup X) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace X) := by
  exact ⟨(Empty), inferInstance, fact1, fact2⟩
assert_standard_axioms face0004

/-- `empty-space` realizes `aleph-zero-space scattered`. -/
theorem face0031 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ∧ (TopologyByExample.ScatteredSpace X) := by
  exact ⟨(Empty), inferInstance, fact3, fact4⟩
assert_standard_axioms face0031

/-- `empty-space` realizes `alexandrov dieudonne-complete`. -/
theorem face0036 : ∃ (X : Type) (_ : TopologicalSpace X), (AlexandrovDiscrete X) ∧ (TopologyByExample.DieudonneCompleteSpace X) := by
  exact ⟨(Empty), inferInstance, fact5, fact6⟩
assert_standard_axioms face0036

/-- `empty-space` realizes `alexandrov k-lindelof`. -/
theorem face0037 : ∃ (X : Type) (_ : TopologicalSpace X), (AlexandrovDiscrete X) ∧ (TopologyByExample.CoverGames.CountableSubcover .compact X) := by
  have d0 : TopologyByExample.CoverGames.CountableSubcover .compact Empty := Classical.byContradiction (fun hx ↦ (@k4_1 (Empty) inferInstance fact7 hx))
  exact ⟨(Empty), inferInstance, fact5, d0⟩
assert_standard_axioms face0037

/-- `empty-space` realizes `anticompact gdelta-points`. -/
theorem face0062 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (∀ x : X, IsGδ ({x} : Set X)) := by
  exact ⟨(Empty), inferInstance, fact8, fact9⟩
assert_standard_axioms face0062

/-- `empty-space` realizes `anticompact k-omega-1-space`. -/
theorem face0063 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(Empty), inferInstance, fact8, fact10⟩
assert_standard_axioms face0063

/-- `empty-space` realizes `anticompact k-rothberger`. -/
theorem face0064 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.CoverGames.Wins .compact .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence Empty := Classical.byContradiction (fun hx ↦ (@k3_1 (Empty) inferInstance fact11 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .one .sequence Empty := Classical.byContradiction (fun hx ↦ (@k13_2 (Empty) inferInstance fact8 d0 hx))
  exact ⟨(Empty), inferInstance, fact8, d1⟩
assert_standard_axioms face0064

/-- `empty-space` realizes `anticompact k2-hausdorff`. -/
theorem face0065 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.CompactTests.KTwoHausdorff X) := by
  exact ⟨(Empty), inferInstance, fact8, fact12⟩
assert_standard_axioms face0065

/-- `empty-space` realizes `anticompact locally-hausdorff`. -/
theorem face0066 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.LocallyHausdorffSpace X) := by
  exact ⟨(Empty), inferInstance, fact8, fact13⟩
assert_standard_axioms face0066

/-- `empty-space` realizes `anticompact locally-pseudometrizable`. -/
theorem face0067 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.LocallyPseudoMetrizableSpace X) := by
  exact ⟨(Empty), inferInstance, fact8, fact14⟩
assert_standard_axioms face0067

/-- `empty-space` realizes `anticompact markov-k-rothberger`. -/
theorem face0068 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.CoverGames.Wins .compact .one .current X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current Empty := Classical.byContradiction (fun hx ↦ (@k1_1 (Empty) inferInstance fact15 hx))
  exact ⟨(Empty), inferInstance, fact8, d0⟩
assert_standard_axioms face0068

/-- `empty-space` realizes `anticompact omega-menger`. -/
theorem face0069 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence Empty := Classical.byContradiction (fun hx ↦ (@k3_1 (Empty) inferInstance fact11 hx))
  have d1 : TopologyByExample.CoverGames.Wins .omega .fin .sequence Empty := (@imp0269 (Empty) inferInstance d0)
  exact ⟨(Empty), inferInstance, fact8, d1⟩
assert_standard_axioms face0069

/-- `empty-space` realizes `anticompact omega-rothberger`. -/
theorem face0070 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence Empty := Classical.byContradiction (fun hx ↦ (@k3_1 (Empty) inferInstance fact11 hx))
  exact ⟨(Empty), inferInstance, fact8, d0⟩
assert_standard_axioms face0070

/-- `empty-space` realizes `anticompact sequentially-discrete`. -/
theorem face0071 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(Empty), inferInstance, fact8, fact16⟩
assert_standard_axioms face0071

/-- `empty-space` realizes `arc-connected countable-sets-closed`. -/
theorem face0085 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.InjectivelyPathConnectedSpace X) ∧ (TopologyByExample.CountableSetsClosed X) := by
  exact ⟨(Empty), inferInstance, fact17, fact18⟩
assert_standard_axioms face0085

/-- `empty-space` realizes `arc-connected zero-dimensional`. -/
theorem face0086 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.InjectivelyPathConnectedSpace X) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(Empty), inferInstance, fact17, fact19⟩
assert_standard_axioms face0086

/-- `empty-space` realizes `artinian hereditarily-collectionwise-normal`. -/
theorem face0089 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArtinianSpace X) ∧ (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) := by
  exact ⟨(Empty), inferInstance, fact20, fact21⟩
assert_standard_axioms face0089

/-- `empty-space` realizes `artinian k-omega-1-space`. -/
theorem face0090 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArtinianSpace X) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(Empty), inferInstance, fact20, fact10⟩
assert_standard_axioms face0090

/-- `empty-space` realizes `artinian zero-dimensional`. -/
theorem face0091 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArtinianSpace X) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(Empty), inferInstance, fact20, fact19⟩
assert_standard_axioms face0091

/-- `empty-space` realizes `basically-disconnected completely-normal-hausdorff`. -/
theorem face0100 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (CompletelyNormalSpace X ∧ T2Space X) := by
  exact ⟨(Empty), inferInstance, fact22, fact23⟩
assert_standard_axioms face0100

/-- `empty-space` realizes `basically-disconnected continuum-space`. -/
theorem face0101 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) := by
  exact ⟨(Empty), inferInstance, fact22, fact24⟩
assert_standard_axioms face0101

/-- `empty-space` realizes `basically-disconnected fully-normal`. -/
theorem face0104 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (TopologyByExample.FullyT4Space X ∧ T1Space X) := by
  exact ⟨(Empty), inferInstance, fact22, fact25⟩
assert_standard_axioms face0104

/-- `empty-space` realizes `basically-disconnected hereditarily-realcompact`. -/
theorem face0105 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (TopologyByExample.HereditarilyRealcompactSpace X) := by
  exact ⟨(Empty), inferInstance, fact22, fact26⟩
assert_standard_axioms face0105

/-- `empty-space` realizes `basically-disconnected k-omega-3-space`. -/
theorem face0106 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Empty), inferInstance, fact22, fact27⟩
assert_standard_axioms face0106

/-- `empty-space` realizes `basically-disconnected normal-hausdorff`. -/
theorem face0107 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (NormalSpace X ∧ T2Space X) := by
  exact ⟨(Empty), inferInstance, fact22, fact28⟩
assert_standard_axioms face0107

/-- `empty-space` realizes `basically-disconnected open-components`. -/
theorem face0108 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (TopologyByExample.LocalHomotopy.OpenComponents (X)) := by
  exact ⟨(Empty), inferInstance, fact22, fact29⟩
assert_standard_axioms face0108

/-- `empty-space` realizes `basically-disconnected perfectly-normal`. -/
theorem face0109 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (PerfectlyNormalSpace X) := by
  exact ⟨(Empty), inferInstance, fact22, fact30⟩
assert_standard_axioms face0109

/-- `empty-space` realizes `basically-disconnected realcompact`. -/
theorem face0110 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (TopologyByExample.RealcompactSpace X) := by
  exact ⟨(Empty), inferInstance, fact22, fact31⟩
assert_standard_axioms face0110

/-- `empty-space` realizes `biconnected hereditarily-connected`. -/
theorem face0125 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (TopologyByExample.HereditarilyConnectedSpace X) := by
  exact ⟨(Empty), inferInstance, fact32, fact33⟩
assert_standard_axioms face0125

/-- `empty-space` realizes `biconnected k-omega-3-space`. -/
theorem face0126 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Empty), inferInstance, fact32, fact27⟩
assert_standard_axioms face0126

/-- `empty-space` realizes `biconnected ultraconnected`. -/
theorem face0131 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (TopologyByExample.UltraconnectedSpace X) := by
  exact ⟨(Empty), inferInstance, fact32, fact34⟩
assert_standard_axioms face0131

/-- `empty-space` realizes `biconnected ultrametrizable`. -/
theorem face0132 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (TopologyByExample.UltrametrizableSpace X) := by
  exact ⟨(Empty), inferInstance, fact32, fact35⟩
assert_standard_axioms face0132

/-- `empty-space` realizes `c-space t1`. -/
theorem face0173 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CSpace X) ∧ (T1Space X) := by
  exact ⟨(Empty), inferInstance, fact36, fact37⟩
assert_standard_axioms face0173

/-- `empty-space` realizes `cardinality-less-than-c k-omega-3-space`. -/
theorem face0214 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X < Cardinal.continuum) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Empty), inferInstance, fact38, fact27⟩
assert_standard_axioms face0214

/-- `empty-space` realizes `cech-complete markov-rothberger`. -/
theorem face0221 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CechCompleteSpace X) ∧ (TopologyByExample.CoverGames.Wins .point .one .current X) := by
  exact ⟨(Empty), inferInstance, fact39, fact40⟩
assert_standard_axioms face0221

/-- `empty-space` realizes `cgwh noetherian`. -/
theorem face0228 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∧ (TopologicalSpace.NoetherianSpace X) := by
  exact ⟨(Empty), inferInstance, fact41, fact42⟩
assert_standard_axioms face0228

/-- `empty-space` realizes `collectionwise-normal extremally-disconnected`. -/
theorem face0248 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CollectionwiseNormalSpace X) ∧ (ExtremallyDisconnected X) := by
  exact ⟨(Empty), inferInstance, fact43, fact44⟩
assert_standard_axioms face0248

/-- `empty-space` realizes `completely-normal extremally-disconnected`. -/
theorem face0269 : ∃ (X : Type) (_ : TopologicalSpace X), (CompletelyNormalSpace X) ∧ (ExtremallyDisconnected X) := by
  exact ⟨(Empty), inferInstance, fact45, fact44⟩
assert_standard_axioms face0269

/-- `empty-space` realizes `completely-normal finitely-many-open-sets`. -/
theorem face0270 : ∃ (X : Type) (_ : TopologicalSpace X), (CompletelyNormalSpace X) ∧ (Finite (TopologicalSpace.Opens X)) := by
  exact ⟨(Empty), inferInstance, fact45, fact46⟩
assert_standard_axioms face0270

/-- `empty-space` realizes `completely-normal strongly-connected`. -/
theorem face0271 : ∃ (X : Type) (_ : TopologicalSpace X), (CompletelyNormalSpace X) ∧ (TopologyByExample.StronglyConnectedSpace X) := by
  exact ⟨(Empty), inferInstance, fact45, fact47⟩
assert_standard_axioms face0271

/-- `empty-space` realizes `connected omega-rothberger`. -/
theorem face0281 : ∃ (X : Type) (_ : TopologicalSpace X), (PreconnectedSpace X) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence Empty := Classical.byContradiction (fun hx ↦ (@k3_1 (Empty) inferInstance fact11 hx))
  exact ⟨(Empty), inferInstance, fact48, d0⟩
assert_standard_axioms face0281

/-- `empty-space` realizes `continuum-space ultraparacompact`. -/
theorem face0294 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(Empty), inferInstance, fact24, fact49⟩
assert_standard_axioms face0294

/-- `empty-space` realizes `corson-compact markov-rothberger`. -/
theorem face0303 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CorsonCompactSpace X) ∧ (TopologyByExample.CoverGames.Wins .point .one .current X) := by
  exact ⟨(Empty), inferInstance, fact50, fact40⟩
assert_standard_axioms face0303

/-- `empty-space` realizes `cosmic finite-cantor-bendixson-rank`. -/
theorem face0310 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∧ (TopologyByExample.FiniteCantorBendixsonRankSpace X) := by
  exact ⟨(Empty), inferInstance, fact51, fact52⟩
assert_standard_axioms face0310

/-- `empty-space` realizes `countable k-omega-3-space`. -/
theorem face0319 : ∃ (X : Type) (_ : TopologicalSpace X), (Countable X) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Empty), inferInstance, fact11, fact27⟩
assert_standard_axioms face0319

/-- `empty-space` realizes `countable-endomorphisms k-omega-3-space`. -/
theorem face0326 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableEndomorphisms X) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Empty), inferInstance, fact53, fact27⟩
assert_standard_axioms face0326

/-- `empty-space` realizes `countable-endomorphisms normal-hausdorff`. -/
theorem face0329 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableEndomorphisms X) ∧ (NormalSpace X ∧ T2Space X) := by
  exact ⟨(Empty), inferInstance, fact53, fact28⟩
assert_standard_axioms face0329

/-- `empty-space` realizes `countable-homeomorphism-group open-orbits`. -/
theorem face0340 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableHomeomorphismGroup X) ∧ (TopologyByExample.OpenOrbitsSpace X) := by
  exact ⟨(Empty), inferInstance, fact54, fact55⟩
assert_standard_axioms face0340

/-- `empty-space` realizes `countable-sets-closed dyadic`. -/
theorem face0358 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (TopologyByExample.DyadicSpace X) := by
  exact ⟨(Empty), inferInstance, fact18, fact56⟩
assert_standard_axioms face0358

/-- `empty-space` realizes `countable-sets-closed euler-characteristic-zero`. -/
theorem face0359 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (TopologyByExample.EulerCharacteristicZeroSpace X) := by
  exact ⟨(Empty), inferInstance, fact18, fact58⟩
assert_standard_axioms face0359

/-- `empty-space` realizes `countable-sets-closed finitely-generated-homology`. -/
theorem face0360 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (TopologyByExample.FinitelyGeneratedHomologySpace X) := by
  exact ⟨(Empty), inferInstance, fact18, fact59⟩
assert_standard_axioms face0360

/-- `empty-space` realizes `countable-sets-closed frechet-urysohn`. -/
theorem face0361 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (FrechetUrysohnSpace X) := by
  exact ⟨(Empty), inferInstance, fact18, fact60⟩
assert_standard_axioms face0361

/-- `empty-space` realizes `countable-sets-closed hereditarily-separable`. -/
theorem face0362 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (TopologyByExample.HereditarilySeparableSpace X) := by
  exact ⟨(Empty), inferInstance, fact18, fact61⟩
assert_standard_axioms face0362

/-- `empty-space` realizes `countable-sets-closed locally-path-connected`. -/
theorem face0363 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (LocallyPathConnectedSpace X) := by
  exact ⟨(Empty), inferInstance, fact18, fact62⟩
assert_standard_axioms face0363

/-- `empty-space` realizes `countable-sets-closed nowhere-locally-compact`. -/
theorem face0365 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (TopologyByExample.NowhereLocallyCompactSpace X) := by
  exact ⟨(Empty), inferInstance, fact18, fact63⟩
assert_standard_axioms face0365

/-- `empty-space` realizes `countable-sets-closed proximal`. -/
theorem face0366 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (TopologyByExample.ProximalSpace X) := by
  exact ⟨(Empty), inferInstance, fact18, fact64⟩
assert_standard_axioms face0366

/-- `empty-space` realizes `countable-sets-closed sequential`. -/
theorem face0368 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (SequentialSpace X) := by
  exact ⟨(Empty), inferInstance, fact18, fact65⟩
assert_standard_axioms face0368

/-- `empty-space` realizes `countable-sets-closed sequentially-compact`. -/
theorem face0369 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (SeqCompactSpace X) := by
  exact ⟨(Empty), inferInstance, fact18, fact66⟩
assert_standard_axioms face0369

/-- `empty-space` realizes `countable-sets-closed unique-path-class`. -/
theorem face0371 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (IsEmpty X ∨ SimplyConnectedSpace X) := by
  exact ⟨(Empty), inferInstance, fact18, fact67⟩
assert_standard_axioms face0371

/-- `empty-space` realizes `countable-sets-closed ~h-space`. -/
theorem face0378 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure X)) := by
  exact ⟨(Empty), inferInstance, fact18, fact68⟩
assert_standard_axioms face0378

/-- `empty-space` realizes `countable-sets-closed ~has-closed-point`. -/
theorem face0379 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.HasClosedPoint X)) := by
  exact ⟨(Empty), inferInstance, fact18, fact69⟩
assert_standard_axioms face0379

/-- `empty-space` realizes `countable-sets-closed ~has-isolated-point`. -/
theorem face0381 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.HasIsolatedPoint X)) := by
  exact ⟨(Empty), inferInstance, fact18, fact71⟩
assert_standard_axioms face0381

/-- `empty-space` realizes `countable-sets-closed ~homeomorphism-fixed-point-property`. -/
theorem face0382 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty X)) := by
  exact ⟨(Empty), inferInstance, fact18, fact73⟩
assert_standard_axioms face0382

/-- `empty-space` realizes `countable-sets-closed ~second-category`. -/
theorem face0393 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(¬ IsMeagre (Set.univ : Set X))) := by
  exact ⟨(Empty), inferInstance, fact18, fact70⟩
assert_standard_axioms face0393

/-- `empty-space` realizes `countably-compact omega-rothberger`. -/
theorem face0401 : ∃ (X : Type) (_ : TopologicalSpace X), (CountablyCompactSpace X) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence Empty := Classical.byContradiction (fun hx ↦ (@k3_1 (Empty) inferInstance fact11 hx))
  exact ⟨(Empty), inferInstance, fact74, d0⟩
assert_standard_axioms face0401

/-- `empty-space` realizes `countably-compact partition-topology`. -/
theorem face0402 : ∃ (X : Type) (_ : TopologicalSpace X), (CountablyCompactSpace X) ∧ (TopologyByExample.PartitionTopologySpace X) := by
  exact ⟨(Empty), inferInstance, fact74, fact75⟩
assert_standard_axioms face0402

/-- `empty-space` realizes `cw-complex omega-rothberger`. -/
theorem face0419 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CWComplexSpace X) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence Empty := Classical.byContradiction (fun hx ↦ (@k3_1 (Empty) inferInstance fact11 hx))
  exact ⟨(Empty), inferInstance, fact76, d0⟩
assert_standard_axioms face0419

/-- `empty-space` realizes `cw-complex ultraparacompact`. -/
theorem face0421 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CWComplexSpace X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(Empty), inferInstance, fact76, fact49⟩
assert_standard_axioms face0421

/-- `empty-space` realizes `discrete lindelof`. -/
theorem face0442 : ∃ (X : Type) (_ : TopologicalSpace X), (DiscreteTopology X) ∧ (LindelofSpace X) := by
  exact ⟨(Empty), inferInstance, fact77, fact78⟩
assert_standard_axioms face0442

/-- `empty-space` realizes `discrete pseudocompact`. -/
theorem face0443 : ∃ (X : Type) (_ : TopologicalSpace X), (DiscreteTopology X) ∧ (TopologyByExample.PseudocompactSpace X) := by
  exact ⟨(Empty), inferInstance, fact77, fact79⟩
assert_standard_axioms face0443

/-- `empty-space` realizes `door k-omega-3-space`. -/
theorem face0446 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DoorSpace X) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Empty), inferInstance, fact80, fact27⟩
assert_standard_axioms face0446

/-- `empty-space` realizes `eberlein-compact omega-rothberger`. -/
theorem face0460 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EberleinCompactSpace X) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence Empty := Classical.byContradiction (fun hx ↦ (@k3_1 (Empty) inferInstance fact11 hx))
  exact ⟨(Empty), inferInstance, fact81, d0⟩
assert_standard_axioms face0460

/-- `empty-space` realizes `embeddable-in-real-line scattered`. -/
theorem face0473 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EmbeddableInRealLine X) ∧ (TopologyByExample.ScatteredSpace X) := by
  exact ⟨(Empty), inferInstance, fact82, fact4⟩
assert_standard_axioms face0473

/-- `empty-space` realizes `embedded-arc-connected ultraparacompact`. -/
theorem face0477 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArcConnectedSpace X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(Empty), inferInstance, fact83, fact49⟩
assert_standard_axioms face0477

/-- `empty-space` realizes `euler-characteristic-zero hereditarily-connected`. -/
theorem face0491 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EulerCharacteristicZeroSpace X) ∧ (TopologyByExample.HereditarilyConnectedSpace X) := by
  exact ⟨(Empty), inferInstance, fact58, fact33⟩
assert_standard_axioms face0491

/-- `empty-space` realizes `extremally-disconnected normal-hausdorff`. -/
theorem face0493 : ∃ (X : Type) (_ : TopologicalSpace X), (ExtremallyDisconnected X) ∧ (NormalSpace X ∧ T2Space X) := by
  exact ⟨(Empty), inferInstance, fact44, fact28⟩
assert_standard_axioms face0493

/-- `empty-space` realizes `extremally-disconnected shrinking`. -/
theorem face0494 : ∃ (X : Type) (_ : TopologicalSpace X), (ExtremallyDisconnected X) ∧ (TopologyByExample.ShrinkingSpace X) := by
  exact ⟨(Empty), inferInstance, fact44, fact84⟩
assert_standard_axioms face0494

/-- `empty-space` realizes `extremally-disconnected weakly-infinite-dimensional`. -/
theorem face0496 : ∃ (X : Type) (_ : TopologicalSpace X), (ExtremallyDisconnected X) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace X) := by
  exact ⟨(Empty), inferInstance, fact44, fact85⟩
assert_standard_axioms face0496

/-- `empty-space` realizes `f-space functionally-hausdorff`. -/
theorem face0499 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FSpace X) ∧ (TopologyByExample.FunctionallyHausdorffSpace X) := by
  exact ⟨(Empty), inferInstance, fact86, fact87⟩
assert_standard_axioms face0499

/-- `empty-space` realizes `f-space k-omega-3-space`. -/
theorem face0501 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FSpace X) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Empty), inferInstance, fact86, fact27⟩
assert_standard_axioms face0501

/-- `empty-space` realizes `f-space perfectly-normal-t1`. -/
theorem face0502 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FSpace X) ∧ (PerfectlyNormalSpace X ∧ T1Space X) := by
  exact ⟨(Empty), inferInstance, fact86, fact88⟩
assert_standard_axioms face0502

/-- `empty-space` realizes `f-space pseudometrizable`. -/
theorem face0503 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FSpace X) ∧ (TopologicalSpace.PseudoMetrizableSpace X) := by
  exact ⟨(Empty), inferInstance, fact86, fact89⟩
assert_standard_axioms face0503

/-- `empty-space` realizes `finite-cantor-bendixson-rank k-omega-3-space`. -/
theorem face0507 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FiniteCantorBendixsonRankSpace X) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Empty), inferInstance, fact52, fact27⟩
assert_standard_axioms face0507

/-- `empty-space` realizes `finite-cantor-bendixson-rank sequentially-compact`. -/
theorem face0508 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FiniteCantorBendixsonRankSpace X) ∧ (SeqCompactSpace X) := by
  exact ⟨(Empty), inferInstance, fact52, fact66⟩
assert_standard_axioms face0508

/-- `empty-space` realizes `finite-homeomorphism-group partition-topology`. -/
theorem face0514 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FiniteHomeomorphismGroup X) ∧ (TopologyByExample.PartitionTopologySpace X) := by
  exact ⟨(Empty), inferInstance, fact90, fact75⟩
assert_standard_axioms face0514

/-- `empty-space` realizes `finitely-many-orbits rigid`. -/
theorem face0518 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FinitelyManyOrbitsSpace X) ∧ (TopologyByExample.RigidSpace X) := by
  exact ⟨(Empty), inferInstance, fact91, fact92⟩
assert_standard_axioms face0518

/-- `empty-space` realizes `fully-t4 strongly-connected`. -/
theorem face0538 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FullyT4Space X) ∧ (TopologyByExample.StronglyConnectedSpace X) := by
  exact ⟨(Empty), inferInstance, fact93, fact47⟩
assert_standard_axioms face0538

/-- `empty-space` realizes `has-cofinite-topology open-path-components`. -/
theorem face0559 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasCofiniteTopology X) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  exact ⟨(Empty), inferInstance, fact94, fact95⟩
assert_standard_axioms face0559

/-- `empty-space` realizes `has-cofinite-topology ultraparacompact`. -/
theorem face0560 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasCofiniteTopology X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(Empty), inferInstance, fact94, fact49⟩
assert_standard_axioms face0560

/-- `empty-space` realizes `hereditarily-collectionwise-normal hyperconnected`. -/
theorem face0593 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) ∧ (PreirreducibleSpace X) := by
  exact ⟨(Empty), inferInstance, fact21, fact96⟩
assert_standard_axioms face0593

/-- `empty-space` realizes `hyperconnected k-omega-3-space`. -/
theorem face0611 : ∃ (X : Type) (_ : TopologicalSpace X), (PreirreducibleSpace X) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Empty), inferInstance, fact96, fact27⟩
assert_standard_axioms face0611

/-- `empty-space` realizes `k-omega-1-space locally-countable`. -/
theorem face0625 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (TopologyByExample.LocallyCountableSpace X) := by
  exact ⟨(Empty), inferInstance, fact10, fact97⟩
assert_standard_axioms face0625

/-- `empty-space` realizes `k-omega-1-space locally-finite`. -/
theorem face0626 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (TopologyByExample.LocallyFiniteSpace X) := by
  exact ⟨(Empty), inferInstance, fact10, fact98⟩
assert_standard_axioms face0626

/-- `empty-space` realizes `k-omega-3-space markov-rothberger`. -/
theorem face0653 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (TopologyByExample.CoverGames.Wins .point .one .current X) := by
  exact ⟨(Empty), inferInstance, fact27, fact40⟩
assert_standard_axioms face0653

/-- `empty-space` realizes `k-omega-3-space noetherian`. -/
theorem face0655 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (TopologicalSpace.NoetherianSpace X) := by
  exact ⟨(Empty), inferInstance, fact27, fact42⟩
assert_standard_axioms face0655

/-- `empty-space` realizes `k-omega-3-space omega-rothberger`. -/
theorem face0656 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence Empty := Classical.byContradiction (fun hx ↦ (@k3_1 (Empty) inferInstance fact11 hx))
  exact ⟨(Empty), inferInstance, fact27, d0⟩
assert_standard_axioms face0656

/-- `empty-space` realizes `k-omega-3-space rothberger`. -/
theorem face0658 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (TopologyByExample.CoverGames.Wins .point .one .sequence X) := by
  exact ⟨(Empty), inferInstance, fact27, fact99⟩
assert_standard_axioms face0658

/-- `empty-space` realizes `k-omega-3-space scattered`. -/
theorem face0659 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (TopologyByExample.ScatteredSpace X) := by
  exact ⟨(Empty), inferInstance, fact27, fact4⟩
assert_standard_axioms face0659

/-- `empty-space` realizes `k-omega-3-space strategically-rothberger`. -/
theorem face0665 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (TopologyByExample.CoverGames.Wins .point .one .history X) := by
  exact ⟨(Empty), inferInstance, fact27, fact100⟩
assert_standard_axioms face0665

/-- `empty-space` realizes `k-omega-3-space zero-set-f-space`. -/
theorem face0669 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (TopologyByExample.ZeroSetFSpace X) := by
  exact ⟨(Empty), inferInstance, fact27, fact101⟩
assert_standard_axioms face0669

/-- `empty-space` realizes `k-omega-3-space ~second-category`. -/
theorem face0677 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(¬ IsMeagre (Set.univ : Set X))) := by
  exact ⟨(Empty), inferInstance, fact27, fact70⟩
assert_standard_axioms face0677

/-- `empty-space` realizes `lc totally-disconnected`. -/
theorem face0719 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (TotallyDisconnectedSpace X) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Empty) := Classical.byContradiction (fun hx ↦ (@a8_3 (Empty) inferInstance fact33 hx))
  have d1 : LocallyContractibleSpace (Empty) := (@imp0392 (Empty) inferInstance d0)
  exact ⟨(Empty), inferInstance, d1, fact102⟩
assert_standard_axioms face0719

/-- `empty-space` realizes `lc totally-path-disconnected`. -/
theorem face0720 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Empty) := Classical.byContradiction (fun hx ↦ (@a8_3 (Empty) inferInstance fact33 hx))
  have d1 : LocallyContractibleSpace (Empty) := (@imp0392 (Empty) inferInstance d0)
  exact ⟨(Empty), inferInstance, d1, fact103⟩
assert_standard_axioms face0720

/-- `empty-space` realizes `lc totally-separated`. -/
theorem face0721 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (TotallySeparatedSpace X) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Empty) := Classical.byContradiction (fun hx ↦ (@a8_3 (Empty) inferInstance fact33 hx))
  have d1 : LocallyContractibleSpace (Empty) := (@imp0392 (Empty) inferInstance d0)
  exact ⟨(Empty), inferInstance, d1, fact104⟩
assert_standard_axioms face0721

/-- `empty-space` realizes `lc zero-dimensional`. -/
theorem face0722 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (ZeroDimensionalSpace X) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Empty) := Classical.byContradiction (fun hx ↦ (@a8_3 (Empty) inferInstance fact33 hx))
  have d1 : LocallyContractibleSpace (Empty) := (@imp0392 (Empty) inferInstance d0)
  exact ⟨(Empty), inferInstance, d1, fact19⟩
assert_standard_axioms face0722

/-- `empty-space` realizes `lc ~second-category`. -/
theorem face0731 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (¬(¬ IsMeagre (Set.univ : Set X))) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Empty) := Classical.byContradiction (fun hx ↦ (@a8_3 (Empty) inferInstance fact33 hx))
  have d1 : LocallyContractibleSpace (Empty) := (@imp0392 (Empty) inferInstance d0)
  exact ⟨(Empty), inferInstance, d1, fact70⟩
assert_standard_axioms face0731

/-- `empty-space` realizes `locally-arc-connected zero-dimensional`. -/
theorem face0745 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyInjectivelyPathConnectedSpace X) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(Empty), inferInstance, fact105, fact19⟩
assert_standard_axioms face0745

/-- `empty-space` realizes `locally-connected zero-dimensional`. -/
theorem face0747 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyConnectedSpace X) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(Empty), inferInstance, fact106, fact19⟩
assert_standard_axioms face0747

/-- `empty-space` realizes `locally-embedded-arc-connected ultraparacompact`. -/
theorem face0751 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyArcConnectedSpace X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(Empty), inferInstance, fact107, fact49⟩
assert_standard_axioms face0751

/-- `empty-space` realizes `locally-finite r0`. -/
theorem face0775 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyFiniteSpace X) ∧ (R0Space X) := by
  exact ⟨(Empty), inferInstance, fact98, fact108⟩
assert_standard_axioms face0775

/-- `empty-space` realizes `locally-finite weakly-infinite-dimensional`. -/
theorem face0776 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyFiniteSpace X) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace X) := by
  exact ⟨(Empty), inferInstance, fact98, fact85⟩
assert_standard_axioms face0776

/-- `empty-space` realizes `locally-pseudometrizable p-space`. -/
theorem face0819 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyPseudoMetrizableSpace X) ∧ (TopologyByExample.PSpace X) := by
  exact ⟨(Empty), inferInstance, fact14, fact109⟩
assert_standard_axioms face0819

/-- `empty-space` realizes `normal-hausdorff p-space`. -/
theorem face0860 : ∃ (X : Type) (_ : TopologicalSpace X), (NormalSpace X ∧ T2Space X) ∧ (TopologyByExample.PSpace X) := by
  exact ⟨(Empty), inferInstance, fact28, fact109⟩
assert_standard_axioms face0860

/-- `empty-space` realizes `omega-rothberger sigma-connected`. -/
theorem face0870 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∧ (TopologyByExample.RadialMore.SigmaConnected X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence Empty := Classical.byContradiction (fun hx ↦ (@k3_1 (Empty) inferInstance fact11 hx))
  exact ⟨(Empty), inferInstance, d0, fact110⟩
assert_standard_axioms face0870

/-- `empty-space` realizes `open-components stone-space`. -/
theorem face0879 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenComponents (X)) ∧ (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) := by
  exact ⟨(Empty), inferInstance, fact29, fact111⟩
assert_standard_axioms face0879

/-- `empty-space` realizes `open-components totally-separated`. -/
theorem face0880 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenComponents (X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(Empty), inferInstance, fact29, fact104⟩
assert_standard_axioms face0880

/-- `empty-space` realizes `open-components ultrametrizable`. -/
theorem face0881 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenComponents (X)) ∧ (TopologyByExample.UltrametrizableSpace X) := by
  exact ⟨(Empty), inferInstance, fact29, fact35⟩
assert_standard_axioms face0881

/-- `empty-space` realizes `open-path-components punctiform`. -/
theorem face0886 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (TopologyByExample.PunctiformSpace X) := by
  exact ⟨(Empty), inferInstance, fact95, fact112⟩
assert_standard_axioms face0886

/-- `empty-space` realizes `open-path-components sequentially-discrete`. -/
theorem face0887 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(Empty), inferInstance, fact95, fact16⟩
assert_standard_axioms face0887

/-- `empty-space` realizes `open-path-components stone-space`. -/
theorem face0888 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) := by
  exact ⟨(Empty), inferInstance, fact95, fact111⟩
assert_standard_axioms face0888

/-- `empty-space` realizes `open-path-components totally-path-disconnected`. -/
theorem face0890 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(Empty), inferInstance, fact95, fact103⟩
assert_standard_axioms face0890

/-- `empty-space` realizes `open-path-components totally-separated`. -/
theorem face0891 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(Empty), inferInstance, fact95, fact104⟩
assert_standard_axioms face0891

/-- `empty-space` realizes `open-path-components ultrametrizable`. -/
theorem face0892 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (TopologyByExample.UltrametrizableSpace X) := by
  exact ⟨(Empty), inferInstance, fact95, fact35⟩
assert_standard_axioms face0892

/-- `empty-space` realizes `p-space totally-path-disconnected`. -/
theorem face0903 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.PSpace X) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(Empty), inferInstance, fact109, fact103⟩
assert_standard_axioms face0903

/-- `empty-space` realizes `partition-topology rigid`. -/
theorem face0905 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.PartitionTopologySpace X) ∧ (TopologyByExample.RigidSpace X) := by
  exact ⟨(Empty), inferInstance, fact75, fact92⟩
assert_standard_axioms face0905

/-- `empty-space` realizes `sigma-connected zero-dimensional`. -/
theorem face0987 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.RadialMore.SigmaConnected X) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(Empty), inferInstance, fact110, fact19⟩
assert_standard_axioms face0987

/-- `empty-space` realizes `strongly-connected ultraparacompact`. -/
theorem face1004 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.StronglyConnectedSpace X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(Empty), inferInstance, fact47, fact49⟩
assert_standard_axioms face1004

/-- `empty-space` realizes `totally-disconnected uniquely-homogeneous`. -/
theorem face1022 : ∃ (X : Type) (_ : TopologicalSpace X), (TotallyDisconnectedSpace X) ∧ (TopologyByExample.UniquelyHomogeneousSpace X) := by
  exact ⟨(Empty), inferInstance, fact102, fact113⟩
assert_standard_axioms face1022

/-- `empty-space` realizes `~at-least-four-points normal`. -/
theorem face1107 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(4 ≤ Cardinal.mk X)) ∧ (NormalSpace X) := by
  exact ⟨(Empty), inferInstance, fact114, fact115⟩
assert_standard_axioms face1107

/-- `empty-space` realizes `~at-least-four-points zero-dimensional`. -/
theorem face1108 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(4 ≤ Cardinal.mk X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(Empty), inferInstance, fact114, fact19⟩
assert_standard_axioms face1108

/-- `empty-space` realizes `~contractible hereditarily-connected`. -/
theorem face1227 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(ContractibleSpace X)) ∧ (TopologyByExample.HereditarilyConnectedSpace X) := by
  exact ⟨(Empty), inferInstance, fact57, fact33⟩
assert_standard_axioms face1227

/-- `empty-space` realizes `~h-space hereditarily-connected`. -/
theorem face1395 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AdmitsHSpaceStructure X)) ∧ (TopologyByExample.HereditarilyConnectedSpace X) := by
  exact ⟨(Empty), inferInstance, fact68, fact33⟩
assert_standard_axioms face1395

/-- `empty-space` realizes `~has-closed-point van-douwen-d-space`. -/
theorem face1399 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HasClosedPoint X)) ∧ (TopologyByExample.VanDouwenDSpace X) := by
  have d0 : TopologyByExample.VanDouwenDSpace Empty := Classical.byContradiction (fun hx ↦ (@k12_4 (Empty) inferInstance fact77 hx))
  exact ⟨(Empty), inferInstance, fact69, d0⟩
assert_standard_axioms face1399

/-- `empty-space` realizes `~has-nontrivial-convergent-sequence sequentially-compact`. -/
theorem face1407 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HasNontrivialConvergentSequence X)) ∧ (SeqCompactSpace X) := by
  exact ⟨(Empty), inferInstance, fact116, fact66⟩
assert_standard_axioms face1407

/-- `empty-space` realizes `~second-category subsingleton`. -/
theorem face1604 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(¬ IsMeagre (Set.univ : Set X))) ∧ (Subsingleton X) := by
  exact ⟨(Empty), inferInstance, fact70, fact0⟩
assert_standard_axioms face1604

/-- `cantor-set` realizes `compact-open-basis cosmic`. -/
theorem face0254 : ∃ (X : Type) (_ : TopologicalSpace X), (PrespectralSpace X) ∧ ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact121, fact136⟩
assert_standard_axioms face0254

/-- `cantor-set` realizes `complete-linearly-orderable sigma-locally-finite-network`. -/
theorem face0260 : ∃ (X : Type) (_ : TopologicalSpace X), (∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) ∧ (TopologyByExample.SigmaLocallyFiniteNetwork X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact140, fact144⟩
assert_standard_axioms face0260

/-- `cantor-set` realizes `complete-linearly-orderable ultraparacompact`. -/
theorem face0261 : ∃ (X : Type) (_ : TopologicalSpace X), (∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact140, fact148⟩
assert_standard_axioms face0261

/-- `cantor-set` realizes `complete-linearly-orderable ~has-isolated-point`. -/
theorem face0263 : ∃ (X : Type) (_ : TopologicalSpace X), (∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) ∧ (¬(TopologyByExample.HasIsolatedPoint X)) := by
  exact ⟨(ℕ → Bool), inferInstance, fact140, fact154⟩
assert_standard_axioms face0263

/-- `cantor-set` realizes `complete-linearly-orderable ~lc-one`. -/
theorem face0264 : ∃ (X : Type) (_ : TopologicalSpace X), (∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) ∧ (¬(TopologyByExample.LocalHomotopy.LCOne (X))) := by
  exact ⟨(ℕ → Bool), inferInstance, fact140, fact158⟩
assert_standard_axioms face0264

/-- `cantor-set` realizes `completely-metrizable ultraparacompact`. -/
theorem face0266 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact160, fact148⟩
assert_standard_axioms face0266

/-- `cantor-set` realizes `corson-compact ultraparacompact`. -/
theorem face0304 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CorsonCompactSpace X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact163, fact148⟩
assert_standard_axioms face0304

/-- `cantor-set` realizes `density-at-most-c ultrametrizable`. -/
theorem face0427 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) ∧ (TopologyByExample.UltrametrizableSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact166, fact167⟩
assert_standard_axioms face0427

/-- `cantor-set` realizes `dyadic ultraparacompact`. -/
theorem face0454 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DyadicSpace X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact169, fact148⟩
assert_standard_axioms face0454

/-- `cantor-set` realizes `dyadic ~locally-arc-connected`. -/
theorem face0457 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DyadicSpace X) ∧ (¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) := by
  exact ⟨(ℕ → Bool), inferInstance, fact169, fact170⟩
assert_standard_axioms face0457

/-- `cantor-set` realizes `eberlein-compact ~locally-arc-connected`. -/
theorem face0462 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EberleinCompactSpace X) ∧ (¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) := by
  exact ⟨(ℕ → Bool), inferInstance, fact171, fact170⟩
assert_standard_axioms face0462

/-- `cantor-set` realizes `has-nontrivial-convergent-sequence stone-space`. -/
theorem face0590 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasNontrivialConvergentSequence X) ∧ (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact177, fact181⟩
assert_standard_axioms face0590

/-- `cantor-set` realizes `hemicompact zero-dimensional`. -/
theorem face0591 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.Hemicompact X) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact184, fact146⟩
assert_standard_axioms face0591

/-- `cantor-set` realizes `k-menger zero-dimensional`. -/
theorem face0621 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) ∧ (ZeroDimensionalSpace X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current (ℕ → Bool) := Classical.byContradiction (fun hx ↦ (@k1_1 (ℕ → Bool) inferInstance fact184 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current (ℕ → Bool) := (@imp0521 (ℕ → Bool) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .fin .history (ℕ → Bool) := (@imp0119 (ℕ → Bool) inferInstance d1)
  have d3 : TopologyByExample.CoverGames.Wins .compact .fin .sequence (ℕ → Bool) := (@imp0120 (ℕ → Bool) inferInstance d2)
  exact ⟨(ℕ → Bool), inferInstance, d3, fact146⟩
assert_standard_axioms face0621

/-- `cantor-set` realizes `k-omega-1-space totally-separated`. -/
theorem face0632 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact185, fact188⟩
assert_standard_axioms face0632

/-- `cantor-set` realizes `k-omega-1-space zero-dimensional`. -/
theorem face0633 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact185, fact146⟩
assert_standard_axioms face0633

/-- `cantor-set` realizes `k-omega-3-space strongly-zero-dimensional`. -/
theorem face0666 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (TopologyByExample.StronglyZeroDimensionalSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact190, fact192⟩
assert_standard_axioms face0666

/-- `cantor-set` realizes `k-omega-3-space totally-separated`. -/
theorem face0667 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact190, fact188⟩
assert_standard_axioms face0667

/-- `cantor-set` realizes `k-omega-3-space ultraparacompact`. -/
theorem face0668 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact190, fact148⟩
assert_standard_axioms face0668

/-- `cantor-set` realizes `k-omega-3-space ~lc`. -/
theorem face0670 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(LocallyContractibleSpace (X))) := by
  have d0 : ¬(LocallyContractibleSpace ((ℕ → Bool))) := (fun hx ↦ (@a5_3 (ℕ → Bool) inferInstance hx fact158))
  exact ⟨(ℕ → Bool), inferInstance, fact190, d0⟩
assert_standard_axioms face0670

/-- `cantor-set` realizes `k-omega-3-space ~lc-one`. -/
theorem face0671 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(TopologyByExample.LocalHomotopy.LCOne (X))) := by
  exact ⟨(ℕ → Bool), inferInstance, fact190, fact158⟩
assert_standard_axioms face0671

/-- `cantor-set` realizes `k-omega-3-space ~locally-contractible`. -/
theorem face0672 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(TopologyByExample.LocalHomotopy.LocalContractible (X))) := by
  exact ⟨(ℕ → Bool), inferInstance, fact190, fact194⟩
assert_standard_axioms face0672

/-- `cantor-set` realizes `k-omega-3-space ~locally-embedded-arc-connected`. -/
theorem face0673 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace X)) := by
  exact ⟨(ℕ → Bool), inferInstance, fact190, fact195⟩
assert_standard_axioms face0673

/-- `cantor-set` realizes `k-omega-3-space ~locally-simply-connected`. -/
theorem face0675 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(TopologyByExample.LocalHomotopy.LocalSimple (X))) := by
  exact ⟨(ℕ → Bool), inferInstance, fact190, fact193⟩
assert_standard_axioms face0675

/-- `cantor-set` realizes `k-rothberger zero-dimensional`. -/
theorem face0692 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .one .sequence X) ∧ (ZeroDimensionalSpace X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current (ℕ → Bool) := Classical.byContradiction (fun hx ↦ (@k1_1 (ℕ → Bool) inferInstance fact184 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .one .history (ℕ → Bool) := (@imp0089 (ℕ → Bool) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .one .sequence (ℕ → Bool) := (@imp0090 (ℕ → Bool) inferInstance d1)
  exact ⟨(ℕ → Bool), inferInstance, d2, fact146⟩
assert_standard_axioms face0692

/-- `cantor-set` realizes `markov-k-menger zero-dimensional`. -/
theorem face0823 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .fin .current X) ∧ (ZeroDimensionalSpace X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current (ℕ → Bool) := Classical.byContradiction (fun hx ↦ (@k1_1 (ℕ → Bool) inferInstance fact184 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current (ℕ → Bool) := (@imp0521 (ℕ → Bool) inferInstance d0)
  exact ⟨(ℕ → Bool), inferInstance, d1, fact146⟩
assert_standard_axioms face0823

/-- `cantor-set` realizes `perfectly-normal-t1 spectral`. -/
theorem face0910 : ∃ (X : Type) (_ : TopologicalSpace X), (PerfectlyNormalSpace X ∧ T1Space X) ∧ (SpectralSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact201, fact202⟩
assert_standard_axioms face0910

/-- `cantor-set` realizes `polish ultraparacompact`. -/
theorem face0911 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact203, fact148⟩
assert_standard_axioms face0911

/-- `cantor-set` realizes `polish zero-dimensional`. -/
theorem face0912 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact203, fact146⟩
assert_standard_axioms face0912

/-- `cantor-set` realizes `semimetrizable spectral`. -/
theorem face0969 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.Develop.Semi X) ∧ (SpectralSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact205, fact202⟩
assert_standard_axioms face0969

/-- `cantor-set` realizes `sigma-space spectral`. -/
theorem face0990 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) ∧ (SpectralSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact206, fact202⟩
assert_standard_axioms face0990

/-- `cantor-set` realizes `stone-space ~torsion-homeomorphism-group`. -/
theorem face0994 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup X)) := by
  exact ⟨(ℕ → Bool), inferInstance, fact181, fact207⟩
assert_standard_axioms face0994

/-- `cantor-set` realizes `~arc-connected dyadic`. -/
theorem face1097 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.InjectivelyPathConnectedSpace X)) ∧ (TopologyByExample.DyadicSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact209, fact169⟩
assert_standard_axioms face1097

/-- `cantor-set` realizes `~arc-connected eberlein-compact`. -/
theorem face1098 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.InjectivelyPathConnectedSpace X)) ∧ (TopologyByExample.EberleinCompactSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact209, fact171⟩
assert_standard_axioms face1098

/-- `cantor-set` realizes `~continuum-space corson-compact`. -/
theorem face1224 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X)) ∧ (TopologyByExample.CorsonCompactSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact211, fact163⟩
assert_standard_axioms face1224

/-- `cantor-set` realizes `~embedded-arc-connected k-omega-3-space`. -/
theorem face1330 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ArcConnectedSpace X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact212, fact190⟩
assert_standard_axioms face1330

/-- `cantor-set` realizes `~finitely-many-open-sets spectral`. -/
theorem face1363 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Finite (TopologicalSpace.Opens X))) ∧ (SpectralSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact215, fact202⟩
assert_standard_axioms face1363

/-- `cantor-set` realizes `~locally-countable totally-path-disconnected`. -/
theorem face1504 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyCountableSpace X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact216, fact218⟩
assert_standard_axioms face1504

/-- `cantor-set` realizes `~scott ultrametrizable`. -/
theorem face1602 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ScottTopologySpace X)) ∧ (TopologyByExample.UltrametrizableSpace X) := by
  exact ⟨(ℕ → Bool), inferInstance, fact220, fact167⟩
assert_standard_axioms face1602

/-- `long-ray` realizes `embedded-arc-connected ~hereditarily-paracompact`. -/
theorem face0480 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArcConnectedSpace X) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace X)) := by
  exact ⟨(TopologyByExample.LongRay), inferInstance, fact225, fact230⟩
assert_standard_axioms face0480

/-- `long-ray` realizes `embedded-arc-connected ~markov-k-menger`. -/
theorem face0483 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArcConnectedSpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .compact .fin .current X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.LongRay) := (fun hx ↦ (@k2_1 (TopologyByExample.LongRay) inferInstance hx fact232))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.LongRay) := (fun hx ↦ d0 (@imp0121 (TopologyByExample.LongRay) inferInstance hx))
  have d2 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .history TopologyByExample.LongRay) := (fun hx ↦ d1 (@imp0120 (TopologyByExample.LongRay) inferInstance hx))
  have d3 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .current TopologyByExample.LongRay) := (fun hx ↦ d2 (@imp0119 (TopologyByExample.LongRay) inferInstance hx))
  exact ⟨(TopologyByExample.LongRay), inferInstance, fact225, d3⟩
assert_standard_axioms face0483

/-- `long-ray` realizes `lc ~metacompact`. -/
theorem face0727 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (¬(TopologyByExample.MetacompactSpace X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.LongRay) := Classical.byContradiction (fun hx ↦ (@a11_1 (TopologyByExample.LongRay) inferInstance fact235 hx))
  have d1 : LocallyContractibleSpace (TopologyByExample.LongRay) := (@imp0392 (TopologyByExample.LongRay) inferInstance d0)
  exact ⟨(TopologyByExample.LongRay), inferInstance, d1, fact236⟩
assert_standard_axioms face0727

/-- `long-ray` realizes `lc ~para-lindelof`. -/
theorem face0728 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (¬(TopologyByExample.ParaLindelofSpace X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.LongRay) := Classical.byContradiction (fun hx ↦ (@a11_1 (TopologyByExample.LongRay) inferInstance fact235 hx))
  have d1 : LocallyContractibleSpace (TopologyByExample.LongRay) := (@imp0392 (TopologyByExample.LongRay) inferInstance d0)
  exact ⟨(TopologyByExample.LongRay), inferInstance, d1, fact238⟩
assert_standard_axioms face0728

/-- `long-ray` realizes `lc ~paracompact`. -/
theorem face0729 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (¬(ParacompactSpace X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.LongRay) := Classical.byContradiction (fun hx ↦ (@a11_1 (TopologyByExample.LongRay) inferInstance fact235 hx))
  have d1 : LocallyContractibleSpace (TopologyByExample.LongRay) := (@imp0392 (TopologyByExample.LongRay) inferInstance d0)
  exact ⟨(TopologyByExample.LongRay), inferInstance, d1, fact229⟩
assert_standard_axioms face0729

/-- `long-ray` realizes `lc ~sigma-locally-finite-k-network`. -/
theorem face0733 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (¬(TopologyByExample.SigmaLocallyFiniteKNetwork X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (TopologyByExample.LongRay) := Classical.byContradiction (fun hx ↦ (@a11_1 (TopologyByExample.LongRay) inferInstance fact235 hx))
  have d1 : LocallyContractibleSpace (TopologyByExample.LongRay) := (@imp0392 (TopologyByExample.LongRay) inferInstance d0)
  exact ⟨(TopologyByExample.LongRay), inferInstance, d1, fact243⟩
assert_standard_axioms face0733

/-- `long-ray` realizes `locally-euclidean-half-space ~sigma-locally-compact`. -/
theorem face0773 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable true X) ∧ (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)) := by
  exact ⟨(TopologyByExample.LongRay), inferInstance, fact235, fact245⟩
assert_standard_axioms face0773

/-- `long-ray` realizes `locally-half-line ~sigma-compact`. -/
theorem face0784 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∧ (¬(SigmaCompactSpace X)) := by
  exact ⟨(TopologyByExample.LongRay), inferInstance, fact233, fact244⟩
assert_standard_axioms face0784

/-- `long-ray` realizes `locally-n-euclidean-half-space ~metrizable`. -/
theorem face0805 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed true X) ∧ (¬(TopologicalSpace.MetrizableSpace X)) := by
  exact ⟨(TopologyByExample.LongRay), inferInstance, fact234, fact247⟩
assert_standard_axioms face0805

/-- `long-ray` realizes `locally-n-euclidean-half-space ~polish`. -/
theorem face0806 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed true X) ∧ (¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)) := by
  exact ⟨(TopologyByExample.LongRay), inferInstance, fact234, fact249⟩
assert_standard_axioms face0806

/-- `long-ray` realizes `locally-n-euclidean-half-space ~second-countable`. -/
theorem face0807 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed true X) ∧ (¬(SecondCountableTopology X)) := by
  exact ⟨(TopologyByExample.LongRay), inferInstance, fact234, fact250⟩
assert_standard_axioms face0807

/-- `long-ray` realizes `open-path-components ~submetacompact`. -/
theorem face0898 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (¬(TopologyByExample.SubmetacompactSpace X)) := by
  exact ⟨(TopologyByExample.LongRay), inferInstance, fact251, fact252⟩
assert_standard_axioms face0898

/-- `long-ray` realizes `~compact fixed-point-property`. -/
theorem face1191 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactSpace X)) ∧ (TopologyByExample.FixedPointProperty X) := by
  exact ⟨(TopologyByExample.LongRay), inferInstance, fact228, fact255⟩
assert_standard_axioms face1191

/-- `long-ray` realizes `~compact locally-euclidean-half-space`. -/
theorem face1194 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactSpace X)) ∧ (TopologyByExample.LocalModels.Variable true X) := by
  exact ⟨(TopologyByExample.LongRay), inferInstance, fact228, fact235⟩
assert_standard_axioms face1194

/-- `long-ray` realizes `~hemicompact locally-n-euclidean-half-space`. -/
theorem face1411 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.Hemicompact X)) ∧ (TopologyByExample.LocalModels.Fixed true X) := by
  exact ⟨(TopologyByExample.LongRay), inferInstance, fact256, fact234⟩
assert_standard_axioms face1411

/-- `long-ray` realizes `~hereditarily-paracompact locally-embedded-arc-connected`. -/
theorem face1418 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HereditarilyParacompactSpace X)) ∧ (TopologyByExample.LocallyArcConnectedSpace X) := by
  exact ⟨(TopologyByExample.LongRay), inferInstance, fact230, fact258⟩
assert_standard_axioms face1418

/-- `long-ray` realizes `~hereditarily-paracompact locally-n-euclidean-half-space`. -/
theorem face1419 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HereditarilyParacompactSpace X)) ∧ (TopologyByExample.LocalModels.Fixed true X) := by
  exact ⟨(TopologyByExample.LongRay), inferInstance, fact230, fact234⟩
assert_standard_axioms face1419

/-- `long-ray` realizes `~k-rothberger locally-n-euclidean-half-space`. -/
theorem face1453 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .compact .one .sequence X)) ∧ (TopologyByExample.LocalModels.Fixed true X) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.LongRay) := (fun hx ↦ (@k2_1 (TopologyByExample.LongRay) inferInstance hx fact232))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.LongRay) := (fun hx ↦ d0 (@imp0121 (TopologyByExample.LongRay) inferInstance hx))
  have d2 : ¬(TopologyByExample.CoverGames.Wins .compact .one .sequence TopologyByExample.LongRay) := (fun hx ↦ d1 (@imp0091 (TopologyByExample.LongRay) inferInstance hx))
  exact ⟨(TopologyByExample.LongRay), inferInstance, d2, fact234⟩
assert_standard_axioms face1453

/-- `long-ray` realizes `~meta-lindelof open-path-components`. -/
theorem face1525 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.MetaLindelofSpace X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  exact ⟨(TopologyByExample.LongRay), inferInstance, fact237, fact251⟩
assert_standard_axioms face1525

/-- `long-ray` realizes `~paracompact weakly-locally-simply-connected`. -/
theorem face1565 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(ParacompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  exact ⟨(TopologyByExample.LongRay), inferInstance, fact229, fact260⟩
assert_standard_axioms face1565

/-- `jia-dcpo` realizes `countable ~ultranormal`. -/
theorem face0323 : ∃ (X : Type) (_ : TopologicalSpace X), (Countable X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(TopologyByExample.JiaDcpo), inferInstance, fact261, fact267⟩
assert_standard_axioms face0323

/-- `jia-dcpo` realizes `extremally-disconnected ~ultranormal`. -/
theorem face0498 : ∃ (X : Type) (_ : TopologicalSpace X), (ExtremallyDisconnected X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(TopologyByExample.JiaDcpo), inferInstance, fact268, fact267⟩
assert_standard_axioms face0498

/-- `jia-dcpo` realizes `markov-rothberger ~second-countable`. -/
theorem face0836 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .one .current X) ∧ (¬(SecondCountableTopology X)) := by
  exact ⟨(TopologyByExample.JiaDcpo), inferInstance, fact269, fact272⟩
assert_standard_axioms face0836

/-- `jia-dcpo` realizes `markov-rothberger ~ultranormal`. -/
theorem face0839 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .one .current X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(TopologyByExample.JiaDcpo), inferInstance, fact269, fact267⟩
assert_standard_axioms face0839

/-- `jia-dcpo` realizes `markov-rothberger ~well-based`. -/
theorem face0840 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .one .current X) ∧ (¬(TopologyByExample.RadialMore.WellBased X)) := by
  exact ⟨(TopologyByExample.JiaDcpo), inferInstance, fact269, fact276⟩
assert_standard_axioms face0840

/-- `jia-dcpo` realizes `open-path-components ~weakly-locally-compact`. -/
theorem face0901 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (¬(WeaklyLocallyCompactSpace X)) := by
  exact ⟨(TopologyByExample.JiaDcpo), inferInstance, fact278, fact279⟩
assert_standard_axioms face0901

/-- `jia-dcpo` realizes `pseudoradial ~radial`. -/
theorem face0926 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.RadialMore.Pseudo X) ∧ (¬(TopologyByExample.RadialSpace X)) := by
  exact ⟨(TopologyByExample.JiaDcpo), inferInstance, fact280, fact281⟩
assert_standard_axioms face0926

/-- `jia-dcpo` realizes `sequential ~w-space`. -/
theorem face0974 : ∃ (X : Type) (_ : TopologicalSpace X), (SequentialSpace X) ∧ (¬(TopologyByExample.WSpace X)) := by
  exact ⟨(TopologyByExample.JiaDcpo), inferInstance, fact274, fact282⟩
assert_standard_axioms face0974

/-- `jia-dcpo` realizes `strongly-connected ~ultranormal`. -/
theorem face1006 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.StronglyConnectedSpace X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(TopologyByExample.JiaDcpo), inferInstance, fact263, fact267⟩
assert_standard_axioms face1006

/-- `jia-dcpo` realizes `strongly-connected ~weakly-locally-compact`. -/
theorem face1008 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.StronglyConnectedSpace X) ∧ (¬(WeaklyLocallyCompactSpace X)) := by
  exact ⟨(TopologyByExample.JiaDcpo), inferInstance, fact263, fact279⟩
assert_standard_axioms face1008

/-- `jia-dcpo` realizes `~collectionwise-normal pseudocompact`. -/
theorem face1184 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CollectionwiseNormalSpace X)) ∧ (TopologyByExample.PseudocompactSpace X) := by
  exact ⟨(TopologyByExample.JiaDcpo), inferInstance, fact283, fact284⟩
assert_standard_axioms face1184

/-- `jia-dcpo` realizes `~developable open-path-components`. -/
theorem face1304 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Develop.Developable X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  exact ⟨(TopologyByExample.JiaDcpo), inferInstance, fact285, fact278⟩
assert_standard_axioms face1304

/-- `jia-dcpo` realizes `~frechet-urysohn omega-rothberger`. -/
theorem face1373 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(FrechetUrysohnSpace X)) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.JiaDcpo := Classical.byContradiction (fun hx ↦ (@k3_1 (TopologyByExample.JiaDcpo) inferInstance fact261 hx))
  exact ⟨(TopologyByExample.JiaDcpo), inferInstance, fact270, d0⟩
assert_standard_axioms face1373

/-- `jia-dcpo` realizes `~locally-compact open-components`. -/
theorem face1494 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(LocallyCompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.OpenComponents (X)) := by
  exact ⟨(TopologyByExample.JiaDcpo), inferInstance, fact286, fact288⟩
assert_standard_axioms face1494

/-- `fort-two-to-c` realizes `corson-compact ~well-based`. -/
theorem face0309 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CorsonCompactSpace X) ∧ (¬(TopologyByExample.RadialMore.WellBased X)) := by
  exact ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact290, fact300⟩
assert_standard_axioms face0309

/-- `fort-two-to-c` realizes `k-omega-1-space ~weight-at-most-c`. -/
theorem face0650 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  exact ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact301, fact297⟩
assert_standard_axioms face0650

/-- `fort-two-to-c` realizes `k-omega-3-space ~toronto`. -/
theorem face0683 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(TopologyByExample.TorontoSpace X)) := by
  exact ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact303, fact307⟩
assert_standard_axioms face0683

/-- `fort-two-to-c` realizes `k-omega-3-space ~weight-at-most-c`. -/
theorem face0690 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  exact ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact303, fact297⟩
assert_standard_axioms face0690

/-- `fort-two-to-c` realizes `proximal ~well-based`. -/
theorem face0917 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ProximalSpace X) ∧ (¬(TopologyByExample.RadialMore.WellBased X)) := by
  exact ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact308, fact300⟩
assert_standard_axioms face0917

/-- `fort-two-to-c` realizes `stone-space ~toronto`. -/
theorem face0993 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∧ (¬(TopologyByExample.TorontoSpace X)) := by
  exact ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact311, fact307⟩
assert_standard_axioms face0993

/-- `fort-two-to-c` realizes `~bihomogeneous stone-space`. -/
theorem face1128 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.BihomogeneousSpace X)) ∧ (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact314, fact311⟩
assert_standard_axioms face1128

/-- `fort-two-to-c` realizes `~cardinality-at-most-c cgwh`. -/
theorem face1143 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧ (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) := by
  exact ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact315, fact319⟩
assert_standard_axioms face1143

/-- `fort-two-to-c` realizes `~cardinality-at-most-c k-omega-1-space`. -/
theorem face1145 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact315, fact301⟩
assert_standard_axioms face1145

/-- `bridge-tree-plank` realizes `biconnected ~countable-chain-condition`. -/
theorem face0137 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) := by
  exact ⟨(TopologyByExample.BridgeProfiles.Plank), inferInstance, fact320, fact321⟩
assert_standard_axioms face0137

/-- `bridge-tree-plank` realizes `biconnected ~countable-pi-weight`. -/
theorem face0141 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.CountablePiWeight X)) := by
  exact ⟨(TopologyByExample.BridgeProfiles.Plank), inferInstance, fact320, fact323⟩
assert_standard_axioms face0141

/-- `bridge-tree-plank` realizes `biconnected ~omega-lindelof`. -/
theorem face0154 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.BridgeProfiles.Plank) := (fun hx ↦ (@k2_2 (TopologyByExample.BridgeProfiles.Plank) inferInstance hx fact324))
  exact ⟨(TopologyByExample.BridgeProfiles.Plank), inferInstance, fact320, d0⟩
assert_standard_axioms face0154

/-- `bridge-tree-plank` realizes `biconnected ~omega-menger`. -/
theorem face0155 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.BridgeProfiles.Plank) := (fun hx ↦ (@k2_2 (TopologyByExample.BridgeProfiles.Plank) inferInstance hx fact324))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.BridgeProfiles.Plank) := (fun hx ↦ d0 (@imp0092 (TopologyByExample.BridgeProfiles.Plank) inferInstance hx))
  exact ⟨(TopologyByExample.BridgeProfiles.Plank), inferInstance, fact320, d1⟩
assert_standard_axioms face0155

/-- `bridge-tree-plank` realizes `biconnected ~sigma-relatively-compact`. -/
theorem face0163 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.CoverGames.SigmaRelative X)) := by
  exact ⟨(TopologyByExample.BridgeProfiles.Plank), inferInstance, fact320, fact329⟩
assert_standard_axioms face0163

/-- `bridge-tree-plank` realizes `biconnected ~weakly-lindelof`. -/
theorem face0170 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.WeaklyLindelofSpace X)) := by
  exact ⟨(TopologyByExample.BridgeProfiles.Plank), inferInstance, fact320, fact331⟩
assert_standard_axioms face0170

/-- `metric-fan` realizes `almost-discrete r0`. -/
theorem face0048 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (R0Space X) := by
  exact ⟨(TopologyByExample.MetricFan), inferInstance, fact332, fact335⟩
assert_standard_axioms face0048

/-- `metric-fan` realizes `almost-discrete symmetrizable`. -/
theorem face0052 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (TopologyByExample.Develop.Symmetrizable X) := by
  exact ⟨(TopologyByExample.MetricFan), inferInstance, fact332, fact340⟩
assert_standard_axioms face0052

/-- `metric-fan` realizes `almost-discrete totally-separated`. -/
theorem face0053 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.MetricFan), inferInstance, fact332, fact344⟩
assert_standard_axioms face0053

/-- `metric-fan` realizes `almost-discrete ~locally-contractible`. -/
theorem face0054 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (¬(TopologyByExample.LocalHomotopy.LocalContractible (X))) := by
  exact ⟨(TopologyByExample.MetricFan), inferInstance, fact332, fact351⟩
assert_standard_axioms face0054

/-- `metric-fan` realizes `~toronto totally-separated`. -/
theorem face1658 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.TorontoSpace X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.MetricFan), inferInstance, fact354, fact344⟩
assert_standard_axioms face1658

/-- `integer-broom` realizes `countably-infinite weakly-contractible`. -/
theorem face0410 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph0) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.IntegerBroom), inferInstance, fact358, fact363⟩
assert_standard_axioms face0410

/-- `integer-broom` realizes `f-space has-cut-point`. -/
theorem face0500 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FSpace X) ∧ (TopologyByExample.HasCutPoint X) := by
  exact ⟨(TopologyByExample.IntegerBroom), inferInstance, fact365, fact366⟩
assert_standard_axioms face0500

/-- `integer-broom` realizes `has-focal-point ~lc`. -/
theorem face0575 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasFocalPoint X) ∧ (¬(LocallyContractibleSpace (X))) := by
  have d0 : ¬(LocallyContractibleSpace (TopologyByExample.IntegerBroom)) := (fun hx ↦ (@a5_3 (TopologyByExample.IntegerBroom) inferInstance hx fact370))
  exact ⟨(TopologyByExample.IntegerBroom), inferInstance, fact367, d0⟩
assert_standard_axioms face0575

/-- `integer-broom` realizes `has-focal-point ~locally-simply-connected`. -/
theorem face0576 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasFocalPoint X) ∧ (¬(TopologyByExample.LocalHomotopy.LocalSimple (X))) := by
  exact ⟨(TopologyByExample.IntegerBroom), inferInstance, fact367, fact371⟩
assert_standard_axioms face0576

/-- `deleted-radius` realizes `embedded-arc-connected ~omega-menger`. -/
theorem face0484 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArcConnectedSpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence X)) := by
  exact ⟨(TopologyByExample.DeletedRadius), inferInstance, fact378, fact380⟩
assert_standard_axioms face0484

/-- `deleted-radius` realizes `~omega-lindelof sigma-connected`. -/
theorem face1544 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) ∧ (TopologyByExample.RadialMore.SigmaConnected X) := by
  exact ⟨(TopologyByExample.DeletedRadius), inferInstance, fact379, fact381⟩
assert_standard_axioms face1544

/-- `deleted-radius` realizes `~omega-menger sigma-connected`. -/
theorem face1549 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence X)) ∧ (TopologyByExample.RadialMore.SigmaConnected X) := by
  exact ⟨(TopologyByExample.DeletedRadius), inferInstance, fact380, fact381⟩
assert_standard_axioms face1549

/-- `rudin-arc-space` realizes `dowker open-components`. -/
theorem face0448 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DowkerSpace (X)) ∧ (TopologyByExample.LocalHomotopy.OpenComponents (X)) := by
  exact ⟨(TopologyByExample.RudinArcSpace), inferInstance, fact387, fact389⟩
assert_standard_axioms face0448

/-- `rudin-arc-space` realizes `dowker open-path-components`. -/
theorem face0449 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DowkerSpace (X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  exact ⟨(TopologyByExample.RudinArcSpace), inferInstance, fact387, fact391⟩
assert_standard_axioms face0449

/-- `rudin-arc-space` realizes `dowker ~totally-separated`. -/
theorem face0452 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DowkerSpace (X)) ∧ (¬(TotallySeparatedSpace X)) := by
  exact ⟨(TopologyByExample.RudinArcSpace), inferInstance, fact387, fact394⟩
assert_standard_axioms face0452

/-- `closed-half-plane` realizes `~compact topological-manifold-with-boundary`. -/
theorem face1199 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactSpace X)) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, fact398, fact412⟩
assert_standard_axioms face1199

/-- `closed-half-plane` realizes `~pseudocompact topological-manifold-with-boundary`. -/
theorem face1571 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.PseudocompactSpace X)) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, fact416, fact412⟩
assert_standard_axioms face1571

/-- `indiscrete-supercontinuum` realizes `~cardinality-at-most-c countable-network`. -/
theorem face1144 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧ (TopologyByExample.CountableNetwork X) := by
  exact ⟨(WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤), inferInstance, fact418, fact421⟩
assert_standard_axioms face1144

/-- `indiscrete-supercontinuum` realizes `~cardinality-at-most-c noetherian`. -/
theorem face1147 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧ (TopologicalSpace.NoetherianSpace X) := by
  exact ⟨(WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤), inferInstance, fact418, fact423⟩
assert_standard_axioms face1147

/-- `rigid-real-power` realizes `finite-homeomorphism-group ~k-menger`. -/
theorem face0515 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FiniteHomeomorphismGroup X) ∧ (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.RigidRealPower) := (fun hx ↦ (@k11_1 (TopologyByExample.RigidRealPower) inferInstance fact428 hx fact430))
  exact ⟨(TopologyByExample.RigidRealPower), inferInstance, fact425, d0⟩
assert_standard_axioms face0515

/-- `rigid-real-power` realizes `~k-menger rigid`. -/
theorem face1448 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) ∧ (TopologyByExample.RigidSpace X) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.RigidRealPower) := (fun hx ↦ (@k11_1 (TopologyByExample.RigidRealPower) inferInstance fact428 hx fact430))
  exact ⟨(TopologyByExample.RigidRealPower), inferInstance, d0, fact424⟩
assert_standard_axioms face1448

/-- `uncountable-bouquet@ch` realizes `cardinality-aleph-one ~finitely-generated-fundamental-group`. -/
theorem face0205 (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X)) := by
  exact ⟨(TopologyByExample.UncountableBouquet), inferInstance, (aleph_one_of_ch (TopologyByExample.UncountableBouquet) hch fact431), fact432⟩
assert_standard_axioms face0205

/-- `uncountable-bouquet@ch` realizes `cardinality-aleph-one ~finitely-generated-fundamental-group t2`. -/
theorem T007_example (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X)) ∧ (T2Space X) := by
  exact ⟨(TopologyByExample.UncountableBouquet), inferInstance, (aleph_one_of_ch (TopologyByExample.UncountableBouquet) hch fact431), fact432, fact434⟩
assert_standard_axioms T007_example

/-- `cantor-cube-omega-one` realizes `~countable-pi-weight separable`. -/
theorem face1268 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablePiWeight X)) ∧ (TopologicalSpace.SeparableSpace X) := by
  have d0 : ¬(TopologyByExample.CountablePiWeight TopologyByExample.CantorCubeOmegaOne.Space) := (fun hx ↦ cube_pi (@imp0901 (TopologyByExample.CantorCubeOmegaOne.Space) inferInstance hx))
  exact ⟨(TopologyByExample.CantorCubeOmegaOne.Space), inferInstance, d0, fact435⟩
assert_standard_axioms face1268

/-- `dispersion-point-double` realizes `~compact-open-homeo-group has-dispersion-point`. -/
theorem face1204 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactOpenHomeoGroup X)) ∧ (TopologyByExample.HasDispersionPoint X) := by
  exact ⟨(TopologyByExample.DispersionDouble.Space), inferInstance, fact436, fact437⟩
assert_standard_axioms face1204

/-- `katetov-subspace` realizes `~collectionwise-hausdorff sequentially-discrete`. -/
theorem face1179 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CollectionwiseHausdorffSpace X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)), inferInstance, fact442, fact446⟩
assert_standard_axioms face1179

/-- `naturals-continuum-power` realizes `~pseudoradial totally-separated`. -/
theorem face1578 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.RadialMore.Pseudo X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.NaturalsContinuumPower), inferInstance, fact447, fact452⟩
assert_standard_axioms face1578

/-- `pol-space` realizes `gdelta-space ~metacompact`. -/
theorem face0551 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.GDeltaSpace X) ∧ (¬(TopologyByExample.MetacompactSpace X)) := by
  exact ⟨(TopologyByExample.Pol.Space), inferInstance, fact455, fact457⟩
assert_standard_axioms face0551

/-- `right-order-reals` realizes `~countable markov-rothberger`. -/
theorem face1236 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Countable X)) ∧ (TopologyByExample.CoverGames.Wins .point .one .current X) := by
  exact ⟨(Topology.WithUpper ℝ), inferInstance, fact458, fact459⟩
assert_standard_axioms face1236

/-- `tychonoff-plank` realizes `~hereditarily-realcompact stone-space`. -/
theorem face1425 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HereditarilyRealcompactSpace X)) ∧ (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) := by
  let smallEquiv := (equivShrink.{0} (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))).symm
  let := smallEquiv.topologicalSpace
  exact ⟨Shrink.{0} (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})), inferInstance, (not_congr (TopologyByExample.Homeomorph.hereditaryRealcompact_iff smallEquiv.homeomorph)).mpr fact463, (TopologyByExample.PropertyCombinations.StoneSpace.invariant smallEquiv.homeomorph).mpr fact483⟩
assert_standard_axioms face1425

end TopologyByExample.ForbiddenTriples
