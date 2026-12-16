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
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CohenModifiedPlank
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.FanCardinality
public import TopologyByExample.Spaces.LargeRigidTree
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.ScatteredDoubleSolomon
public import TopologyByExample.Spaces.SparseGapGrid
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.BiconnectedStrong
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ClopenExamples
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
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDimensionObstructions
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverMore
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CuratedPruningPass1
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
public import TopologyByExample.Theorems.FamilyMainClosures
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FiniteDimensionalSobriety
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormalCountableParacompact
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HyperconnectedSobriety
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
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.ManyOriginsCardinality
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NormalCountablyMetacompact
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenOrbitSeparation
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PathlessDegreeZero
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerDimensions
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PropertyCombinations
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.SampleTrivialResolutions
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
public import TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch3Theorems
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WellFilteredKC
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

private theorem «construction_induced.subsingleton-characterisation.cardinality-c.False» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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

private theorem «construction_induced.subsingleton-characterisation.linearly-orderable.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  have s1 : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := by
      intro h1
      exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder)
    have v_linearly_orderable : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := (i_2 v_discrete)
    exact v_linearly_orderable
  have s2 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
      intro h1
      exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have v_linearly_orderable : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := (i_2 v_discrete)
    exact v_linearly_orderable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.linearlyOrderable_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.linearlyOrderable_iff h.some).2 s2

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

private theorem «construction_induced.subsingleton-characterisation.punctiform.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.PunctiformSpace X := by
  have s1 : TopologyByExample.PunctiformSpace Empty := by
    have v_punctiform : TopologyByExample.PunctiformSpace Empty := TopologyByExample.PolishSpaces.punctiform_of_isEmpty
    exact v_punctiform
  have s2 : TopologyByExample.PunctiformSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have v_rigid : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → (¬(TopologyByExample.PunctiformSpace Unit)) → ¬(TopologyByExample.RigidSpace Unit) := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_not_punctiform_not_rigid h2 : ¬(TopologyByExample.RigidSpace Unit))
    have v_punctiform : TopologyByExample.PunctiformSpace Unit := Classical.byContradiction fun hj ↦ (i_1 v_embeddable_in_real_line hj) v_rigid
    exact v_punctiform
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.punctiformSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.punctiformSpace_iff h.some).2 s2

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

private theorem «construction_induced.subsingleton-characterisation.separable.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologicalSpace.SeparableSpace X := by
  have s1 : TopologicalSpace.SeparableSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologicalSpace.SeparableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Empty)
    have v_separable : TopologicalSpace.SeparableSpace Empty := (i_2 v_second_countable)
    exact v_separable
  have s2 : TopologicalSpace.SeparableSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → TopologicalSpace.SeparableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Unit)
    have v_separable : TopologicalSpace.SeparableSpace Unit := (i_2 v_second_countable)
    exact v_separable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.separableSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.separableSpace_iff h.some).2 s2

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

private theorem «construction_induced.subsingleton-characterisation.spectral.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    SpectralSpace X := by
  have s1 : SpectralSpace Empty := by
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
    have i_6 : (CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty) → SpectralSpace Empty := by
      intro h1
      exact (TopologyByExample.Spectral.of_stone h1 : SpectralSpace Empty)
    have v_spectral : SpectralSpace Empty := (i_6 v_stone_space)
    exact v_spectral
  have s2 : SpectralSpace Unit := by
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
    have i_6 : (CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit) → SpectralSpace Unit := by
      intro h1
      exact (TopologyByExample.Spectral.of_stone h1 : SpectralSpace Unit)
    have v_spectral : SpectralSpace Unit := (i_6 v_stone_space)
    exact v_spectral
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Spectral.invariant h.some).2 s1
  · exact (TopologyByExample.Spectral.invariant h.some).2 s2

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

private theorem «construction_induced.subsingleton-characterisation.stonean.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X := by
  have s1 : CompactSpace Empty ∧ T2Space Empty ∧ ExtremallyDisconnected Empty := by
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
    have i_4 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_4 v_subsingleton)
    have i_5 : (DiscreteTopology Empty) → ExtremallyDisconnected Empty := by
      intro h1
      exact (inferInstance : ExtremallyDisconnected Empty)
    have v_extremally_disconnected : ExtremallyDisconnected Empty := (i_5 v_discrete)
    have i_6 : (CompactSpace Empty) → (T2Space Empty) → (ExtremallyDisconnected Empty) → CompactSpace Empty ∧ T2Space Empty ∧ ExtremallyDisconnected Empty := by
      intro h1 h2 h3
      exact (TopologyByExample.PropertyCombinations.Stonean.intro : CompactSpace Empty ∧ T2Space Empty ∧ ExtremallyDisconnected Empty)
    have v_stonean : CompactSpace Empty ∧ T2Space Empty ∧ ExtremallyDisconnected Empty := (i_6 v_compact v_t2 v_extremally_disconnected)
    exact v_stonean
  have s2 : CompactSpace Unit ∧ T2Space Unit ∧ ExtremallyDisconnected Unit := by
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
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_3 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_3 v_subsingleton)
    have i_4 : (DiscreteTopology Unit) → ExtremallyDisconnected Unit := by
      intro h1
      exact (inferInstance : ExtremallyDisconnected Unit)
    have v_extremally_disconnected : ExtremallyDisconnected Unit := (i_4 v_discrete)
    have i_5 : (CompactSpace Unit) → (T2Space Unit) → (ExtremallyDisconnected Unit) → CompactSpace Unit ∧ T2Space Unit ∧ ExtremallyDisconnected Unit := by
      intro h1 h2 h3
      exact (TopologyByExample.PropertyCombinations.Stonean.intro : CompactSpace Unit ∧ T2Space Unit ∧ ExtremallyDisconnected Unit)
    have v_stonean : CompactSpace Unit ∧ T2Space Unit ∧ ExtremallyDisconnected Unit := (i_5 v_compact v_t2 v_extremally_disconnected)
    exact v_stonean
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.Stonean.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.Stonean.invariant h.some).2 s2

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

private theorem «construction_induced.subsingleton-characterisation.t2.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    T2Space X := by
  have s1 : T2Space Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    exact v_t2
  have s2 : T2Space Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    exact v_t2
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.t2Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.t2Space_iff h.some).2 s2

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
private abbrev «conditional_rule.almost-discrete-t1-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [T1Space X] ↦ (TopologyByExample.zeroDimensional_of_almostDiscrete : ZeroDimensionalSpace X)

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
private abbrev «conditional_rule.anticompact-t1-implies-sequentially-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] ↦ (TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace : TopologyByExample.SequentiallyDiscreteSpace X)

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
private abbrev «conditional_rule.c-space-d-space-implies-sober» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CSpace X] [TopologyByExample.DSpace X] ↦ (TopologyByExample.soberSpace_of_cSpace_of_dSpace : TopologyByExample.SoberSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.collectionwise-normal-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] ↦ (inferInstance : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-hausdorff-implies-realcompact» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] ↦ (TopologyByExample.RealcompactSpace.of_compactSpace : TopologyByExample.RealcompactSpace X)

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
private abbrev «conditional_rule.compact-ultraconnected-implies-has-focal-point» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] ↦ (TopologyByExample.HasFocalPoint.of_compact : TopologyByExample.HasFocalPoint X)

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
private abbrev «conditional_rule.completely-regular-strongly-zero-dimensional-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] ↦ (TopologyByExample.zeroDimensional_of_completelyRegular_strong : ZeroDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] ↦ (inferInstance : TopologyByExample.FunctionallyHausdorffSpace X)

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
private abbrev «conditional_rule.connected-zero-dimensional-implies-indiscrete» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [ZeroDimensionalSpace X] ↦ (TopologyByExample.indiscreteTopology_of_preconnectedSpace : IndiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.anticompact.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.anticompact.True» : TopologyByExample.AnticompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.biconnected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.biconnected.True» : TopologyByExample.BiconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.cardinality-c.False» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.cardinality-c.False» : ¬(Cardinal.mk X = Cardinal.continuum))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.compact.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.compact.True» : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.countable-endomorphisms.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.countable-endomorphisms.True» : TopologyByExample.CountableEndomorphisms X)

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
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.dieudonne-complete.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.dieudonne-complete.True» : TopologyByExample.DieudonneCompleteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.embedded-arc-connected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.embedded-arc-connected.True» : TopologyByExample.ArcConnectedSpace X)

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
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.has-cofinite-topology.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.has-cofinite-topology.True» : TopologyByExample.HasCofiniteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.k-omega-3-space.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.k-omega-3-space.True» : TopologyByExample.CompactTests.KOmega true X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.linearly-orderable.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.linearly-orderable.True» : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.markov-rothberger.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.markov-rothberger.True» : TopologyByExample.CoverGames.Wins .point .one .current X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.punctiform.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.punctiform.True» : TopologyByExample.PunctiformSpace X)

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
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.separable.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.separable.True» : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.sequentially-discrete.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.sequentially-discrete.True» : TopologyByExample.SequentiallyDiscreteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.spectral.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.spectral.True» : SpectralSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.stone-space.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.stone-space.True» : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.stonean.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.stonean.True» : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.strategically-rothberger.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.strategically-rothberger.True» : TopologyByExample.CoverGames.Wins .point .one .history X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.strongly-connected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.strongly-connected.True» : TopologyByExample.StronglyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.t2.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.t2.True» : T2Space X)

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
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.uniquely-homogeneous.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.uniquely-homogeneous.True» : TopologyByExample.UniquelyHomogeneousSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.contractible-implies-acyclic» :=
  fun (X : Type _) [TopologicalSpace X] [ContractibleSpace X] ↦ (TopologyByExample.CWComplexes.contractible_acyclic : TopologyByExample.AcyclicSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.contractible-implies-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] [ContractibleSpace X] ↦ (TopologyByExample.PolishSpaces.contractible_pathPreconnected : TopologyByExample.PathPreconnectedSpace X)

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
private abbrev «conditional_rule.countable-first-countable-t1-implies-developable» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] [T1Space X] ↦ (TopologyByExample.Develop.countable : TopologyByExample.Develop.Developable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [TopologyByExample.FinitelyManyOrbitsSpace X] ↦ (TopologyByExample.HomeoGroups.countableHomeo_finitelyManyOrbits_countable : Countable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-countable-dispersion-set» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (inferInstance : TopologyByExample.HasCountableDispersionSet X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-markov-rothberger» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-closed-arc-dimension» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (⟨fun _ h ↦ Classical.byContradiction fun hn ↦ (TopologyByExample.countablePower_dimensions_of_not_totallyPathDisconnected hn).1 h, fun _ h ↦ Classical.byContradiction fun hn ↦ (TopologyByExample.countablePower_dimensions_of_not_totallyPathDisconnected hn).2.1 h, fun _ h ↦ Classical.byContradiction fun hn ↦ (TopologyByExample.countablePower_dimensions_of_not_totallyPathDisconnected hn).2.2 h⟩ : ((T2Space X) → (TopologyByExample.FiniteDimensionalSpace (ℕ → X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) ∧ ((T2Space X) → (TopologyByExample.CountableDimensionalSpace (ℕ → X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) ∧ ((T2Space X) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-completely-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.isCompletelyMetrizableSpace_pi_nat_iff : (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-menger-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.CoverGames.compact_of_power : ((TopologyByExample.CoverGames.Wins .point .fin .sequence (ℕ → X)) → (CompactSpace X)))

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
private abbrev «conditional_rule.countable-power-separable» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.separableSpace_pi_nat_iff : (TopologicalSpace.SeparableSpace (ℕ → X)) ↔ (TopologicalSpace.SeparableSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-sigma-compact» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (⟨TopologyByExample.sigmaCompactSpace_pi_nat_iff.1, TopologyByExample.sigmaCompactSpace_pi_nat_iff.2⟩ : ((SigmaCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (SigmaCompactSpace (ℕ → X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-sets-closed-implies-strongly-kc» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] ↦ (TopologyByExample.stronglyKC_of_countableSetsClosed : TopologyByExample.StronglyKCSpace X)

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
private abbrev «conditional_rule.cw-complex-compact-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] ↦ (TopologyByExample.CWComplexes.cw_compact_separable : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-complex-countable-extent-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ↦ (TopologyByExample.CWComplexes.cw_countableExtent_separable h2 : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-complex-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] ↦ (TopologyByExample.CWComplexes.cw_t2 : T2Space X)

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
private abbrev «conditional_rule.dim-at-most-one-implies-finite-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.DimAtMostOneSpace X] ↦ (TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional : TopologyByExample.FiniteDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-compact-open-homeo-group» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.HomeoGroups.discrete_compactOpenHomeoGroup : TopologyByExample.CompactOpenHomeoGroup X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-fully-t4» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : TopologyByExample.FullyT4Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-weakly-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : WeaklyLocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.dispersion-free-implies-not-has-dispersion-point» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ¬ TopologyByExample.HasDispersionPoint X) ↦ (‹¬ TopologyByExample.HasDispersionPoint X› : ¬(TopologyByExample.HasDispersionPoint X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.door-t2-not-discrete-implies-almost-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [T2Space X] (h3 : ¬(DiscreteTopology X)) ↦ (TopologyByExample.DoorSpace.almostDiscrete h3 : TopologyByExample.AlmostDiscreteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] ↦ (TopologyByExample.EuclideanEmbeddable.second_countable : SecondCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.embeddable-in-real-line-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] ↦ (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [TopologyByExample.SemiregularSpace X] ↦ (TopologyByExample.zeroDimensionalSpace_of_extremallyDisconnected_of_semiregularSpace : ZeroDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FSpace X] [CompletelyRegularSpace X] [T2Space X] ↦ (TopologyByExample.CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence : ¬(TopologyByExample.HasNontrivialConvergentSequence X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-dimensional-t1-implies-sober» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FiniteDimensionalSpace X] [T1Space X] ↦ (TopologyByExample.soberSpace_of_t1_finiteDimensional : TopologyByExample.SoberSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-homeo-implies-countable-homeo» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] ↦ (TopologyByExample.HomeoGroups.finiteHomeomorphismGroup_countableHomeomorphismGroup : TopologyByExample.CountableHomeomorphismGroup X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-t1-well-filtered-coherent-implies-kc» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoherentSpace X] [FirstCountableTopology X] ↦ (TopologyByExample.OpenProblems.Solutions.TbeOp5145.kcSpace_of_t1_wellFiltered_coherent_firstCountable : TopologyByExample.KCSpace X)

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
private abbrev «conditional_rule.fully-t4-implies-countably-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] ↦ (TopologyByExample.FullyT4Space.countablyParacompactSpace : TopologyByExample.CountablyParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.functionally-hausdorff-implies-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] ↦ (inferInstance : T25Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.has-cofinite-topology-implies-homogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] ↦ (TopologyByExample.HasCofiniteTopology.homogeneous : TopologyByExample.HomogeneousSpace X)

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
private abbrev «conditional_rule.homogeneous-countable-homeo-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] ↦ (TopologyByExample.HomeoGroups.homogeneous_countableHomeo_countable : Countable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.homogeneous-scattered-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.PolishSpaces.homogeneous_scattered_discrete : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-implies-countable-chain-condition» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] ↦ (TopologyByExample.countableChainCondition_of_preirreducibleSpace : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)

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
private abbrev «conditional_rule.hyperconnected-t1-sober-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [T1Space X] [TopologyByExample.SoberSpace X] ↦ (TopologyByExample.subsingleton_of_hyperconnected_t1_sober : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-implies-hyperconnected» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (TopologyByExample.preirreducibleSpace_of_indiscreteTopology : PreirreducibleSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-t0-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] [T0Space X] ↦ (subsingleton_iff_indiscreteTopology.2 inferInstance : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k1-space-anticompact-t1-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] ↦ (TopologyByExample.CompactTests.anticompact_discrete : DiscreteTopology X)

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
private abbrev «conditional_rule.kc-space-implies-weak-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] ↦ (TopologyByExample.weakHausdorff_of_kc : TopologyByExample.WeakHausdorffSpace X)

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
private abbrev «conditional_rule.locally-contractible-implies-locally-simply-connected» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) ↦ (TopologyByExample.LocalHomotopy.simple_of_local h1 : TopologyByExample.LocalHomotopy.LocalSimple (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-hausdorff-implies-quasi-sober» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] ↦ (TopologyByExample.LocallyHausdorffSpace.quasiSober : QuasiSober X)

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
private abbrev «conditional_rule.locally-simply-connected-implies-lc-one» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalSimple (X)) ↦ (TopologyByExample.LocalHomotopy.one_of_simple h1 : TopologyByExample.LocalHomotopy.LCOne (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.markov-menger-implies-2-markov-menger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .current X) ↦ (TopologyByExample.CoverGames.Wins.two h1 : TopologyByExample.CoverGames.Wins .point .fin .two X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metacompact-implies-countably-metacompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] ↦ (inferInstance : TopologyByExample.CountablyMetacompactSpace X)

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
private abbrev «conditional_rule.nonempty-subsingleton-implies-dispersion-point» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] [Nonempty X] ↦ (inferInstance : TopologyByExample.HasDispersionPoint X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] [Nonempty X] ↦ (TopologyByExample.PolishSpaces.nonempty_subsingleton_hasIsolatedPoint : TopologyByExample.HasIsolatedPoint X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [Nonempty X] ↦ (TopologyByExample.TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace : ¬(TopologyByExample.EulerCharacteristicZeroSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.CountablyMetacompactSpace X] ↦ (TopologyByExample.countablyParacompactSpace_of_normal_countablyMetacompact : TopologyByExample.CountablyParacompactSpace X)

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
private abbrev «conditional_rule.open-extension-compact-open-homeo-group» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.HomeoGroups.openExtension_compactOpenHomeoGroup_iff : (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CompactOpenHomeoGroup X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.open-extension-sequentially-compact» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.OpenExtension.seqCompactSpace : ((SeqCompactSpace (TopologyByExample.OpenExtension X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.p-space-first-countable-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [FirstCountableTopology X] [T1Space X] ↦ (TopologyByExample.PSpace.discreteTopology : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.p-space-implies-basically-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] ↦ (TopologyByExample.pSpace_basicallyDisconnected : TopologyByExample.BasicallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.p-space-regular-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [RegularSpace X] ↦ (TopologyByExample.PSpace.zeroDimensionalSpace : ZeroDimensionalSpace X)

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
private abbrev «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.AdmitsHSpaceStructure X] ↦ (TopologyByExample.CWComplexes.pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup : TopologyByExample.AbelianFundamentalGroupSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.path-connected-implies-open-path-components» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] ↦ (TopologyByExample.LocalHomotopy.paths_of_connected : TopologyByExample.LocalHomotopy.OpenPathComponents (X))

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
private abbrev «conditional_rule.product-locally-path-connected» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.locallyPathConnectedSpace_prod_iff : (LocallyPathConnectedSpace (X × Y)) ↔ (LocallyPathConnectedSpace X) ∧ (LocallyPathConnectedSpace Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-locally-path-connected.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [LocallyPathConnectedSpace X] [LocallyPathConnectedSpace Y] ↦ (inferInstance : LocallyPathConnectedSpace (X × Y))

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
private abbrev «conditional_rule.proximal-implies-completely-regular» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] ↦ (TopologyByExample.ProximalSpace.completelyRegular : CompletelyRegularSpace X)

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
private abbrev «conditional_rule.regular-hausdorff-implies-regular» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) ↦ (TopologyByExample.PropertyCombinations.RegularHausdorff.toRegular h1 : RegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] ↦ (TopologyByExample.completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace : CompletelyRegularSpace X)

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
private abbrev «conditional_rule.scattered-open-orbits-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.OpenOrbitsSpace X] ↦ (TopologyByExample.discreteTopology_of_scattered_openOrbits : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-t1-implies-totally-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] ↦ (inferInstance : TotallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (inferInstance : TopologicalSpace.SeparableSpace X)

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
private abbrev «conditional_rule.separable-cdh-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] ↦ (TopologyByExample.separable_cdh_t0Space : T0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.separable-metrizable-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] ↦ (letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; UniformSpace.secondCountable_of_separable X : SecondCountableTopology X)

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
private abbrev «conditional_rule.sigma-locally-compact-implies-sigma-compact» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ↦ (TopologyByExample.sigmaCompactSpace_of_sigmaLocallyCompact h1 : SigmaCompactSpace X)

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
private abbrev «conditional_rule.slh-implies-open-orbits» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] ↦ (TopologyByExample.HomeoGroups.slh_openOrbits : TopologyByExample.OpenOrbitsSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sober-implies-well-filtered» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] ↦ (TopologyByExample.wellFilteredSpace_of_soberSpace : TopologyByExample.WellFilteredSpace X)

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
private abbrev «conditional_rule.strongly-connected-implies-basically-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] ↦ (TopologyByExample.stronglyConnected_basicallyDisconnected : TopologyByExample.BasicallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t-d-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TDSpace X] ↦ (TopologyByExample.t0Space_of_tdSpace : T0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t0-regular-implies-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [T0Space X] [RegularSpace X] ↦ (TopologyByExample.t25Space_of_t0Space_of_regularSpace : T25Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t1-implies-d-space» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] ↦ (TopologyByExample.dSpace_of_t1Space : TopologyByExample.DSpace X)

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
private abbrev «conditional_rule.t1-scattered-implies-sober» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.HarvestedImplications.sober_of_t1_scattered : TopologyByExample.SoberSpace X)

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
private abbrev «conditional_rule.t2-implies-kc-square» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] ↦ (TopologyByExample.kcSquare_of_t2Space : TopologyByExample.KCSquare X)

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
private abbrev «conditional_rule.totally-disconnected-connected-quasicomponents-implies-totally-separated» :=
  fun (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] [TopologyByExample.ConnectedQuasicomponents X] ↦ (TopologyByExample.ConnectedQuasicomponents.totallySeparated : TotallySeparatedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-disconnected-implies-countable-dispersion-set» :=
  fun (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] ↦ (inferInstance : TopologyByExample.HasCountableDispersionSet X)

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
private abbrev «conditional_rule.totally-path-disconnected-implies-aspherical» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] ↦ (TopologyByExample.TotallyPathDisconnectedSpace.asphericalSpace : TopologyByExample.AsphericalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [LocallyPathConnectedSpace X] ↦ (TopologyByExample.TotallyPathDisconnectedSpace.discreteTopology : DiscreteTopology X)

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
private abbrev «conditional_rule.totally-separated-implies-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] ↦ (inferInstance : T25Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.tychonoff-implies-completely-regular» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : CompletelyRegularSpace X ∧ T2Space X) ↦ (TopologyByExample.PropertyCombinations.Tychonoff.toCompletelyRegular h1 : CompletelyRegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.ultranormal-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] ↦ (TopologyByExample.normal_of_ultranormal : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-infinite-dimensional-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.WeaklyInfiniteDimensionalSpace X] ↦ (TopologyByExample.PolishSpaces.normalSpace_of_weaklyInfiniteDimensional : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ↦ (TopologyByExample.LocalHomotopy.semi_of_weak h1 : TopologyByExample.LocalHomotopy.SemiContractible (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.zero-dimensional-implies-countable-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] ↦ (TopologyByExample.PolishSpaces.zeroDimensional_countableDimensional : TopologyByExample.CountableDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.zero-dimensional-t0-implies-totally-separated» :=
  fun (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] ↦ (inferInstance : TotallySeparatedSpace X)


private theorem propLogic0 (P1 P2 : Prop) : (P2) → ((P2) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic1 (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic2 (P1 P2 : Prop) : (P1) → ((P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic3 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (P2) → ((P1) → (P3) → (P2) → (P4)) → (P4) := by
  classical
  tauto

private theorem propLogic4 (P1 P2 : Prop) : (P2) → ((P2) → (¬(P1))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic5 (P1 P2 : Prop) : (P2) → ((P1) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic6 (P1 P2 P3 : Prop) : (P2) → (P3) → ((P2) → (P3) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic7 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic8 (P1 P2 : Prop) : (¬(P1)) → ((P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic9 (P1 P2 P3 : Prop) : (P1) → (P2) → ((P1) → (P2) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic10 (P1 P2 : Prop) : (¬(P2)) → ((P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic11 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic12 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic13 (P1 P2 P3 : Prop) : (P3) → (P2) → ((P3) → (P2) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic14 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic15 (P1 P2 P3 P4 : Prop) : (P4) → (¬(P2)) → (¬(P1)) → ((P3) → (P4) → (¬(P2)) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic16 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic17 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic18 (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P2)) → ((P4) → (P3) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic19 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P1)) → ((P3) → (P2) → (P4) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic20 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P2)) → ((P3) → (P1) → (P4) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic21 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic22 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic23 (P1 P2 P3 : Prop) : (¬(P3)) → (P1) → ((P2) → (¬(P3)) → (¬(P1))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic24 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic25 (P1 P2 : Prop) : (¬(P1)) → ((((P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic26 (P1 P2 : Prop) : (P2) → (((P1) ↔ (P2))) → (P1) := by
  classical
  tauto

private theorem propLogic27 (P1 P2 : Prop) : (¬(P1)) → ((((P2) → (P1)) ∧ ((P1) → (P2)))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic28 (P1 P2 P3 P4 P5 : Prop) : (P3) → (¬(P4)) → ((((P3) → (P2) → (P4)) ∧ ((P3) → (P1) → (P4)) ∧ ((P3) → (P5) → (P4)))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic29 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic30 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (P4) → ((P1) → (P3) → (P4) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic31 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P1) → (P2) → (¬(P3)) → ((P4) → (P5) → (P1) → (P2) → (P3)) → (¬(P5)) := by
  classical
  tauto

private theorem propLogic32 (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic33 (P1 P2 : Prop) : (P1) → ((P2) → (¬(P1))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic34 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P2)) → ((P3) → (P4) → (¬(P2)) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic35 (P1 P2 : Prop) : (¬(P2)) → ((¬(P2)) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic36 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic37 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic38 (P1 P2 P3 : Prop) : (¬(P3)) → (((P2) ↔ (P1) ∧ (P3))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic39 (P1 P2 P3 : Prop) : (¬(P1)) → (((P2) ↔ (P1) ∧ (P3))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic40 (P1 P2 P3 P4 : Prop) : (P2) → (P1) → (P4) → ((P2) → (P1) → (P4) → (¬(P3))) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic41 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (¬(P1)) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic42 (P1 P2 : Prop) : (¬(P2)) → (((P1) ↔ (P2))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic43 (P1 : Prop) : ((((P1)))) → (P1) := by
  classical
  tauto



private theorem fact0 : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible

private theorem fact1 : TopologyByExample.AcyclicSpace Unit := by
  have h2 : (ContractibleSpace Unit) → (TopologyByExample.AcyclicSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : ContractibleSpace Unit := h1
    exact («conditional_rule.contractible-implies-acyclic» (X := X) : TopologyByExample.AcyclicSpace Unit)
  have h1 : TopologyByExample.AcyclicSpace Unit := propLogic0 (TopologyByExample.AcyclicSpace Unit) (ContractibleSpace Unit) fact0 h2
  exact h1

private theorem fact2 : Subsingleton Unit := inferInstance

private theorem fact3 : TopologyByExample.CountableSetsClosed Unit := by
  have h4 : (Subsingleton Unit) → (TopologyByExample.CountableSetsClosed Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.countable-sets-closed.True» (X := X) : TopologyByExample.CountableSetsClosed Unit)
  have h3 : TopologyByExample.CountableSetsClosed Unit := propLogic0 (TopologyByExample.CountableSetsClosed Unit) (Subsingleton Unit) fact2 h4
  exact h3

private theorem fact4 : TopologyByExample.AnticompactSpace Unit := by
  have h6 : (Subsingleton Unit) → (TopologyByExample.AnticompactSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.anticompact.True» (X := X) : TopologyByExample.AnticompactSpace Unit)
  have h5 : TopologyByExample.AnticompactSpace Unit := propLogic0 (TopologyByExample.AnticompactSpace Unit) (Subsingleton Unit) fact2 h6
  exact h5

private theorem fact5 : TopologyByExample.BiconnectedSpace Unit := by
  have h8 : (Subsingleton Unit) → (TopologyByExample.BiconnectedSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.biconnected.True» (X := X) : TopologyByExample.BiconnectedSpace Unit)
  have h7 : TopologyByExample.BiconnectedSpace Unit := propLogic0 (TopologyByExample.BiconnectedSpace Unit) (Subsingleton Unit) fact2 h8
  exact h7

private theorem fact6 : TopologyByExample.LocalModels.Fixed false Unit := TopologyByExample.LocalModels.point

private theorem fact7 : TopologyByExample.LocalModels.Variable false Unit := by
  have h10 : (TopologyByExample.LocalModels.Fixed false Unit) → (TopologyByExample.LocalModels.Variable false Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    exact («conditional_rule.locally-n-euclidean-implies-locally-euclidean» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Variable false Unit)
  have h9 : TopologyByExample.LocalModels.Variable false Unit := propLogic0 (TopologyByExample.LocalModels.Variable false Unit) (TopologyByExample.LocalModels.Fixed false Unit) fact6 h10
  exact h9

private theorem fact8 : CompactSpace Unit := by
  have h13 : (Subsingleton Unit) → (CompactSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.compact.True» (X := X) : CompactSpace Unit)
  have h12 : CompactSpace Unit := propLogic0 (CompactSpace Unit) (Subsingleton Unit) fact2 h13
  exact h12

private theorem fact9 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h15 : (Subsingleton Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) := by
      clear * -
      let X : Type _ := Unit
      intro h1
      let : Subsingleton Unit := h1
      exact («conditional_rule.construction_induced.subsingleton-characterisation.linearly-orderable.True» (X := X) : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have h14 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := propLogic0 (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) (Subsingleton Unit) fact2 h15
    exact h14

private theorem condition10 : Nonempty Unit := by
  have h16 : Nonempty Unit := inferInstance
  exact h16

private theorem fact11 : ∃ o : CompleteLinearOrder Unit, @OrderTopology Unit inferInstance o.toLinearOrder.toPartialOrder.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h17 : Nonempty Unit := condition10
    have h18 : (CompactSpace Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) → (∃ o : CompleteLinearOrder Unit, @OrderTopology Unit inferInstance o.toLinearOrder.toPartialOrder.toPreorder) := by
      clear * - h17
      let X : Type _ := Unit
      let : Nonempty Unit := h17
      intro h1 h2
      let : CompactSpace Unit := h1
      first
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := h2) : ∃ o : CompleteLinearOrder Unit, @OrderTopology Unit inferInstance o.toLinearOrder.toPartialOrder.toPreorder)
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : ∃ o : CompleteLinearOrder Unit, @OrderTopology Unit inferInstance o.toLinearOrder.toPartialOrder.toPreorder)
    have h11 : ∃ o : CompleteLinearOrder Unit, @OrderTopology Unit inferInstance o.toLinearOrder.toPartialOrder.toPreorder := propLogic1 (CompactSpace Unit) (∃ o : CompleteLinearOrder Unit, @OrderTopology Unit inferInstance o.toLinearOrder.toPartialOrder.toPreorder) (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) fact8 fact9 h18
    exact h11

private theorem fact12 : TopologyByExample.CountableEndomorphisms Unit := by
  have h20 : (Subsingleton Unit) → (TopologyByExample.CountableEndomorphisms Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.countable-endomorphisms.True» (X := X) : TopologyByExample.CountableEndomorphisms Unit)
  have h19 : TopologyByExample.CountableEndomorphisms Unit := propLogic0 (TopologyByExample.CountableEndomorphisms Unit) (Subsingleton Unit) fact2 h20
  exact h19

private theorem fact13 : T2Space Unit := by
  have h23 : (Subsingleton Unit) → (T2Space Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.t2.True» (X := X) : T2Space Unit)
  have h22 : T2Space Unit := propLogic2 (Subsingleton Unit) (T2Space Unit) fact2 h23
  exact h22

private theorem fact14 : SecondCountableTopology Unit := by
  have h25 : (Subsingleton Unit) → (SecondCountableTopology Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.second-countable.True» (X := X) : SecondCountableTopology Unit)
  have h24 : SecondCountableTopology Unit := propLogic0 (SecondCountableTopology Unit) (Subsingleton Unit) fact2 h25
  exact h24

private theorem fact15 : TopologyByExample.LocalModels.Manifold false Unit := by
  have h26 : (TopologyByExample.LocalModels.Fixed false Unit) → (T2Space Unit) → (SecondCountableTopology Unit) → (TopologyByExample.LocalModels.Manifold false Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1 h2 h3
    let : T2Space Unit := h2
    let : SecondCountableTopology Unit := h3
    exact («conditional_rule.locally-n-euclidean-t2-second-countable-implies-topological-manifold» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Manifold false Unit)
  have h21 : TopologyByExample.LocalModels.Manifold false Unit := propLogic3 (TopologyByExample.LocalModels.Fixed false Unit) (SecondCountableTopology Unit) (T2Space Unit) (TopologyByExample.LocalModels.Manifold false Unit) fact6 fact13 fact14 h26
  exact h21

private theorem fact16 : TopologyByExample.RationallyAcyclicSpace Unit := by
  have h28 : (ContractibleSpace Unit) → (TopologyByExample.RationallyAcyclicSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : ContractibleSpace Unit := h1
    exact («conditional_rule.contractible-implies-rationally-acyclic» (X := X) : TopologyByExample.RationallyAcyclicSpace Unit)
  have h27 : TopologyByExample.RationallyAcyclicSpace Unit := propLogic2 (ContractibleSpace Unit) (TopologyByExample.RationallyAcyclicSpace Unit) fact0 h28
  exact h27

private theorem fact17 : SimplyConnectedSpace Unit := by
  have h30 : (ContractibleSpace Unit) → (SimplyConnectedSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : ContractibleSpace Unit := h1
    exact («conditional_rule.contractible-implies-simply-connected» (X := X) : SimplyConnectedSpace Unit)
  have h29 : SimplyConnectedSpace Unit := propLogic2 (ContractibleSpace Unit) (SimplyConnectedSpace Unit) fact0 h30
  exact h29

private theorem fact18 : TopologyByExample.LocalHomotopy.WeakContractible (Unit) := by
  have h32 : (ContractibleSpace Unit) → (TopologyByExample.LocalHomotopy.WeakContractible (Unit)) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : ContractibleSpace Unit := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible (Unit))
  have h31 : TopologyByExample.LocalHomotopy.WeakContractible (Unit) := propLogic2 (ContractibleSpace Unit) (TopologyByExample.LocalHomotopy.WeakContractible (Unit)) fact0 h32
  exact h31

private theorem fact19 : TopologyByExample.DieudonneCompleteSpace Unit := by
  have h34 : (Subsingleton Unit) → (TopologyByExample.DieudonneCompleteSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.dieudonne-complete.True» (X := X) : TopologyByExample.DieudonneCompleteSpace Unit)
  have h33 : TopologyByExample.DieudonneCompleteSpace Unit := propLogic0 (TopologyByExample.DieudonneCompleteSpace Unit) (Subsingleton Unit) fact2 h34
  exact h33

private theorem fact20 : TopologyByExample.UltraconnectedSpace Unit := by
  have h37 : (Subsingleton Unit) → (TopologyByExample.UltraconnectedSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.ultraconnected.True» (X := X) : TopologyByExample.UltraconnectedSpace Unit)
  have h36 : TopologyByExample.UltraconnectedSpace Unit := propLogic2 (Subsingleton Unit) (TopologyByExample.UltraconnectedSpace Unit) fact2 h37
  exact h36

private theorem fact21 : TopologyByExample.HasFocalPoint Unit := by
  have h38 : Nonempty Unit := condition10
  have h39 : (CompactSpace Unit) → (TopologyByExample.UltraconnectedSpace Unit) → (TopologyByExample.HasFocalPoint Unit) := by
    clear * - h38
    let X : Type _ := Unit
    let : Nonempty Unit := h38
    intro h1 h2
    let : CompactSpace Unit := h1
    let : TopologyByExample.UltraconnectedSpace Unit := h2
    exact («conditional_rule.compact-ultraconnected-implies-has-focal-point» (X := X) : TopologyByExample.HasFocalPoint Unit)
  have h35 : TopologyByExample.HasFocalPoint Unit := propLogic1 (CompactSpace Unit) (TopologyByExample.HasFocalPoint Unit) (TopologyByExample.UltraconnectedSpace Unit) fact8 fact20 h39
  exact h35

private theorem fact22 : TopologyByExample.ArcConnectedSpace Unit := by
  have h41 : (Subsingleton Unit) → (TopologyByExample.ArcConnectedSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.embedded-arc-connected.True» (X := X) : TopologyByExample.ArcConnectedSpace Unit)
  have h40 : TopologyByExample.ArcConnectedSpace Unit := propLogic0 (TopologyByExample.ArcConnectedSpace Unit) (Subsingleton Unit) fact2 h41
  exact h40

private theorem fact23 : TopologyByExample.HasIsolatedPoint Unit := by
  have h43 : Nonempty Unit := condition10
  have h44 : (Subsingleton Unit) → (TopologyByExample.HasIsolatedPoint Unit) := by
    clear * - h43
    let X : Type _ := Unit
    let : Nonempty Unit := h43
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := X) : TopologyByExample.HasIsolatedPoint Unit)
  have h42 : TopologyByExample.HasIsolatedPoint Unit := propLogic0 (TopologyByExample.HasIsolatedPoint Unit) (Subsingleton Unit) fact2 h44
  exact h42

private theorem fact24 : TopologyByExample.FSpace Unit := by
  have h46 : (Subsingleton Unit) → (TopologyByExample.FSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.f-space.True» (X := X) : TopologyByExample.FSpace Unit)
  have h45 : TopologyByExample.FSpace Unit := propLogic0 (TopologyByExample.FSpace Unit) (Subsingleton Unit) fact2 h46
  exact h45

private theorem fact25 : TopologyByExample.FiniteCantorBendixsonRankSpace Unit := by
  have h48 : (Subsingleton Unit) → (TopologyByExample.FiniteCantorBendixsonRankSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.finite-cantor-bendixson-rank.True» (X := X) : TopologyByExample.FiniteCantorBendixsonRankSpace Unit)
  have h47 : TopologyByExample.FiniteCantorBendixsonRankSpace Unit := propLogic0 (TopologyByExample.FiniteCantorBendixsonRankSpace Unit) (Subsingleton Unit) fact2 h48
  exact h47

private theorem fact26 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique

private theorem fact27 : Countable Unit := by
  have h50 : (Subsingleton Unit) → (Countable Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.countable.True» (X := X) : Countable Unit)
  have h49 : Countable Unit := propLogic0 (Countable Unit) (Subsingleton Unit) fact2 h50
  exact h49

private theorem fact28 : TopologyByExample.HasCofiniteTopology Unit := by
  have h52 : (Subsingleton Unit) → (TopologyByExample.HasCofiniteTopology Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.has-cofinite-topology.True» (X := X) : TopologyByExample.HasCofiniteTopology Unit)
  have h51 : TopologyByExample.HasCofiniteTopology Unit := propLogic0 (TopologyByExample.HasCofiniteTopology Unit) (Subsingleton Unit) fact2 h52
  exact h51

private theorem fact29 : TopologyByExample.HomeomorphismFixedPointProperty Unit := by
  have h54 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : TopologyByExample.FixedPointProperty Unit := h1
    exact («conditional_rule.fixed-point-property-implies-hfpp» (X := X) : TopologyByExample.HomeomorphismFixedPointProperty Unit)
  have h53 : TopologyByExample.HomeomorphismFixedPointProperty Unit := propLogic2 (TopologyByExample.FixedPointProperty Unit) (TopologyByExample.HomeomorphismFixedPointProperty Unit) fact26 h54
  exact h53

private theorem fact30 : TopologyByExample.HasDispersionPoint Unit := by
  have h56 : Nonempty Unit := condition10
  have h57 : (Subsingleton Unit) → (TopologyByExample.HasDispersionPoint Unit) := by
    clear * - h56
    let X : Type _ := Unit
    let : Nonempty Unit := h56
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := X) : TopologyByExample.HasDispersionPoint Unit)
  have h55 : TopologyByExample.HasDispersionPoint Unit := propLogic0 (TopologyByExample.HasDispersionPoint Unit) (Subsingleton Unit) fact2 h57
  exact h55

private theorem fact31 : TopologyByExample.CompactTests.KOmega true Unit := by
  have h59 : (Subsingleton Unit) → (TopologyByExample.CompactTests.KOmega true Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.k-omega-3-space.True» (X := X) : TopologyByExample.CompactTests.KOmega true Unit)
  have h58 : TopologyByExample.CompactTests.KOmega true Unit := propLogic0 (TopologyByExample.CompactTests.KOmega true Unit) (Subsingleton Unit) fact2 h59
  exact h58

private theorem fact32 : TopologyByExample.UniquelyHomogeneousSpace Unit := by
  have h61 : (Subsingleton Unit) → (TopologyByExample.UniquelyHomogeneousSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.uniquely-homogeneous.True» (X := X) : TopologyByExample.UniquelyHomogeneousSpace Unit)
  have h60 : TopologyByExample.UniquelyHomogeneousSpace Unit := propLogic2 (Subsingleton Unit) (TopologyByExample.UniquelyHomogeneousSpace Unit) fact2 h61
  exact h60

private theorem fact33 : SpectralSpace Unit := by
  have h63 : (Subsingleton Unit) → (SpectralSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.spectral.True» (X := X) : SpectralSpace Unit)
  have h62 : SpectralSpace Unit := propLogic0 (SpectralSpace Unit) (Subsingleton Unit) fact2 h63
  exact h62

private theorem fact34 : TotallyDisconnectedSpace Unit := by
  have h65 : (Subsingleton Unit) → (TotallyDisconnectedSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.totally-disconnected.True» (X := X) : TotallyDisconnectedSpace Unit)
  have h64 : TotallyDisconnectedSpace Unit := propLogic2 (Subsingleton Unit) (TotallyDisconnectedSpace Unit) fact2 h65
  exact h64

private theorem fact35 : TopologyByExample.ScatteredSpace Unit := by
  have h67 : (Subsingleton Unit) → (TopologyByExample.ScatteredSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.scattered.True» (X := X) : TopologyByExample.ScatteredSpace Unit)
  have h66 : TopologyByExample.ScatteredSpace Unit := propLogic0 (TopologyByExample.ScatteredSpace Unit) (Subsingleton Unit) fact2 h67
  exact h66

private theorem fact36 : TopologyByExample.UltraparacompactSpace Unit := by
  have h69 : (Subsingleton Unit) → (TopologyByExample.UltraparacompactSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.ultraparacompact.True» (X := X) : TopologyByExample.UltraparacompactSpace Unit)
  have h68 : TopologyByExample.UltraparacompactSpace Unit := propLogic2 (Subsingleton Unit) (TopologyByExample.UltraparacompactSpace Unit) fact2 h69
  exact h68

private theorem fact37 : TopologyByExample.CoverGames.Wins .point .one .history Unit := by
  have h71 : (Subsingleton Unit) → (TopologyByExample.CoverGames.Wins .point .one .history Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.strategically-rothberger.True» (X := X) : TopologyByExample.CoverGames.Wins .point .one .history Unit)
  have h70 : TopologyByExample.CoverGames.Wins .point .one .history Unit := propLogic0 (TopologyByExample.CoverGames.Wins .point .one .history Unit) (Subsingleton Unit) fact2 h71
  exact h70

private theorem fact38 : TopologyByExample.CoverGames.Wins .point .one .current Unit := by
  have h73 : (Subsingleton Unit) → (TopologyByExample.CoverGames.Wins .point .one .current Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.markov-rothberger.True» (X := X) : TopologyByExample.CoverGames.Wins .point .one .current Unit)
  have h72 : TopologyByExample.CoverGames.Wins .point .one .current Unit := propLogic0 (TopologyByExample.CoverGames.Wins .point .one .current Unit) (Subsingleton Unit) fact2 h73
  exact h72

private theorem fact39 : TopologyByExample.PunctiformSpace Unit := by
  have h75 : (Subsingleton Unit) → (TopologyByExample.PunctiformSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.punctiform.True» (X := X) : TopologyByExample.PunctiformSpace Unit)
  have h74 : TopologyByExample.PunctiformSpace Unit := propLogic0 (TopologyByExample.PunctiformSpace Unit) (Subsingleton Unit) fact2 h75
  exact h74

private theorem fact40 : TopologyByExample.LocalHomotopy.WeakLocalContractible (Unit) := by
  have h78 : (ContractibleSpace Unit) → (TopologyByExample.LocalHomotopy.WeakLocalContractible (Unit)) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : ContractibleSpace Unit := h1
    exact («conditional_rule.contractible-implies-weakly-locally-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalContractible (Unit))
  have h77 : TopologyByExample.LocalHomotopy.WeakLocalContractible (Unit) := propLogic2 (ContractibleSpace Unit) (TopologyByExample.LocalHomotopy.WeakLocalContractible (Unit)) fact0 h78
  exact h77

private theorem fact41 : TopologyByExample.LocalHomotopy.SemiContractible (Unit) := by
  have h79 : (TopologyByExample.LocalHomotopy.WeakLocalContractible (Unit)) → (TopologyByExample.LocalHomotopy.SemiContractible (Unit)) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    exact («conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.SemiContractible (Unit))
  have h76 : TopologyByExample.LocalHomotopy.SemiContractible (Unit) := propLogic0 (TopologyByExample.LocalHomotopy.SemiContractible (Unit)) (TopologyByExample.LocalHomotopy.WeakLocalContractible (Unit)) fact40 h79
  exact h76

private theorem fact42 : TopologyByExample.LocalHomotopy.WeakLocalSimple (Unit) := by
  have h81 : (SimplyConnectedSpace Unit) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (Unit)) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : SimplyConnectedSpace Unit := h1
    exact («conditional_rule.simply-connected-implies-weakly-locally-simply-connected» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalSimple (Unit))
  have h80 : TopologyByExample.LocalHomotopy.WeakLocalSimple (Unit) := propLogic2 (SimplyConnectedSpace Unit) (TopologyByExample.LocalHomotopy.WeakLocalSimple (Unit)) fact17 h81
  exact h80

private theorem fact43 : TopologyByExample.CoverGames.Wins .point .one .sequence Unit := by
  have h83 : (Subsingleton Unit) → (TopologyByExample.CoverGames.Wins .point .one .sequence Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.rothberger.True» (X := X) : TopologyByExample.CoverGames.Wins .point .one .sequence Unit)
  have h82 : TopologyByExample.CoverGames.Wins .point .one .sequence Unit := propLogic0 (TopologyByExample.CoverGames.Wins .point .one .sequence Unit) (Subsingleton Unit) fact2 h83
  exact h82

private theorem fact44 : TopologyByExample.SequentiallyDiscreteSpace Unit := by
  have h85 : (Subsingleton Unit) → (TopologyByExample.SequentiallyDiscreteSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.sequentially-discrete.True» (X := X) : TopologyByExample.SequentiallyDiscreteSpace Unit)
  have h84 : TopologyByExample.SequentiallyDiscreteSpace Unit := propLogic0 (TopologyByExample.SequentiallyDiscreteSpace Unit) (Subsingleton Unit) fact2 h85
  exact h84

private theorem fact45 : CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit := by
  have h87 : (Subsingleton Unit) → (CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.stone-space.True» (X := X) : CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit)
  have h86 : CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit := propLogic0 (CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit) (Subsingleton Unit) fact2 h87
  exact h86

private theorem fact46 : CompactSpace Unit ∧ T2Space Unit ∧ ExtremallyDisconnected Unit := by
  have h89 : (Subsingleton Unit) → (CompactSpace Unit ∧ T2Space Unit ∧ ExtremallyDisconnected Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.stonean.True» (X := X) : CompactSpace Unit ∧ T2Space Unit ∧ ExtremallyDisconnected Unit)
  have h88 : CompactSpace Unit ∧ T2Space Unit ∧ ExtremallyDisconnected Unit := propLogic0 (CompactSpace Unit ∧ T2Space Unit ∧ ExtremallyDisconnected Unit) (Subsingleton Unit) fact2 h89
  exact h88

private theorem fact47 : TopologyByExample.TotallyPathDisconnectedSpace Unit := by
  have h91 : (Subsingleton Unit) → (TopologyByExample.TotallyPathDisconnectedSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.totally-path-disconnected.True» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace Unit)
  have h90 : TopologyByExample.TotallyPathDisconnectedSpace Unit := propLogic2 (Subsingleton Unit) (TopologyByExample.TotallyPathDisconnectedSpace Unit) fact2 h91
  exact h90

private theorem fact48 : TotallySeparatedSpace Unit := by
  have h93 : (Subsingleton Unit) → (TotallySeparatedSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.totally-separated.True» (X := X) : TotallySeparatedSpace Unit)
  have h92 : TotallySeparatedSpace Unit := propLogic2 (Subsingleton Unit) (TotallySeparatedSpace Unit) fact2 h93
  exact h92

private theorem fact49 : TopologyByExample.UltrametrizableSpace Unit := by
  have h95 : (Subsingleton Unit) → (TopologyByExample.UltrametrizableSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.ultrametrizable.True» (X := X) : TopologyByExample.UltrametrizableSpace Unit)
  have h94 : TopologyByExample.UltrametrizableSpace Unit := propLogic2 (Subsingleton Unit) (TopologyByExample.UltrametrizableSpace Unit) fact2 h95
  exact h94

private theorem fact50 : TopologyByExample.StronglyConnectedSpace Unit := by
  have h97 : (Subsingleton Unit) → (TopologyByExample.StronglyConnectedSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.strongly-connected.True» (X := X) : TopologyByExample.StronglyConnectedSpace Unit)
  have h96 : TopologyByExample.StronglyConnectedSpace Unit := propLogic0 (TopologyByExample.StronglyConnectedSpace Unit) (Subsingleton Unit) fact2 h97
  exact h96

private theorem fact51 : ¬(Cardinal.mk Unit = Cardinal.continuum) := by
  have h99 : (Subsingleton Unit) → (¬(Cardinal.mk Unit = Cardinal.continuum)) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.cardinality-c.False» (X := X) : ¬(Cardinal.mk Unit = Cardinal.continuum))
  have h98 : ¬(Cardinal.mk Unit = Cardinal.continuum) := propLogic4 (Cardinal.mk Unit = Cardinal.continuum) (Subsingleton Unit) fact2 h99
  exact h98

private theorem fact52 : ¬(¬ TopologyByExample.HasDispersionPoint Unit) := by
  have h101 : (¬ TopologyByExample.HasDispersionPoint Unit) → (¬(TopologyByExample.HasDispersionPoint Unit)) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    exact («conditional_rule.dispersion-free-implies-not-has-dispersion-point» (X := X) (h1 := h1) : ¬(TopologyByExample.HasDispersionPoint Unit))
  have h100 : ¬(¬ TopologyByExample.HasDispersionPoint Unit) := propLogic5 (¬ TopologyByExample.HasDispersionPoint Unit) (TopologyByExample.HasDispersionPoint Unit) fact30 h101
  exact h100

private theorem fact53 : TopologyByExample.PSpace TopologyByExample.MisraE0 := inferInstance

private theorem fact54 : T2Space TopologyByExample.MisraE0 := inferInstance

private theorem fact55 : T1Space TopologyByExample.MisraE0 := by
  have h104 : (T2Space TopologyByExample.MisraE0) → (T1Space TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : T2Space TopologyByExample.MisraE0 := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.MisraE0)
  have h103 : T1Space TopologyByExample.MisraE0 := propLogic0 (T1Space TopologyByExample.MisraE0) (T2Space TopologyByExample.MisraE0) fact54 h104
  exact h103

private theorem fact56 : TopologyByExample.AnticompactSpace TopologyByExample.MisraE0 := by
  have h105 : (TopologyByExample.PSpace TopologyByExample.MisraE0) → (T1Space TopologyByExample.MisraE0) → (TopologyByExample.AnticompactSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1 h2
    let : TopologyByExample.PSpace TopologyByExample.MisraE0 := h1
    let : T1Space TopologyByExample.MisraE0 := h2
    exact («conditional_rule.p-space-t1-implies-anticompact» (X := X) : TopologyByExample.AnticompactSpace TopologyByExample.MisraE0)
  have h102 : TopologyByExample.AnticompactSpace TopologyByExample.MisraE0 := propLogic6 (TopologyByExample.AnticompactSpace TopologyByExample.MisraE0) (TopologyByExample.PSpace TopologyByExample.MisraE0) (T1Space TopologyByExample.MisraE0) fact53 fact55 h105
  exact h102

private theorem fact57 : TopologyByExample.MetacompactSpace TopologyByExample.MisraE0 := inferInstance

private theorem fact58 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MisraE0 := by
  have h109 : (TopologyByExample.MetacompactSpace TopologyByExample.MisraE0) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TopologyByExample.MetacompactSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.metacompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MisraE0)
  have h108 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MisraE0 := propLogic0 (TopologyByExample.CountablyMetacompactSpace TopologyByExample.MisraE0) (TopologyByExample.MetacompactSpace TopologyByExample.MisraE0) fact57 h109
  exact h108

private theorem fact59 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_countablyParacompactSpace

private theorem fact60 : ¬(NormalSpace TopologyByExample.MisraE0) := by
  have h110 : (NormalSpace TopologyByExample.MisraE0) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.MisraE0) → (TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1 h2
    let : NormalSpace TopologyByExample.MisraE0 := h1
    let : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MisraE0 := h2
    exact («conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0)
  have h107 : ¬(NormalSpace TopologyByExample.MisraE0) := propLogic7 (TopologyByExample.CountablyMetacompactSpace TopologyByExample.MisraE0) (TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) (NormalSpace TopologyByExample.MisraE0) fact58 fact59 h110
  exact h107

private theorem fact61 : ¬(TopologyByExample.UltranormalSpace TopologyByExample.MisraE0) := by
  have h111 : (TopologyByExample.UltranormalSpace TopologyByExample.MisraE0) → (NormalSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TopologyByExample.UltranormalSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.ultranormal-implies-normal» (X := X) : NormalSpace TopologyByExample.MisraE0)
  have h106 : ¬(TopologyByExample.UltranormalSpace TopologyByExample.MisraE0) := propLogic8 (NormalSpace TopologyByExample.MisraE0) (TopologyByExample.UltranormalSpace TopologyByExample.MisraE0) fact60 h111
  exact h106

private theorem fact62 : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.MisraE0 := by
  have h113 : (TopologyByExample.PSpace TopologyByExample.MisraE0) → (TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TopologyByExample.PSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.p-space-implies-basically-disconnected» (X := X) : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.MisraE0)
  have h112 : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.MisraE0 := propLogic0 (TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.MisraE0) (TopologyByExample.PSpace TopologyByExample.MisraE0) fact53 h113
  exact h112

private theorem fact63 : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := inferInstance

private theorem fact64 : TotallyDisconnectedSpace TopologyByExample.MisraE0 := by
  have h116 : (TopologyByExample.ScatteredSpace TopologyByExample.MisraE0) → (T1Space TopologyByExample.MisraE0) → (TotallyDisconnectedSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := h1
    let : T1Space TopologyByExample.MisraE0 := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.MisraE0)
  have h115 : TotallyDisconnectedSpace TopologyByExample.MisraE0 := propLogic9 (TopologyByExample.ScatteredSpace TopologyByExample.MisraE0) (T1Space TopologyByExample.MisraE0) (TotallyDisconnectedSpace TopologyByExample.MisraE0) fact63 fact55 h116
  exact h115

private theorem fact65 : ¬(T25Space TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_t25Space

private theorem fact66 : ¬(TotallySeparatedSpace TopologyByExample.MisraE0) := by
  have h118 : (TotallySeparatedSpace TopologyByExample.MisraE0) → (T25Space TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TotallySeparatedSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.totally-separated-implies-urysohn» (X := X) : T25Space TopologyByExample.MisraE0)
  have h117 : ¬(TotallySeparatedSpace TopologyByExample.MisraE0) := propLogic10 (TotallySeparatedSpace TopologyByExample.MisraE0) (T25Space TopologyByExample.MisraE0) fact65 h118
  exact h117

private theorem fact67 : ¬(TopologyByExample.ConnectedQuasicomponents TopologyByExample.MisraE0) := by
  have h119 : (TotallyDisconnectedSpace TopologyByExample.MisraE0) → (TopologyByExample.ConnectedQuasicomponents TopologyByExample.MisraE0) → (TotallySeparatedSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1 h2
    let : TotallyDisconnectedSpace TopologyByExample.MisraE0 := h1
    let : TopologyByExample.ConnectedQuasicomponents TopologyByExample.MisraE0 := h2
    exact («conditional_rule.totally-disconnected-connected-quasicomponents-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.MisraE0)
  have h114 : ¬(TopologyByExample.ConnectedQuasicomponents TopologyByExample.MisraE0) := propLogic11 (TopologyByExample.ConnectedQuasicomponents TopologyByExample.MisraE0) (TotallyDisconnectedSpace TopologyByExample.MisraE0) (TotallySeparatedSpace TopologyByExample.MisraE0) fact64 fact66 h119
  exact h114

private theorem fact68 : TopologyByExample.ClosedRetracts TopologyByExample.MisraE0 := by
  have h121 : (T2Space TopologyByExample.MisraE0) → (TopologyByExample.ClosedRetracts TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : T2Space TopologyByExample.MisraE0 := h1
    exact («conditional_rule.t2-implies-closed-retracts» (X := X) : TopologyByExample.ClosedRetracts TopologyByExample.MisraE0)
  have h120 : TopologyByExample.ClosedRetracts TopologyByExample.MisraE0 := propLogic0 (TopologyByExample.ClosedRetracts TopologyByExample.MisraE0) (T2Space TopologyByExample.MisraE0) fact54 h121
  exact h120

private theorem fact69 : T0Space TopologyByExample.MisraE0 := by
  have h125 : (TopologyByExample.ScatteredSpace TopologyByExample.MisraE0) → (T0Space TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space TopologyByExample.MisraE0)
  have h124 : T0Space TopologyByExample.MisraE0 := propLogic2 (TopologyByExample.ScatteredSpace TopologyByExample.MisraE0) (T0Space TopologyByExample.MisraE0) fact63 h125
  exact h124

private theorem fact70 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MisraE0) := by
  have h127 : (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MisraE0) → (T25Space TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space TopologyByExample.MisraE0)
  have h126 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MisraE0) := propLogic10 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MisraE0) (T25Space TopologyByExample.MisraE0) fact65 h127
  exact h126

private theorem fact71 : ¬(CompletelyRegularSpace TopologyByExample.MisraE0) := by
  have h128 : (CompletelyRegularSpace TopologyByExample.MisraE0) → (T0Space TopologyByExample.MisraE0) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1 h2
    let : CompletelyRegularSpace TopologyByExample.MisraE0 := h1
    let : T0Space TopologyByExample.MisraE0 := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MisraE0)
  have h123 : ¬(CompletelyRegularSpace TopologyByExample.MisraE0) := propLogic12 (CompletelyRegularSpace TopologyByExample.MisraE0) (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MisraE0) (T0Space TopologyByExample.MisraE0) fact69 fact70 h128
  exact h123

private theorem fact72 : ¬(CompletelyRegularSpace TopologyByExample.MisraE0 ∧ T2Space TopologyByExample.MisraE0) := by
  have h129 : (CompletelyRegularSpace TopologyByExample.MisraE0 ∧ T2Space TopologyByExample.MisraE0) → (CompletelyRegularSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    exact («conditional_rule.tychonoff-implies-completely-regular» (X := X) (h1 := h1) : CompletelyRegularSpace TopologyByExample.MisraE0)
  have h122 : ¬(CompletelyRegularSpace TopologyByExample.MisraE0 ∧ T2Space TopologyByExample.MisraE0) := propLogic8 (CompletelyRegularSpace TopologyByExample.MisraE0) (CompletelyRegularSpace TopologyByExample.MisraE0 ∧ T2Space TopologyByExample.MisraE0) fact71 h129
  exact h122

private theorem fact73 : TopologyByExample.CountableSetsClosed TopologyByExample.MisraE0 := by
  have h131 : (T1Space TopologyByExample.MisraE0) → (TopologyByExample.PSpace TopologyByExample.MisraE0) → (TopologyByExample.CountableSetsClosed TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1 h2
    let : T1Space TopologyByExample.MisraE0 := h1
    let : TopologyByExample.PSpace TopologyByExample.MisraE0 := h2
    exact («conditional_rule.t1-p-space-implies-countable-sets-closed» (X := X) : TopologyByExample.CountableSetsClosed TopologyByExample.MisraE0)
  have h130 : TopologyByExample.CountableSetsClosed TopologyByExample.MisraE0 := propLogic13 (TopologyByExample.CountableSetsClosed TopologyByExample.MisraE0) (TopologyByExample.PSpace TopologyByExample.MisraE0) (T1Space TopologyByExample.MisraE0) fact55 fact53 h131
  exact h130

private theorem fact74 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MisraE0) := by
  have h135 : (TopologyByExample.FullyT4Space TopologyByExample.MisraE0) → (TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TopologyByExample.FullyT4Space TopologyByExample.MisraE0 := h1
    exact («conditional_rule.fully-t4-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0)
  have h134 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MisraE0) := propLogic8 (TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) (TopologyByExample.FullyT4Space TopologyByExample.MisraE0) fact59 h135
  exact h134

private theorem fact75 : ¬(DiscreteTopology TopologyByExample.MisraE0) := by
  have h136 : (DiscreteTopology TopologyByExample.MisraE0) → (TopologyByExample.FullyT4Space TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : DiscreteTopology TopologyByExample.MisraE0 := h1
    exact («conditional_rule.discrete-implies-fully-t4» (X := X) : TopologyByExample.FullyT4Space TopologyByExample.MisraE0)
  have h133 : ¬(DiscreteTopology TopologyByExample.MisraE0) := propLogic10 (DiscreteTopology TopologyByExample.MisraE0) (TopologyByExample.FullyT4Space TopologyByExample.MisraE0) fact74 h136
  exact h133

private theorem fact76 : ¬(ZeroDimensionalSpace TopologyByExample.MisraE0) := by
  have h139 : (ZeroDimensionalSpace TopologyByExample.MisraE0) → (T0Space TopologyByExample.MisraE0) → (TotallySeparatedSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.MisraE0 := h1
    let : T0Space TopologyByExample.MisraE0 := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.MisraE0)
  have h138 : ¬(ZeroDimensionalSpace TopologyByExample.MisraE0) := propLogic7 (T0Space TopologyByExample.MisraE0) (TotallySeparatedSpace TopologyByExample.MisraE0) (ZeroDimensionalSpace TopologyByExample.MisraE0) fact69 fact66 h139
  exact h138

private theorem fact77 : ¬(TopologyByExample.AlmostDiscreteSpace TopologyByExample.MisraE0) := by
  have h140 : (TopologyByExample.AlmostDiscreteSpace TopologyByExample.MisraE0) → (T1Space TopologyByExample.MisraE0) → (ZeroDimensionalSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1 h2
    let : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MisraE0 := h1
    let : T1Space TopologyByExample.MisraE0 := h2
    exact («conditional_rule.almost-discrete-t1-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.MisraE0)
  have h137 : ¬(TopologyByExample.AlmostDiscreteSpace TopologyByExample.MisraE0) := propLogic14 (TopologyByExample.AlmostDiscreteSpace TopologyByExample.MisraE0) (T1Space TopologyByExample.MisraE0) (ZeroDimensionalSpace TopologyByExample.MisraE0) fact55 fact76 h140
  exact h137

private theorem fact78 : ¬(TopologyByExample.DoorSpace TopologyByExample.MisraE0) := by
  have h141 : (TopologyByExample.DoorSpace TopologyByExample.MisraE0) → (T2Space TopologyByExample.MisraE0) → (¬(DiscreteTopology TopologyByExample.MisraE0)) → (TopologyByExample.AlmostDiscreteSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1 h2 h3
    let : TopologyByExample.DoorSpace TopologyByExample.MisraE0 := h1
    let : T2Space TopologyByExample.MisraE0 := h2
    exact («conditional_rule.door-t2-not-discrete-implies-almost-discrete» (X := X) (h3 := h3) : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MisraE0)
  have h132 : ¬(TopologyByExample.DoorSpace TopologyByExample.MisraE0) := propLogic15 (TopologyByExample.AlmostDiscreteSpace TopologyByExample.MisraE0) (DiscreteTopology TopologyByExample.MisraE0) (TopologyByExample.DoorSpace TopologyByExample.MisraE0) (T2Space TopologyByExample.MisraE0) fact54 fact75 fact77 h141
  exact h132

private theorem fact79 : TopologyByExample.KCSquare TopologyByExample.MisraE0 := by
  have h143 : (T2Space TopologyByExample.MisraE0) → (TopologyByExample.KCSquare TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : T2Space TopologyByExample.MisraE0 := h1
    exact («conditional_rule.t2-implies-kc-square» (X := X) : TopologyByExample.KCSquare TopologyByExample.MisraE0)
  have h142 : TopologyByExample.KCSquare TopologyByExample.MisraE0 := propLogic0 (TopologyByExample.KCSquare TopologyByExample.MisraE0) (T2Space TopologyByExample.MisraE0) fact54 h143
  exact h142

private theorem fact80 : ¬(TopologyByExample.ShrinkingSpace TopologyByExample.MisraE0) := by
  have h145 : (TopologyByExample.ShrinkingSpace TopologyByExample.MisraE0) → (NormalSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TopologyByExample.ShrinkingSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.shrinking-implies-normal» (X := X) : NormalSpace TopologyByExample.MisraE0)
  have h144 : ¬(TopologyByExample.ShrinkingSpace TopologyByExample.MisraE0) := propLogic8 (NormalSpace TopologyByExample.MisraE0) (TopologyByExample.ShrinkingSpace TopologyByExample.MisraE0) fact60 h145
  exact h144

private theorem fact81 : TopologyByExample.PunctiformSpace TopologyByExample.MisraE0 := by
  have h147 : (TotallyDisconnectedSpace TopologyByExample.MisraE0) → (TopologyByExample.PunctiformSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.totally-disconnected-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace TopologyByExample.MisraE0)
  have h146 : TopologyByExample.PunctiformSpace TopologyByExample.MisraE0 := propLogic0 (TopologyByExample.PunctiformSpace TopologyByExample.MisraE0) (TotallyDisconnectedSpace TopologyByExample.MisraE0) fact64 h147
  exact h146

private theorem fact82 : ¬(RegularSpace TopologyByExample.MisraE0) := by
  have h150 : (T0Space TopologyByExample.MisraE0) → (RegularSpace TopologyByExample.MisraE0) → (T25Space TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1 h2
    let : T0Space TopologyByExample.MisraE0 := h1
    let : RegularSpace TopologyByExample.MisraE0 := h2
    exact («conditional_rule.t0-regular-implies-urysohn» (X := X) : T25Space TopologyByExample.MisraE0)
  have h149 : ¬(RegularSpace TopologyByExample.MisraE0) := propLogic11 (RegularSpace TopologyByExample.MisraE0) (T0Space TopologyByExample.MisraE0) (T25Space TopologyByExample.MisraE0) fact69 fact65 h150
  exact h149

private theorem fact83 : ¬(RegularSpace TopologyByExample.MisraE0 ∧ T2Space TopologyByExample.MisraE0) := by
  have h151 : (RegularSpace TopologyByExample.MisraE0 ∧ T2Space TopologyByExample.MisraE0) → (RegularSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    exact («conditional_rule.regular-hausdorff-implies-regular» (X := X) (h1 := h1) : RegularSpace TopologyByExample.MisraE0)
  have h148 : ¬(RegularSpace TopologyByExample.MisraE0 ∧ T2Space TopologyByExample.MisraE0) := propLogic8 (RegularSpace TopologyByExample.MisraE0) (RegularSpace TopologyByExample.MisraE0 ∧ T2Space TopologyByExample.MisraE0) fact82 h151
  exact h148

private theorem fact84 : TopologyByExample.SemiHausdorffSpace TopologyByExample.MisraE0 := by
  have h153 : (T2Space TopologyByExample.MisraE0) → (TopologyByExample.SemiHausdorffSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : T2Space TopologyByExample.MisraE0 := h1
    exact («conditional_rule.t2-implies-semi-hausdorff» (X := X) : TopologyByExample.SemiHausdorffSpace TopologyByExample.MisraE0)
  have h152 : TopologyByExample.SemiHausdorffSpace TopologyByExample.MisraE0 := propLogic0 (TopologyByExample.SemiHausdorffSpace TopologyByExample.MisraE0) (T2Space TopologyByExample.MisraE0) fact54 h153
  exact h152

private theorem fact85 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MisraE0 := by
  have h155 : (TopologyByExample.PSpace TopologyByExample.MisraE0) → (T1Space TopologyByExample.MisraE0) → (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1 h2
    let : TopologyByExample.PSpace TopologyByExample.MisraE0 := h1
    let : T1Space TopologyByExample.MisraE0 := h2
    exact («conditional_rule.p-space-sequentially-discrete» (X := X) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MisraE0)
  have h154 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MisraE0 := propLogic1 (TopologyByExample.PSpace TopologyByExample.MisraE0) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MisraE0) (T1Space TopologyByExample.MisraE0) fact53 fact55 h155
  exact h154

private theorem fact86 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.MisraE0) := by
  have h158 : (TopologyByExample.ScatteredSpace TopologyByExample.MisraE0) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.MisraE0) → (DiscreteTopology TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.MisraE0 := h2
    exact («conditional_rule.scattered-open-orbits-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.MisraE0)
  have h157 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.MisraE0) := propLogic16 (DiscreteTopology TopologyByExample.MisraE0) (TopologyByExample.OpenOrbitsSpace TopologyByExample.MisraE0) (TopologyByExample.ScatteredSpace TopologyByExample.MisraE0) fact63 fact75 h158
  exact h157

private theorem fact87 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.MisraE0) := by
  have h159 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.MisraE0) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.MisraE0)
  have h156 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.MisraE0) := propLogic8 (TopologyByExample.OpenOrbitsSpace TopologyByExample.MisraE0) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.MisraE0) fact86 h159
  exact h156

private theorem fact88 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MisraE0 := by
  have h161 : (TotallyDisconnectedSpace TopologyByExample.MisraE0) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MisraE0)
  have h160 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MisraE0 := propLogic2 (TotallyDisconnectedSpace TopologyByExample.MisraE0) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MisraE0) fact64 h161
  exact h160

private theorem fact89 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MisraE0) := by
  have h163 : (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MisraE0) → (NormalSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.weakly-infinite-dimensional-implies-normal» (X := X) : NormalSpace TopologyByExample.MisraE0)
  have h162 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MisraE0) := propLogic8 (NormalSpace TopologyByExample.MisraE0) (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MisraE0) fact60 h163
  exact h162

private theorem fact90 : TopologyByExample.KCSpace TopologyByExample.MisraE0 := by
  have h166 : (T2Space TopologyByExample.MisraE0) → (TopologyByExample.KCSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : T2Space TopologyByExample.MisraE0 := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace TopologyByExample.MisraE0)
  have h165 : TopologyByExample.KCSpace TopologyByExample.MisraE0 := propLogic0 (TopologyByExample.KCSpace TopologyByExample.MisraE0) (T2Space TopologyByExample.MisraE0) fact54 h166
  exact h165

private theorem fact91 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MisraE0 := by
  have h167 : (TopologyByExample.KCSpace TopologyByExample.MisraE0) → (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TopologyByExample.KCSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.kc-implies-unique-sequential-limits» (X := X) : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MisraE0)
  have h164 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MisraE0 := propLogic2 (TopologyByExample.KCSpace TopologyByExample.MisraE0) (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MisraE0) fact90 h167
  exact h164

private theorem fact92 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.MisraE0) := by
  have h170 : (TopologyByExample.HomogeneousSpace TopologyByExample.MisraE0) → (TopologyByExample.ScatteredSpace TopologyByExample.MisraE0) → (DiscreteTopology TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.MisraE0 := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := h2
    exact («conditional_rule.homogeneous-scattered-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.MisraE0)
  have h169 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.MisraE0) := propLogic17 (DiscreteTopology TopologyByExample.MisraE0) (TopologyByExample.HomogeneousSpace TopologyByExample.MisraE0) (TopologyByExample.ScatteredSpace TopologyByExample.MisraE0) fact63 fact75 h170
  exact h169

private theorem fact93 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MisraE0) := by
  have h171 : (TopologyByExample.BihomogeneousSpace TopologyByExample.MisraE0) → (TopologyByExample.HomogeneousSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.MisraE0)
  have h168 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MisraE0) := propLogic10 (TopologyByExample.BihomogeneousSpace TopologyByExample.MisraE0) (TopologyByExample.HomogeneousSpace TopologyByExample.MisraE0) fact92 h171
  exact h168

private theorem fact94 : ¬(TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MisraE0) := by
  have h173 : (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MisraE0) → (NormalSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.collectionwise-normal-implies-normal» (X := X) : NormalSpace TopologyByExample.MisraE0)
  have h172 : ¬(TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MisraE0) := propLogic10 (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MisraE0) (NormalSpace TopologyByExample.MisraE0) fact60 h173
  exact h172

private theorem fact95 : R1Space TopologyByExample.MisraE0 := by
  have h175 : (T2Space TopologyByExample.MisraE0) → (R1Space TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : T2Space TopologyByExample.MisraE0 := h1
    exact («conditional_rule.t2-implies-r1» (X := X) : R1Space TopologyByExample.MisraE0)
  have h174 : R1Space TopologyByExample.MisraE0 := propLogic0 (R1Space TopologyByExample.MisraE0) (T2Space TopologyByExample.MisraE0) fact54 h175
  exact h174

private theorem fact96 : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.MisraE0 := by
  have h177 : (T2Space TopologyByExample.MisraE0) → (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : T2Space TopologyByExample.MisraE0 := h1
    exact («conditional_rule.t2-implies-k1-hausdorff» (X := X) : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.MisraE0)
  have h176 : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.MisraE0 := propLogic0 (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.MisraE0) (T2Space TopologyByExample.MisraE0) fact54 h177
  exact h176

private theorem fact97 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MisraE0) := by
  have h179 : (T1Space TopologyByExample.MisraE0) → (TopologyByExample.PSpace TopologyByExample.MisraE0) → (TopologyByExample.CountablyTightSpace TopologyByExample.MisraE0) → (DiscreteTopology TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1 h2 h3
    let : T1Space TopologyByExample.MisraE0 := h1
    let : TopologyByExample.PSpace TopologyByExample.MisraE0 := h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.MisraE0 := h3
    exact («conditional_rule.countable-tightness-t1-p-space-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.MisraE0)
  have h178 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MisraE0) := propLogic18 (TopologyByExample.CountablyTightSpace TopologyByExample.MisraE0) (DiscreteTopology TopologyByExample.MisraE0) (TopologyByExample.PSpace TopologyByExample.MisraE0) (T1Space TopologyByExample.MisraE0) fact55 fact53 fact75 h179
  exact h178

private theorem fact98 : ¬(FirstCountableTopology TopologyByExample.MisraE0) := by
  have h182 : (TopologyByExample.PSpace TopologyByExample.MisraE0) → (FirstCountableTopology TopologyByExample.MisraE0) → (T1Space TopologyByExample.MisraE0) → (DiscreteTopology TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1 h2 h3
    let : TopologyByExample.PSpace TopologyByExample.MisraE0 := h1
    let : FirstCountableTopology TopologyByExample.MisraE0 := h2
    let : T1Space TopologyByExample.MisraE0 := h3
    exact («conditional_rule.p-space-first-countable-discrete» (X := X) : DiscreteTopology TopologyByExample.MisraE0)
  have h181 : ¬(FirstCountableTopology TopologyByExample.MisraE0) := propLogic19 (DiscreteTopology TopologyByExample.MisraE0) (FirstCountableTopology TopologyByExample.MisraE0) (TopologyByExample.PSpace TopologyByExample.MisraE0) (T1Space TopologyByExample.MisraE0) fact53 fact55 fact75 h182
  exact h181

private theorem fact99 : ¬(TopologyByExample.Develop.Developable TopologyByExample.MisraE0) := by
  have h183 : (TopologyByExample.Develop.Developable TopologyByExample.MisraE0) → (FirstCountableTopology TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TopologyByExample.Develop.Developable TopologyByExample.MisraE0 := h1
    exact («conditional_rule.developable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.MisraE0)
  have h180 : ¬(TopologyByExample.Develop.Developable TopologyByExample.MisraE0) := propLogic10 (TopologyByExample.Develop.Developable TopologyByExample.MisraE0) (FirstCountableTopology TopologyByExample.MisraE0) fact98 h183
  exact h180

private theorem fact100 : ¬(CompactlyCoherentSpace TopologyByExample.MisraE0) := by
  have h186 : (CompactlyCoherentSpace TopologyByExample.MisraE0) → (TopologyByExample.AnticompactSpace TopologyByExample.MisraE0) → (T1Space TopologyByExample.MisraE0) → (DiscreteTopology TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1 h2 h3
    let : CompactlyCoherentSpace TopologyByExample.MisraE0 := h1
    let : TopologyByExample.AnticompactSpace TopologyByExample.MisraE0 := h2
    let : T1Space TopologyByExample.MisraE0 := h3
    exact («conditional_rule.k1-space-anticompact-t1-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.MisraE0)
  have h185 : ¬(CompactlyCoherentSpace TopologyByExample.MisraE0) := propLogic20 (TopologyByExample.AnticompactSpace TopologyByExample.MisraE0) (DiscreteTopology TopologyByExample.MisraE0) (CompactlyCoherentSpace TopologyByExample.MisraE0) (T1Space TopologyByExample.MisraE0) fact56 fact55 fact75 h186
  exact h185

private theorem fact101 : ¬(CompactlyGeneratedSpace TopologyByExample.MisraE0) := by
  have h187 : (CompactlyGeneratedSpace TopologyByExample.MisraE0) → (CompactlyCoherentSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : CompactlyGeneratedSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.k2-space-implies-k1-space» (X := X) : CompactlyCoherentSpace TopologyByExample.MisraE0)
  have h184 : ¬(CompactlyGeneratedSpace TopologyByExample.MisraE0) := propLogic8 (CompactlyCoherentSpace TopologyByExample.MisraE0) (CompactlyGeneratedSpace TopologyByExample.MisraE0) fact100 h187
  exact h184

private theorem fact102 : ¬(TopologyByExample.ProximalSpace TopologyByExample.MisraE0) := by
  have h189 : (TopologyByExample.ProximalSpace TopologyByExample.MisraE0) → (CompletelyRegularSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TopologyByExample.ProximalSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.proximal-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.MisraE0)
  have h188 : ¬(TopologyByExample.ProximalSpace TopologyByExample.MisraE0) := propLogic8 (CompletelyRegularSpace TopologyByExample.MisraE0) (TopologyByExample.ProximalSpace TopologyByExample.MisraE0) fact71 h189
  exact h188

private theorem fact103 : ¬(TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.MisraE0) := by
  have h191 : (TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.MisraE0) → (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MisraE0) := by
    clear * -
    let X : Type _ := TopologyByExample.MisraE0
    intro h1
    let : TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.MisraE0 := h1
    exact («conditional_rule.strongly-collectionwise-normal-implies-collectionwise-normal» (X := X) : TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MisraE0)
  have h190 : ¬(TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.MisraE0) := propLogic8 (TopologyByExample.CollectionwiseNormalSpace TopologyByExample.MisraE0) (TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.MisraE0) fact94 h191
  exact h190

private theorem fact104 : TopologyByExample.CountableSetsClosed (TopologyByExample.CocountableTopology ℝ) := by
  have h192 : TopologyByExample.CountableSetsClosed (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.countableSetsClosed))
  exact h192

private theorem fact105 : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.CocountableTopology ℝ)) := by
  have h194 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h194
  have h193 : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.CocountableTopology ℝ)) := (by
    let X := ℝ
    let h_uncountable := h194
    exact (TopologyByExample.FamilyMainClosures.cocountable_not_hasCountableDispersionSet))
  exact h193

private theorem fact106 : T1Space (TopologyByExample.CocountableTopology ℝ) := by
  have h196 : T1Space (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
  exact h196

private theorem fact107 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace

private theorem fact108 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.CocountableTopology ℝ)) := by
  have h197 : (T1Space (TopologyByExample.CocountableTopology ℝ)) → (TopologyByExample.ScatteredSpace (TopologyByExample.CocountableTopology ℝ)) → (TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1 h2
    let : T1Space (TopologyByExample.CocountableTopology ℝ) := h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.CocountableTopology ℝ) := h2
    exact («conditional_rule.t1-scattered-implies-sober» (X := X) : TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ))
  have h195 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.CocountableTopology ℝ)) := propLogic21 (TopologyByExample.ScatteredSpace (TopologyByExample.CocountableTopology ℝ)) (TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) (T1Space (TopologyByExample.CocountableTopology ℝ)) fact106 fact107 h197
  exact h195

private theorem fact109 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) := by
  have h199 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
  exact h199

private theorem fact110 : TopologyByExample.KCSquare (TopologyByExample.CocountableTopology ℝ) := by
  have h200 : (T1Space (TopologyByExample.CocountableTopology ℝ)) → (TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ)) → (TopologyByExample.KCSquare (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1 h2
    let : T1Space (TopologyByExample.CocountableTopology ℝ) := h1
    let : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) := h2
    exact («conditional_rule.anticompact-t1-implies-kc-square» (X := X) : TopologyByExample.KCSquare (TopologyByExample.CocountableTopology ℝ))
  have h198 : TopologyByExample.KCSquare (TopologyByExample.CocountableTopology ℝ) := propLogic22 (TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ)) (TopologyByExample.KCSquare (TopologyByExample.CocountableTopology ℝ)) (T1Space (TopologyByExample.CocountableTopology ℝ)) fact106 fact109 h200
  exact h198

private theorem fact111 : T0Space (TopologyByExample.CocountableTopology ℝ) := by
  have h204 : (T1Space (TopologyByExample.CocountableTopology ℝ)) → (T0Space (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1
    let : T1Space (TopologyByExample.CocountableTopology ℝ) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.CocountableTopology ℝ))
  have h203 : T0Space (TopologyByExample.CocountableTopology ℝ) := propLogic0 (T0Space (TopologyByExample.CocountableTopology ℝ)) (T1Space (TopologyByExample.CocountableTopology ℝ)) fact106 h204
  exact h203

private theorem fact112 : ¬(QuasiSober (TopologyByExample.CocountableTopology ℝ)) := by
  have h205 : (QuasiSober (TopologyByExample.CocountableTopology ℝ)) → (T0Space (TopologyByExample.CocountableTopology ℝ)) → (TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1 h2
    let : QuasiSober (TopologyByExample.CocountableTopology ℝ) := h1
    let : T0Space (TopologyByExample.CocountableTopology ℝ) := h2
    exact («conditional_rule.quasi-sober-t0-implies-sober» (X := X) : TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ))
  have h202 : ¬(QuasiSober (TopologyByExample.CocountableTopology ℝ)) := propLogic12 (QuasiSober (TopologyByExample.CocountableTopology ℝ)) (TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) (T0Space (TopologyByExample.CocountableTopology ℝ)) fact111 fact107 h205
  exact h202

private theorem fact113 : ¬(TopologyByExample.LocallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) := by
  have h206 : (TopologyByExample.LocallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) → (QuasiSober (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1
    let : TopologyByExample.LocallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ) := h1
    exact («conditional_rule.locally-hausdorff-implies-quasi-sober» (X := X) : QuasiSober (TopologyByExample.CocountableTopology ℝ))
  have h201 : ¬(TopologyByExample.LocallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) := propLogic10 (TopologyByExample.LocallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) (QuasiSober (TopologyByExample.CocountableTopology ℝ)) fact112 h206
  exact h201

private theorem fact114 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) := by
  have h210 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h210
  have h209 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) := (by
    let X := ℝ
    let h_uncountable := h210
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
  exact h209

private theorem fact115 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) := by
  have h211 : (Subsingleton (TopologyByExample.CocountableTopology ℝ)) → (TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1
    let : Subsingleton (TopologyByExample.CocountableTopology ℝ) := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.separable.True» (X := X) : TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ))
  have h208 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) := propLogic8 (TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) (Subsingleton (TopologyByExample.CocountableTopology ℝ)) fact114 h211
  exact h208

private theorem fact116 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) := by
  have h213 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h213
  have h212 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h213
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
  exact h212

private theorem fact117 : ¬(TopologyByExample.SemiHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) := by
  have h214 : (TopologyByExample.SemiHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) → (¬(Subsingleton (TopologyByExample.CocountableTopology ℝ))) → (¬(PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1 h2
    let : TopologyByExample.SemiHausdorffSpace (TopologyByExample.CocountableTopology ℝ) := h1
    exact («conditional_rule.semi-hausdorff-not-subsingleton-implies-not-hyperconnected» (X := X) (h2 := h2) : ¬(PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ)))
  have h207 : ¬(TopologyByExample.SemiHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) := propLogic23 (PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ)) (TopologyByExample.SemiHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) (Subsingleton (TopologyByExample.CocountableTopology ℝ)) fact115 fact116 h214
  exact h207

private theorem fact118 : ¬(TopologyByExample.ClosedRetracts (TopologyByExample.CocountableTopology ℝ)) := by
  have h216 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h216
  have h215 : ¬(TopologyByExample.ClosedRetracts (TopologyByExample.CocountableTopology ℝ)) := (by
    let X := ℝ
    let h_uncountable := h216
    exact (TopologyByExample.CocountableTopology.not_closedRetracts))
  exact h215

private theorem fact119 : TopologyByExample.StronglyKCSpace (TopologyByExample.CocountableTopology ℝ) := by
  have h218 : (TopologyByExample.CountableSetsClosed (TopologyByExample.CocountableTopology ℝ)) → (TopologyByExample.StronglyKCSpace (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1
    let : TopologyByExample.CountableSetsClosed (TopologyByExample.CocountableTopology ℝ) := h1
    exact («conditional_rule.countable-sets-closed-implies-strongly-kc» (X := X) : TopologyByExample.StronglyKCSpace (TopologyByExample.CocountableTopology ℝ))
  have h217 : TopologyByExample.StronglyKCSpace (TopologyByExample.CocountableTopology ℝ) := propLogic2 (TopologyByExample.CountableSetsClosed (TopologyByExample.CocountableTopology ℝ)) (TopologyByExample.StronglyKCSpace (TopologyByExample.CocountableTopology ℝ)) fact104 h218
  exact h217

private theorem fact120 : TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ) := by
  have h221 : (TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ)) → (T1Space (TopologyByExample.CocountableTopology ℝ)) → (TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1 h2
    let : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) := h1
    let : T1Space (TopologyByExample.CocountableTopology ℝ) := h2
    exact («conditional_rule.anticompact-t1-implies-kc-space» (X := X) : TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ))
  have h220 : TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ) := propLogic1 (TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ)) (TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ)) (T1Space (TopologyByExample.CocountableTopology ℝ)) fact109 fact106 h221
  exact h220

private theorem fact121 : TopologyByExample.WeakHausdorffSpace (TopologyByExample.CocountableTopology ℝ) := by
  have h222 : (TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ)) → (TopologyByExample.WeakHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1
    let : TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ) := h1
    exact («conditional_rule.kc-space-implies-weak-hausdorff» (X := X) : TopologyByExample.WeakHausdorffSpace (TopologyByExample.CocountableTopology ℝ))
  have h219 : TopologyByExample.WeakHausdorffSpace (TopologyByExample.CocountableTopology ℝ) := propLogic2 (TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ)) (TopologyByExample.WeakHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) fact120 h222
  exact h219

private theorem fact122 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup

private theorem fact123 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) := by
  have h224 : (TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ)) → (T1Space (TopologyByExample.CocountableTopology ℝ)) → (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1 h2
    let : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) := h1
    let : T1Space (TopologyByExample.CocountableTopology ℝ) := h2
    exact («conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := X) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ))
  have h223 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) := propLogic1 (TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ)) (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ)) (T1Space (TopologyByExample.CocountableTopology ℝ)) fact109 fact106 h224
  exact h223

private theorem fact124 : TopologyByExample.PSpace (TopologyByExample.CocountableTopology ℝ) := by
  have h227 : TopologyByExample.PSpace (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    exact (TopologyByExample.SampleTrivialResolutions.cocountableTopology_pSpace))
  exact h227

private theorem fact125 : ¬(TopologyByExample.CountableDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) := by
  have h230 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h230
  have h229 : ¬(TopologyByExample.CountableDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) := (by
    let X := ℝ
    let h_uncountable := h230
    exact (TopologyByExample.CocountableTopology.not_countableDimensional))
  exact h229

private theorem fact126 : ¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) := by
  have h231 : (ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) → (TopologyByExample.CountableDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1
    let : ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ) := h1
    exact («conditional_rule.zero-dimensional-implies-countable-dimensional» (X := X) : TopologyByExample.CountableDimensionalSpace (TopologyByExample.CocountableTopology ℝ))
  have h228 : ¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) := propLogic8 (TopologyByExample.CountableDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) (ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) fact125 h231
  exact h228

private theorem fact127 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ)) := by
  have h232 : (TopologyByExample.PSpace (TopologyByExample.CocountableTopology ℝ)) → (RegularSpace (TopologyByExample.CocountableTopology ℝ)) → (ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1 h2
    let : TopologyByExample.PSpace (TopologyByExample.CocountableTopology ℝ) := h1
    let : RegularSpace (TopologyByExample.CocountableTopology ℝ) := h2
    exact («conditional_rule.p-space-regular-zero-dimensional» (X := X) : ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ))
  have h226 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ)) := propLogic24 (TopologyByExample.PSpace (TopologyByExample.CocountableTopology ℝ)) (RegularSpace (TopologyByExample.CocountableTopology ℝ)) (ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) fact124 fact126 h232
  exact h226

private theorem fact128 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) := by
  have h233 : (CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) → (RegularSpace (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1
    let : CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (TopologyByExample.CocountableTopology ℝ))
  have h225 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) := propLogic10 (CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) (RegularSpace (TopologyByExample.CocountableTopology ℝ)) fact127 h233
  exact h225

private theorem fact129 : TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.HomeoGroups.cocountableReal_stronglyTwoHomogeneous

private theorem fact130 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) := by
  have h236 : (DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1
    let : DiscreteTopology (TopologyByExample.CocountableTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ))
  have h235 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) := propLogic8 (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) (DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) fact122 h236
  exact h235

private theorem fact131 : ¬(CompactlyCoherentSpace (TopologyByExample.CocountableTopology ℝ)) := by
  have h237 : (CompactlyCoherentSpace (TopologyByExample.CocountableTopology ℝ)) → (TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ)) → (T1Space (TopologyByExample.CocountableTopology ℝ)) → (DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1 h2 h3
    let : CompactlyCoherentSpace (TopologyByExample.CocountableTopology ℝ) := h1
    let : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) := h2
    let : T1Space (TopologyByExample.CocountableTopology ℝ) := h3
    exact («conditional_rule.k1-space-anticompact-t1-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.CocountableTopology ℝ))
  have h234 : ¬(CompactlyCoherentSpace (TopologyByExample.CocountableTopology ℝ)) := propLogic20 (TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ)) (DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) (CompactlyCoherentSpace (TopologyByExample.CocountableTopology ℝ)) (T1Space (TopologyByExample.CocountableTopology ℝ)) fact109 fact106 fact130 h237
  exact h234

private theorem fact132 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) := by
  have h239 : (PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1
    let : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ))
  have h238 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) := propLogic2 (PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ)) fact116 h239
  exact h238

private theorem fact133 : ExtremallyDisconnected (TopologyByExample.CocountableTopology ℝ) := by
  have h242 : (PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ)) → (ExtremallyDisconnected (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1
    let : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) := h1
    exact («conditional_rule.hyperconnected-implies-extremally-disconnected» (X := X) : ExtremallyDisconnected (TopologyByExample.CocountableTopology ℝ))
  have h241 : ExtremallyDisconnected (TopologyByExample.CocountableTopology ℝ) := propLogic0 (ExtremallyDisconnected (TopologyByExample.CocountableTopology ℝ)) (PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ)) fact116 h242
  exact h241

private theorem fact134 : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.CocountableTopology ℝ)) := by
  have h243 : (ExtremallyDisconnected (TopologyByExample.CocountableTopology ℝ)) → (TopologyByExample.SemiregularSpace (TopologyByExample.CocountableTopology ℝ)) → (ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1 h2
    let : ExtremallyDisconnected (TopologyByExample.CocountableTopology ℝ) := h1
    let : TopologyByExample.SemiregularSpace (TopologyByExample.CocountableTopology ℝ) := h2
    exact («conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ))
  have h240 : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.CocountableTopology ℝ)) := propLogic24 (ExtremallyDisconnected (TopologyByExample.CocountableTopology ℝ)) (TopologyByExample.SemiregularSpace (TopologyByExample.CocountableTopology ℝ)) (ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) fact133 fact126 h243
  exact h240

private theorem fact135 : ¬(TopologyByExample.CoverGames.SigmaRelative (TopologyByExample.CocountableTopology ℝ)) := by
  have h245 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h245
  have h244 : ¬(TopologyByExample.CoverGames.SigmaRelative (TopologyByExample.CocountableTopology ℝ)) := (by
    let X := ℝ
    let h_uncountable := h245
    exact (TopologyByExample.CoverGames.not_sigma_cocountable))
  exact h244

private theorem fact136 : TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.CocountableTopology ℝ) := by
  have h246 : TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    exact (TopologyByExample.CoverGames.cocountable))
  exact h246

private theorem fact137 : ContractibleSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_contractible

private theorem fact138 : TopologyByExample.AcyclicSpace (ℕ → ℝ) := by
  have h248 : (ContractibleSpace (ℕ → ℝ)) → (TopologyByExample.AcyclicSpace (ℕ → ℝ)) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1
    let : ContractibleSpace (ℕ → ℝ) := h1
    exact («conditional_rule.contractible-implies-acyclic» (X := X) : TopologyByExample.AcyclicSpace (ℕ → ℝ))
  have h247 : TopologyByExample.AcyclicSpace (ℕ → ℝ) := propLogic0 (TopologyByExample.AcyclicSpace (ℕ → ℝ)) (ContractibleSpace (ℕ → ℝ)) fact137 h248
  exact h247

private theorem fact139 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact

private theorem fact140 : TopologyByExample.FinitelyGeneratedHomologySpace (ℕ → ℝ) := by
  have h250 : (TopologyByExample.AcyclicSpace (ℕ → ℝ)) → (TopologyByExample.FinitelyGeneratedHomologySpace (ℕ → ℝ)) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1
    let : TopologyByExample.AcyclicSpace (ℕ → ℝ) := h1
    exact («conditional_rule.acyclic-implies-finitely-generated-homology» (X := X) : TopologyByExample.FinitelyGeneratedHomologySpace (ℕ → ℝ))
  have h249 : TopologyByExample.FinitelyGeneratedHomologySpace (ℕ → ℝ) := propLogic2 (TopologyByExample.AcyclicSpace (ℕ → ℝ)) (TopologyByExample.FinitelyGeneratedHomologySpace (ℕ → ℝ)) fact138 h250
  exact h249

private theorem fact141 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace

private theorem fact142 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence (ℕ → ℝ)) := by
  have h253 : (((TopologyByExample.CoverGames.Wins .point .fin .sequence (ℕ → ℝ)) → (CompactSpace ℝ))) := by
    clear * -
    let X : Type _ := ℝ
    exact («conditional_rule.countable-power-menger-implies-compact» (X := X) : ((TopologyByExample.CoverGames.Wins .point .fin .sequence (ℕ → ℝ)) → (CompactSpace ℝ)))
  have h252 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence (ℕ → ℝ)) := propLogic25 (CompactSpace ℝ) (TopologyByExample.CoverGames.Wins .point .fin .sequence (ℕ → ℝ)) fact141 h253
  exact h252

private theorem fact143 : ¬(TopologyByExample.CoverGames.Wins .point .fin .history (ℕ → ℝ)) := by
  have h254 : (TopologyByExample.CoverGames.Wins .point .fin .history (ℕ → ℝ)) → (TopologyByExample.CoverGames.Wins .point .fin .sequence (ℕ → ℝ)) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1
    exact («conditional_rule.strategically-menger-implies-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .sequence (ℕ → ℝ))
  have h251 : ¬(TopologyByExample.CoverGames.Wins .point .fin .history (ℕ → ℝ)) := propLogic8 (TopologyByExample.CoverGames.Wins .point .fin .sequence (ℕ → ℝ)) (TopologyByExample.CoverGames.Wins .point .fin .history (ℕ → ℝ)) fact142 h254
  exact h251

private theorem fact144 : SimplyConnectedSpace (ℕ → ℝ) := by
  have h256 : (ContractibleSpace (ℕ → ℝ)) → (SimplyConnectedSpace (ℕ → ℝ)) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1
    let : ContractibleSpace (ℕ → ℝ) := h1
    exact («conditional_rule.contractible-implies-simply-connected» (X := X) : SimplyConnectedSpace (ℕ → ℝ))
  have h255 : SimplyConnectedSpace (ℕ → ℝ) := propLogic2 (ContractibleSpace (ℕ → ℝ)) (SimplyConnectedSpace (ℕ → ℝ)) fact137 h256
  exact h255

private theorem fact145 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine

private theorem fact146 : SecondCountableTopology ℝ := by
  have h261 : (TopologyByExample.EmbeddableInRealLine ℝ) → (SecondCountableTopology ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.EmbeddableInRealLine ℝ := h1
    exact («conditional_rule.embeddable-in-real-line-implies-second-countable» (X := X) : SecondCountableTopology ℝ)
  have h260 : SecondCountableTopology ℝ := propLogic2 (TopologyByExample.EmbeddableInRealLine ℝ) (SecondCountableTopology ℝ) fact145 h261
  exact h260

private theorem fact147 : TopologicalSpace.SeparableSpace ℝ := by
  have h262 : (SecondCountableTopology ℝ) → (TopologicalSpace.SeparableSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : SecondCountableTopology ℝ := h1
    exact («conditional_rule.second-countable-implies-separable» (X := X) : TopologicalSpace.SeparableSpace ℝ)
  have h259 : TopologicalSpace.SeparableSpace ℝ := propLogic2 (SecondCountableTopology ℝ) (TopologicalSpace.SeparableSpace ℝ) fact146 h262
  exact h259

private theorem fact148 : TopologicalSpace.SeparableSpace (ℕ → ℝ) := by
  have h263 : ((TopologicalSpace.SeparableSpace (ℕ → ℝ)) ↔ (TopologicalSpace.SeparableSpace ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    exact («conditional_rule.countable-power-separable» (X := X) : (TopologicalSpace.SeparableSpace (ℕ → ℝ)) ↔ (TopologicalSpace.SeparableSpace ℝ))
  have h258 : TopologicalSpace.SeparableSpace (ℕ → ℝ) := propLogic26 (TopologicalSpace.SeparableSpace (ℕ → ℝ)) (TopologicalSpace.SeparableSpace ℝ) fact147 h263
  exact h258

private theorem fact149 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace

private theorem fact150 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) := by
  have h265 : ((TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    exact («conditional_rule.countable-power-completely-metrizable» (X := X) : (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace ℝ))
  have h264 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) := propLogic26 (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ)) (TopologicalSpace.IsCompletelyMetrizableSpace ℝ) fact149 h265
  exact h264

private theorem fact151 : TopologicalSpace.SeparableSpace (ℕ → ℝ) ∧ TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) := by
  have h266 : (TopologicalSpace.SeparableSpace (ℕ → ℝ)) → (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ)) → (TopologicalSpace.SeparableSpace (ℕ → ℝ) ∧ TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ)) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1 h2
    let : TopologicalSpace.SeparableSpace (ℕ → ℝ) := h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) := h2
    exact («conditional_rule.conditions-imply-polish» (X := X) : TopologicalSpace.SeparableSpace (ℕ → ℝ) ∧ TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ))
  have h257 : TopologicalSpace.SeparableSpace (ℕ → ℝ) ∧ TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) := propLogic22 (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ)) (TopologicalSpace.SeparableSpace (ℕ → ℝ) ∧ TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ)) (TopologicalSpace.SeparableSpace (ℕ → ℝ)) fact148 fact150 h266
  exact h257

private theorem fact152 : ¬(TopologyByExample.CoverGames.Wins .point .fin .two (ℕ → ℝ)) := by
  have h270 : (TopologyByExample.CoverGames.Wins .point .fin .two (ℕ → ℝ)) → (TopologyByExample.CoverGames.Wins .point .fin .history (ℕ → ℝ)) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1
    exact («conditional_rule.2-markov-menger-implies-strategically-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .history (ℕ → ℝ))
  have h269 : ¬(TopologyByExample.CoverGames.Wins .point .fin .two (ℕ → ℝ)) := propLogic10 (TopologyByExample.CoverGames.Wins .point .fin .two (ℕ → ℝ)) (TopologyByExample.CoverGames.Wins .point .fin .history (ℕ → ℝ)) fact143 h270
  exact h269

private theorem fact153 : ¬(TopologyByExample.CoverGames.Wins .point .fin .current (ℕ → ℝ)) := by
  have h271 : (TopologyByExample.CoverGames.Wins .point .fin .current (ℕ → ℝ)) → (TopologyByExample.CoverGames.Wins .point .fin .two (ℕ → ℝ)) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1
    exact («conditional_rule.markov-menger-implies-2-markov-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .two (ℕ → ℝ))
  have h268 : ¬(TopologyByExample.CoverGames.Wins .point .fin .current (ℕ → ℝ)) := propLogic8 (TopologyByExample.CoverGames.Wins .point .fin .two (ℕ → ℝ)) (TopologyByExample.CoverGames.Wins .point .fin .current (ℕ → ℝ)) fact152 h271
  exact h268

private theorem fact154 : ¬(TopologyByExample.CoverGames.SigmaRelative (ℕ → ℝ)) := by
  have h272 : (TopologyByExample.CoverGames.SigmaRelative (ℕ → ℝ)) → (TopologyByExample.CoverGames.Wins .point .fin .current (ℕ → ℝ)) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1
    let : TopologyByExample.CoverGames.SigmaRelative (ℕ → ℝ) := h1
    exact («conditional_rule.sigma-relatively-compact-implies-markov-menger» (X := X) : TopologyByExample.CoverGames.Wins .point .fin .current (ℕ → ℝ))
  have h267 : ¬(TopologyByExample.CoverGames.SigmaRelative (ℕ → ℝ)) := propLogic8 (TopologyByExample.CoverGames.Wins .point .fin .current (ℕ → ℝ)) (TopologyByExample.CoverGames.SigmaRelative (ℕ → ℝ)) fact153 h272
  exact h267

private theorem fact155 : TopologyByExample.RealVectorTopologySpace (ℕ → ℝ) := TopologyByExample.vectorTopology

private theorem fact156 : ¬(SigmaCompactSpace (ℕ → ℝ)) := by
  have h275 : (((SigmaCompactSpace (ℕ → ℝ)) → (CompactSpace ℝ)) ∧ ((CompactSpace ℝ) → (SigmaCompactSpace (ℕ → ℝ)))) := by
    clear * -
    let X : Type _ := ℝ
    exact («conditional_rule.countable-power-sigma-compact» (X := X) : ((SigmaCompactSpace (ℕ → ℝ)) → (CompactSpace ℝ)) ∧ ((CompactSpace ℝ) → (SigmaCompactSpace (ℕ → ℝ))))
  have h274 : ¬(SigmaCompactSpace (ℕ → ℝ)) := propLogic27 (CompactSpace ℝ) (SigmaCompactSpace (ℕ → ℝ)) fact141 h275
  exact h274

private theorem fact157 : ¬(SigmaCompactSpace (ℕ → ℝ) ∧ WeaklyLocallyCompactSpace (ℕ → ℝ)) := by
  have h276 : (SigmaCompactSpace (ℕ → ℝ) ∧ WeaklyLocallyCompactSpace (ℕ → ℝ)) → (SigmaCompactSpace (ℕ → ℝ)) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1
    exact («conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := X) (h1 := h1) : SigmaCompactSpace (ℕ → ℝ))
  have h273 : ¬(SigmaCompactSpace (ℕ → ℝ) ∧ WeaklyLocallyCompactSpace (ℕ → ℝ)) := propLogic8 (SigmaCompactSpace (ℕ → ℝ)) (SigmaCompactSpace (ℕ → ℝ) ∧ WeaklyLocallyCompactSpace (ℕ → ℝ)) fact156 h276
  exact h273

private theorem fact158 : TopologyByExample.LocalHomotopy.WeakContractible ((ℕ → ℝ)) := by
  have h278 : (ContractibleSpace (ℕ → ℝ)) → (TopologyByExample.LocalHomotopy.WeakContractible ((ℕ → ℝ))) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1
    let : ContractibleSpace (ℕ → ℝ) := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible ((ℕ → ℝ)))
  have h277 : TopologyByExample.LocalHomotopy.WeakContractible ((ℕ → ℝ)) := propLogic2 (ContractibleSpace (ℕ → ℝ)) (TopologyByExample.LocalHomotopy.WeakContractible ((ℕ → ℝ))) fact137 h278
  exact h277

private theorem fact159 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup

private theorem fact160 : TopologyByExample.LocalHomotopy.WeakLocalContractible ((ℕ → ℝ)) := by
  have h281 : (ContractibleSpace (ℕ → ℝ)) → (TopologyByExample.LocalHomotopy.WeakLocalContractible ((ℕ → ℝ))) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1
    let : ContractibleSpace (ℕ → ℝ) := h1
    exact («conditional_rule.contractible-implies-weakly-locally-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalContractible ((ℕ → ℝ)))
  have h280 : TopologyByExample.LocalHomotopy.WeakLocalContractible ((ℕ → ℝ)) := propLogic2 (ContractibleSpace (ℕ → ℝ)) (TopologyByExample.LocalHomotopy.WeakLocalContractible ((ℕ → ℝ))) fact137 h281
  exact h280

private theorem fact161 : TopologyByExample.LocalHomotopy.SemiContractible ((ℕ → ℝ)) := by
  have h282 : (TopologyByExample.LocalHomotopy.WeakLocalContractible ((ℕ → ℝ))) → (TopologyByExample.LocalHomotopy.SemiContractible ((ℕ → ℝ))) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1
    exact («conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.SemiContractible ((ℕ → ℝ)))
  have h279 : TopologyByExample.LocalHomotopy.SemiContractible ((ℕ → ℝ)) := propLogic0 (TopologyByExample.LocalHomotopy.SemiContractible ((ℕ → ℝ))) (TopologyByExample.LocalHomotopy.WeakLocalContractible ((ℕ → ℝ))) fact160 h282
  exact h279

private theorem fact162 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace

private theorem fact163 : T2Space ℝ := by
  have h285 : (TopologyByExample.CWComplexSpace ℝ) → (T2Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.CWComplexSpace ℝ := h1
    exact («conditional_rule.cw-complex-implies-t2» (X := X) : T2Space ℝ)
  have h284 : T2Space ℝ := propLogic2 (TopologyByExample.CWComplexSpace ℝ) (T2Space ℝ) fact162 h285
  exact h284

private theorem fact164 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace

private theorem fact165 : ¬(Subsingleton ℝ) := by
  have h288 : (Subsingleton ℝ) → (CompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : Subsingleton ℝ := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.compact.True» (X := X) : CompactSpace ℝ)
  have h287 : ¬(Subsingleton ℝ) := propLogic8 (CompactSpace ℝ) (Subsingleton ℝ) fact141 h288
  exact h287

private theorem fact166 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) := by
  have h289 : (TopologyByExample.TotallyPathDisconnectedSpace ℝ) → (TopologyByExample.PathPreconnectedSpace ℝ) → (Subsingleton ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace ℝ := h1
    let : TopologyByExample.PathPreconnectedSpace ℝ := h2
    exact («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := X) : Subsingleton ℝ)
  have h286 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) := propLogic7 (TopologyByExample.PathPreconnectedSpace ℝ) (Subsingleton ℝ) (TopologyByExample.TotallyPathDisconnectedSpace ℝ) fact164 fact165 h289
  exact h286

private theorem fact167 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) := by
  have h290 : (((T2Space ℝ) → (TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) → (TopologyByExample.TotallyPathDisconnectedSpace ℝ)) ∧ ((T2Space ℝ) → (TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) → (TopologyByExample.TotallyPathDisconnectedSpace ℝ)) ∧ ((T2Space ℝ) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) → (TopologyByExample.TotallyPathDisconnectedSpace ℝ))) := by
    clear * -
    let X : Type _ := ℝ
    exact («conditional_rule.countable-power-closed-arc-dimension» (X := X) : ((T2Space ℝ) → (TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) → (TopologyByExample.TotallyPathDisconnectedSpace ℝ)) ∧ ((T2Space ℝ) → (TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) → (TopologyByExample.TotallyPathDisconnectedSpace ℝ)) ∧ ((T2Space ℝ) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) → (TopologyByExample.TotallyPathDisconnectedSpace ℝ)))
  have h283 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) := propLogic28 (TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) (TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) (T2Space ℝ) (TopologyByExample.TotallyPathDisconnectedSpace ℝ) (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) fact163 fact166 h290
  exact h283

private theorem fact168 : TopologyByExample.PathPreconnectedSpace (ℕ → ℝ) := by
  have h293 : ((TopologyByExample.PathPreconnectedSpace (ℕ → ℝ)) ↔ (TopologyByExample.PathPreconnectedSpace ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    exact («conditional_rule.countable-power-path-connected» (X := X) : (TopologyByExample.PathPreconnectedSpace (ℕ → ℝ)) ↔ (TopologyByExample.PathPreconnectedSpace ℝ))
  have h292 : TopologyByExample.PathPreconnectedSpace (ℕ → ℝ) := propLogic26 (TopologyByExample.PathPreconnectedSpace (ℕ → ℝ)) (TopologyByExample.PathPreconnectedSpace ℝ) fact164 h293
  exact h292

private theorem fact169 : TopologyByExample.LocalHomotopy.OpenPathComponents ((ℕ → ℝ)) := by
  have h294 : (TopologyByExample.PathPreconnectedSpace (ℕ → ℝ)) → (TopologyByExample.LocalHomotopy.OpenPathComponents ((ℕ → ℝ))) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (ℕ → ℝ) := h1
    exact («conditional_rule.path-connected-implies-open-path-components» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents ((ℕ → ℝ)))
  have h291 : TopologyByExample.LocalHomotopy.OpenPathComponents ((ℕ → ℝ)) := propLogic0 (TopologyByExample.LocalHomotopy.OpenPathComponents ((ℕ → ℝ))) (TopologyByExample.PathPreconnectedSpace (ℕ → ℝ)) fact168 h294
  exact h291

private theorem fact170 : TopologicalSpace.MetrizableSpace ℝ := by
  have h298 : (TopologicalSpace.IsCompletelyMetrizableSpace ℝ) → (TopologicalSpace.MetrizableSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace ℝ)
  have h297 : TopologicalSpace.MetrizableSpace ℝ := propLogic2 (TopologicalSpace.IsCompletelyMetrizableSpace ℝ) (TopologicalSpace.MetrizableSpace ℝ) fact149 h298
  exact h297

private theorem fact171 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) := by
  have h299 : ((TopologicalSpace.MetrizableSpace (ℕ → ℝ)) ↔ (TopologicalSpace.MetrizableSpace ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    exact («conditional_rule.countable-power-metrizable» (X := X) : (TopologicalSpace.MetrizableSpace (ℕ → ℝ)) ↔ (TopologicalSpace.MetrizableSpace ℝ))
  have h296 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) := propLogic26 (TopologicalSpace.MetrizableSpace (ℕ → ℝ)) (TopologicalSpace.MetrizableSpace ℝ) fact170 h299
  exact h296

private theorem fact172 : TopologicalSpace.PseudoMetrizableSpace (ℕ → ℝ) := by
  have h300 : (TopologicalSpace.MetrizableSpace (ℕ → ℝ)) → (TopologicalSpace.PseudoMetrizableSpace (ℕ → ℝ)) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1
    let : TopologicalSpace.MetrizableSpace (ℕ → ℝ) := h1
    exact («conditional_rule.metrizable-implies-pseudometrizable» (X := X) : TopologicalSpace.PseudoMetrizableSpace (ℕ → ℝ))
  have h295 : TopologicalSpace.PseudoMetrizableSpace (ℕ → ℝ) := propLogic2 (TopologicalSpace.MetrizableSpace (ℕ → ℝ)) (TopologicalSpace.PseudoMetrizableSpace (ℕ → ℝ)) fact171 h300
  exact h295

private theorem fact173 : ¬(TopologyByExample.CompactTests.Hemicompact (ℕ → ℝ)) := by
  have h302 : (TopologyByExample.CompactTests.Hemicompact (ℕ → ℝ)) → (SigmaCompactSpace (ℕ → ℝ)) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1
    let : TopologyByExample.CompactTests.Hemicompact (ℕ → ℝ) := h1
    exact («conditional_rule.hemicompact-implies-sigma-compact» (X := X) : SigmaCompactSpace (ℕ → ℝ))
  have h301 : ¬(TopologyByExample.CompactTests.Hemicompact (ℕ → ℝ)) := propLogic10 (TopologyByExample.CompactTests.Hemicompact (ℕ → ℝ)) (SigmaCompactSpace (ℕ → ℝ)) fact156 h302
  exact h301

private theorem fact174 : PreirreducibleSpace TopologyByExample.CoherentFan := TopologyByExample.MediumCluster3MainClosures.coherentFan_preirreducibleSpace

private theorem fact175 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CoherentFan := by
  have h305 : (PreirreducibleSpace TopologyByExample.CoherentFan) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.CoherentFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CoherentFan
    intro h1
    let : PreirreducibleSpace TopologyByExample.CoherentFan := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace TopologyByExample.CoherentFan)
  have h304 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CoherentFan := propLogic2 (PreirreducibleSpace TopologyByExample.CoherentFan) (TopologyByExample.StronglyConnectedSpace TopologyByExample.CoherentFan) fact174 h305
  exact h304

private theorem fact176 : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.CoherentFan := by
  have h306 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.CoherentFan) → (TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.CoherentFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CoherentFan
    intro h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.CoherentFan := h1
    exact («conditional_rule.strongly-connected-implies-basically-disconnected» (X := X) : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.CoherentFan)
  have h303 : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.CoherentFan := propLogic0 (TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.CoherentFan) (TopologyByExample.StronglyConnectedSpace TopologyByExample.CoherentFan) fact175 h306
  exact h303

private theorem fact177 : T1Space TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instT1Space

private theorem fact178 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CoherentFan) := TopologyByExample.MediumCluster3MainClosures.coherentFan_not_biconnectedSpace

private theorem fact179 : ¬(Subsingleton TopologyByExample.CoherentFan) := by
  have h311 : (Subsingleton TopologyByExample.CoherentFan) → (TopologyByExample.BiconnectedSpace TopologyByExample.CoherentFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CoherentFan
    intro h1
    let : Subsingleton TopologyByExample.CoherentFan := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.biconnected.True» (X := X) : TopologyByExample.BiconnectedSpace TopologyByExample.CoherentFan)
  have h310 : ¬(Subsingleton TopologyByExample.CoherentFan) := propLogic8 (TopologyByExample.BiconnectedSpace TopologyByExample.CoherentFan) (Subsingleton TopologyByExample.CoherentFan) fact178 h311
  exact h310

private theorem fact180 : ¬(TopologyByExample.SoberSpace TopologyByExample.CoherentFan) := by
  have h312 : (PreirreducibleSpace TopologyByExample.CoherentFan) → (T1Space TopologyByExample.CoherentFan) → (TopologyByExample.SoberSpace TopologyByExample.CoherentFan) → (Subsingleton TopologyByExample.CoherentFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CoherentFan
    intro h1 h2 h3
    let : PreirreducibleSpace TopologyByExample.CoherentFan := h1
    let : T1Space TopologyByExample.CoherentFan := h2
    let : TopologyByExample.SoberSpace TopologyByExample.CoherentFan := h3
    exact («conditional_rule.hyperconnected-t1-sober-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.CoherentFan)
  have h309 : ¬(TopologyByExample.SoberSpace TopologyByExample.CoherentFan) := propLogic29 (PreirreducibleSpace TopologyByExample.CoherentFan) (TopologyByExample.SoberSpace TopologyByExample.CoherentFan) (Subsingleton TopologyByExample.CoherentFan) (T1Space TopologyByExample.CoherentFan) fact174 fact177 fact179 h312
  exact h309

private theorem fact181 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CoherentFan) := by
  have h313 : (TopologyByExample.FiniteDimensionalSpace TopologyByExample.CoherentFan) → (T1Space TopologyByExample.CoherentFan) → (TopologyByExample.SoberSpace TopologyByExample.CoherentFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CoherentFan
    intro h1 h2
    let : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CoherentFan := h1
    let : T1Space TopologyByExample.CoherentFan := h2
    exact («conditional_rule.finite-dimensional-t1-implies-sober» (X := X) : TopologyByExample.SoberSpace TopologyByExample.CoherentFan)
  have h308 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CoherentFan) := propLogic12 (TopologyByExample.FiniteDimensionalSpace TopologyByExample.CoherentFan) (TopologyByExample.SoberSpace TopologyByExample.CoherentFan) (T1Space TopologyByExample.CoherentFan) fact177 fact180 h313
  exact h308

private theorem fact182 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CoherentFan) := by
  have h314 : (TopologyByExample.DimAtMostOneSpace TopologyByExample.CoherentFan) → (TopologyByExample.FiniteDimensionalSpace TopologyByExample.CoherentFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CoherentFan
    intro h1
    let : TopologyByExample.DimAtMostOneSpace TopologyByExample.CoherentFan := h1
    exact («conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := X) : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CoherentFan)
  have h307 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CoherentFan) := propLogic10 (TopologyByExample.DimAtMostOneSpace TopologyByExample.CoherentFan) (TopologyByExample.FiniteDimensionalSpace TopologyByExample.CoherentFan) fact181 h314
  exact h307

private theorem fact183 : Countable TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.countable

private theorem fact184 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoherentFan := by
  have h317 : (Countable TopologyByExample.CoherentFan) → (T1Space TopologyByExample.CoherentFan) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoherentFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CoherentFan
    intro h1 h2
    let : Countable TopologyByExample.CoherentFan := h1
    let : T1Space TopologyByExample.CoherentFan := h2
    exact («conditional_rule.countable-t1-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoherentFan)
  have h316 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoherentFan := propLogic9 (Countable TopologyByExample.CoherentFan) (T1Space TopologyByExample.CoherentFan) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoherentFan) fact183 fact177 h317
  exact h316

private theorem fact185 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CoherentFan) := by
  have h318 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoherentFan) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.CoherentFan) → (Subsingleton TopologyByExample.CoherentFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CoherentFan
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoherentFan := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.CoherentFan := h2
    exact («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.CoherentFan)
  have h315 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CoherentFan) := propLogic21 (TopologyByExample.PathPreconnectedSpace TopologyByExample.CoherentFan) (Subsingleton TopologyByExample.CoherentFan) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CoherentFan) fact184 fact179 h318
  exact h315

private theorem fact186 : FirstCountableTopology TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instFirstCountableTopology

private theorem fact187 : TopologyByExample.Develop.Developable TopologyByExample.CoherentFan := by
  have h321 : (Countable TopologyByExample.CoherentFan) → (FirstCountableTopology TopologyByExample.CoherentFan) → (T1Space TopologyByExample.CoherentFan) → (TopologyByExample.Develop.Developable TopologyByExample.CoherentFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CoherentFan
    intro h1 h2 h3
    let : Countable TopologyByExample.CoherentFan := h1
    let : FirstCountableTopology TopologyByExample.CoherentFan := h2
    let : T1Space TopologyByExample.CoherentFan := h3
    exact («conditional_rule.countable-first-countable-t1-implies-developable» (X := X) : TopologyByExample.Develop.Developable TopologyByExample.CoherentFan)
  have h320 : TopologyByExample.Develop.Developable TopologyByExample.CoherentFan := propLogic30 (Countable TopologyByExample.CoherentFan) (TopologyByExample.Develop.Developable TopologyByExample.CoherentFan) (FirstCountableTopology TopologyByExample.CoherentFan) (T1Space TopologyByExample.CoherentFan) fact183 fact186 fact177 h321
  exact h320

private theorem fact188 : TopologyByExample.Develop.Semi TopologyByExample.CoherentFan := by
  have h322 : (TopologyByExample.Develop.Developable TopologyByExample.CoherentFan) → (T1Space TopologyByExample.CoherentFan) → (TopologyByExample.Develop.Semi TopologyByExample.CoherentFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CoherentFan
    intro h1 h2
    let : TopologyByExample.Develop.Developable TopologyByExample.CoherentFan := h1
    let : T1Space TopologyByExample.CoherentFan := h2
    exact («conditional_rule.developable-t1-implies-semimetrizable» (X := X) : TopologyByExample.Develop.Semi TopologyByExample.CoherentFan)
  have h319 : TopologyByExample.Develop.Semi TopologyByExample.CoherentFan := propLogic1 (TopologyByExample.Develop.Developable TopologyByExample.CoherentFan) (TopologyByExample.Develop.Semi TopologyByExample.CoherentFan) (T1Space TopologyByExample.CoherentFan) fact187 fact177 h322
  exact h319

private theorem fact189 : TopologyByExample.CoherentSpace TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instCoherentSpace

private theorem fact190 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoherentFan) := TopologyByExample.CoherentFan.not_uniqueSequentialLimitsSpace

private theorem fact191 : ¬(TopologyByExample.KCSpace TopologyByExample.CoherentFan) := by
  have h325 : (TopologyByExample.KCSpace TopologyByExample.CoherentFan) → (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoherentFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CoherentFan
    intro h1
    let : TopologyByExample.KCSpace TopologyByExample.CoherentFan := h1
    exact («conditional_rule.kc-implies-unique-sequential-limits» (X := X) : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoherentFan)
  have h324 : ¬(TopologyByExample.KCSpace TopologyByExample.CoherentFan) := propLogic10 (TopologyByExample.KCSpace TopologyByExample.CoherentFan) (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoherentFan) fact190 h325
  exact h324

private theorem fact192 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CoherentFan) := by
  have h326 : (T1Space TopologyByExample.CoherentFan) → (TopologyByExample.WellFilteredSpace TopologyByExample.CoherentFan) → (TopologyByExample.CoherentSpace TopologyByExample.CoherentFan) → (FirstCountableTopology TopologyByExample.CoherentFan) → (TopologyByExample.KCSpace TopologyByExample.CoherentFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CoherentFan
    intro h1 h2 h3 h4
    let : T1Space TopologyByExample.CoherentFan := h1
    let : TopologyByExample.WellFilteredSpace TopologyByExample.CoherentFan := h2
    let : TopologyByExample.CoherentSpace TopologyByExample.CoherentFan := h3
    let : FirstCountableTopology TopologyByExample.CoherentFan := h4
    exact («conditional_rule.first-countable-t1-well-filtered-coherent-implies-kc» (X := X) : TopologyByExample.KCSpace TopologyByExample.CoherentFan)
  have h323 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CoherentFan) := propLogic31 (TopologyByExample.CoherentSpace TopologyByExample.CoherentFan) (FirstCountableTopology TopologyByExample.CoherentFan) (TopologyByExample.KCSpace TopologyByExample.CoherentFan) (T1Space TopologyByExample.CoherentFan) (TopologyByExample.WellFilteredSpace TopologyByExample.CoherentFan) fact177 fact189 fact186 fact191 h326
  exact h323

private theorem fact193 : TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.CoherentFan := by
  have h328 : (Countable TopologyByExample.CoherentFan) → (TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.CoherentFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CoherentFan
    intro h1
    let : Countable TopologyByExample.CoherentFan := h1
    exact («conditional_rule.countable-implies-markov-rothberger» (X := X) : TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.CoherentFan)
  have h327 : TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.CoherentFan := propLogic2 (Countable TopologyByExample.CoherentFan) (TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.CoherentFan) fact183 h328
  exact h327

private theorem fact194 : T0Space TopologyByExample.CoherentFan := by
  have h331 : (T1Space TopologyByExample.CoherentFan) → (T0Space TopologyByExample.CoherentFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CoherentFan
    intro h1
    let : T1Space TopologyByExample.CoherentFan := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.CoherentFan)
  have h330 : T0Space TopologyByExample.CoherentFan := propLogic0 (T0Space TopologyByExample.CoherentFan) (T1Space TopologyByExample.CoherentFan) fact177 h331
  exact h330

private theorem fact195 : ¬(QuasiSober TopologyByExample.CoherentFan) := by
  have h332 : (QuasiSober TopologyByExample.CoherentFan) → (T0Space TopologyByExample.CoherentFan) → (TopologyByExample.SoberSpace TopologyByExample.CoherentFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CoherentFan
    intro h1 h2
    let : QuasiSober TopologyByExample.CoherentFan := h1
    let : T0Space TopologyByExample.CoherentFan := h2
    exact («conditional_rule.quasi-sober-t0-implies-sober» (X := X) : TopologyByExample.SoberSpace TopologyByExample.CoherentFan)
  have h329 : ¬(QuasiSober TopologyByExample.CoherentFan) := propLogic12 (QuasiSober TopologyByExample.CoherentFan) (TopologyByExample.SoberSpace TopologyByExample.CoherentFan) (T0Space TopologyByExample.CoherentFan) fact194 fact180 h332
  exact h329

private theorem fact196 : ¬(TopologyByExample.SemiHausdorffSpace TopologyByExample.CoherentFan) := by
  have h334 : (TopologyByExample.SemiHausdorffSpace TopologyByExample.CoherentFan) → (¬(Subsingleton TopologyByExample.CoherentFan)) → (¬(PreirreducibleSpace TopologyByExample.CoherentFan)) := by
    clear * -
    let X : Type _ := TopologyByExample.CoherentFan
    intro h1 h2
    let : TopologyByExample.SemiHausdorffSpace TopologyByExample.CoherentFan := h1
    exact («conditional_rule.semi-hausdorff-not-subsingleton-implies-not-hyperconnected» (X := X) (h2 := h2) : ¬(PreirreducibleSpace TopologyByExample.CoherentFan))
  have h333 : ¬(TopologyByExample.SemiHausdorffSpace TopologyByExample.CoherentFan) := propLogic23 (PreirreducibleSpace TopologyByExample.CoherentFan) (TopologyByExample.SemiHausdorffSpace TopologyByExample.CoherentFan) (Subsingleton TopologyByExample.CoherentFan) fact179 fact174 h334
  exact h333

private theorem fact197 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace

private theorem fact198 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace

private theorem fact199 : CompactSpace Circle := TopologyByExample.Circle.compactSpace

private theorem fact200 : TopologicalSpace.SeparableSpace Circle := by
  have h338 : (TopologyByExample.CWComplexSpace Circle) → (CompactSpace Circle) → (TopologicalSpace.SeparableSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.CWComplexSpace Circle := h1
    let : CompactSpace Circle := h2
    exact («conditional_rule.cw-complex-compact-implies-separable» (X := X) : TopologicalSpace.SeparableSpace Circle)
  have h337 : TopologicalSpace.SeparableSpace Circle := propLogic32 (CompactSpace Circle) (TopologyByExample.CWComplexSpace Circle) (TopologicalSpace.SeparableSpace Circle) fact198 fact199 h338
  exact h337

private theorem fact201 : SecondCountableTopology Circle := by
  have h339 : (TopologicalSpace.MetrizableSpace Circle) → (TopologicalSpace.SeparableSpace Circle) → (SecondCountableTopology Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace Circle := h1
    let : TopologicalSpace.SeparableSpace Circle := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology Circle)
  have h336 : SecondCountableTopology Circle := propLogic1 (TopologicalSpace.MetrizableSpace Circle) (SecondCountableTopology Circle) (TopologicalSpace.SeparableSpace Circle) fact197 fact200 h339
  exact h336

private theorem fact202 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous

private theorem fact203 : T0Space Circle := by
  have h341 : (TopologicalSpace.SeparableSpace Circle) → (TopologyByExample.CountableDenseHomogeneousSpace Circle) → (T0Space Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologicalSpace.SeparableSpace Circle := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace Circle := h2
    exact («conditional_rule.separable-cdh-implies-t0» (X := X) : T0Space Circle)
  have h340 : T0Space Circle := propLogic32 (TopologyByExample.CountableDenseHomogeneousSpace Circle) (TopologicalSpace.SeparableSpace Circle) (T0Space Circle) fact200 fact202 h341
  exact h340

private theorem fact204 : T2Space Circle := by
  have h344 : (TopologicalSpace.MetrizableSpace Circle) → (T2Space Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.MetrizableSpace Circle := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space Circle)
  have h343 : T2Space Circle := propLogic2 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) fact197 h344
  exact h343

private theorem fact205 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero

private theorem condition206 : Nonempty Circle := by
  have h346 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h346

private theorem fact207 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) := by
  have h347 : Nonempty Circle := condition206
  have h348 : (TopologyByExample.TotallyPathDisconnectedSpace Circle) → (¬(TopologyByExample.EulerCharacteristicZeroSpace Circle)) := by
    clear * - h347
    let X : Type _ := Circle
    let : Nonempty Circle := h347
    intro h1
    let : TopologyByExample.TotallyPathDisconnectedSpace Circle := h1
    exact («conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := X) : ¬(TopologyByExample.EulerCharacteristicZeroSpace Circle))
  have h345 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) := propLogic33 (TopologyByExample.EulerCharacteristicZeroSpace Circle) (TopologyByExample.TotallyPathDisconnectedSpace Circle) fact205 h348
  exact h345

private theorem fact208 : ¬(Cardinal.mk Circle < Cardinal.continuum) := by
  have h349 : (T2Space Circle) → (Cardinal.mk Circle < Cardinal.continuum) → (TopologyByExample.TotallyPathDisconnectedSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : T2Space Circle := h1
    exact («conditional_rule.t2-cardinality-less-than-c-implies-totally-path-disconnected» (X := X) (h2 := h2) : TopologyByExample.TotallyPathDisconnectedSpace Circle)
  have h342 : ¬(Cardinal.mk Circle < Cardinal.continuum) := propLogic11 (Cardinal.mk Circle < Cardinal.continuum) (T2Space Circle) (TopologyByExample.TotallyPathDisconnectedSpace Circle) fact204 fact207 h349
  exact h342

private theorem fact209 : Cardinal.mk Circle = Cardinal.continuum := by
  have h350 : (SecondCountableTopology Circle) → (T0Space Circle) → (¬(Cardinal.mk Circle < Cardinal.continuum)) → (Cardinal.mk Circle = Cardinal.continuum) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2 h3
    let : SecondCountableTopology Circle := h1
    let : T0Space Circle := h2
    exact («conditional_rule.second-countable-t0-not-smaller-than-continuum-implies-cardinality-c» (X := X) (h3 := h3) : Cardinal.mk Circle = Cardinal.continuum)
  have h335 : Cardinal.mk Circle = Cardinal.continuum := propLogic34 (Cardinal.mk Circle = Cardinal.continuum) (Cardinal.mk Circle < Cardinal.continuum) (SecondCountableTopology Circle) (T0Space Circle) fact201 fact203 fact208 h350
  exact h335

private theorem fact210 : ¬(TopologyByExample.FiniteFundamentalGroupSpace Circle) := TopologyByExample.CWManifolds.circle_not_finiteFundamentalGroup

private theorem fact211 : ¬(TopologyByExample.TrivialFirstHomologySpace Circle) := TopologyByExample.CWManifolds.circle_not_trivialFirstHomology

private theorem fact212 : RegularSpace Circle := by
  have h353 : (TopologicalSpace.MetrizableSpace Circle) → (RegularSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.MetrizableSpace Circle := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace Circle)
  have h352 : RegularSpace Circle := propLogic2 (TopologicalSpace.MetrizableSpace Circle) (RegularSpace Circle) fact197 h353
  exact h352

private theorem fact213 : RegularSpace Circle ∧ T2Space Circle := by
  have h354 : (RegularSpace Circle) → (T2Space Circle) → (RegularSpace Circle ∧ T2Space Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : RegularSpace Circle := h1
    let : T2Space Circle := h2
    exact («conditional_rule.conditions-imply-regular-hausdorff» (X := X) : RegularSpace Circle ∧ T2Space Circle)
  have h351 : RegularSpace Circle ∧ T2Space Circle := propLogic1 (RegularSpace Circle) (RegularSpace Circle ∧ T2Space Circle) (T2Space Circle) fact212 fact204 h354
  exact h351

private theorem fact214 : TopologyByExample.HasCofiniteTopology (CofiniteTopology ℝ) := by
  have h355 : TopologyByExample.HasCofiniteTopology (CofiniteTopology ℝ) := (by
    let X := ℝ
    exact (TopologyByExample.HasCofiniteTopology.canonical))
  exact h355

private theorem fact215 : ¬(T2Space (CofiniteTopology ℝ)) := by
  have h359 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h360 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h359
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h360
  have h361 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h359
    let h_uncountable := h360
    exact (inferInstance))
  let : Infinite ℝ := h361
  have h358 : ¬(T2Space (CofiniteTopology ℝ)) := (by
    let X := ℝ
    let h_continuum := h359
    let h_uncountable := h360
    let h_infinite := h361
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
  exact h358

private theorem fact216 : ¬(Subsingleton (CofiniteTopology ℝ)) := by
  have h362 : (Subsingleton (CofiniteTopology ℝ)) → (T2Space (CofiniteTopology ℝ)) := by
    clear * -
    let X : Type _ := CofiniteTopology ℝ
    intro h1
    let : Subsingleton (CofiniteTopology ℝ) := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.t2.True» (X := X) : T2Space (CofiniteTopology ℝ))
  have h357 : ¬(Subsingleton (CofiniteTopology ℝ)) := propLogic10 (Subsingleton (CofiniteTopology ℝ)) (T2Space (CofiniteTopology ℝ)) fact215 h362
  exact h357

private theorem fact217 : Nontrivial (CofiniteTopology ℝ) := by
  have h363 : (¬(Subsingleton (CofiniteTopology ℝ))) → (Nontrivial (CofiniteTopology ℝ)) := by
    clear * -
    let X : Type _ := CofiniteTopology ℝ
    intro h1
    exact («conditional_rule.not-subsingleton-implies-nondegenerate» (X := X) (h1 := h1) : Nontrivial (CofiniteTopology ℝ))
  have h356 : Nontrivial (CofiniteTopology ℝ) := propLogic35 (Nontrivial (CofiniteTopology ℝ)) (Subsingleton (CofiniteTopology ℝ)) fact216 h363
  exact h356

private theorem fact218 : T1Space (CofiniteTopology ℝ) := by
  have h366 : T1Space (CofiniteTopology ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  exact h366

private theorem fact219 : TopologyByExample.DSpace (CofiniteTopology ℝ) := by
  have h367 : (T1Space (CofiniteTopology ℝ)) → (TopologyByExample.DSpace (CofiniteTopology ℝ)) := by
    clear * -
    let X : Type _ := CofiniteTopology ℝ
    intro h1
    let : T1Space (CofiniteTopology ℝ) := h1
    exact («conditional_rule.t1-implies-d-space» (X := X) : TopologyByExample.DSpace (CofiniteTopology ℝ))
  have h365 : TopologyByExample.DSpace (CofiniteTopology ℝ) := propLogic0 (TopologyByExample.DSpace (CofiniteTopology ℝ)) (T1Space (CofiniteTopology ℝ)) fact218 h367
  exact h365

private theorem fact220 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace

private theorem fact221 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) := by
  have h369 : (TopologyByExample.SoberSpace (CofiniteTopology ℝ)) → (TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := by
    clear * -
    let X : Type _ := CofiniteTopology ℝ
    intro h1
    let : TopologyByExample.SoberSpace (CofiniteTopology ℝ) := h1
    exact («conditional_rule.sober-implies-well-filtered» (X := X) : TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ))
  have h368 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) := propLogic10 (TopologyByExample.SoberSpace (CofiniteTopology ℝ)) (TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) fact220 h369
  exact h368

private theorem fact222 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) := by
  have h370 : (TopologyByExample.CSpace (CofiniteTopology ℝ)) → (TopologyByExample.DSpace (CofiniteTopology ℝ)) → (TopologyByExample.SoberSpace (CofiniteTopology ℝ)) := by
    clear * -
    let X : Type _ := CofiniteTopology ℝ
    intro h1 h2
    let : TopologyByExample.CSpace (CofiniteTopology ℝ) := h1
    let : TopologyByExample.DSpace (CofiniteTopology ℝ) := h2
    exact («conditional_rule.c-space-d-space-implies-sober» (X := X) : TopologyByExample.SoberSpace (CofiniteTopology ℝ))
  have h364 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) := propLogic14 (TopologyByExample.CSpace (CofiniteTopology ℝ)) (TopologyByExample.DSpace (CofiniteTopology ℝ)) (TopologyByExample.SoberSpace (CofiniteTopology ℝ)) fact219 fact221 h370
  exact h364

private theorem fact223 : TopologyByExample.HomogeneousSpace (CofiniteTopology ℝ) := by
  have h373 : (TopologyByExample.HasCofiniteTopology (CofiniteTopology ℝ)) → (TopologyByExample.HomogeneousSpace (CofiniteTopology ℝ)) := by
    clear * -
    let X : Type _ := CofiniteTopology ℝ
    intro h1
    let : TopologyByExample.HasCofiniteTopology (CofiniteTopology ℝ) := h1
    exact («conditional_rule.has-cofinite-topology-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (CofiniteTopology ℝ))
  have h372 : TopologyByExample.HomogeneousSpace (CofiniteTopology ℝ) := propLogic2 (TopologyByExample.HasCofiniteTopology (CofiniteTopology ℝ)) (TopologyByExample.HomogeneousSpace (CofiniteTopology ℝ)) fact214 h373
  exact h372

private theorem fact224 : ¬(TopologyByExample.HasCountableDispersionSet (CofiniteTopology ℝ)) := by
  have h376 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h377 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h376
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h377
  have h375 : ¬(TopologyByExample.HasCountableDispersionSet (CofiniteTopology ℝ)) := (by
    let X := ℝ
    let h_continuum := h376
    let h_uncountable := h377
    exact (TopologyByExample.FamilyMainClosures.cofinite_not_hasCountableDispersionSet))
  exact h375

private theorem fact225 : ¬(Countable (CofiniteTopology ℝ)) := by
  have h378 : (Countable (CofiniteTopology ℝ)) → (TopologyByExample.HasCountableDispersionSet (CofiniteTopology ℝ)) := by
    clear * -
    let X : Type _ := CofiniteTopology ℝ
    intro h1
    let : Countable (CofiniteTopology ℝ) := h1
    exact («conditional_rule.countable-implies-countable-dispersion-set» (X := X) : TopologyByExample.HasCountableDispersionSet (CofiniteTopology ℝ))
  have h374 : ¬(Countable (CofiniteTopology ℝ)) := propLogic10 (Countable (CofiniteTopology ℝ)) (TopologyByExample.HasCountableDispersionSet (CofiniteTopology ℝ)) fact224 h378
  exact h374

private theorem fact226 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℝ)) := by
  have h379 : (TopologyByExample.HomogeneousSpace (CofiniteTopology ℝ)) → (TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℝ)) → (Countable (CofiniteTopology ℝ)) := by
    clear * -
    let X : Type _ := CofiniteTopology ℝ
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (CofiniteTopology ℝ) := h1
    let : TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℝ) := h2
    exact («conditional_rule.homogeneous-countable-homeo-implies-countable» (X := X) : Countable (CofiniteTopology ℝ))
  have h371 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℝ)) := propLogic16 (Countable (CofiniteTopology ℝ)) (TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℝ)) (TopologyByExample.HomogeneousSpace (CofiniteTopology ℝ)) fact223 fact225 h379
  exact h371

private theorem fact227 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace

private theorem fact228 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) := by
  have h382 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h383 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h382
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h383
  have h381 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) := (by
    let X := ℝ
    let h_continuum := h382
    let h_uncountable := h383
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
  exact h381

private theorem fact229 : ¬(TopologyByExample.Develop.Developable (CofiniteTopology ℝ)) := by
  have h384 : (TopologyByExample.Develop.Developable (CofiniteTopology ℝ)) → (FirstCountableTopology (CofiniteTopology ℝ)) := by
    clear * -
    let X : Type _ := CofiniteTopology ℝ
    intro h1
    let : TopologyByExample.Develop.Developable (CofiniteTopology ℝ) := h1
    exact («conditional_rule.developable-implies-first-countable» (X := X) : FirstCountableTopology (CofiniteTopology ℝ))
  have h380 : ¬(TopologyByExample.Develop.Developable (CofiniteTopology ℝ)) := propLogic10 (TopologyByExample.Develop.Developable (CofiniteTopology ℝ)) (FirstCountableTopology (CofiniteTopology ℝ)) fact228 h384
  exact h380

private theorem fact230 : TopologyByExample.RigidSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.rigidSpace

private theorem fact231 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.metrizableSpace

private theorem fact232 : RegularSpace TopologyByExample.RigidSquare := by
  have h388 : (TopologicalSpace.MetrizableSpace TopologyByExample.RigidSquare) → (RegularSpace TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.RigidSquare := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace TopologyByExample.RigidSquare)
  have h387 : RegularSpace TopologyByExample.RigidSquare := propLogic2 (TopologicalSpace.MetrizableSpace TopologyByExample.RigidSquare) (RegularSpace TopologyByExample.RigidSquare) fact231 h388
  exact h387

private theorem fact233 : CompactSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.compactSpace

private theorem fact234 : WeaklyLocallyCompactSpace TopologyByExample.RigidSquare := by
  have h390 : (CompactSpace TopologyByExample.RigidSquare) → (WeaklyLocallyCompactSpace TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1
    let : CompactSpace TopologyByExample.RigidSquare := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.RigidSquare)
  have h389 : WeaklyLocallyCompactSpace TopologyByExample.RigidSquare := propLogic2 (CompactSpace TopologyByExample.RigidSquare) (WeaklyLocallyCompactSpace TopologyByExample.RigidSquare) fact233 h390
  exact h389

private theorem fact235 : CompletelyRegularSpace TopologyByExample.RigidSquare := by
  have h391 : (RegularSpace TopologyByExample.RigidSquare) → (WeaklyLocallyCompactSpace TopologyByExample.RigidSquare) → (CompletelyRegularSpace TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1 h2
    let : RegularSpace TopologyByExample.RigidSquare := h1
    let : WeaklyLocallyCompactSpace TopologyByExample.RigidSquare := h2
    exact («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.RigidSquare)
  have h386 : CompletelyRegularSpace TopologyByExample.RigidSquare := propLogic6 (CompletelyRegularSpace TopologyByExample.RigidSquare) (RegularSpace TopologyByExample.RigidSquare) (WeaklyLocallyCompactSpace TopologyByExample.RigidSquare) fact232 fact234 h391
  exact h386

private theorem fact236 : TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.fixedPointProperty

private theorem fact237 : T0Space TopologyByExample.RigidSquare := by
  have h394 : (TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare) → (T0Space TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1
    let : TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare := h1
    exact («conditional_rule.fixed-point-property-implies-t0» (X := X) : T0Space TopologyByExample.RigidSquare)
  have h393 : T0Space TopologyByExample.RigidSquare := propLogic2 (TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare) (T0Space TopologyByExample.RigidSquare) fact236 h394
  exact h393

private theorem fact238 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_hasCountableDispersionSet

private theorem fact239 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare) := by
  have h397 : (TotallyDisconnectedSpace TopologyByExample.RigidSquare) → (TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.RigidSquare := h1
    exact («conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := X) : TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare)
  have h396 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare) := propLogic8 (TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare) (TotallyDisconnectedSpace TopologyByExample.RigidSquare) fact238 h397
  exact h396

private theorem fact240 : ¬(TotallySeparatedSpace TopologyByExample.RigidSquare) := by
  have h398 : (TotallySeparatedSpace TopologyByExample.RigidSquare) → (TotallyDisconnectedSpace TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1
    let : TotallySeparatedSpace TopologyByExample.RigidSquare := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.RigidSquare)
  have h395 : ¬(TotallySeparatedSpace TopologyByExample.RigidSquare) := propLogic8 (TotallyDisconnectedSpace TopologyByExample.RigidSquare) (TotallySeparatedSpace TopologyByExample.RigidSquare) fact239 h398
  exact h395

private theorem fact241 : ¬(ZeroDimensionalSpace TopologyByExample.RigidSquare) := by
  have h399 : (ZeroDimensionalSpace TopologyByExample.RigidSquare) → (T0Space TopologyByExample.RigidSquare) → (TotallySeparatedSpace TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.RigidSquare := h1
    let : T0Space TopologyByExample.RigidSquare := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.RigidSquare)
  have h392 : ¬(ZeroDimensionalSpace TopologyByExample.RigidSquare) := propLogic7 (T0Space TopologyByExample.RigidSquare) (TotallySeparatedSpace TopologyByExample.RigidSquare) (ZeroDimensionalSpace TopologyByExample.RigidSquare) fact237 fact240 h399
  exact h392

private theorem fact242 : ¬(TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.RigidSquare) := by
  have h400 : (CompletelyRegularSpace TopologyByExample.RigidSquare) → (TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.RigidSquare) → (ZeroDimensionalSpace TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1 h2
    let : CompletelyRegularSpace TopologyByExample.RigidSquare := h1
    let : TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.RigidSquare := h2
    exact («conditional_rule.completely-regular-strongly-zero-dimensional-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.RigidSquare)
  have h385 : ¬(TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.RigidSquare) := propLogic24 (CompletelyRegularSpace TopologyByExample.RigidSquare) (TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.RigidSquare) (ZeroDimensionalSpace TopologyByExample.RigidSquare) fact235 fact241 h400
  exact h385

private theorem fact243 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare := by
  have h404 : (TopologyByExample.RigidSpace TopologyByExample.RigidSquare) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.RigidSquare := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare)
  have h403 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare := propLogic0 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare) (TopologyByExample.RigidSpace TopologyByExample.RigidSquare) fact230 h404
  exact h403

private theorem fact244 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare := by
  have h405 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare := h1
    exact («conditional_rule.finite-homeo-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare)
  have h402 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare := propLogic0 (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidSquare) fact243 h405
  exact h402

private theorem fact245 : ¬(Countable TopologyByExample.RigidSquare) := by
  have h407 : (Countable TopologyByExample.RigidSquare) → (TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1
    let : Countable TopologyByExample.RigidSquare := h1
    exact («conditional_rule.countable-implies-countable-dispersion-set» (X := X) : TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare)
  have h406 : ¬(Countable TopologyByExample.RigidSquare) := propLogic10 (Countable TopologyByExample.RigidSquare) (TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare) fact238 h407
  exact h406

private theorem fact246 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidSquare) := by
  have h408 : (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidSquare) → (Countable TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1 h2
    let : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidSquare := h2
    exact («conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := X) : Countable TopologyByExample.RigidSquare)
  have h401 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidSquare) := propLogic36 (Countable TopologyByExample.RigidSquare) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidSquare) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidSquare) fact244 fact245 h408
  exact h401

private theorem fact247 : ContractibleSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.contractibleSpace

private theorem fact248 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare := by
  have h411 : (ContractibleSpace TopologyByExample.RigidSquare) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1
    let : ContractibleSpace TopologyByExample.RigidSquare := h1
    exact («conditional_rule.contractible-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare)
  have h410 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare := propLogic2 (ContractibleSpace TopologyByExample.RigidSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare) fact247 h411
  exact h410

private theorem fact249 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.RigidSquare) := by
  have h412 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare) → (TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.RigidSquare)) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare := h1
    exact («conditional_rule.path-connected-implies-open-path-components» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.RigidSquare))
  have h409 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.RigidSquare) := propLogic0 (TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.RigidSquare)) (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare) fact248 h412
  exact h409

private theorem fact250 : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.RigidSquare) := by
  have h415 : (ContractibleSpace TopologyByExample.RigidSquare) → (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.RigidSquare)) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1
    let : ContractibleSpace TopologyByExample.RigidSquare := h1
    exact («conditional_rule.contractible-implies-weakly-locally-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.RigidSquare))
  have h414 : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.RigidSquare) := propLogic2 (ContractibleSpace TopologyByExample.RigidSquare) (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.RigidSquare)) fact247 h415
  exact h414

private theorem fact251 : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.RigidSquare) := by
  have h416 : (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.RigidSquare)) → (TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.RigidSquare)) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1
    exact («conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.RigidSquare))
  have h413 : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.RigidSquare) := propLogic0 (TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.RigidSquare)) (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.RigidSquare)) fact250 h416
  exact h413

private theorem fact252 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.RigidSquare) := by
  have h418 : (ContractibleSpace TopologyByExample.RigidSquare) → (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.RigidSquare)) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1
    let : ContractibleSpace TopologyByExample.RigidSquare := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.RigidSquare))
  have h417 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.RigidSquare) := propLogic2 (ContractibleSpace TopologyByExample.RigidSquare) (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.RigidSquare)) fact247 h418
  exact h417

private theorem fact253 : ∃ s : Set TopologyByExample.MichaelLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.CoverMore.michael

private theorem fact254 : TopologyByExample.UltraparacompactSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.ultraparacompact

private theorem fact255 : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.MichaelLine) := TopologyByExample.CozeroMore.michael

private theorem fact256 : TotallySeparatedSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instTotallySeparatedSpace

private theorem fact257 : TopologyByExample.CWComplexSpace TopologyByExample.UncountableBouquet := TopologyByExample.UncountableBouquet.cwComplexSpace

private theorem fact258 : T2Space TopologyByExample.UncountableBouquet := by
  have h422 : (TopologyByExample.CWComplexSpace TopologyByExample.UncountableBouquet) → (T2Space TopologyByExample.UncountableBouquet) := by
    clear * -
    let X : Type _ := TopologyByExample.UncountableBouquet
    intro h1
    let : TopologyByExample.CWComplexSpace TopologyByExample.UncountableBouquet := h1
    exact («conditional_rule.cw-complex-implies-t2» (X := X) : T2Space TopologyByExample.UncountableBouquet)
  have h421 : T2Space TopologyByExample.UncountableBouquet := propLogic2 (TopologyByExample.CWComplexSpace TopologyByExample.UncountableBouquet) (T2Space TopologyByExample.UncountableBouquet) fact257 h422
  exact h421

private theorem fact259 : TopologyByExample.PathPreconnectedSpace TopologyByExample.UncountableBouquet := inferInstance

private theorem fact260 : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.UncountableBouquet := by
  have h423 : (T2Space TopologyByExample.UncountableBouquet) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.UncountableBouquet) → (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.UncountableBouquet) := by
    clear * -
    let X : Type _ := TopologyByExample.UncountableBouquet
    intro h1 h2
    let : T2Space TopologyByExample.UncountableBouquet := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.UncountableBouquet := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.UncountableBouquet)
  have h420 : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.UncountableBouquet := propLogic13 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.UncountableBouquet) (TopologyByExample.PathPreconnectedSpace TopologyByExample.UncountableBouquet) (T2Space TopologyByExample.UncountableBouquet) fact258 fact259 h423
  exact h420

private theorem fact261 : TopologyByExample.ArcConnectedSpace TopologyByExample.UncountableBouquet := by
  have h424 : (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.UncountableBouquet) → (T2Space TopologyByExample.UncountableBouquet) → (TopologyByExample.ArcConnectedSpace TopologyByExample.UncountableBouquet) := by
    clear * -
    let X : Type _ := TopologyByExample.UncountableBouquet
    intro h1 h2
    let : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.UncountableBouquet := h1
    let : T2Space TopologyByExample.UncountableBouquet := h2
    exact («conditional_rule.arc-connected-t2-implies-embedded-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace TopologyByExample.UncountableBouquet)
  have h419 : TopologyByExample.ArcConnectedSpace TopologyByExample.UncountableBouquet := propLogic1 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.UncountableBouquet) (TopologyByExample.ArcConnectedSpace TopologyByExample.UncountableBouquet) (T2Space TopologyByExample.UncountableBouquet) fact260 fact258 h424
  exact h419

private theorem fact262 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.UncountableBouquet) := TopologyByExample.UncountableBouquet.not_finitelyGeneratedHomologySpace

private theorem fact263 : ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.UncountableBouquet) := TopologyByExample.UncountableBouquet.not_finitelyGeneratedFundamentalGroupSpace

private theorem fact264 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.UncountableBouquet) := TopologyByExample.UncountableBouquet.not_abelianFundamentalGroupSpace

private theorem fact265 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.UncountableBouquet) := by
  have h426 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.UncountableBouquet) → (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.UncountableBouquet) → (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.UncountableBouquet) := by
    clear * -
    let X : Type _ := TopologyByExample.UncountableBouquet
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.UncountableBouquet := h1
    let : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.UncountableBouquet := h2
    exact («conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := X) : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.UncountableBouquet)
  have h425 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.UncountableBouquet) := propLogic16 (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.UncountableBouquet) (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.UncountableBouquet) (TopologyByExample.PathPreconnectedSpace TopologyByExample.UncountableBouquet) fact259 fact264 h426
  exact h425

private theorem fact266 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.UncountableBouquet) := TopologyByExample.UncountableBouquet.not_separableSpace

private theorem fact267 : ¬(∀ s : Set TopologyByExample.UncountableBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  have h429 : (TopologyByExample.CWComplexSpace TopologyByExample.UncountableBouquet) → (∀ s : Set TopologyByExample.UncountableBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (TopologicalSpace.SeparableSpace TopologyByExample.UncountableBouquet) := by
    clear * -
    let X : Type _ := TopologyByExample.UncountableBouquet
    intro h1 h2
    let : TopologyByExample.CWComplexSpace TopologyByExample.UncountableBouquet := h1
    exact («conditional_rule.cw-complex-countable-extent-implies-separable» (X := X) (h2 := h2) : TopologicalSpace.SeparableSpace TopologyByExample.UncountableBouquet)
  have h428 : ¬(∀ s : Set TopologyByExample.UncountableBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := propLogic11 (∀ s : Set TopologyByExample.UncountableBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (TopologyByExample.CWComplexSpace TopologyByExample.UncountableBouquet) (TopologicalSpace.SeparableSpace TopologyByExample.UncountableBouquet) fact257 fact266 h429
  exact h428

private theorem fact268 : ¬(LindelofSpace TopologyByExample.UncountableBouquet) := by
  have h430 : (LindelofSpace TopologyByExample.UncountableBouquet) → (∀ s : Set TopologyByExample.UncountableBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.UncountableBouquet
    intro h1
    let : LindelofSpace TopologyByExample.UncountableBouquet := h1
    exact («conditional_rule.lindelof-implies-countable-extent» (X := X) : ∀ s : Set TopologyByExample.UncountableBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  have h427 : ¬(LindelofSpace TopologyByExample.UncountableBouquet) := propLogic8 (∀ s : Set TopologyByExample.UncountableBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (LindelofSpace TopologyByExample.UncountableBouquet) fact267 h430
  exact h427

private theorem fact269 : IndiscreteTopology (WithTopology Bool ⊤) := by
  have h434 : IndiscreteTopology (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
  exact h434

private theorem fact270 : ¬(Subsingleton (WithTopology Bool ⊤)) := by
  have h436 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h436
  have h435 : ¬(Subsingleton (WithTopology Bool ⊤)) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h436
    exact (not_subsingleton X))
  exact h435

private theorem fact271 : ¬(T0Space (WithTopology Bool ⊤)) := by
  have h437 : (IndiscreteTopology (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    let : T0Space (WithTopology Bool ⊤) := h2
    exact («conditional_rule.indiscrete-t0-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h433 : ¬(T0Space (WithTopology Bool ⊤)) := propLogic37 (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) fact269 fact270 h437
  exact h433

private theorem fact272 : ¬(TopologyByExample.DSpace (WithTopology Bool ⊤)) := by
  have h438 : (TopologyByExample.DSpace (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.DSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.d-space-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h432 : ¬(TopologyByExample.DSpace (WithTopology Bool ⊤)) := propLogic10 (TopologyByExample.DSpace (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) fact271 h438
  exact h432

private theorem condition273 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h440 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h440
  have h439 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h440
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h439

private theorem condition274 : Nonempty (WithTopology Bool ⊤) := by
  have h443 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h443
  have h442 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h443
    exact (inferInstance))
  exact h442

private theorem fact275 : ¬(TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) := by
  have h441 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition273
  have h444 : Nonempty (WithTopology Bool ⊤) := condition274
  have h445 : ((TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) ↔ (TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.DSpace (WithTopology Bool ⊤))) := by
    clear * - h441 h444
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h441
    let : Nonempty (WithTopology Bool ⊤) := h444
    exact («conditional_rule.product-d-space» (X := X) (Y := Y) : (TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) ↔ (TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.DSpace (WithTopology Bool ⊤)))
  have h431 : ¬(TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) := propLogic38 (TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ)) (TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) (TopologyByExample.DSpace (WithTopology Bool ⊤)) fact272 h445
  exact h431

private theorem fact276 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) := by
  have h452 : (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1
    let : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) := h1
    exact («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ))
  have h451 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) := propLogic2 (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ)) fact123 h452
  exact h451

private theorem fact277 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) := by
  have h453 : (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ)) → (LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) → (DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) := h1
    let : LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ) := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.CocountableTopology ℝ))
  have h450 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) := propLogic16 (DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) (LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ)) fact276 fact130 h453
  exact h450

private theorem fact278 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) := by
  have h454 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition273
  have h455 : Nonempty (WithTopology Bool ⊤) := condition274
  have h456 : ((LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) ↔ (LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (LocallyPathConnectedSpace (WithTopology Bool ⊤))) := by
    clear * - h454 h455
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h454
    let : Nonempty (WithTopology Bool ⊤) := h455
    exact («conditional_rule.product-locally-path-connected» (X := X) (Y := Y) : (LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) ↔ (LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (LocallyPathConnectedSpace (WithTopology Bool ⊤)))
  have h449 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) := propLogic39 (LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) (LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) (LocallyPathConnectedSpace (WithTopology Bool ⊤)) fact277 h456
  exact h449

private theorem fact279 : ¬(TopologyByExample.LocalHomotopy.LCOne ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) := by
  have h457 : (TopologyByExample.LocalHomotopy.LCOne ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) → (LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤
    intro h1
    exact («conditional_rule.lc-one-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))
  have h448 : ¬(TopologyByExample.LocalHomotopy.LCOne ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) := propLogic10 (TopologyByExample.LocalHomotopy.LCOne ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) (LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) fact278 h457
  exact h448

private theorem fact280 : ¬(TopologyByExample.LocalHomotopy.LocalSimple ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) := by
  have h458 : (TopologyByExample.LocalHomotopy.LocalSimple ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) → (TopologyByExample.LocalHomotopy.LCOne ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤
    intro h1
    exact («conditional_rule.locally-simply-connected-implies-lc-one» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LCOne ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
  have h447 : ¬(TopologyByExample.LocalHomotopy.LocalSimple ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) := propLogic8 (TopologyByExample.LocalHomotopy.LCOne ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) (TopologyByExample.LocalHomotopy.LocalSimple ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) fact279 h458
  exact h447

private theorem fact281 : ¬(TopologyByExample.LocalHomotopy.LocalContractible ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) := by
  have h459 : (TopologyByExample.LocalHomotopy.LocalContractible ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) → (TopologyByExample.LocalHomotopy.LocalSimple ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤
    intro h1
    exact («conditional_rule.locally-contractible-implies-locally-simply-connected» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LocalSimple ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
  have h446 : ¬(TopologyByExample.LocalHomotopy.LocalContractible ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) := propLogic10 (TopologyByExample.LocalHomotopy.LocalContractible ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) (TopologyByExample.LocalHomotopy.LocalSimple ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) fact280 h459
  exact h446

private theorem fact282 : ¬(TopologyByExample.TDSpace (WithTopology Bool ⊤)) := by
  have h462 : (TopologyByExample.TDSpace (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.TDSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.t-d-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h461 : ¬(TopologyByExample.TDSpace (WithTopology Bool ⊤)) := propLogic10 (TopologyByExample.TDSpace (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) fact271 h462
  exact h461

private theorem fact283 : ¬(TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) := by
  have h463 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition273
  have h464 : Nonempty (WithTopology Bool ⊤) := condition274
  have h465 : ((TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) ↔ (TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.TDSpace (WithTopology Bool ⊤))) := by
    clear * - h463 h464
    let X : Type _ := TopologyByExample.CocountableTopology ℝ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h463
    let : Nonempty (WithTopology Bool ⊤) := h464
    exact («conditional_rule.product-t-d» (X := X) (Y := Y) : (TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) ↔ (TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.TDSpace (WithTopology Bool ⊤)))
  have h460 : ¬(TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) := propLogic38 (TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ)) (TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) (TopologyByExample.TDSpace (WithTopology Bool ⊤)) fact282 h465
  exact h460

private theorem fact284 : Cardinal.mk (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) = 2 ^ Cardinal.continuum := TopologyByExample.LargeRigidTree.realPowerset_cardinality

private theorem fact285 : TopologyByExample.RigidSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) := inferInstance

private theorem fact286 : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) := by
  have h467 : (TopologyByExample.RigidSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ))) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)
    intro h1
    let : TopologyByExample.RigidSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)))
  have h466 : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) := propLogic0 (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ))) (TopologyByExample.RigidSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ))) fact285 h467
  exact h466

private theorem fact287 : ¬(TopologyByExample.AsphericalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.CWManifolds.sphere_not_aspherical

private theorem fact288 : TopologyByExample.EuclideanEmbeddable (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.EuclideanEmbeddable.euclidean_subspace

private theorem fact289 : SecondCountableTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h470 : (TopologyByExample.EuclideanEmbeddable (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) → (SecondCountableTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := by
    clear * -
    let X : Type _ := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
    intro h1
    let : TopologyByExample.EuclideanEmbeddable (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h1
    exact («conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := X) : SecondCountableTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))
  have h469 : SecondCountableTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := propLogic2 (TopologyByExample.EuclideanEmbeddable (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (SecondCountableTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) fact288 h470
  exact h469

private theorem fact290 : TopologyByExample.CWComplexSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.CWManifolds.sphere_cwComplexSpace

private theorem fact291 : CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.compactSpace

private theorem fact292 : TopologicalSpace.SeparableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h473 : (TopologyByExample.CWComplexSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) → (CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) → (TopologicalSpace.SeparableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := by
    clear * -
    let X : Type _ := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
    intro h1 h2
    let : TopologyByExample.CWComplexSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h1
    let : CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h2
    exact («conditional_rule.cw-complex-compact-implies-separable» (X := X) : TopologicalSpace.SeparableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))
  have h472 : TopologicalSpace.SeparableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := propLogic32 (CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (TopologyByExample.CWComplexSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (TopologicalSpace.SeparableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) fact290 fact291 h473
  exact h472

private theorem fact293 : TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous

private theorem fact294 : T0Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h474 : (TopologicalSpace.SeparableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) → (TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) → (T0Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := by
    clear * -
    let X : Type _ := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
    intro h1 h2
    let : TopologicalSpace.SeparableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h2
    exact («conditional_rule.separable-cdh-implies-t0» (X := X) : T0Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))
  have h471 : T0Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := propLogic32 (TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (TopologicalSpace.SeparableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (T0Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) fact292 fact293 h474
  exact h471

private theorem fact295 : TopologicalSpace.MetrizableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.metrizableSpace

private theorem fact296 : T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h477 : (TopologicalSpace.MetrizableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) → (T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := by
    clear * -
    let X : Type _ := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
    intro h1
    let : TopologicalSpace.MetrizableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))
  have h476 : T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := propLogic2 (TopologicalSpace.MetrizableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) fact295 h477
  exact h476

private theorem fact297 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := by
  have h479 : (TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) → (TopologyByExample.AsphericalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := by
    clear * -
    let X : Type _ := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
    intro h1
    let : TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h1
    exact («conditional_rule.totally-path-disconnected-implies-aspherical» (X := X) : TopologyByExample.AsphericalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))
  have h478 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := propLogic8 (TopologyByExample.AsphericalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) fact287 h479
  exact h478

private theorem fact298 : ¬(Cardinal.mk (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) < Cardinal.continuum) := by
  have h480 : (T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) → (Cardinal.mk (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) < Cardinal.continuum) → (TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := by
    clear * -
    let X : Type _ := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
    intro h1 h2
    let : T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h1
    exact («conditional_rule.t2-cardinality-less-than-c-implies-totally-path-disconnected» (X := X) (h2 := h2) : TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))
  have h475 : ¬(Cardinal.mk (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) < Cardinal.continuum) := propLogic11 (Cardinal.mk (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) < Cardinal.continuum) (T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) fact296 fact297 h480
  exact h475

private theorem fact299 : Cardinal.mk (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = Cardinal.continuum := by
  have h481 : (SecondCountableTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) → (T0Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) → (¬(Cardinal.mk (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) < Cardinal.continuum)) → (Cardinal.mk (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = Cardinal.continuum) := by
    clear * -
    let X : Type _ := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
    intro h1 h2 h3
    let : SecondCountableTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h1
    let : T0Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h2
    exact («conditional_rule.second-countable-t0-not-smaller-than-continuum-implies-cardinality-c» (X := X) (h3 := h3) : Cardinal.mk (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = Cardinal.continuum)
  have h468 : Cardinal.mk (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = Cardinal.continuum := propLogic34 (Cardinal.mk (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = Cardinal.continuum) (Cardinal.mk (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) < Cardinal.continuum) (SecondCountableTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (T0Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) fact289 fact294 fact298 h481
  exact h468

private theorem fact300 : TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.fSpace

private theorem fact301 : CompactSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.compactSpace

private theorem fact302 : T2Space TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.t2Space

private theorem fact303 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space := by
  have h485 : (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) → (T2Space TopologyByExample.BetaHalfLineRemainder.Space) → (TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1 h2
    let : CompactSpace TopologyByExample.BetaHalfLineRemainder.Space := h1
    let : T2Space TopologyByExample.BetaHalfLineRemainder.Space := h2
    exact («conditional_rule.compact-hausdorff-implies-realcompact» (X := X) : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space)
  have h484 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space := propLogic1 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) fact301 fact302 h485
  exact h484

private theorem fact304 : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space := by
  have h486 : (TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space) → (CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1
    let : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space := h1
    exact («conditional_rule.realcompact-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space)
  have h483 : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space := propLogic0 (CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space) fact303 h486
  exact h483

private theorem fact305 : PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.preconnectedSpace

private theorem fact306 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineRemainder.not_countableChainCondition

private theorem fact307 : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) := by
  have h490 : (PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) → (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1
    let : PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space := h1
    exact («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h489 : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) := propLogic8 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) fact306 h490
  exact h489

private theorem fact308 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) := by
  have h491 : (IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) → (PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1
    let : IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space := h1
    exact («conditional_rule.indiscrete-implies-hyperconnected» (X := X) : PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space)
  have h488 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) := propLogic8 (PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) (IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) fact307 h491
  exact h488

private theorem fact309 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) := by
  have h492 : (PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space) → (ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) → (IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space := h1
    let : ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space := h2
    exact («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := X) : IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space)
  have h487 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) := propLogic37 (PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space) (IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) fact305 fact308 h492
  exact h487

private theorem fact310 : ¬(TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) := by
  have h493 : (CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space) → (TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) → (ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1 h2
    let : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space := h1
    let : TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space := h2
    exact («conditional_rule.completely-regular-strongly-zero-dimensional-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space)
  have h482 : ¬(TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) := propLogic24 (CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) fact304 fact309 h493
  exact h482

private theorem fact311 : T1Space TopologyByExample.BetaHalfLineRemainder.Space := by
  have h496 : (T2Space TopologyByExample.BetaHalfLineRemainder.Space) → (T1Space TopologyByExample.BetaHalfLineRemainder.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1
    let : T2Space TopologyByExample.BetaHalfLineRemainder.Space := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.BetaHalfLineRemainder.Space)
  have h495 : T1Space TopologyByExample.BetaHalfLineRemainder.Space := propLogic0 (T1Space TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) fact302 h496
  exact h495

private theorem fact312 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) := by
  have h498 : (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) → (CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space) → (T2Space TopologyByExample.BetaHalfLineRemainder.Space) → (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1 h2 h3
    let : TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space := h1
    let : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space := h2
    let : T2Space TopologyByExample.BetaHalfLineRemainder.Space := h3
    exact («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := X) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space))
  have h497 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) := propLogic40 (CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) fact300 fact304 fact302 h498
  exact h497

private theorem fact313 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space := by
  have h499 : (T1Space TopologyByExample.BetaHalfLineRemainder.Space) → (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space)) → (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1 h2
    let : T1Space TopologyByExample.BetaHalfLineRemainder.Space := h1
    exact («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := X) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space)
  have h494 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space := propLogic41 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space) (T1Space TopologyByExample.BetaHalfLineRemainder.Space) fact311 fact312 h499
  exact h494

private theorem fact314 : ¬(TopologyByExample.FullyT4Space TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_fullyT4Space

private theorem fact315 : TopologyByExample.MonotonicallyNormalSpace TopologyByExample.CohenModifiedPlank := TopologyByExample.CohenModifiedPlank.monotoneNormal

private theorem fact316 : TopologyByExample.ScatteredSpace TopologyByExample.ScatteredDoubleSolomon.Space := inferInstance

private theorem fact317 : CompletelyRegularSpace TopologyByExample.ScatteredDoubleSolomon.Space := inferInstance

private theorem fact318 : T0Space TopologyByExample.ScatteredDoubleSolomon.Space := by
  have h503 : (TopologyByExample.ScatteredSpace TopologyByExample.ScatteredDoubleSolomon.Space) → (T0Space TopologyByExample.ScatteredDoubleSolomon.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ScatteredDoubleSolomon.Space
    intro h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.ScatteredDoubleSolomon.Space := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space TopologyByExample.ScatteredDoubleSolomon.Space)
  have h502 : T0Space TopologyByExample.ScatteredDoubleSolomon.Space := propLogic2 (TopologyByExample.ScatteredSpace TopologyByExample.ScatteredDoubleSolomon.Space) (T0Space TopologyByExample.ScatteredDoubleSolomon.Space) fact316 h503
  exact h502

private theorem fact319 : ¬(TotallySeparatedSpace TopologyByExample.ScatteredDoubleSolomon.Space) := TopologyByExample.ScatteredDoubleSolomon.not_totallySeparatedSpace

private theorem fact320 : ¬(ZeroDimensionalSpace TopologyByExample.ScatteredDoubleSolomon.Space) := by
  have h504 : (ZeroDimensionalSpace TopologyByExample.ScatteredDoubleSolomon.Space) → (T0Space TopologyByExample.ScatteredDoubleSolomon.Space) → (TotallySeparatedSpace TopologyByExample.ScatteredDoubleSolomon.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ScatteredDoubleSolomon.Space
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.ScatteredDoubleSolomon.Space := h1
    let : T0Space TopologyByExample.ScatteredDoubleSolomon.Space := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.ScatteredDoubleSolomon.Space)
  have h501 : ¬(ZeroDimensionalSpace TopologyByExample.ScatteredDoubleSolomon.Space) := propLogic7 (T0Space TopologyByExample.ScatteredDoubleSolomon.Space) (TotallySeparatedSpace TopologyByExample.ScatteredDoubleSolomon.Space) (ZeroDimensionalSpace TopologyByExample.ScatteredDoubleSolomon.Space) fact318 fact319 h504
  exact h501

private theorem fact321 : ¬(TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.ScatteredDoubleSolomon.Space) := by
  have h505 : (CompletelyRegularSpace TopologyByExample.ScatteredDoubleSolomon.Space) → (TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.ScatteredDoubleSolomon.Space) → (ZeroDimensionalSpace TopologyByExample.ScatteredDoubleSolomon.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ScatteredDoubleSolomon.Space
    intro h1 h2
    let : CompletelyRegularSpace TopologyByExample.ScatteredDoubleSolomon.Space := h1
    let : TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.ScatteredDoubleSolomon.Space := h2
    exact («conditional_rule.completely-regular-strongly-zero-dimensional-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.ScatteredDoubleSolomon.Space)
  have h500 : ¬(TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.ScatteredDoubleSolomon.Space) := propLogic24 (CompletelyRegularSpace TopologyByExample.ScatteredDoubleSolomon.Space) (TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.ScatteredDoubleSolomon.Space) (ZeroDimensionalSpace TopologyByExample.ScatteredDoubleSolomon.Space) fact317 fact320 h505
  exact h500

private theorem fact322 : Cardinal.mk (TopologyByExample.LineWithOrigins (Set ℝ)) = 2 ^ Cardinal.continuum := TopologyByExample.ManyOriginsCardinality.cardinal

private theorem fact323 : TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins (Set ℝ)) ℝ := by
  have h508 : TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins (Set ℝ)) ℝ := (by
    let I := Set ℝ
    exact (TopologyByExample.LocalModels.line_origins))
  exact h508

private theorem fact324 : TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins (Set ℝ)) := by
  have h509 : (TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins (Set ℝ)) ℝ) → (TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins (Set ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.LineWithOrigins (Set ℝ)
    intro h1
    exact («conditional_rule.locally-one-euclidean-implies-locally-n-euclidean» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins (Set ℝ)))
  have h507 : TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins (Set ℝ)) := propLogic0 (TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins (Set ℝ))) (TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins (Set ℝ)) ℝ) fact323 h509
  exact h507

private theorem fact325 : TopologyByExample.LocalModels.Variable false (TopologyByExample.LineWithOrigins (Set ℝ)) := by
  have h510 : (TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins (Set ℝ))) → (TopologyByExample.LocalModels.Variable false (TopologyByExample.LineWithOrigins (Set ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.LineWithOrigins (Set ℝ)
    intro h1
    exact («conditional_rule.locally-n-euclidean-implies-locally-euclidean» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Variable false (TopologyByExample.LineWithOrigins (Set ℝ)))
  have h506 : TopologyByExample.LocalModels.Variable false (TopologyByExample.LineWithOrigins (Set ℝ)) := propLogic0 (TopologyByExample.LocalModels.Variable false (TopologyByExample.LineWithOrigins (Set ℝ))) (TopologyByExample.LocalModels.Fixed false (TopologyByExample.LineWithOrigins (Set ℝ))) fact324 h510
  exact h506

private theorem fact326 : ∃ s : Set (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.CoverMore.particular

private theorem fact327 : PreirreducibleSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) := by
  have h512 : PreirreducibleSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h512

private theorem fact328 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) := by
  have h513 : (PreirreducibleSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)
    intro h1
    let : PreirreducibleSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))
  have h511 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) := propLogic2 (PreirreducibleSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) fact327 h513
  exact h511

private theorem fact329 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup

private theorem fact330 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ℚ)) := by
  have h515 : ((TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ℚ)) ↔ (TopologyByExample.CompactOpenHomeoGroup ℚ)) := by
    clear * -
    let X : Type _ := ℚ
    exact («conditional_rule.open-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ℚ)) ↔ (TopologyByExample.CompactOpenHomeoGroup ℚ))
  have h514 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ℚ)) := propLogic42 (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ℚ)) (TopologyByExample.CompactOpenHomeoGroup ℚ) fact329 h515
  exact h514

private theorem fact331 : SeqCompactSpace (TopologyByExample.OpenExtension ℚ) := by
  have h517 : (((SeqCompactSpace (TopologyByExample.OpenExtension ℚ)))) := by
    clear * -
    let X : Type _ := ℚ
    exact («conditional_rule.open-extension-sequentially-compact» (X := X) : ((SeqCompactSpace (TopologyByExample.OpenExtension ℚ))))
  have h516 : SeqCompactSpace (TopologyByExample.OpenExtension ℚ) := propLogic43 (SeqCompactSpace (TopologyByExample.OpenExtension ℚ)) h517
  exact h516

private theorem fact332 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.abelian

private theorem fact333 : Countable TopologyByExample.Spaces.SparseGapGrid.X := inferInstance

private theorem fact334 : T1Space TopologyByExample.Spaces.SparseGapGrid.X := inferInstance

private theorem fact335 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h522 : (Countable TopologyByExample.Spaces.SparseGapGrid.X) → (T1Space TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : T1Space TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.countable-t1-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h521 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic9 (Countable TopologyByExample.Spaces.SparseGapGrid.X) (T1Space TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) fact333 fact334 h522
  exact h521

private theorem fact336 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.Theorems.MediumCluster9MainClosures.sparseGapGrid_not_weaklyLocallyCompactSpace

private theorem fact337 : ¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h524 : (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) → (WeaklyLocallyCompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.discrete-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h523 : ¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := propLogic10 (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) (WeaklyLocallyCompactSpace TopologyByExample.Spaces.SparseGapGrid.X) fact336 h524
  exact h523

private theorem fact338 : ¬(LocallyPathConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h525 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) → (LocallyPathConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) → (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : LocallyPathConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)
  have h520 : ¬(LocallyPathConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic16 (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) (LocallyPathConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) fact335 fact337 h525
  exact h520

private theorem fact339 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.Spaces.SparseGapGrid.X)) := by
  have h526 : (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.Spaces.SparseGapGrid.X)) → (LocallyPathConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    exact («conditional_rule.lc-one-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h519 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.Spaces.SparseGapGrid.X)) := propLogic10 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.Spaces.SparseGapGrid.X)) (LocallyPathConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) fact338 h526
  exact h519

private theorem fact340 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.Spaces.SparseGapGrid.X)) := by
  have h527 : (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.Spaces.SparseGapGrid.X)) → (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    exact («conditional_rule.locally-simply-connected-implies-lc-one» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.Spaces.SparseGapGrid.X))
  have h518 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.Spaces.SparseGapGrid.X)) := propLogic8 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.Spaces.SparseGapGrid.X)) (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.Spaces.SparseGapGrid.X)) fact339 h527
  exact h518

/-- `one-point-space` realizes `acyclic countable-sets-closed`. -/
theorem face0006 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AcyclicSpace X) ∧ (TopologyByExample.CountableSetsClosed X) := by
  exact ⟨(Unit), inferInstance, fact1, fact3⟩
assert_standard_axioms face0006

/-- `one-point-space` realizes `anticompact topological-manifold-with-boundary`. -/
theorem face0072 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(Unit), inferInstance, fact4, point_manifold⟩
assert_standard_axioms face0072

/-- `one-point-space` realizes `biconnected locally-euclidean`. -/
theorem face0127 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (TopologyByExample.LocalModels.Variable false X) := by
  exact ⟨(Unit), inferInstance, fact5, fact7⟩
assert_standard_axioms face0127

/-- `one-point-space` realizes `biconnected locally-euclidean-half-space`. -/
theorem face0128 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (TopologyByExample.LocalModels.Variable true X) := by
  have d0 : TopologyByExample.LocalModels.Fixed true Unit := (@imp0008 (Unit) inferInstance point_manifold)
  have d1 : TopologyByExample.LocalModels.Variable true Unit := (@imp0009 (Unit) inferInstance d0)
  exact ⟨(Unit), inferInstance, fact5, d1⟩
assert_standard_axioms face0128

/-- `one-point-space` realizes `biconnected locally-n-euclidean`. -/
theorem face0129 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (TopologyByExample.LocalModels.Fixed false X) := by
  exact ⟨(Unit), inferInstance, fact5, fact6⟩
assert_standard_axioms face0129

/-- `one-point-space` realizes `biconnected topological-manifold-with-boundary`. -/
theorem face0130 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(Unit), inferInstance, fact5, point_manifold⟩
assert_standard_axioms face0130

/-- `one-point-space` realizes `complete-linearly-orderable countable-sets-closed`. -/
theorem face0259 : ∃ (X : Type) (_ : TopologicalSpace X), (∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) ∧ (TopologyByExample.CountableSetsClosed X) := by
  exact ⟨(Unit), inferInstance, fact11, fact3⟩
assert_standard_axioms face0259

/-- `one-point-space` realizes `contractible countable-sets-closed`. -/
theorem face0299 : ∃ (X : Type) (_ : TopologicalSpace X), (ContractibleSpace X) ∧ (TopologyByExample.CountableSetsClosed X) := by
  exact ⟨(Unit), inferInstance, fact0, fact3⟩
assert_standard_axioms face0299

/-- `one-point-space` realizes `countable-endomorphisms locally-euclidean`. -/
theorem face0327 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableEndomorphisms X) ∧ (TopologyByExample.LocalModels.Variable false X) := by
  exact ⟨(Unit), inferInstance, fact12, fact7⟩
assert_standard_axioms face0327

/-- `one-point-space` realizes `countable-endomorphisms locally-euclidean-half-space`. -/
theorem face0328 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableEndomorphisms X) ∧ (TopologyByExample.LocalModels.Variable true X) := by
  have d0 : TopologyByExample.LocalModels.Fixed true Unit := (@imp0008 (Unit) inferInstance point_manifold)
  have d1 : TopologyByExample.LocalModels.Variable true Unit := (@imp0009 (Unit) inferInstance d0)
  exact ⟨(Unit), inferInstance, fact12, d1⟩
assert_standard_axioms face0328

/-- `one-point-space` realizes `countable-endomorphisms topological-manifold`. -/
theorem face0330 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableEndomorphisms X) ∧ (TopologyByExample.LocalModels.Manifold false X) := by
  exact ⟨(Unit), inferInstance, fact12, fact15⟩
assert_standard_axioms face0330

/-- `one-point-space` realizes `countable-sets-closed rationally-acyclic`. -/
theorem face0367 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (TopologyByExample.RationallyAcyclicSpace X) := by
  exact ⟨(Unit), inferInstance, fact3, fact16⟩
assert_standard_axioms face0367

/-- `one-point-space` realizes `countable-sets-closed simply-connected`. -/
theorem face0370 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (SimplyConnectedSpace X) := by
  exact ⟨(Unit), inferInstance, fact3, fact17⟩
assert_standard_axioms face0370

/-- `one-point-space` realizes `countable-sets-closed weakly-contractible`. -/
theorem face0372 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(Unit), inferInstance, fact3, fact18⟩
assert_standard_axioms face0372

/-- `one-point-space` realizes `dieudonne-complete has-focal-point`. -/
theorem face0431 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DieudonneCompleteSpace X) ∧ (TopologyByExample.HasFocalPoint X) := by
  exact ⟨(Unit), inferInstance, fact19, fact21⟩
assert_standard_axioms face0431

/-- `one-point-space` realizes `embedded-arc-connected has-isolated-point`. -/
theorem face0476 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArcConnectedSpace X) ∧ (TopologyByExample.HasIsolatedPoint X) := by
  exact ⟨(Unit), inferInstance, fact22, fact23⟩
assert_standard_axioms face0476

/-- `one-point-space` realizes `f-space topological-manifold-with-boundary`. -/
theorem face0504 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FSpace X) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(Unit), inferInstance, fact24, point_manifold⟩
assert_standard_axioms face0504

/-- `one-point-space` realizes `finite-cantor-bendixson-rank weakly-contractible`. -/
theorem face0509 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FiniteCantorBendixsonRankSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(Unit), inferInstance, fact25, fact18⟩
assert_standard_axioms face0509

/-- `one-point-space` realizes `fixed-point-property omega-rothberger`. -/
theorem face0525 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FixedPointProperty X) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence Unit := Classical.byContradiction (fun hx ↦ (@k3_1 (Unit) inferInstance fact27 hx))
  exact ⟨(Unit), inferInstance, fact26, d0⟩
assert_standard_axioms face0525

/-- `one-point-space` realizes `fixed-point-property topological-manifold`. -/
theorem face0527 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FixedPointProperty X) ∧ (TopologyByExample.LocalModels.Manifold false X) := by
  exact ⟨(Unit), inferInstance, fact26, fact15⟩
assert_standard_axioms face0527

/-- `one-point-space` realizes `has-cofinite-topology homeomorphism-fixed-point-property`. -/
theorem face0557 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasCofiniteTopology X) ∧ (TopologyByExample.HomeomorphismFixedPointProperty X) := by
  exact ⟨(Unit), inferInstance, fact28, fact29⟩
assert_standard_axioms face0557

/-- `one-point-space` realizes `has-dispersion-point k-omega-3-space`. -/
theorem face0567 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasDispersionPoint X) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Unit), inferInstance, fact30, fact31⟩
assert_standard_axioms face0567

/-- `one-point-space` realizes `has-focal-point k-omega-3-space`. -/
theorem face0573 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasFocalPoint X) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Unit), inferInstance, fact21, fact31⟩
assert_standard_axioms face0573

/-- `one-point-space` realizes `has-isolated-point uniquely-homogeneous`. -/
theorem face0584 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasIsolatedPoint X) ∧ (TopologyByExample.UniquelyHomogeneousSpace X) := by
  exact ⟨(Unit), inferInstance, fact23, fact32⟩
assert_standard_axioms face0584

/-- `one-point-space` realizes `locally-euclidean spectral`. -/
theorem face0760 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable false X) ∧ (SpectralSpace X) := by
  exact ⟨(Unit), inferInstance, fact7, fact33⟩
assert_standard_axioms face0760

/-- `one-point-space` realizes `locally-euclidean totally-disconnected`. -/
theorem face0761 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable false X) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(Unit), inferInstance, fact7, fact34⟩
assert_standard_axioms face0761

/-- `one-point-space` realizes `locally-euclidean-half-space scattered`. -/
theorem face0770 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable true X) ∧ (TopologyByExample.ScatteredSpace X) := by
  have d0 : TopologyByExample.LocalModels.Fixed true Unit := (@imp0008 (Unit) inferInstance point_manifold)
  have d1 : TopologyByExample.LocalModels.Variable true Unit := (@imp0009 (Unit) inferInstance d0)
  exact ⟨(Unit), inferInstance, d1, fact35⟩
assert_standard_axioms face0770

/-- `one-point-space` realizes `locally-euclidean-half-space ultraparacompact`. -/
theorem face0771 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable true X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  have d0 : TopologyByExample.LocalModels.Fixed true Unit := (@imp0008 (Unit) inferInstance point_manifold)
  have d1 : TopologyByExample.LocalModels.Variable true Unit := (@imp0009 (Unit) inferInstance d0)
  exact ⟨(Unit), inferInstance, d1, fact36⟩
assert_standard_axioms face0771

/-- `one-point-space` realizes `locally-n-euclidean scattered`. -/
theorem face0792 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed false X) ∧ (TopologyByExample.ScatteredSpace X) := by
  exact ⟨(Unit), inferInstance, fact6, fact35⟩
assert_standard_axioms face0792

/-- `one-point-space` realizes `locally-n-euclidean spectral`. -/
theorem face0793 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed false X) ∧ (SpectralSpace X) := by
  exact ⟨(Unit), inferInstance, fact6, fact33⟩
assert_standard_axioms face0793

/-- `one-point-space` realizes `locally-n-euclidean strategically-rothberger`. -/
theorem face0794 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed false X) ∧ (TopologyByExample.CoverGames.Wins .point .one .history X) := by
  exact ⟨(Unit), inferInstance, fact6, fact37⟩
assert_standard_axioms face0794

/-- `one-point-space` realizes `locally-n-euclidean totally-disconnected`. -/
theorem face0795 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed false X) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(Unit), inferInstance, fact6, fact34⟩
assert_standard_axioms face0795

/-- `one-point-space` realizes `locally-n-euclidean ultraparacompact`. -/
theorem face0796 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed false X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(Unit), inferInstance, fact6, fact36⟩
assert_standard_axioms face0796

/-- `one-point-space` realizes `locally-n-euclidean-half-space markov-rothberger`. -/
theorem face0800 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed true X) ∧ (TopologyByExample.CoverGames.Wins .point .one .current X) := by
  have d0 : TopologyByExample.LocalModels.Fixed true Unit := (@imp0008 (Unit) inferInstance point_manifold)
  exact ⟨(Unit), inferInstance, d0, fact38⟩
assert_standard_axioms face0800

/-- `one-point-space` realizes `locally-n-euclidean-half-space omega-rothberger`. -/
theorem face0801 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed true X) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.LocalModels.Fixed true Unit := (@imp0008 (Unit) inferInstance point_manifold)
  have d1 : TopologyByExample.CoverGames.Wins .omega .one .sequence Unit := Classical.byContradiction (fun hx ↦ (@k3_1 (Unit) inferInstance fact27 hx))
  exact ⟨(Unit), inferInstance, d0, d1⟩
assert_standard_axioms face0801

/-- `one-point-space` realizes `locally-n-euclidean-half-space spectral`. -/
theorem face0802 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed true X) ∧ (SpectralSpace X) := by
  have d0 : TopologyByExample.LocalModels.Fixed true Unit := (@imp0008 (Unit) inferInstance point_manifold)
  exact ⟨(Unit), inferInstance, d0, fact33⟩
assert_standard_axioms face0802

/-- `one-point-space` realizes `locally-n-euclidean-half-space ultraparacompact`. -/
theorem face0804 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed true X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  have d0 : TopologyByExample.LocalModels.Fixed true Unit := (@imp0008 (Unit) inferInstance point_manifold)
  exact ⟨(Unit), inferInstance, d0, fact36⟩
assert_standard_axioms face0804

/-- `one-point-space` realizes `omega-rothberger topological-manifold`. -/
theorem face0871 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∧ (TopologyByExample.LocalModels.Manifold false X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence Unit := Classical.byContradiction (fun hx ↦ (@k3_1 (Unit) inferInstance fact27 hx))
  exact ⟨(Unit), inferInstance, d0, fact15⟩
assert_standard_axioms face0871

/-- `one-point-space` realizes `omega-rothberger topological-manifold-with-boundary`. -/
theorem face0872 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence Unit := Classical.byContradiction (fun hx ↦ (@k3_1 (Unit) inferInstance fact27 hx))
  exact ⟨(Unit), inferInstance, d0, point_manifold⟩
assert_standard_axioms face0872

/-- `one-point-space` realizes `punctiform semilocally-contractible`. -/
theorem face0928 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.PunctiformSpace X) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(Unit), inferInstance, fact39, fact41⟩
assert_standard_axioms face0928

/-- `one-point-space` realizes `punctiform weakly-contractible`. -/
theorem face0929 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.PunctiformSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(Unit), inferInstance, fact39, fact18⟩
assert_standard_axioms face0929

/-- `one-point-space` realizes `punctiform weakly-locally-contractible`. -/
theorem face0930 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.PunctiformSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(Unit), inferInstance, fact39, fact40⟩
assert_standard_axioms face0930

/-- `one-point-space` realizes `punctiform weakly-locally-simply-connected`. -/
theorem face0931 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.PunctiformSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  exact ⟨(Unit), inferInstance, fact39, fact42⟩
assert_standard_axioms face0931

/-- `one-point-space` realizes `rothberger topological-manifold`. -/
theorem face0947 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .one .sequence X) ∧ (TopologyByExample.LocalModels.Manifold false X) := by
  exact ⟨(Unit), inferInstance, fact43, fact15⟩
assert_standard_axioms face0947

/-- `one-point-space` realizes `rothberger topological-manifold-with-boundary`. -/
theorem face0948 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .one .sequence X) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(Unit), inferInstance, fact43, point_manifold⟩
assert_standard_axioms face0948

/-- `one-point-space` realizes `scattered simply-connected`. -/
theorem face0950 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ScatteredSpace X) ∧ (SimplyConnectedSpace X) := by
  exact ⟨(Unit), inferInstance, fact35, fact17⟩
assert_standard_axioms face0950

/-- `one-point-space` realizes `semilocally-contractible sequentially-discrete`. -/
theorem face0956 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.SemiContractible (X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(Unit), inferInstance, fact41, fact44⟩
assert_standard_axioms face0956

/-- `one-point-space` realizes `semilocally-contractible stone-space`. -/
theorem face0958 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.SemiContractible (X)) ∧ (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) := by
  exact ⟨(Unit), inferInstance, fact41, fact45⟩
assert_standard_axioms face0958

/-- `one-point-space` realizes `semilocally-contractible stonean`. -/
theorem face0959 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.SemiContractible (X)) ∧ (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) := by
  exact ⟨(Unit), inferInstance, fact41, fact46⟩
assert_standard_axioms face0959

/-- `one-point-space` realizes `semilocally-contractible totally-disconnected`. -/
theorem face0960 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.SemiContractible (X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(Unit), inferInstance, fact41, fact34⟩
assert_standard_axioms face0960

/-- `one-point-space` realizes `semilocally-contractible totally-path-disconnected`. -/
theorem face0961 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.SemiContractible (X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(Unit), inferInstance, fact41, fact47⟩
assert_standard_axioms face0961

/-- `one-point-space` realizes `semilocally-contractible totally-separated`. -/
theorem face0962 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.SemiContractible (X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(Unit), inferInstance, fact41, fact48⟩
assert_standard_axioms face0962

/-- `one-point-space` realizes `semilocally-contractible ultrametrizable`. -/
theorem face0963 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.SemiContractible (X)) ∧ (TopologyByExample.UltrametrizableSpace X) := by
  exact ⟨(Unit), inferInstance, fact41, fact49⟩
assert_standard_axioms face0963

/-- `one-point-space` realizes `sequentially-discrete weakly-contractible`. -/
theorem face0975 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.SequentiallyDiscreteSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(Unit), inferInstance, fact44, fact18⟩
assert_standard_axioms face0975

/-- `one-point-space` realizes `sequentially-discrete weakly-locally-contractible`. -/
theorem face0976 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.SequentiallyDiscreteSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(Unit), inferInstance, fact44, fact40⟩
assert_standard_axioms face0976

/-- `one-point-space` realizes `sequentially-discrete weakly-locally-simply-connected`. -/
theorem face0977 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.SequentiallyDiscreteSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  exact ⟨(Unit), inferInstance, fact44, fact42⟩
assert_standard_axioms face0977

/-- `one-point-space` realizes `stonean weakly-locally-simply-connected`. -/
theorem face0995 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) ∧ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  exact ⟨(Unit), inferInstance, fact46, fact42⟩
assert_standard_axioms face0995

/-- `one-point-space` realizes `strongly-connected topological-manifold`. -/
theorem face1002 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.StronglyConnectedSpace X) ∧ (TopologyByExample.LocalModels.Manifold false X) := by
  exact ⟨(Unit), inferInstance, fact50, fact15⟩
assert_standard_axioms face1002

/-- `one-point-space` realizes `strongly-connected topological-manifold-with-boundary`. -/
theorem face1003 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.StronglyConnectedSpace X) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(Unit), inferInstance, fact50, point_manifold⟩
assert_standard_axioms face1003

/-- `one-point-space` realizes `subsingleton weakly-contractible`. -/
theorem face1009 : ∃ (X : Type) (_ : TopologicalSpace X), (Subsingleton X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(Unit), inferInstance, fact2, fact18⟩
assert_standard_axioms face1009

/-- `one-point-space` realizes `topological-manifold ultrametrizable`. -/
theorem face1017 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Manifold false X) ∧ (TopologyByExample.UltrametrizableSpace X) := by
  exact ⟨(Unit), inferInstance, fact15, fact49⟩
assert_standard_axioms face1017

/-- `one-point-space` realizes `topological-manifold ultraparacompact`. -/
theorem face1018 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Manifold false X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(Unit), inferInstance, fact15, fact36⟩
assert_standard_axioms face1018

/-- `one-point-space` realizes `topological-manifold-with-boundary totally-disconnected`. -/
theorem face1020 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Manifold true X) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(Unit), inferInstance, point_manifold, fact34⟩
assert_standard_axioms face1020

/-- `one-point-space` realizes `totally-disconnected weakly-contractible`. -/
theorem face1023 : ∃ (X : Type) (_ : TopologicalSpace X), (TotallyDisconnectedSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(Unit), inferInstance, fact34, fact18⟩
assert_standard_axioms face1023

/-- `one-point-space` realizes `totally-disconnected weakly-locally-contractible`. -/
theorem face1024 : ∃ (X : Type) (_ : TopologicalSpace X), (TotallyDisconnectedSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(Unit), inferInstance, fact34, fact40⟩
assert_standard_axioms face1024

/-- `one-point-space` realizes `totally-path-disconnected weakly-contractible`. -/
theorem face1028 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.TotallyPathDisconnectedSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(Unit), inferInstance, fact47, fact18⟩
assert_standard_axioms face1028

/-- `one-point-space` realizes `totally-path-disconnected weakly-locally-contractible`. -/
theorem face1029 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.TotallyPathDisconnectedSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(Unit), inferInstance, fact47, fact40⟩
assert_standard_axioms face1029

/-- `one-point-space` realizes `totally-separated weakly-contractible`. -/
theorem face1033 : ∃ (X : Type) (_ : TopologicalSpace X), (TotallySeparatedSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(Unit), inferInstance, fact48, fact18⟩
assert_standard_axioms face1033

/-- `one-point-space` realizes `totally-separated weakly-locally-simply-connected`. -/
theorem face1034 : ∃ (X : Type) (_ : TopologicalSpace X), (TotallySeparatedSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  exact ⟨(Unit), inferInstance, fact48, fact42⟩
assert_standard_axioms face1034

/-- `one-point-space` realizes `~cardinality-c topological-manifold-with-boundary`. -/
theorem face1151 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X = Cardinal.continuum)) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(Unit), inferInstance, fact51, point_manifold⟩
assert_standard_axioms face1151

/-- `one-point-space` realizes `~dispersion-free k-omega-3-space`. -/
theorem face1316 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(¬ TopologyByExample.HasDispersionPoint X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(Unit), inferInstance, fact52, fact31⟩
assert_standard_axioms face1316

/-- `one-point-space` realizes `~dispersion-free topological-manifold-with-boundary`. -/
theorem face1317 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(¬ TopologyByExample.HasDispersionPoint X)) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(Unit), inferInstance, fact52, point_manifold⟩
assert_standard_axioms face1317

/-- `misra-e0` realizes `anticompact ~ultranormal`. -/
theorem face0083 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact56, fact61⟩
assert_standard_axioms face0083

/-- `misra-e0` realizes `basically-disconnected ~connected-quasicomponents`. -/
theorem face0111 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (¬(TopologyByExample.ConnectedQuasicomponents X)) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact62, fact67⟩
assert_standard_axioms face0111

/-- `misra-e0` realizes `closed-retracts ~tychonoff-space`. -/
theorem face0247 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ClosedRetracts X) ∧ (¬(CompletelyRegularSpace X ∧ T2Space X)) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact68, fact72⟩
assert_standard_axioms face0247

/-- `misra-e0` realizes `countable-sets-closed ~door`. -/
theorem face0375 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.DoorSpace X)) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact73, fact78⟩
assert_standard_axioms face0375

/-- `misra-e0` realizes `countable-sets-closed ~normal`. -/
theorem face0390 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(NormalSpace X)) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact73, fact60⟩
assert_standard_axioms face0390

/-- `misra-e0` realizes `kc-square ~shrinking`. -/
theorem face0714 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.KCSquare X) ∧ (¬(TopologyByExample.ShrinkingSpace X)) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact79, fact80⟩
assert_standard_axioms face0714

/-- `misra-e0` realizes `p-space ~ultranormal`. -/
theorem face0904 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.PSpace X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact53, fact61⟩
assert_standard_axioms face0904

/-- `misra-e0` realizes `punctiform ~regular-hausdorff`. -/
theorem face0932 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.PunctiformSpace X) ∧ (¬(RegularSpace X ∧ T2Space X)) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact81, fact83⟩
assert_standard_axioms face0932

/-- `misra-e0` realizes `semi-hausdorff ~urysohn`. -/
theorem face0955 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.SemiHausdorffSpace X) ∧ (¬(T25Space X)) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact84, fact65⟩
assert_standard_axioms face0955

/-- `misra-e0` realizes `sequentially-discrete ~strongly-locally-homogeneous`. -/
theorem face0980 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.SequentiallyDiscreteSpace X) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact85, fact87⟩
assert_standard_axioms face0980

/-- `misra-e0` realizes `totally-disconnected ~tychonoff-space`. -/
theorem face1025 : ∃ (X : Type) (_ : TopologicalSpace X), (TotallyDisconnectedSpace X) ∧ (¬(CompletelyRegularSpace X ∧ T2Space X)) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact64, fact72⟩
assert_standard_axioms face1025

/-- `misra-e0` realizes `totally-path-disconnected ~weakly-infinite-dimensional`. -/
theorem face1031 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.TotallyPathDisconnectedSpace X) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact88, fact89⟩
assert_standard_axioms face1031

/-- `misra-e0` realizes `unique-sequential-limits ~urysohn`. -/
theorem face1043 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.UniqueSequentialLimitsSpace X) ∧ (¬(T25Space X)) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact91, fact65⟩
assert_standard_axioms face1043

/-- `misra-e0` realizes `~bihomogeneous sequentially-discrete`. -/
theorem face1127 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.BihomogeneousSpace X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact93, fact85⟩
assert_standard_axioms face1127

/-- `misra-e0` realizes `~collectionwise-normal totally-disconnected`. -/
theorem face1187 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CollectionwiseNormalSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact94, fact64⟩
assert_standard_axioms face1187

/-- `misra-e0` realizes `~completely-regular r1`. -/
theorem face1216 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompletelyRegularSpace X)) ∧ (R1Space X) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact71, fact95⟩
assert_standard_axioms face1216

/-- `misra-e0` realizes `~connected-quasicomponents k1-hausdorff`. -/
theorem face1222 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ConnectedQuasicomponents X)) ∧ (TopologyByExample.CompactTests.KOneHausdorff X) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact67, fact96⟩
assert_standard_axioms face1222

/-- `misra-e0` realizes `~countable-tightness totally-disconnected`. -/
theorem face1277 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablyTightSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact97, fact64⟩
assert_standard_axioms face1277

/-- `misra-e0` realizes `~countably-paracompact punctiform`. -/
theorem face1287 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablyParacompactSpace X)) ∧ (TopologyByExample.PunctiformSpace X) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact59, fact81⟩
assert_standard_axioms face1287

/-- `misra-e0` realizes `~developable totally-disconnected`. -/
theorem face1306 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Develop.Developable X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact99, fact64⟩
assert_standard_axioms face1306

/-- `misra-e0` realizes `~door sequentially-discrete`. -/
theorem face1324 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.DoorSpace X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact78, fact85⟩
assert_standard_axioms face1324

/-- `misra-e0` realizes `~functionally-hausdorff kc-square`. -/
theorem face1381 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FunctionallyHausdorffSpace X)) ∧ (TopologyByExample.KCSquare X) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact70, fact79⟩
assert_standard_axioms face1381

/-- `misra-e0` realizes `~functionally-hausdorff t2`. -/
theorem face1383 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FunctionallyHausdorffSpace X)) ∧ (T2Space X) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact70, fact54⟩
assert_standard_axioms face1383

/-- `misra-e0` realizes `~k2-space totally-disconnected`. -/
theorem face1467 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactlyGeneratedSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact101, fact64⟩
assert_standard_axioms face1467

/-- `misra-e0` realizes `~open-orbits sequentially-discrete`. -/
theorem face1555 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.OpenOrbitsSpace X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact86, fact85⟩
assert_standard_axioms face1555

/-- `misra-e0` realizes `~proximal totally-disconnected`. -/
theorem face1569 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ProximalSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact102, fact64⟩
assert_standard_axioms face1569

/-- `misra-e0` realizes `~regular-hausdorff totally-disconnected`. -/
theorem face1593 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(RegularSpace X ∧ T2Space X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact83, fact64⟩
assert_standard_axioms face1593

/-- `misra-e0` realizes `~shrinking totally-path-disconnected`. -/
theorem face1616 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ShrinkingSpace X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact80, fact88⟩
assert_standard_axioms face1616

/-- `misra-e0` realizes `~strongly-collectionwise-normal totally-path-disconnected`. -/
theorem face1635 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.StronglyCollectionwiseNormalSpace X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.MisraE0), inferInstance, fact103, fact88⟩
assert_standard_axioms face1635

/-- `cocountable-reals` realizes `countable-sets-closed ~has-countable-dispersion-set`. -/
theorem face0380 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.HasCountableDispersionSet X)) := by
  exact ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact104, fact105⟩
assert_standard_axioms face0380

/-- `cocountable-reals` realizes `countable-sets-closed ~scattered`. -/
theorem face0392 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.ScatteredSpace X)) := by
  exact ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact104, fact108⟩
assert_standard_axioms face0392

/-- `cocountable-reals` realizes `countable-sets-closed ~sober`. -/
theorem face0394 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.SoberSpace X)) := by
  exact ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact104, fact107⟩
assert_standard_axioms face0394

/-- `cocountable-reals` realizes `k1-hausdorff ~locally-hausdorff`. -/
theorem face0699 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOneHausdorff X) ∧ (¬(TopologyByExample.LocallyHausdorffSpace X)) := by
  have d0 : TopologyByExample.CompactTests.KOneHausdorff (TopologyByExample.CocountableTopology ℝ) := Classical.byContradiction (fun hx ↦ (@r7_2 (TopologyByExample.CocountableTopology ℝ) inferInstance fact110 hx))
  exact ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, d0, fact113⟩
assert_standard_axioms face0699

/-- `cocountable-reals` realizes `k1-hausdorff ~quasi-sober`. -/
theorem face0700 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOneHausdorff X) ∧ (¬(QuasiSober X)) := by
  have d0 : TopologyByExample.CompactTests.KOneHausdorff (TopologyByExample.CocountableTopology ℝ) := Classical.byContradiction (fun hx ↦ (@r7_2 (TopologyByExample.CocountableTopology ℝ) inferInstance fact110 hx))
  exact ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, d0, fact112⟩
assert_standard_axioms face0700

/-- `cocountable-reals` realizes `k1-hausdorff ~semi-hausdorff`. -/
theorem face0701 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOneHausdorff X) ∧ (¬(TopologyByExample.SemiHausdorffSpace X)) := by
  have d0 : TopologyByExample.CompactTests.KOneHausdorff (TopologyByExample.CocountableTopology ℝ) := Classical.byContradiction (fun hx ↦ (@r7_2 (TopologyByExample.CocountableTopology ℝ) inferInstance fact110 hx))
  exact ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, d0, fact117⟩
assert_standard_axioms face0701

/-- `cocountable-reals` realizes `kc-square ~quasi-sober`. -/
theorem face0712 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.KCSquare X) ∧ (¬(QuasiSober X)) := by
  exact ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact110, fact112⟩
assert_standard_axioms face0712

/-- `cocountable-reals` realizes `~closed-retracts k1-hausdorff`. -/
theorem face1164 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ClosedRetracts X)) ∧ (TopologyByExample.CompactTests.KOneHausdorff X) := by
  have d0 : TopologyByExample.CompactTests.KOneHausdorff (TopologyByExample.CocountableTopology ℝ) := Classical.byContradiction (fun hx ↦ (@r7_2 (TopologyByExample.CocountableTopology ℝ) inferInstance fact110 hx))
  exact ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact118, d0⟩
assert_standard_axioms face1164

/-- `cocountable-reals` realizes `~closed-retracts kc-square`. -/
theorem face1167 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ClosedRetracts X)) ∧ (TopologyByExample.KCSquare X) := by
  exact ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact118, fact110⟩
assert_standard_axioms face1167

/-- `cocountable-reals` realizes `~closed-retracts strongly-kc`. -/
theorem face1168 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ClosedRetracts X)) ∧ (TopologyByExample.StronglyKCSpace X) := by
  exact ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact118, fact119⟩
assert_standard_axioms face1168

/-- `cocountable-reals` realizes `~closed-retracts weak-hausdorff`. -/
theorem face1169 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ClosedRetracts X)) ∧ (TopologyByExample.WeakHausdorffSpace X) := by
  exact ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact118, fact121⟩
assert_standard_axioms face1169

/-- `cocountable-reals` realizes `~compact-open-homeo-group sequentially-discrete`. -/
theorem face1209 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactOpenHomeoGroup X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact122, fact123⟩
assert_standard_axioms face1209

/-- `cocountable-reals` realizes `~completely-regular strongly-2-homogeneous`. -/
theorem face1217 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompletelyRegularSpace X)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace X) := by
  exact ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact128, fact129⟩
assert_standard_axioms face1217

/-- `cocountable-reals` realizes `~k1-space strongly-connected`. -/
theorem face1460 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactlyCoherentSpace X)) ∧ (TopologyByExample.StronglyConnectedSpace X) := by
  exact ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact131, fact132⟩
assert_standard_axioms face1460

/-- `cocountable-reals` realizes `~semiregular strongly-2-homogeneous`. -/
theorem face1612 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SemiregularSpace X)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace X) := by
  exact ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact134, fact129⟩
assert_standard_axioms face1612

/-- `cocountable-reals` realizes `~sigma-relatively-compact strategically-rothberger`. -/
theorem face1627 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.SigmaRelative X)) ∧ (TopologyByExample.CoverGames.Wins .point .one .history X) := by
  exact ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact135, fact136⟩
assert_standard_axioms face1627

/-- `real-power` realizes `acyclic nowhere-locally-compact`. -/
theorem face0007 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AcyclicSpace X) ∧ (TopologyByExample.NowhereLocallyCompactSpace X) := by
  exact ⟨(ℕ → ℝ), inferInstance, fact138, fact139⟩
assert_standard_axioms face0007

/-- `real-power` realizes `finitely-generated-homology ~strategically-menger`. -/
theorem face0516 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FinitelyGeneratedHomologySpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .point .fin .history X)) := by
  exact ⟨(ℕ → ℝ), inferInstance, fact140, fact143⟩
assert_standard_axioms face0516

/-- `real-power` realizes `nowhere-locally-compact simply-connected`. -/
theorem face0863 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.NowhereLocallyCompactSpace X) ∧ (SimplyConnectedSpace X) := by
  exact ⟨(ℕ → ℝ), inferInstance, fact139, fact144⟩
assert_standard_axioms face0863

/-- `real-power` realizes `polish ~sigma-relatively-compact`. -/
theorem face0913 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (¬(TopologyByExample.CoverGames.SigmaRelative X)) := by
  exact ⟨(ℕ → ℝ), inferInstance, fact151, fact154⟩
assert_standard_axioms face0913

/-- `real-power` realizes `real-tvs-topology ~sigma-locally-compact`. -/
theorem face0939 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.RealVectorTopologySpace X) ∧ (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)) := by
  exact ⟨(ℕ → ℝ), inferInstance, fact155, fact157⟩
assert_standard_axioms face0939

/-- `real-power` realizes `~2-markov-menger acyclic`. -/
theorem face1053 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .point .fin .two X)) ∧ (TopologyByExample.AcyclicSpace X) := by
  exact ⟨(ℕ → ℝ), inferInstance, fact152, fact138⟩
assert_standard_axioms face1053

/-- `real-power` realizes `~2-markov-menger weakly-contractible`. -/
theorem face1055 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .point .fin .two X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℕ → ℝ), inferInstance, fact152, fact158⟩
assert_standard_axioms face1055

/-- `real-power` realizes `~compact-open-homeo-group semilocally-contractible`. -/
theorem face1207 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactOpenHomeoGroup X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(ℕ → ℝ), inferInstance, fact159, fact161⟩
assert_standard_axioms face1207

/-- `real-power` realizes `~finite-dimensional open-path-components`. -/
theorem face1349 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FiniteDimensionalSpace X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  exact ⟨(ℕ → ℝ), inferInstance, fact167, fact169⟩
assert_standard_axioms face1349

/-- `real-power` realizes `~finite-dimensional weakly-contractible`. -/
theorem face1351 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FiniteDimensionalSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℕ → ℝ), inferInstance, fact167, fact158⟩
assert_standard_axioms face1351

/-- `real-power` realizes `~k-menger real-tvs-topology`. -/
theorem face1447 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) ∧ (TopologyByExample.RealVectorTopologySpace X) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence (ℕ → ℝ)) := (fun hx ↦ (@k11_1 (ℕ → ℝ) inferInstance fact172 hx fact173))
  exact ⟨(ℕ → ℝ), inferInstance, d0, fact155⟩
assert_standard_axioms face1447

/-- `real-power` realizes `~strategically-k-menger weakly-contractible`. -/
theorem face1633 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .compact .fin .history X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence (ℕ → ℝ)) := (fun hx ↦ (@k11_1 (ℕ → ℝ) inferInstance fact172 hx fact173))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .history (ℕ → ℝ)) := (fun hx ↦ d0 (@imp0120 (ℕ → ℝ) inferInstance hx))
  exact ⟨(ℕ → ℝ), inferInstance, d1, fact158⟩
assert_standard_axioms face1633

/-- `coherent-fan` realizes `basically-disconnected ~dim-at-most-one`. -/
theorem face0113 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (¬(TopologyByExample.DimAtMostOneSpace X)) := by
  exact ⟨(TopologyByExample.CoherentFan), inferInstance, fact176, fact182⟩
assert_standard_axioms face0113

/-- `coherent-fan` realizes `hyperconnected ~path-connected`. -/
theorem face0614 : ∃ (X : Type) (_ : TopologicalSpace X), (PreirreducibleSpace X) ∧ (¬(TopologyByExample.PathPreconnectedSpace X)) := by
  exact ⟨(TopologyByExample.CoherentFan), inferInstance, fact174, fact185⟩
assert_standard_axioms face0614

/-- `coherent-fan` realizes `semimetrizable ~sober`. -/
theorem face0971 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.Develop.Semi X) ∧ (¬(TopologyByExample.SoberSpace X)) := by
  exact ⟨(TopologyByExample.CoherentFan), inferInstance, fact188, fact180⟩
assert_standard_axioms face0971

/-- `coherent-fan` realizes `totally-path-disconnected ~well-filtered`. -/
theorem face1032 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.TotallyPathDisconnectedSpace X) ∧ (¬(TopologyByExample.WellFilteredSpace X)) := by
  exact ⟨(TopologyByExample.CoherentFan), inferInstance, fact184, fact192⟩
assert_standard_axioms face1032

/-- `coherent-fan` realizes `~dim-at-most-one strongly-zero-dimensional`. -/
theorem face1312 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.DimAtMostOneSpace X)) ∧ (TopologyByExample.StronglyZeroDimensionalSpace X) := by
  have d0 : TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.CoherentFan := Classical.byContradiction (fun hx ↦ (@f2_1 (TopologyByExample.CoherentFan) inferInstance fact176 hx))
  exact ⟨(TopologyByExample.CoherentFan), inferInstance, fact182, d0⟩
assert_standard_axioms face1312

/-- `coherent-fan` realizes `~finite-dimensional markov-rothberger`. -/
theorem face1348 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FiniteDimensionalSpace X)) ∧ (TopologyByExample.CoverGames.Wins .point .one .current X) := by
  exact ⟨(TopologyByExample.CoherentFan), inferInstance, fact181, fact193⟩
assert_standard_axioms face1348

/-- `coherent-fan` realizes `~quasi-sober totally-path-disconnected`. -/
theorem face1581 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(QuasiSober X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.CoherentFan), inferInstance, fact195, fact184⟩
assert_standard_axioms face1581

/-- `coherent-fan` realizes `~semi-hausdorff totally-path-disconnected`. -/
theorem face1609 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SemiHausdorffSpace X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.CoherentFan), inferInstance, fact196, fact184⟩
assert_standard_axioms face1609

/-- `circle@ch` realizes `cardinality-aleph-one ~finite-fundamental-group`. -/
theorem face0204 (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace X)) := by
  exact ⟨(Circle), inferInstance, (aleph_one_of_ch (Circle) hch fact209), fact210⟩
assert_standard_axioms face0204

/-- `circle@ch` realizes `cardinality-aleph-one ~trivial-first-homology`. -/
theorem face0210 (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace X)) := by
  exact ⟨(Circle), inferInstance, (aleph_one_of_ch (Circle) hch fact209), fact211⟩
assert_standard_axioms face0210

/-- `circle@ch` realizes `cardinality-aleph-one t2 ~trivial-first-homology`. -/
theorem T011_example (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (T2Space X) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace X)) := by
  exact ⟨(Circle), inferInstance, (aleph_one_of_ch (Circle) hch fact209), fact204, fact211⟩
assert_standard_axioms T011_example

/-- `circle@ch` realizes `cardinality-aleph-one ~finite-fundamental-group regular-hausdorff`. -/
theorem T012_example (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace X)) ∧ (RegularSpace X ∧ T2Space X) := by
  exact ⟨(Circle), inferInstance, (aleph_one_of_ch (Circle) hch fact209), fact210, fact213⟩
assert_standard_axioms T012_example

/-- `circle@ch` realizes `cardinality-aleph-one ~finite-fundamental-group t2`. -/
theorem T669_example (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace X)) ∧ (T2Space X) := by
  exact ⟨(Circle), inferInstance, (aleph_one_of_ch (Circle) hch fact209), fact210, fact204⟩
assert_standard_axioms T669_example

/-- `cofinite-reals` realizes `has-cofinite-topology nondegenerate`. -/
theorem face0558 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasCofiniteTopology X) ∧ (Nontrivial X) := by
  exact ⟨(CofiniteTopology ℝ), inferInstance, fact214, fact217⟩
assert_standard_axioms face0558

/-- `cofinite-reals` realizes `~c-space has-cofinite-topology`. -/
theorem face1132 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CSpace X)) ∧ (TopologyByExample.HasCofiniteTopology X) := by
  exact ⟨(CofiniteTopology ℝ), inferInstance, fact222, fact214⟩
assert_standard_axioms face1132

/-- `cofinite-reals` realizes `~countable-homeomorphism-group noetherian`. -/
theorem face1262 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableHomeomorphismGroup X)) ∧ (TopologicalSpace.NoetherianSpace X) := by
  exact ⟨(CofiniteTopology ℝ), inferInstance, fact226, fact227⟩
assert_standard_axioms face1262

/-- `cofinite-reals` realizes `~developable has-cofinite-topology`. -/
theorem face1302 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Develop.Developable X)) ∧ (TopologyByExample.HasCofiniteTopology X) := by
  exact ⟨(CofiniteTopology ℝ), inferInstance, fact229, fact214⟩
assert_standard_axioms face1302

/-- `rigid-square` realizes `rigid ~strongly-zero-dimensional`. -/
theorem face0945 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.RigidSpace X) ∧ (¬(TopologyByExample.StronglyZeroDimensionalSpace X)) := by
  exact ⟨(TopologyByExample.RigidSquare), inferInstance, fact230, fact242⟩
assert_standard_axioms face0945

/-- `rigid-square` realizes `~finitely-many-orbits open-path-components`. -/
theorem face1366 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FinitelyManyOrbitsSpace X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  exact ⟨(TopologyByExample.RigidSquare), inferInstance, fact246, fact249⟩
assert_standard_axioms face1366

/-- `rigid-square` realizes `~finitely-many-orbits semilocally-contractible`. -/
theorem face1368 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FinitelyManyOrbitsSpace X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(TopologyByExample.RigidSquare), inferInstance, fact246, fact251⟩
assert_standard_axioms face1368

/-- `rigid-square` realizes `~finitely-many-orbits weakly-contractible`. -/
theorem face1370 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FinitelyManyOrbitsSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.RigidSquare), inferInstance, fact246, fact252⟩
assert_standard_axioms face1370

/-- `michael-line` realizes `closed-discrete-continuum ultraparacompact`. -/
theorem face0243 : ∃ (X : Type) (_ : TopologicalSpace X), (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(TopologyByExample.MichaelLine), inferInstance, fact253, fact254⟩
assert_standard_axioms face0243

/-- `michael-line` realizes `~cozero-complemented totally-separated`. -/
theorem face1297 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CozeroComplementedSpace X)) ∧ (TotallySeparatedSpace X) := by
  exact ⟨(TopologyByExample.MichaelLine), inferInstance, fact255, fact256⟩
assert_standard_axioms face1297

/-- `michael-line` realizes `~cozero-complemented ultraparacompact`. -/
theorem face1298 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CozeroComplementedSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(TopologyByExample.MichaelLine), inferInstance, fact255, fact254⟩
assert_standard_axioms face1298

/-- `uncountable-bouquet` realizes `embedded-arc-connected ~finitely-generated-homology`. -/
theorem face0479 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArcConnectedSpace X) ∧ (¬(TopologyByExample.FinitelyGeneratedHomologySpace X)) := by
  exact ⟨(TopologyByExample.UncountableBouquet), inferInstance, fact261, fact262⟩
assert_standard_axioms face0479

/-- `uncountable-bouquet` realizes `~finitely-generated-fundamental-group t2`. -/
theorem face1357 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X)) ∧ (T2Space X) := by
  exact ⟨(TopologyByExample.UncountableBouquet), inferInstance, fact263, fact258⟩
assert_standard_axioms face1357

/-- `uncountable-bouquet` realizes `~h-space ~strategically-k-menger`. -/
theorem face1398 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AdmitsHSpaceStructure X)) ∧ (¬(TopologyByExample.CoverGames.Wins .compact .fin .history X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.UncountableBouquet) := (fun hx ↦ (@k2_1 (TopologyByExample.UncountableBouquet) inferInstance hx fact268))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.UncountableBouquet) := (fun hx ↦ d0 (@imp0121 (TopologyByExample.UncountableBouquet) inferInstance hx))
  have d2 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .history TopologyByExample.UncountableBouquet) := (fun hx ↦ d1 (@imp0120 (TopologyByExample.UncountableBouquet) inferInstance hx))
  exact ⟨(TopologyByExample.UncountableBouquet), inferInstance, fact265, d2⟩
assert_standard_axioms face1398

/-- `double-pointed-cocountable` realizes `~d-space ~locally-contractible`. -/
theorem face1300 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.DSpace X)) ∧ (¬(TopologyByExample.LocalHomotopy.LocalContractible (X))) := by
  exact ⟨(TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤), inferInstance, fact275, fact281⟩
assert_standard_axioms face1300

/-- `double-pointed-cocountable` realizes `~lc-one ~t-d`. -/
theorem face1483 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocalHomotopy.LCOne (X))) ∧ (¬(TopologyByExample.TDSpace X)) := by
  exact ⟨(TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤), inferInstance, fact279, fact283⟩
assert_standard_axioms face1483

/-- `large-rigid-tree-2-to-c` realizes `cardinality-2-to-c finite-homeomorphism-group`. -/
theorem face0180 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologyByExample.FiniteHomeomorphismGroup X) := by
  exact ⟨(TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)), inferInstance, fact284, fact286⟩
assert_standard_axioms face0180

/-- `large-rigid-tree-2-to-c` realizes `cardinality-2-to-c rigid`. -/
theorem face0190 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologyByExample.RigidSpace X) := by
  exact ⟨(TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)), inferInstance, fact284, fact285⟩
assert_standard_axioms face0190

/-- `sphere@ch` realizes `~aspherical cardinality-aleph-one`. -/
theorem face1105 (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AsphericalSpace X)) ∧ (Cardinal.mk X = Cardinal.aleph 1) := by
  exact ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, fact287, (aleph_one_of_ch (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) hch fact299)⟩
assert_standard_axioms face1105

/-- `sphere@ch` realizes `~aspherical cardinality-aleph-one t2`. -/
theorem T006_example (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AsphericalSpace X)) ∧ (Cardinal.mk X = Cardinal.aleph 1) ∧ (T2Space X) := by
  exact ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, fact287, (aleph_one_of_ch (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) hch fact299), fact296⟩
assert_standard_axioms T006_example

/-- `beta-half-line-remainder` realizes `~cozero-complemented sequentially-discrete`. -/
theorem face1295 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CozeroComplementedSpace X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  have d0 : ¬(TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space) := (fun hx ↦ (@f2_1 (TopologyByExample.BetaHalfLineRemainder.Space) inferInstance hx fact310))
  have d1 : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.BetaHalfLineRemainder.Space) := (fun hx ↦ d0 (@imp0263 (TopologyByExample.BetaHalfLineRemainder.Space) inferInstance fact300 hx))
  exact ⟨(TopologyByExample.BetaHalfLineRemainder.Space), inferInstance, d1, fact313⟩
assert_standard_axioms face1295

/-- `cohen-modified-plank` realizes `~fully-t4 monotonically-normal`. -/
theorem face1375 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FullyT4Space X)) ∧ (TopologyByExample.MonotonicallyNormalSpace X) := by
  exact ⟨(TopologyByExample.CohenModifiedPlank), inferInstance, fact314, fact315⟩
assert_standard_axioms face1375

/-- `double-solomon` realizes `scattered ~strongly-zero-dimensional`. -/
theorem face0951 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ScatteredSpace X) ∧ (¬(TopologyByExample.StronglyZeroDimensionalSpace X)) := by
  exact ⟨(TopologyByExample.ScatteredDoubleSolomon.Space), inferInstance, fact316, fact321⟩
assert_standard_axioms face0951

/-- `line-power-set-many-origins` realizes `cardinality-2-to-c locally-euclidean`. -/
theorem face0184 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologyByExample.LocalModels.Variable false X) := by
  exact ⟨(TopologyByExample.LineWithOrigins (Set ℝ)), inferInstance, fact322, fact325⟩
assert_standard_axioms face0184

/-- `particular-point-uncountable` realizes `closed-discrete-continuum strongly-connected`. -/
theorem face0241 : ∃ (X : Type) (_ : TopologicalSpace X), (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ∧ (TopologyByExample.StronglyConnectedSpace X) := by
  exact ⟨(TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)), inferInstance, fact326, fact328⟩
assert_standard_axioms face0241

/-- `rationals-open-extension` realizes `~compact-open-homeo-group sequentially-compact`. -/
theorem face1208 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactOpenHomeoGroup X)) ∧ (SeqCompactSpace X) := by
  exact ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact330, fact331⟩
assert_standard_axioms face1208

/-- `sparse-gap-grid` realizes `abelian-homeomorphism-group ~locally-simply-connected`. -/
theorem face0005 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AbelianHomeomorphismGroup X) ∧ (¬(TopologyByExample.LocalHomotopy.LocalSimple (X))) := by
  exact ⟨(TopologyByExample.Spaces.SparseGapGrid.X), inferInstance, fact332, fact340⟩
assert_standard_axioms face0005

end TopologyByExample.ForbiddenTriples
