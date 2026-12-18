/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.ForbiddenTriples.GamesCompact
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
public import TopologyByExample.ForbiddenTriples.LocalPaths
public import TopologyByExample.ForbiddenTriples.SeparationSequences
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.ArcScattered
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.CircleLocallyContractible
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
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountableSpreadGDelta
public import TopologyByExample.Theorems.CountablyInfinite
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.DieudonneRealcompact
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
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GoSpaceAndStronglyParacompact
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HemicompactKOmega
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
public import TopologyByExample.Theorems.MetricSigmaBasis
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NoetherianDispersion
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.OneManifoldClassification
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathClasses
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
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerContinuum
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PropertyCombinations
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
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
public import TopologyByExample.Theorems.StronglyConnectedHomology
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TargetSpaceClosures
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Theorems.TriageBatch9Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltranormalAndRealcompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Machine check of characterisation-induced clauses (shard 04)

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

namespace TopologyByExample.Generated.ContentCheck.Induced04

/-! ## Cached space values for characterisations -/

private theorem v_circle__compact : CompactSpace Circle := TopologyByExample.Circle.compactSpace
private theorem v_circle__sigma_compact : SigmaCompactSpace Circle := by
  have i_1 (X : Type) [TopologicalSpace X] : (CompactSpace X) → SigmaCompactSpace X := by
    intro h1
    exact (inferInstance : SigmaCompactSpace X)
  exact (i_1 Circle v_circle__compact)
private theorem v_circle__sigma_relatively_compact : TopologyByExample.CoverGames.SigmaRelative Circle := by
  have i_2 (X : Type) [TopologicalSpace X] : (SigmaCompactSpace X) → TopologyByExample.CoverGames.SigmaRelative X := by
    intro h1
    exact (TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact : TopologyByExample.CoverGames.SigmaRelative X)
  exact (i_2 Circle v_circle__sigma_compact)
private theorem v_circle__markov_menger : TopologyByExample.CoverGames.Wins .point .fin .current Circle := by
  have i_3 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.SigmaRelative X) → TopologyByExample.CoverGames.Wins .point .fin .current X := by
    intro h1
    exact (TopologyByExample.CoverGames.markov_of_sigmaRelative : TopologyByExample.CoverGames.Wins .point .fin .current X)
  exact (i_3 Circle v_circle__sigma_relatively_compact)
private theorem v_circle__2_markov_menger : TopologyByExample.CoverGames.Wins .point .fin .two Circle := by
  have i_4 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .point .fin .current X) → TopologyByExample.CoverGames.Wins .point .fin .two X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.two h1 : TopologyByExample.CoverGames.Wins .point .fin .two X)
  exact (i_4 Circle v_circle__markov_menger)
private theorem v_circle__admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
private theorem v_circle__abelian_fundamental_group : TopologyByExample.AbelianFundamentalGroupSpace Circle := by
  have i_5 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.AbelianFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.admitsTopologicalGroupStructure_abelianFundamentalGroup : TopologyByExample.AbelianFundamentalGroupSpace X)
  exact (i_5 Circle v_circle__admits_topological_group_structure)
private theorem v_circle__bihomogeneous : TopologyByExample.BihomogeneousSpace Circle := by
  have i_6 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.BihomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous : TopologyByExample.BihomogeneousSpace X)
  exact (i_6 Circle v_circle__admits_topological_group_structure)
private theorem v_circle__torsion_homeomorphism_group : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
private theorem v_circle__abelian_homeomorphism_group : ¬(TopologyByExample.AbelianHomeomorphismGroup Circle) := by
  have i_7 (X : Type) [TopologicalSpace X] : (TopologyByExample.BihomogeneousSpace X) → (TopologyByExample.AbelianHomeomorphismGroup X) → TopologyByExample.TorsionHomeomorphismGroup X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.bihomogeneous_abelian_torsion : TopologyByExample.TorsionHomeomorphismGroup X)
  exact fun hj ↦ v_circle__torsion_homeomorphism_group (i_7 Circle v_circle__bihomogeneous hj)
private theorem v_circle__trivial_first_homology : ¬(TopologyByExample.TrivialFirstHomologySpace Circle) := TopologyByExample.CWManifolds.circle_not_trivialFirstHomology
private theorem v_circle__acyclic : ¬(TopologyByExample.AcyclicSpace Circle) := by
  have i_8 (X : Type) [TopologicalSpace X] : (TopologyByExample.AcyclicSpace X) → TopologyByExample.TrivialFirstHomologySpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.acyclic_trivialFirstHomology : TopologyByExample.TrivialFirstHomologySpace X)
  exact fun hj ↦ v_circle__trivial_first_homology (i_8 Circle hj)
private theorem v_circle__metrizable : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
private theorem v_circle__regular : RegularSpace Circle := by
  have i_9 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → RegularSpace X := by
    intro h1
    exact (inferInstance : RegularSpace X)
  exact (i_9 Circle v_circle__metrizable)
private theorem v_circle__t2 : T2Space Circle := by
  have i_10 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → T2Space X := by
    intro h1
    exact (inferInstance : T2Space X)
  exact (i_10 Circle v_circle__metrizable)
private theorem v_circle__regular_hausdorff : RegularSpace Circle ∧ T2Space Circle := by
  have i_11 (X : Type) [TopologicalSpace X] : (RegularSpace X) → (T2Space X) → RegularSpace X ∧ T2Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace X ∧ T2Space X)
  exact (i_11 Circle v_circle__regular v_circle__t2)
private theorem v_circle__sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase Circle := by
  have i_12 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.SigmaLocallyFiniteBase X := by
    intro h1
    exact (TopologyByExample.sigmaLocallyFiniteBase_of_metrizableSpace : TopologyByExample.SigmaLocallyFiniteBase X)
  exact (i_12 Circle v_circle__metrizable)
private theorem v_circle__sigma_locally_finite_k_network : TopologyByExample.SigmaLocallyFiniteKNetwork Circle := by
  have i_13 (X : Type) [TopologicalSpace X] : (TopologyByExample.SigmaLocallyFiniteBase X) → TopologyByExample.SigmaLocallyFiniteKNetwork X := by
    intro h1
    exact (TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis : TopologyByExample.SigmaLocallyFiniteKNetwork X)
  exact (i_13 Circle v_circle__sigma_locally_finite_base)
private theorem v_circle__aleph_space : (RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork Circle := by
  have i_14 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.SigmaLocallyFiniteKNetwork X) → (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X := by
    intro h1 h2
    exact (TopologyByExample.Networks.Aleph.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X)
  exact (i_14 Circle v_circle__regular_hausdorff v_circle__sigma_locally_finite_k_network)
private theorem v_circle__embeddable_in_euclidean_space : TopologyByExample.EuclideanEmbeddable Circle := TopologyByExample.TargetSpaceClosures.euclideanEmbeddable_circle
private theorem v_circle__second_countable : SecondCountableTopology Circle := by
  have i_15 (X : Type) [TopologicalSpace X] : (TopologyByExample.EuclideanEmbeddable X) → SecondCountableTopology X := by
    intro h1
    exact (TopologyByExample.EuclideanEmbeddable.second_countable : SecondCountableTopology X)
  exact (i_15 Circle v_circle__embeddable_in_euclidean_space)
private theorem v_circle__countable_k_network : TopologyByExample.CountableKNetwork Circle := by
  have i_16 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.CountableKNetwork X := by
    intro h1
    exact (TopologyByExample.CountableKNetwork.of_secondCountable : TopologyByExample.CountableKNetwork X)
  exact (i_16 Circle v_circle__second_countable)
private theorem v_circle__aleph_zero_space : (RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.CountableKNetwork Circle := by
  have i_17 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.CountableKNetwork X) → (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X := by
    intro h1 h2
    exact (TopologyByExample.Networks.AlephZero.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X)
  exact (i_17 Circle v_circle__regular_hausdorff v_circle__countable_k_network)
private theorem v_circle__t1 : T1Space Circle := by
  have i_18 (X : Type) [TopologicalSpace X] : (T2Space X) → T1Space X := by
    intro h1
    exact (inferInstance : T1Space X)
  exact (i_18 Circle v_circle__t2)
private theorem v_circle__linearly_orderable : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
private theorem v_circle__discrete : ¬(DiscreteTopology Circle) := by
  have i_19 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
    intro h1
    exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
  exact fun hj ↦ v_circle__linearly_orderable (i_19 Circle hj)
private theorem v_circle__alexandrov : ¬(AlexandrovDiscrete Circle) := by
  have i_20 (X : Type) [TopologicalSpace X] : (AlexandrovDiscrete X) → (T1Space X) → DiscreteTopology X := by
    intro h1 h2
    exact (inferInstance : DiscreteTopology X)
  exact fun hj ↦ v_circle__discrete (i_20 Circle hj v_circle__t1)
private theorem v_circle__strongly_locally_homogeneous : TopologyByExample.StronglyLocallyHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_slh
private theorem v_circle__open_orbits : TopologyByExample.OpenOrbitsSpace Circle := by
  have i_21 (X : Type) [TopologicalSpace X] : (TopologyByExample.StronglyLocallyHomogeneousSpace X) → TopologyByExample.OpenOrbitsSpace X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.slh_openOrbits : TopologyByExample.OpenOrbitsSpace X)
  exact (i_21 Circle v_circle__strongly_locally_homogeneous)
private theorem v_circle__almost_discrete : ¬(TopologyByExample.AlmostDiscreteSpace Circle) := by
  have i_22 (X : Type) [TopologicalSpace X] : (TopologyByExample.AlmostDiscreteSpace X) → ¬(TopologyByExample.OpenOrbitsSpace X) := by
    intro h1
    exact (TopologyByExample.almostDiscrete_not_openOrbits : ¬(TopologyByExample.OpenOrbitsSpace X))
  exact fun hj ↦ (i_22 Circle hj) v_circle__open_orbits
private theorem v_circle__first_countable : FirstCountableTopology Circle := by
  have i_23 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → FirstCountableTopology X := by
    intro h1
    exact (inferInstance : FirstCountableTopology X)
  exact (i_23 Circle v_circle__metrizable)
private theorem v_circle__alpha_1 : TopologyByExample.Alpha.Space .one Circle := by
  have i_24 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.Alpha.Space .one X := by
    intro h1
    exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one X)
  exact (i_24 Circle v_circle__first_countable)
private theorem v_circle__alpha_1_5 : TopologyByExample.Alpha.Space .half Circle := by
  have i_25 (X : Type) [TopologicalSpace X] : (TopologyByExample.Alpha.Space .one X) → TopologyByExample.Alpha.Space .half X := by
    intro h1
    exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half X)
  exact (i_25 Circle v_circle__alpha_1)
private theorem v_circle__alpha_2 : TopologyByExample.Alpha.Space .two Circle := by
  have i_26 (X : Type) [TopologicalSpace X] : (TopologyByExample.Alpha.Space .half X) → TopologyByExample.Alpha.Space .two X := by
    intro h1
    exact (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two X)
  exact (i_26 Circle v_circle__alpha_1_5)
private theorem v_circle__alpha_3 : TopologyByExample.Alpha.Space .three Circle := by
  have i_27 (X : Type) [TopologicalSpace X] : (TopologyByExample.Alpha.Space .two X) → TopologyByExample.Alpha.Space .three X := by
    intro h1
    exact (TopologyByExample.Alpha.two_three h1 : TopologyByExample.Alpha.Space .three X)
  exact (i_27 Circle v_circle__alpha_2)
private theorem v_circle__alpha_4 : TopologyByExample.Alpha.Space .four Circle := by
  have i_28 (X : Type) [TopologicalSpace X] : (TopologyByExample.Alpha.Space .three X) → TopologyByExample.Alpha.Space .four X := by
    intro h1
    exact (TopologyByExample.Alpha.three_four h1 : TopologyByExample.Alpha.Space .four X)
  exact (i_28 Circle v_circle__alpha_3)
private theorem v_circle__finite : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
private theorem v_circle__anticompact : ¬(TopologyByExample.AnticompactSpace Circle) := by
  have i_29 (X : Type) [TopologicalSpace X] : (TopologyByExample.AnticompactSpace X) → (CompactSpace X) → Finite X := by
    intro h1 h2
    exact (TopologyByExample.AnticompactSpace.finite : Finite X)
  exact fun hj ↦ v_circle__finite (i_29 Circle hj v_circle__compact)
private theorem v_circle__arc_connected : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
private theorem v_circle__cw_complex : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
private theorem v_circle__separable : TopologicalSpace.SeparableSpace Circle := by
  have i_30 (X : Type) [TopologicalSpace X] : (TopologyByExample.CWComplexSpace X) → (CompactSpace X) → TopologicalSpace.SeparableSpace X := by
    intro h1 h2
    exact (TopologyByExample.CWComplexes.cw_compact_separable : TopologicalSpace.SeparableSpace X)
  exact (i_30 Circle v_circle__cw_complex v_circle__compact)
private theorem v_circle__countable_dense_homogeneous : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
private theorem v_circle__t0 : T0Space Circle := by
  have i_31 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → (TopologyByExample.CountableDenseHomogeneousSpace X) → T0Space X := by
    intro h1 h2
    exact (TopologyByExample.separable_cdh_t0Space : T0Space X)
  exact (i_31 Circle v_circle__separable v_circle__countable_dense_homogeneous)
private theorem v_circle__locally_arc_connected : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
private theorem v_circle__scattered : ¬(TopologyByExample.ScatteredSpace Circle) := by
  have i_32 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyArcConnectedSpace X) → (TopologyByExample.ScatteredSpace X) → DiscreteTopology X := by
    intro h1 h2
    exact (TopologyByExample.discreteTopology_of_locallyArcConnectedSpace_of_scatteredSpace : DiscreteTopology X)
  exact fun hj ↦ v_circle__discrete (i_32 Circle v_circle__locally_arc_connected hj)
private theorem v_circle__artinian : ¬(TopologyByExample.ArtinianSpace Circle) := by
  have i_33 (X : Type) [TopologicalSpace X] : (TopologyByExample.ArtinianSpace X) → (T0Space X) → TopologyByExample.ScatteredSpace X := by
    intro h1 h2
    exact (TopologyByExample.ArtinianSpace.scattered : TopologyByExample.ScatteredSpace X)
  exact fun hj ↦ v_circle__scattered (i_33 Circle hj v_circle__t0)
private theorem v_circle__aspherical : TopologyByExample.AsphericalSpace Circle := TopologyByExample.CWManifolds.circle_aspherical
private theorem v_circle__at_least_four_points : 4 ≤ Cardinal.mk Circle := by
  have i_34 (X : Type) [TopologicalSpace X] : (¬(Finite X)) → 4 ≤ Cardinal.mk X := by
    intro h1
    exact (TopologyByExample.SmallCardinalities.four_of_not_finite h1 : 4 ≤ Cardinal.mk X)
  exact (i_34 Circle v_circle__finite)
private theorem v_circle__at_least_three_points : 3 ≤ Cardinal.mk Circle := by
  have i_35 (X : Type) [TopologicalSpace X] : (4 ≤ Cardinal.mk X) → 3 ≤ Cardinal.mk X := by
    intro h1
    exact (TopologyByExample.SmallCardinalities.three_of_four h1 : 3 ≤ Cardinal.mk X)
  exact (i_35 Circle v_circle__at_least_four_points)
private theorem v_circle__zero_dimensional : ¬(ZeroDimensionalSpace Circle) := by
  have i_36 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T2Space X) → (TopologicalSpace.MetrizableSpace X) → (ZeroDimensionalSpace X) → ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
    intro h1 h2 h3 h4
    exact (TopologyByExample.CompactHausdorff.compact_t2_metrizable_zeroDimensional_linearlyOrderable : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
  exact fun hj ↦ v_circle__linearly_orderable (i_36 Circle v_circle__compact v_circle__t2 v_circle__metrizable hj)
private theorem v_circle__compact_open_basis : ¬(PrespectralSpace Circle) := by
  have i_37 (X : Type) [TopologicalSpace X] : (PrespectralSpace X) → (RegularSpace X) → ZeroDimensionalSpace X := by
    intro h1 h2
    exact (TopologyByExample.SampleTrivialResolutions.zeroDimensional_of_prespectral_regular : ZeroDimensionalSpace X)
  exact fun hj ↦ v_circle__zero_dimensional (i_37 Circle hj v_circle__regular)
private theorem v_circle__b_space : ¬(TopologyByExample.BSpace Circle) := by
  have i_38 (X : Type) [TopologicalSpace X] : (TopologyByExample.BSpace X) → PrespectralSpace X := by
    intro h1
    exact (TopologyByExample.prespectralSpace_of_bSpace : PrespectralSpace X)
  exact fun hj ↦ v_circle__compact_open_basis (i_38 Circle hj)
private theorem v_circle__countably_compact : CountablyCompactSpace Circle := by
  have i_39 (X : Type) [TopologicalSpace X] : (CompactSpace X) → CountablyCompactSpace X := by
    intro h1
    exact (inferInstance : CountablyCompactSpace X)
  exact (i_39 Circle v_circle__compact)
private theorem v_circle__baire : BaireSpace Circle := by
  have i_40 (X : Type) [TopologicalSpace X] : (CountablyCompactSpace X) → (RegularSpace X) → BaireSpace X := by
    intro h1 h2
    exact (TopologyByExample.baireSpace_of_countablyCompactSpace_of_regularSpace : BaireSpace X)
  exact (i_40 Circle v_circle__countably_compact v_circle__regular)
private theorem v_circle__completely_regular : CompletelyRegularSpace Circle := by
  have i_41 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → CompletelyRegularSpace X := by
    intro h1
    exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace X)
  exact (i_41 Circle v_circle__admits_topological_group_structure)
private theorem v_circle__basically_disconnected : ¬(TopologyByExample.BasicallyDisconnectedSpace Circle) := by
  have i_42 (X : Type) [TopologicalSpace X] : (TopologyByExample.BasicallyDisconnectedSpace X) → (CompletelyRegularSpace X) → ZeroDimensionalSpace X := by
    intro h1 h2
    exact (TopologyByExample.SatC.zeroDimensional_of_basicallyDisconnected : ZeroDimensionalSpace X)
  exact fun hj ↦ v_circle__zero_dimensional (i_42 Circle hj v_circle__completely_regular)
private theorem v_circle__cardinality_at_most_2_to_c : Cardinal.mk Circle ≤ 2 ^ Cardinal.continuum := by
  have i_43 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → (T2Space X) → Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
    intro h1 h2
    exact (TopologyByExample.cardinalityAtMostTwoToContinuum_of_separable_t2 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum)
  exact (i_43 Circle v_circle__separable v_circle__t2)
private theorem v_circle__below_measurable : TopologyByExample.BelowMeasurable Circle := by
  have i_44 (X : Type) [TopologicalSpace X] : (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) → TopologyByExample.BelowMeasurable X := by
    intro h1
    exact (TopologyByExample.BelowMeasurable.two_continuum h1 : TopologyByExample.BelowMeasurable X)
  exact (i_44 Circle v_circle__cardinality_at_most_2_to_c)
private theorem v_circle__euler_characteristic_zero : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
private theorem c_circle__nonempty : Nonempty Circle := TopologyByExample.Circle.nonempty
private theorem v_circle__totally_path_disconnected : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) := by
  have i_45 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → (Nonempty X) → ¬(TopologyByExample.EulerCharacteristicZeroSpace X) := by
    intro h1 c1
    exact (TopologyByExample.TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace : ¬(TopologyByExample.EulerCharacteristicZeroSpace X))
  exact fun hj ↦ (i_45 Circle hj c_circle__nonempty) v_circle__euler_characteristic_zero
private theorem v_circle__biconnected : ¬(TopologyByExample.BiconnectedSpace Circle) := by
  have i_46 (X : Type) [TopologicalSpace X] : (TopologyByExample.BiconnectedSpace X) → (T2Space X) → TopologyByExample.TotallyPathDisconnectedSpace X := by
    intro h1 h2
    exact (TopologyByExample.BiconnectedSpace.totallyPathDisconnectedSpace : TopologyByExample.TotallyPathDisconnectedSpace X)
  exact fun hj ↦ v_circle__totally_path_disconnected (i_46 Circle hj v_circle__t2)
private theorem v_circle__c_space : ¬(TopologyByExample.CSpace Circle) := by
  have i_47 (X : Type) [TopologicalSpace X] : (TopologyByExample.CSpace X) → TopologyByExample.BasicallyDisconnectedSpace X := by
    intro h1
    exact (TopologyByExample.SatF.basicallyDisconnected_of_cSpace : TopologyByExample.BasicallyDisconnectedSpace X)
  exact fun hj ↦ v_circle__basically_disconnected (i_47 Circle hj)
private theorem v_circle__weakly_locally_compact : WeaklyLocallyCompactSpace Circle := by
  have i_48 (X : Type) [TopologicalSpace X] : (CompactSpace X) → WeaklyLocallyCompactSpace X := by
    intro h1
    exact (inferInstance : WeaklyLocallyCompactSpace X)
  exact (i_48 Circle v_circle__compact)
private theorem v_circle__completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Circle := by
  have i_49 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → (WeaklyLocallyCompactSpace X) → TopologicalSpace.IsCompletelyMetrizableSpace X := by
    intro h1 h2
    exact (TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace : TopologicalSpace.IsCompletelyMetrizableSpace X)
  exact (i_49 Circle v_circle__metrizable v_circle__weakly_locally_compact)
private theorem v_circle__density_at_most_c : TopologyByExample.Cardinals.density Circle ≤ Cardinal.continuum := by
  have i_50 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → TopologyByExample.Cardinals.density X ≤ Cardinal.continuum := by
    intro h1
    exact (TopologyByExample.SmallDensity.of_separable : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum)
  exact (i_50 Circle v_circle__separable)
private theorem v_circle__cardinality_2_to_c : ¬(Cardinal.mk Circle = 2 ^ Cardinal.continuum) := by
  have i_51 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) → ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) := by
    intro h1 h2
    exact ((fun hn ↦ @TopologyByExample.ForbiddenTriples.T051 _ _ hn inferInstance h2) : ¬(Cardinal.mk X = 2 ^ Cardinal.continuum))
  exact (i_51 Circle v_circle__completely_metrizable v_circle__density_at_most_c)
private theorem v_circle__cardinality_at_most_c : Cardinal.mk Circle ≤ Cardinal.continuum := by
  have i_52 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T2Space X) → (FirstCountableTopology X) → Cardinal.mk X ≤ Cardinal.continuum := by
    intro h1 h2 h3
    exact (TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2 : Cardinal.mk X ≤ Cardinal.continuum)
  exact (i_52 Circle v_circle__compact v_circle__t2 v_circle__first_countable)
private theorem v_circle__cardinality_less_than_c : ¬(Cardinal.mk Circle < Cardinal.continuum) := by
  have i_53 (X : Type) [TopologicalSpace X] : (T2Space X) → (Cardinal.mk X < Cardinal.continuum) → TopologyByExample.TotallyPathDisconnectedSpace X := by
    intro h1 h2
    exact (TopologyByExample.totallyPathDisconnectedSpace_of_mk_lt_continuum h2 : TopologyByExample.TotallyPathDisconnectedSpace X)
  exact fun hj ↦ v_circle__totally_path_disconnected (i_53 Circle v_circle__t2 hj)
private theorem v_circle__cardinality_c : Cardinal.mk Circle = Cardinal.continuum := by
  have i_54 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → (T0Space X) → (¬(Cardinal.mk X < Cardinal.continuum)) → Cardinal.mk X = Cardinal.continuum := by
    intro h1 h2 h3
    exact (TopologyByExample.cardinalityContinuum_of_secondCountable_t0_not_less h3 : Cardinal.mk X = Cardinal.continuum)
  exact (i_54 Circle v_circle__second_countable v_circle__t0 v_circle__cardinality_less_than_c)
private theorem v_circle__cardinality_less_than_2_to_c : Cardinal.mk Circle < 2 ^ Cardinal.continuum := by
  have i_55 (X : Type) [TopologicalSpace X] : (Cardinal.mk X ≤ Cardinal.continuum) → Cardinal.mk X < 2 ^ Cardinal.continuum := by
    intro h1
    exact (TopologyByExample.ltPowerContinuum_of_le_continuum h1 : Cardinal.mk X < 2 ^ Cardinal.continuum)
  exact (i_55 Circle v_circle__cardinality_at_most_c)
private theorem v_circle__cech_complete : TopologyByExample.CechCompleteSpace Circle := by
  have i_56 (X : Type) [TopologicalSpace X] : (WeaklyLocallyCompactSpace X) → (T2Space X) → TopologyByExample.CechCompleteSpace X := by
    intro h1 h2
    exact (TopologyByExample.CechCompleteSpace.of_weaklyLocallyCompact : TopologyByExample.CechCompleteSpace X)
  exact (i_56 Circle v_circle__weakly_locally_compact v_circle__t2)
private theorem v_circle__k_omega_1_space : TopologyByExample.CompactTests.KOmega false Circle := by
  have i_57 (X : Type) [TopologicalSpace X] : (CompactSpace X) → TopologyByExample.CompactTests.KOmega false X := by
    intro h1
    exact (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false X)
  exact (i_57 Circle v_circle__compact)
private theorem v_circle__kc_square : TopologyByExample.KCSquare Circle := by
  have i_58 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.KCSquare X := by
    intro h1
    exact (TopologyByExample.kcSquare_of_t2Space : TopologyByExample.KCSquare X)
  exact (i_58 Circle v_circle__t2)
private theorem v_circle__cgwh : CompactlyGeneratedSpace Circle ∧ TopologyByExample.WeakHausdorffSpace Circle := by
  have i_59 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOmega false X) → (TopologyByExample.KCSquare X) → CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T801 _ _ hn h1 inferInstance) : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)
  exact (i_59 Circle v_circle__k_omega_1_space v_circle__kc_square)
private theorem v_circle__normal : NormalSpace Circle := by
  have i_60 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T2Space X) → NormalSpace X := by
    intro h1 h2
    exact (inferInstance : NormalSpace X)
  exact (i_60 Circle v_circle__compact v_circle__t2)
private theorem v_circle__closed_discrete_continuum : ¬(∃ s : Set Circle, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := by
  have i_61 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → ¬(NormalSpace X) := by
    intro h1 h2
    exact (TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le h2 : ¬(NormalSpace X))
  exact fun hj ↦ (i_61 Circle v_circle__separable hj) v_circle__normal
private theorem v_circle__closed_retracts : TopologyByExample.ClosedRetracts Circle := by
  have i_62 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.ClosedRetracts X := by
    intro h1
    exact (TopologyByExample.closedRetracts_of_t2 : TopologyByExample.ClosedRetracts X)
  exact (i_62 Circle v_circle__t2)
private theorem v_circle__coherent : TopologyByExample.CoherentSpace Circle := by
  have i_63 (X : Type) [TopologicalSpace X] : (RegularSpace X) → TopologyByExample.CoherentSpace X := by
    intro h1
    exact (TopologyByExample.SizeTwoGapResolutions.coherentSpace_of_regular : TopologyByExample.CoherentSpace X)
  exact (i_63 Circle v_circle__regular)
private theorem v_circle__monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Circle := by
  have i_64 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.MonotonicallyNormalSpace X := by
    intro h1
    exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace X)
  exact (i_64 Circle v_circle__metrizable)
private theorem v_circle__hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Circle := by
  have i_65 (X : Type) [TopologicalSpace X] : (TopologyByExample.MonotonicallyNormalSpace X) → TopologyByExample.HereditarilyCollectionwiseNormalSpace X := by
    intro h1
    exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace X)
  exact (i_65 Circle v_circle__monotonically_normal)
private theorem v_circle__collectionwise_normal : TopologyByExample.CollectionwiseNormalSpace Circle := by
  have i_66 (X : Type) [TopologicalSpace X] : (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) → TopologyByExample.CollectionwiseNormalSpace X := by
    intro h1
    exact (TopologyByExample.collectionwise_of_hereditary : TopologyByExample.CollectionwiseNormalSpace X)
  exact (i_66 Circle v_circle__hereditarily_collectionwise_normal)
private theorem v_circle__collectionwise_hausdorff : TopologyByExample.CollectionwiseHausdorffSpace Circle := by
  have i_67 (X : Type) [TopologicalSpace X] : (TopologyByExample.CollectionwiseNormalSpace X) → TopologyByExample.CollectionwiseHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.collectionwiseHausdorff_of_collectionwise : TopologyByExample.CollectionwiseHausdorffSpace X)
  exact (i_67 Circle v_circle__collectionwise_normal)
private theorem v_circle__compact_open_homeo_group : TopologyByExample.CompactOpenHomeoGroup Circle := by
  have i_68 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T2Space X) → TopologyByExample.CompactOpenHomeoGroup X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.compact_t2_compactOpenHomeoGroup : TopologyByExample.CompactOpenHomeoGroup X)
  exact (i_68 Circle v_circle__compact v_circle__t2)
private theorem v_circle__complete_linearly_orderable : ¬(∃ o : CompleteLinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := by
  have i_69 (X : Type) [TopologicalSpace X] : (∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) → ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
    intro h1
    exact (TopologyByExample.exists_linearOrder_of_exists_completeLinearOrder h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
  exact fun hj ↦ v_circle__linearly_orderable (i_69 Circle hj)
private theorem v_circle__perfectly_normal : PerfectlyNormalSpace Circle := by
  have i_70 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → PerfectlyNormalSpace X := by
    intro h1
    exact (inferInstance : PerfectlyNormalSpace X)
  exact (i_70 Circle v_circle__metrizable)
private theorem v_circle__completely_normal : CompletelyNormalSpace Circle := by
  have i_71 (X : Type) [TopologicalSpace X] : (PerfectlyNormalSpace X) → CompletelyNormalSpace X := by
    intro h1
    exact (inferInstance : CompletelyNormalSpace X)
  exact (i_71 Circle v_circle__perfectly_normal)
private theorem v_circle__completely_normal_hausdorff : CompletelyNormalSpace Circle ∧ T2Space Circle := by
  have i_72 (X : Type) [TopologicalSpace X] : (CompletelyNormalSpace X) → (T2Space X) → CompletelyNormalSpace X ∧ T2Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.intro : CompletelyNormalSpace X ∧ T2Space X)
  exact (i_72 Circle v_circle__completely_normal v_circle__t2)
private theorem v_circle__connected_quasicomponents : TopologyByExample.ConnectedQuasicomponents Circle := by
  have i_73 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T2Space X) → TopologyByExample.ConnectedQuasicomponents X := by
    intro h1 h2
    exact (TopologyByExample.ConnectedQuasicomponents.of_compact : TopologyByExample.ConnectedQuasicomponents X)
  exact (i_73 Circle v_circle__compact v_circle__t2)
private theorem v_circle__hereditarily_paracompact : TopologyByExample.HereditarilyParacompactSpace Circle := by
  have i_74 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.HereditarilyParacompactSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.metrizable_hereditarilyParacompact : TopologyByExample.HereditarilyParacompactSpace X)
  exact (i_74 Circle v_circle__metrizable)
private theorem v_circle__contains_beta_nat : ¬(TopologyByExample.ContainsBetaNat Circle) := by
  have i_75 (X : Type) [TopologicalSpace X] : (TopologyByExample.ContainsBetaNat X) → ¬(TopologyByExample.HereditarilyParacompactSpace X) := by
    intro h1
    exact (TopologyByExample.containsBetaNat_not_hereditarilyParacompact : ¬(TopologyByExample.HereditarilyParacompactSpace X))
  exact fun hj ↦ (i_75 Circle hj) v_circle__hereditarily_paracompact
private theorem v_circle__path_connected : TopologyByExample.PathPreconnectedSpace Circle := by
  have i_76 (X : Type) [TopologicalSpace X] : (TopologyByExample.ArcConnectedSpace X) → TopologyByExample.PathPreconnectedSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.PathPreconnectedSpace X)
  exact (i_76 Circle v_circle__arc_connected)
private theorem v_circle__connected : PreconnectedSpace Circle := by
  have i_77 (X : Type) [TopologicalSpace X] : (TopologyByExample.PathPreconnectedSpace X) → PreconnectedSpace X := by
    intro h1
    exact (inferInstance : PreconnectedSpace X)
  exact (i_77 Circle v_circle__path_connected)
private theorem v_circle__continuum_space : CompactSpace Circle ∧ T2Space Circle ∧ PreconnectedSpace Circle := by
  have i_78 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T2Space X) → (PreconnectedSpace X) → CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.PropertyCombinations.ContinuumSpace.intro : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X)
  exact (i_78 Circle v_circle__compact v_circle__t2 v_circle__connected)
private theorem v_circle__contractible : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
private theorem v_circle__locally_compact : LocallyCompactSpace Circle := by
  have i_79 (X : Type) [TopologicalSpace X] : (TopologyByExample.CWComplexSpace X) → (CompactSpace X) → LocallyCompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.CWComplexes.cw_compact_locallyCompact : LocallyCompactSpace X)
  exact (i_79 Circle v_circle__cw_complex v_circle__compact)
private theorem v_circle__core_compact : TopologyByExample.CoreCompactSpace Circle := by
  have i_80 (X : Type) [TopologicalSpace X] : (LocallyCompactSpace X) → TopologyByExample.CoreCompactSpace X := by
    intro h1
    exact (TopologyByExample.coreCompactSpace_of_locallyCompactSpace : TopologyByExample.CoreCompactSpace X)
  exact (i_80 Circle v_circle__locally_compact)
private theorem v_circle__eberlein_compact : TopologyByExample.EberleinCompactSpace Circle := by
  have i_81 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (TopologicalSpace.MetrizableSpace X) → TopologyByExample.EberleinCompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.CompactHausdorff.compact_metrizable_eberleinCompact : TopologyByExample.EberleinCompactSpace X)
  exact (i_81 Circle v_circle__compact v_circle__metrizable)
private theorem v_circle__corson_compact : TopologyByExample.CorsonCompactSpace Circle := by
  have i_82 (X : Type) [TopologicalSpace X] : (TopologyByExample.EberleinCompactSpace X) → TopologyByExample.CorsonCompactSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact : TopologyByExample.CorsonCompactSpace X)
  exact (i_82 Circle v_circle__eberlein_compact)
private theorem v_circle__countable_network : TopologyByExample.CountableNetwork Circle := by
  have i_83 (X : Type) [TopologicalSpace X] : (TopologyByExample.CountableKNetwork X) → TopologyByExample.CountableNetwork X := by
    intro h1
    exact (TopologyByExample.CountableKNetwork.network : TopologyByExample.CountableNetwork X)
  exact (i_83 Circle v_circle__countable_k_network)
private theorem v_circle__cosmic : (RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.CountableNetwork Circle := by
  have i_84 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.CountableNetwork X) → (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X := by
    intro h1 h2
    exact (TopologyByExample.Networks.Cosmic.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)
  exact (i_84 Circle v_circle__regular_hausdorff v_circle__countable_network)
private theorem v_circle__countable_chain_condition : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have i_85 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (TopologyByExample.AdmitsTopologicalGroupStructure X) → ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
    intro h1 h2
    exact (TopologyByExample.compact_admitsGroup_implies_ccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  exact (i_85 Circle v_circle__compact v_circle__admits_topological_group_structure)
private theorem v_circle__dim_at_most_one : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
private theorem v_circle__finite_dimensional : TopologyByExample.FiniteDimensionalSpace Circle := by
  have i_86 (X : Type) [TopologicalSpace X] : (TopologyByExample.DimAtMostOneSpace X) → TopologyByExample.FiniteDimensionalSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional : TopologyByExample.FiniteDimensionalSpace X)
  exact (i_86 Circle v_circle__dim_at_most_one)
private theorem v_circle__countable_dimensional : TopologyByExample.CountableDimensionalSpace Circle := by
  have i_87 (X : Type) [TopologicalSpace X] : (TopologyByExample.FiniteDimensionalSpace X) → (SecondCountableTopology X) → (RegularSpace X) → TopologyByExample.CountableDimensionalSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional : TopologyByExample.CountableDimensionalSpace X)
  exact (i_87 Circle v_circle__finite_dimensional v_circle__second_countable v_circle__regular)
private theorem v_circle__countable : ¬(Countable Circle) := by
  have i_88 (X : Type) [TopologicalSpace X] : (Countable X) → (¬(DiscreteTopology X)) → ¬(TopologyByExample.CountableDenseHomogeneousSpace X) := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.countable_not_discrete_not_cdh h2 : ¬(TopologyByExample.CountableDenseHomogeneousSpace X))
  exact fun hj ↦ (i_88 Circle hj v_circle__discrete) v_circle__countable_dense_homogeneous
private theorem v_circle__countable_endomorphisms : ¬(TopologyByExample.CountableEndomorphisms Circle) := by
  have i_89 (X : Type) [TopologicalSpace X] : (TopologyByExample.CountableEndomorphisms X) → Countable X := by
    intro h1
    exact (TopologyByExample.countable_of_countableEndomorphisms : Countable X)
  exact fun hj ↦ v_circle__countable (i_89 Circle hj)
private theorem v_circle__lindelof : LindelofSpace Circle := by
  have i_90 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → LindelofSpace X := by
    intro h1
    exact (inferInstance : LindelofSpace X)
  exact (i_90 Circle v_circle__second_countable)
private theorem v_circle__countable_extent : ∀ s : Set Circle, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  have i_91 (X : Type) [TopologicalSpace X] : (LindelofSpace X) → ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
    intro h1
    exact (TopologyByExample.countableExtent_of_lindelofSpace : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  exact (i_91 Circle v_circle__lindelof)
private theorem v_circle__finitely_many_orbits : TopologyByExample.FinitelyManyOrbitsSpace Circle := by
  have i_92 (X : Type) [TopologicalSpace X] : (TopologyByExample.CWComplexSpace X) → (CompactSpace X) → (TopologyByExample.DimAtMostOneSpace X) → TopologyByExample.FinitelyManyOrbitsSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.CWComplexes.cw_compact_dimAtMostOne_finitelyManyOrbits : TopologyByExample.FinitelyManyOrbitsSpace X)
  exact (i_92 Circle v_circle__cw_complex v_circle__compact v_circle__dim_at_most_one)
private theorem v_circle__countable_homeomorphism_group : ¬(TopologyByExample.CountableHomeomorphismGroup Circle) := by
  have i_93 (X : Type) [TopologicalSpace X] : (TopologyByExample.CountableHomeomorphismGroup X) → (TopologyByExample.FinitelyManyOrbitsSpace X) → Countable X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.countableHomeo_finitelyManyOrbits_countable : Countable X)
  exact fun hj ↦ v_circle__countable (i_93 Circle hj v_circle__finitely_many_orbits)
private theorem v_circle__countable_pi_character : TopologyByExample.CountablePiCharacter Circle := by
  have i_94 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.CountablePiCharacter X := by
    intro h1
    exact (TopologyByExample.CountablePiCharacter.of_first : TopologyByExample.CountablePiCharacter X)
  exact (i_94 Circle v_circle__first_countable)
private theorem v_circle__countable_pi_weight : TopologyByExample.CountablePiWeight Circle := by
  have i_95 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.CountablePiWeight X := by
    intro h1
    exact (TopologyByExample.CountablePiWeight.of_second : TopologyByExample.CountablePiWeight X)
  exact (i_95 Circle v_circle__second_countable)
private theorem v_circle__countable_sets_closed : ¬(TopologyByExample.CountableSetsClosed Circle) := by
  have i_96 (X : Type) [TopologicalSpace X] : (TopologyByExample.CountableSetsClosed X) → (¬(DiscreteTopology X)) → ¬(TopologyByExample.EulerCharacteristicZeroSpace X) := by
    intro h1 h2
    exact ((fun hn ↦ @TopologyByExample.ForbiddenTriples.T220 _ _ inferInstance h2 hn) : ¬(TopologyByExample.EulerCharacteristicZeroSpace X))
  exact fun hj ↦ (i_96 Circle hj v_circle__discrete) v_circle__euler_characteristic_zero
private theorem v_circle__countable_spread : TopologyByExample.CountableSpread Circle := by
  have i_97 (X : Type) [TopologicalSpace X] : (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (TopologyByExample.HereditarilyParacompactSpace X) → TopologyByExample.CountableSpread X := by
    intro h1 h2
    exact (TopologyByExample.SatG.ccc_hereditarilyParacompact_countableSpread h1 : TopologyByExample.CountableSpread X)
  exact (i_97 Circle v_circle__countable_chain_condition v_circle__hereditarily_paracompact)
private theorem v_circle__sequential : SequentialSpace Circle := by
  have i_98 (X : Type) [TopologicalSpace X] : (TopologyByExample.CWComplexSpace X) → SequentialSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace X)
  exact (i_98 Circle v_circle__cw_complex)
private theorem v_circle__countable_tightness : TopologyByExample.CountablyTightSpace Circle := by
  have i_99 (X : Type) [TopologicalSpace X] : (SequentialSpace X) → TopologyByExample.CountablyTightSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.sequential_countablyTight : TopologyByExample.CountablyTightSpace X)
  exact (i_99 Circle v_circle__sequential)
private theorem v_circle__countably_infinite : ¬(Cardinal.mk Circle = Cardinal.aleph0) := by
  have i_100 (X : Type) [TopologicalSpace X] : (Cardinal.mk X = Cardinal.aleph0) → Countable X := by
    intro h1
    exact (TopologyByExample.countable_of_cardinalityAleph0 h1 : Countable X)
  exact fun hj ↦ v_circle__countable (i_100 Circle hj)
private theorem v_circle__countably_metacompact : TopologyByExample.CountablyMetacompactSpace Circle := by
  have i_101 (X : Type) [TopologicalSpace X] : (CompletelyRegularSpace X) → (TopologyByExample.CompactTests.KOmega false X) → TopologyByExample.CountablyMetacompactSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T116 _ _ inferInstance hn h2) : TopologyByExample.CountablyMetacompactSpace X)
  exact (i_101 Circle v_circle__completely_regular v_circle__k_omega_1_space)
private theorem v_circle__countably_paracompact : TopologyByExample.CountablyParacompactSpace Circle := by
  have i_102 (X : Type) [TopologicalSpace X] : (PerfectlyNormalSpace X) → TopologyByExample.CountablyParacompactSpace X := by
    intro h1
    exact (TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace : TopologyByExample.CountablyParacompactSpace X)
  exact (i_102 Circle v_circle__perfectly_normal)
private theorem v_circle__cozero_complemented : TopologyByExample.CozeroComplementedSpace Circle := by
  have i_103 (X : Type) [TopologicalSpace X] : (PerfectlyNormalSpace X) → TopologyByExample.CozeroComplementedSpace X := by
    intro h1
    exact (TopologyByExample.perfectlyNormal_cozeroComplemented : TopologyByExample.CozeroComplementedSpace X)
  exact (i_103 Circle v_circle__perfectly_normal)
private theorem v_circle__has_cut_point : ¬(TopologyByExample.HasCutPoint Circle) := TopologyByExample.CutMore.circle
private theorem v_circle__cut_point_space : ¬(TopologyByExample.CutPointSpace Circle) := by
  have i_104 (X : Type) [TopologicalSpace X] : (TopologyByExample.CutPointSpace X) → TopologyByExample.HasCutPoint X := by
    intro h1
    exact (TopologyByExample.CutPointSpace.hasCutPoint : TopologyByExample.HasCutPoint X)
  exact fun hj ↦ v_circle__has_cut_point (i_104 Circle hj)
private theorem v_circle__d_space : TopologyByExample.DSpace Circle := by
  have i_105 (X : Type) [TopologicalSpace X] : (T1Space X) → TopologyByExample.DSpace X := by
    intro h1
    exact (TopologyByExample.dSpace_of_t1Space : TopologyByExample.DSpace X)
  exact (i_105 Circle v_circle__t1)
private theorem v_circle__developable : TopologyByExample.Develop.Developable Circle := by
  have i_106 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.Develop.Developable X := by
    intro h1
    exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable X)
  exact (i_106 Circle v_circle__metrizable)
private theorem v_circle__paracompact : ParacompactSpace Circle := by
  have i_107 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → ParacompactSpace X := by
    intro h1
    exact (TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace : ParacompactSpace X)
  exact (i_107 Circle v_circle__metrizable)
private theorem v_circle__dieudonne_complete : TopologyByExample.DieudonneCompleteSpace Circle := by
  have i_108 (X : Type) [TopologicalSpace X] : (ParacompactSpace X) → (T2Space X) → TopologyByExample.DieudonneCompleteSpace X := by
    intro h1 h2
    exact (TopologyByExample.SatC.dieudonneComplete_of_paracompact_t2 : TopologyByExample.DieudonneCompleteSpace X)
  exact (i_108 Circle v_circle__paracompact v_circle__t2)
private theorem v_circle__has_dispersion_point : ¬(TopologyByExample.HasDispersionPoint Circle) := by
  have i_109 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasDispersionPoint X) → TopologyByExample.BiconnectedSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.BiconnectedSpace X)
  exact fun hj ↦ v_circle__biconnected (i_109 Circle hj)
private theorem v_circle__dispersion_free : ¬ TopologyByExample.HasDispersionPoint Circle := by
  have i_110 (X : Type) [TopologicalSpace X] : (¬(TopologyByExample.HasDispersionPoint X)) → ¬ TopologyByExample.HasDispersionPoint X := by
    intro h1
    exact (‹¬ TopologyByExample.HasDispersionPoint X› : ¬ TopologyByExample.HasDispersionPoint X)
  exact (i_110 Circle v_circle__has_dispersion_point)
private theorem v_circle__door : ¬(TopologyByExample.DoorSpace Circle) := by
  have i_111 (X : Type) [TopologicalSpace X] : (TopologyByExample.DoorSpace X) → (T2Space X) → (¬(DiscreteTopology X)) → TopologyByExample.AlmostDiscreteSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.DoorSpace.almostDiscrete h3 : TopologyByExample.AlmostDiscreteSpace X)
  exact fun hj ↦ v_circle__almost_discrete (i_111 Circle hj v_circle__t2 v_circle__discrete)
private theorem v_circle__dowker : ¬(TopologyByExample.DowkerSpace (Circle)) := by
  have i_112 (X : Type) [TopologicalSpace X] : (TopologyByExample.DowkerSpace (X)) → ¬(TopologyByExample.CountablyParacompactSpace X) := by
    intro h1
    exact (TopologyByExample.DowkerSpace.not_countablyParacompact h1 : ¬(TopologyByExample.CountablyParacompactSpace X))
  exact fun hj ↦ (i_112 Circle hj) v_circle__countably_paracompact
private theorem v_circle__dyadic : TopologyByExample.DyadicSpace Circle := by
  have i_113 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (TopologicalSpace.MetrizableSpace X) → TopologyByExample.DyadicSpace X := by
    intro h1 h2
    exact (TopologyByExample.CompactHausdorff.compact_metrizable_dyadic : TopologyByExample.DyadicSpace X)
  exact (i_113 Circle v_circle__compact v_circle__metrizable)
private theorem v_circle__embeddable_in_real_line : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
private theorem v_circle__embedded_arc_connected : TopologyByExample.EmbeddedArcs.Connected Circle := by
  have i_114 (X : Type) [TopologicalSpace X] : (TopologyByExample.ArcConnectedSpace X) → (T2Space X) → TopologyByExample.EmbeddedArcs.Connected X := by
    intro h1 h2
    exact (TopologyByExample.EmbeddedArcs.of_arc : TopologyByExample.EmbeddedArcs.Connected X)
  exact (i_114 Circle v_circle__arc_connected v_circle__t2)
private theorem v_circle__pseudometrizable : TopologicalSpace.PseudoMetrizableSpace Circle := by
  have i_115 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologicalSpace.PseudoMetrizableSpace X := by
    intro h1
    exact (inferInstance : TopologicalSpace.PseudoMetrizableSpace X)
  exact (i_115 Circle v_circle__metrizable)
private theorem v_circle__embeds_in_w_group : TopologyByExample.EmbedsInWGroup Circle := by
  have i_116 (X : Type) [TopologicalSpace X] : (TopologicalSpace.PseudoMetrizableSpace X) → TopologyByExample.EmbedsInWGroup X := by
    intro h1
    exact (TopologyByExample.PointGames.pseudometrizable_group : TopologyByExample.EmbedsInWGroup X)
  exact (i_116 Circle v_circle__pseudometrizable)
private theorem v_circle__punctiform : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
private theorem v_circle__totally_disconnected : ¬(TotallyDisconnectedSpace Circle) := by
  have i_117 (X : Type) [TopologicalSpace X] : (TotallyDisconnectedSpace X) → TopologyByExample.PunctiformSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.totallyDisconnected_punctiform : TopologyByExample.PunctiformSpace X)
  exact fun hj ↦ v_circle__punctiform (i_117 Circle hj)
private theorem v_circle__totally_separated : ¬(TotallySeparatedSpace Circle) := by
  have i_118 (X : Type) [TopologicalSpace X] : (TotallySeparatedSpace X) → TotallyDisconnectedSpace X := by
    intro h1
    exact (inferInstance : TotallyDisconnectedSpace X)
  exact fun hj ↦ v_circle__totally_disconnected (i_118 Circle hj)
private theorem v_circle__extremally_disconnected : ¬(ExtremallyDisconnected Circle) := by
  have i_119 (X : Type) [TopologicalSpace X] : (ExtremallyDisconnected X) → (T2Space X) → TotallySeparatedSpace X := by
    intro h1 h2
    exact (TopologyByExample.ExtremallyDisconnected.totallySeparatedSpace : TotallySeparatedSpace X)
  exact fun hj ↦ v_circle__totally_separated (i_119 Circle hj v_circle__t2)
private theorem v_circle__submetrizable : TopologyByExample.SubmetrizableSpace Circle := by
  have i_120 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.SubmetrizableSpace X := by
    intro h1
    exact (TopologyByExample.SubmetrizableSpace.of_metrizableSpace : TopologyByExample.SubmetrizableSpace X)
  exact (i_120 Circle v_circle__metrizable)
private theorem v_circle__functionally_hausdorff : TopologyByExample.FunctionallyHausdorffSpace Circle := by
  have i_121 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace X) → TopologyByExample.FunctionallyHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace : TopologyByExample.FunctionallyHausdorffSpace X)
  exact (i_121 Circle v_circle__submetrizable)
private theorem v_circle__sequentially_discrete : ¬(TopologyByExample.SequentiallyDiscreteSpace Circle) := by
  have i_122 (X : Type) [TopologicalSpace X] : (TopologyByExample.SequentiallyDiscreteSpace X) → TopologyByExample.TotallyPathDisconnectedSpace X := by
    intro h1
    exact (TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace : TopologyByExample.TotallyPathDisconnectedSpace X)
  exact fun hj ↦ v_circle__totally_path_disconnected (i_122 Circle hj)
private theorem v_circle__f_space : ¬(TopologyByExample.FSpace Circle) := by
  have i_123 (X : Type) [TopologicalSpace X] : (TopologyByExample.FunctionallyHausdorffSpace X) → (TopologyByExample.FSpace X) → TopologyByExample.SequentiallyDiscreteSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f1_1 _ _ inferInstance inferInstance hn) : TopologyByExample.SequentiallyDiscreteSpace X)
  exact fun hj ↦ v_circle__sequentially_discrete (i_123 Circle v_circle__functionally_hausdorff hj)
private theorem v_circle__finite_cantor_bendixson_rank : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace Circle) := by
  have i_124 (X : Type) [TopologicalSpace X] : (TopologyByExample.FiniteCantorBendixsonRankSpace X) → TopologyByExample.ScatteredSpace X := by
    intro h1
    exact (TopologyByExample.scatteredSpace_of_finiteCantorBendixsonRankSpace : TopologyByExample.ScatteredSpace X)
  exact fun hj ↦ v_circle__scattered (i_124 Circle hj)
private theorem v_circle__finite_fundamental_group : ¬(TopologyByExample.FiniteFundamentalGroupSpace Circle) := TopologyByExample.CWManifolds.circle_not_finiteFundamentalGroup
private theorem v_circle__finite_homeomorphism_group : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) := by
  have i_125 (X : Type) [TopologicalSpace X] : (TopologyByExample.FiniteHomeomorphismGroup X) → TopologyByExample.TorsionHomeomorphismGroup X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.finiteHomeomorphismGroup_torsionHomeomorphismGroup : TopologyByExample.TorsionHomeomorphismGroup X)
  exact fun hj ↦ v_circle__torsion_homeomorphism_group (i_125 Circle hj)
private theorem v_circle__finitely_generated_fundamental_group : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace Circle := TopologyByExample.CWManifolds.circle_finitelyGeneratedFundamentalGroup
private theorem v_circle__finitely_generated_homology : TopologyByExample.FinitelyGeneratedHomologySpace Circle := TopologyByExample.CWManifolds.circle_finitelyGeneratedHomology
private theorem v_circle__finitely_many_open_sets : ¬(Finite (TopologicalSpace.Opens Circle)) := by
  have i_126 (X : Type) [TopologicalSpace X] : (Finite (TopologicalSpace.Opens X)) → (T0Space X) → Finite X := by
    intro h1 h2
    exact (TopologyByExample.FiniteOpens.finite h1 : Finite X)
  exact fun hj ↦ v_circle__finite (i_126 Circle hj v_circle__t0)
private theorem v_circle__subsingleton : ¬(Subsingleton Circle) := by
  have i_127 (X : Type) [TopologicalSpace X] : (Subsingleton X) → (Nonempty X) → ContractibleSpace X := by
    intro h1 c1
    exact (TopologyByExample.PolishSpaces.nonempty_subsingleton_contractible : ContractibleSpace X)
  exact fun hj ↦ v_circle__contractible (i_127 Circle hj c_circle__nonempty)
private theorem v_circle__fixed_point_property : ¬(TopologyByExample.FixedPointProperty Circle) := by
  have i_128 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → (TopologyByExample.FixedPointProperty X) → Subsingleton X := by
    intro h1 h2
    exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_fixedPointProperty_subsingleton : Subsingleton X)
  exact fun hj ↦ v_circle__subsingleton (i_128 Circle v_circle__admits_topological_group_structure hj)
private theorem v_circle__frechet_urysohn : FrechetUrysohnSpace Circle := by
  have i_129 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → FrechetUrysohnSpace X := by
    intro h1
    exact (inferInstance : FrechetUrysohnSpace X)
  exact (i_129 Circle v_circle__first_countable)
private theorem v_circle__fully_t4 : TopologyByExample.FullyT4Space Circle := by
  have i_130 (X : Type) [TopologicalSpace X] : (NormalSpace X) → (ParacompactSpace X) → TopologyByExample.FullyT4Space X := by
    intro h1 h2
    exact (TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace : TopologyByExample.FullyT4Space X)
  exact (i_130 Circle v_circle__normal v_circle__paracompact)
private theorem v_circle__fully_normal : TopologyByExample.FullyT4Space Circle ∧ T1Space Circle := by
  have i_131 (X : Type) [TopologicalSpace X] : (TopologyByExample.FullyT4Space X) → (T1Space X) → TopologyByExample.FullyT4Space X ∧ T1Space X := by
    intro h1 h2
    exact (TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space : TopologyByExample.FullyT4Space X ∧ T1Space X)
  exact (i_131 Circle v_circle__fully_t4 v_circle__t1)
private theorem v_circle__gdelta_diagonal : IsGδ (Set.diagonal Circle) := by
  have i_132 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace X) → IsGδ (Set.diagonal X) := by
    intro h1
    exact (TopologyByExample.gdeltaDiagonal_of_submetrizable : IsGδ (Set.diagonal X))
  exact (i_132 Circle v_circle__submetrizable)
private theorem v_circle__gdelta_points : ∀ x : Circle, IsGδ ({x} : Set Circle) := by
  have i_133 (X : Type) [TopologicalSpace X] : (PerfectlyNormalSpace X) → (T1Space X) → ∀ x : X, IsGδ ({x} : Set X) := by
    intro h1 h2
    exact (TopologyByExample.gdeltaPoints_of_perfectlyNormal : ∀ x : X, IsGδ ({x} : Set X))
  exact (i_133 Circle v_circle__perfectly_normal v_circle__t1)
private theorem v_circle__gdelta_space : TopologyByExample.GDeltaSpace Circle := by
  have i_134 (X : Type) [TopologicalSpace X] : (PerfectlyNormalSpace X) → TopologyByExample.GDeltaSpace X := by
    intro h1
    exact (TopologyByExample.GDeltaSpace.of_perfectlyNormal : TopologyByExample.GDeltaSpace X)
  exact (i_134 Circle v_circle__perfectly_normal)
private theorem v_circle__go_space : ¬(TopologyByExample.GeneralizedOrderedSpace Circle) := by
  have i_135 (X : Type) [TopologicalSpace X] : (PreconnectedSpace X) → (¬(Subsingleton X)) → (TopologyByExample.GeneralizedOrderedSpace X) → TopologyByExample.HasCutPoint X := by
    intro h1 h2 h3
    exact (TopologyByExample.SatV1.hasCutPoint_of_generalizedOrdered h2 : TopologyByExample.HasCutPoint X)
  exact fun hj ↦ v_circle__has_cut_point (i_135 Circle v_circle__connected v_circle__subsingleton hj)
private theorem v_circle__h_space : TopologyByExample.AdmitsHSpaceStructure Circle := by
  have i_136 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.AdmitsHSpaceStructure X := by
    intro h1
    exact (TopologyByExample.CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure : TopologyByExample.AdmitsHSpaceStructure X)
  exact (i_136 Circle v_circle__admits_topological_group_structure)
private theorem v_circle__has_closed_point : TopologyByExample.HasClosedPoint Circle := by
  have i_137 (X : Type) [TopologicalSpace X] : (T1Space X) → (Nonempty X) → TopologyByExample.HasClosedPoint X := by
    intro h1 c1
    exact (TopologyByExample.hasClosedPoint_of_t1Space : TopologyByExample.HasClosedPoint X)
  exact (i_137 Circle v_circle__t1 c_circle__nonempty)
private theorem v_circle__toronto : ¬(TopologyByExample.TorontoSpace Circle) := by
  have i_138 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T2Space X) → (¬(Finite X)) → ¬(TopologyByExample.TorontoSpace X) := by
    intro h1 h2 h3
    exact (TopologyByExample.TargetSpaceClosures.not_toronto_of_compact_t2_infinite h3 : ¬(TopologyByExample.TorontoSpace X))
  exact (i_138 Circle v_circle__compact v_circle__t2 v_circle__finite)
private theorem v_circle__has_cofinite_topology : ¬(TopologyByExample.HasCofiniteTopology Circle) := by
  have i_139 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasCofiniteTopology X) → TopologyByExample.TorontoSpace X := by
    intro h1
    exact (TopologyByExample.HasCofiniteTopology.toronto : TopologyByExample.TorontoSpace X)
  exact fun hj ↦ v_circle__toronto (i_139 Circle hj)
private theorem v_circle__has_countable_dispersion_set : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
private theorem v_circle__has_focal_point : ¬(TopologyByExample.HasFocalPoint Circle) := by
  have i_140 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasFocalPoint X) → ContractibleSpace X := by
    intro h1
    exact (TopologyByExample.HasFocalPoint.contractible : ContractibleSpace X)
  exact fun hj ↦ v_circle__contractible (i_140 Circle hj)
private theorem v_circle__has_generic_point : ¬(TopologyByExample.HasGenericPoint Circle) := by
  have i_141 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasGenericPoint X) → ContractibleSpace X := by
    intro h1
    exact (TopologyByExample.HasGenericPoint.contractible : ContractibleSpace X)
  exact fun hj ↦ v_circle__contractible (i_141 Circle hj)
private theorem v_circle__locally_one_euclidean : TopologyByExample.LocalModels.Charts Circle ℝ := TopologyByExample.LocalModels.circle
private theorem v_circle__has_isolated_point : ¬(TopologyByExample.HasIsolatedPoint Circle) := by
  have i_142 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Charts X ℝ) → ¬(TopologyByExample.HasIsolatedPoint X) := by
    intro h1
    exact (TopologyByExample.SatV3.not_hasIsolatedPoint_of_charts h1 : ¬(TopologyByExample.HasIsolatedPoint X))
  exact (i_142 Circle v_circle__locally_one_euclidean)
private theorem v_circle__has_nontrivial_convergent_sequence : TopologyByExample.HasNontrivialConvergentSequence Circle := by
  have i_143 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → (¬(TopologyByExample.HasNontrivialConvergentSequence X)) → TopologyByExample.AnticompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_anticompact h2 : TopologyByExample.AnticompactSpace X)
  exact Classical.byContradiction fun hj ↦ v_circle__anticompact (i_143 Circle v_circle__first_countable hj)
private theorem v_circle__hemicompact : TopologyByExample.CompactTests.Hemicompact Circle := by
  have i_144 (X : Type) [TopologicalSpace X] : (WeaklyLocallyCompactSpace X) → (SigmaCompactSpace X) → TopologyByExample.CompactTests.Hemicompact X := by
    intro h1 h2
    exact (TopologyByExample.CompactTests.weak_sigma_hemi : TopologyByExample.CompactTests.Hemicompact X)
  exact (i_144 Circle v_circle__weakly_locally_compact v_circle__sigma_compact)
private theorem v_circle__ultraconnected : ¬(TopologyByExample.UltraconnectedSpace Circle) := by
  have i_145 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (TopologyByExample.UltraconnectedSpace X) → (Nonempty X) → ContractibleSpace X := by
    intro h1 h2 c1
    exact (TopologyByExample.SpecializationContractions.compact_ultraconnected_contractible : ContractibleSpace X)
  exact fun hj ↦ v_circle__contractible (i_145 Circle v_circle__compact hj c_circle__nonempty)
private theorem v_circle__hereditarily_connected : ¬(TopologyByExample.HereditarilyConnectedSpace Circle) := by
  have i_146 (X : Type) [TopologicalSpace X] : (TopologyByExample.HereditarilyConnectedSpace X) → TopologyByExample.UltraconnectedSpace X := by
    intro h1
    exact (TopologyByExample.HereditarilyConnectedSpace.ultraconnectedSpace : TopologyByExample.UltraconnectedSpace X)
  exact fun hj ↦ v_circle__ultraconnected (i_146 Circle hj)
private theorem v_circle__hereditarily_lindelof : HereditarilyLindelofSpace Circle := by
  have i_147 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → HereditarilyLindelofSpace X := by
    intro h1
    exact (inferInstance : HereditarilyLindelofSpace X)
  exact (i_147 Circle v_circle__second_countable)
private theorem v_circle__hereditarily_realcompact : TopologyByExample.HereditarilyRealcompactSpace Circle := by
  have i_148 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace X) → (CompletelyRegularSpace X) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) → TopologyByExample.HereditarilyRealcompactSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.SatV3.hereditarilyRealcompactSpace_of_submetrizable h3 : TopologyByExample.HereditarilyRealcompactSpace X)
  exact (i_148 Circle v_circle__submetrizable v_circle__completely_regular v_circle__cardinality_at_most_2_to_c)
private theorem v_circle__hereditarily_separable : TopologyByExample.HereditarilySeparableSpace Circle := by
  have i_149 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.HereditarilySeparableSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace X)
  exact (i_149 Circle v_circle__second_countable)
private theorem v_circle__homeomorphism_fixed_point_property : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) := by
  have i_150 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → (TopologyByExample.HomeomorphismFixedPointProperty X) → Subsingleton X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.admitsGroup_hfpp_subsingleton : Subsingleton X)
  exact fun hj ↦ v_circle__subsingleton (i_150 Circle v_circle__admits_topological_group_structure hj)
private theorem v_circle__homogeneous : TopologyByExample.HomogeneousSpace Circle := by
  have i_151 (X : Type) [TopologicalSpace X] : (TopologyByExample.BihomogeneousSpace X) → TopologyByExample.HomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.bihomogeneous_homogeneous : TopologyByExample.HomogeneousSpace X)
  exact (i_151 Circle v_circle__bihomogeneous)
private theorem v_circle__hyperconnected : ¬(PreirreducibleSpace Circle) := by
  have i_152 (X : Type) [TopologicalSpace X] : (PreirreducibleSpace X) → (T2Space X) → Subsingleton X := by
    intro h1 h2
    exact (TopologyByExample.subsingleton_of_preirreducibleSpace_of_t2Space : Subsingleton X)
  exact fun hj ↦ v_circle__subsingleton (i_152 Circle hj v_circle__t2)
private theorem v_circle__indiscrete : ¬(IndiscreteTopology Circle) := by
  have i_153 (X : Type) [TopologicalSpace X] : (IndiscreteTopology X) → TopologyByExample.UltraconnectedSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.UltraconnectedSpace X)
  exact fun hj ↦ v_circle__ultraconnected (i_153 Circle hj)
private theorem v_circle__k_lindelof : TopologyByExample.CoverGames.CountableSubcover .compact Circle := by
  have i_154 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.CoverGames.CountableSubcover .compact X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k4_1 _ _ inferInstance hn) : TopologyByExample.CoverGames.CountableSubcover .compact X)
  exact (i_154 Circle v_circle__second_countable)
private theorem v_circle__k_menger : TopologyByExample.CoverGames.Wins .compact .fin .sequence Circle := by
  have i_155 (X : Type) [TopologicalSpace X] : (CountablyCompactSpace X) → (TopologyByExample.DieudonneCompleteSpace X) → TopologyByExample.CoverGames.Wins .compact .fin .sequence X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T336 _ _ inferInstance inferInstance hn) : TopologyByExample.CoverGames.Wins .compact .fin .sequence X)
  exact (i_155 Circle v_circle__countably_compact v_circle__dieudonne_complete)
private theorem v_circle__k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff Circle := by
  have i_156 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.CompactTests.KOneHausdorff X := by
    intro h1
    exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff X)
  exact (i_156 Circle v_circle__t2)
private theorem v_circle__k_omega_3_space : TopologyByExample.CompactTests.KOmega true Circle := by
  have i_157 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOmega false X) → (TopologyByExample.CompactTests.KOneHausdorff X) → TopologyByExample.CompactTests.KOmega true X := by
    intro h1 h2
    exact (TopologyByExample.CompactTests.omega_strong h1 : TopologyByExample.CompactTests.KOmega true X)
  exact (i_157 Circle v_circle__k_omega_1_space v_circle__k1_hausdorff)
private theorem v_circle__markov_k_rothberger : TopologyByExample.CoverGames.Wins .compact .one .current Circle := by
  have i_158 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.Hemicompact X) → TopologyByExample.CoverGames.Wins .compact .one .current X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k1_1 _ _ inferInstance hn) : TopologyByExample.CoverGames.Wins .compact .one .current X)
  exact (i_158 Circle v_circle__hemicompact)
private theorem v_circle__strategically_k_rothberger : TopologyByExample.CoverGames.Wins .compact .one .history Circle := by
  have i_159 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .one .current X) → TopologyByExample.CoverGames.Wins .compact .one .history X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .compact .one .history X)
  exact (i_159 Circle v_circle__markov_k_rothberger)
private theorem v_circle__k_rothberger : TopologyByExample.CoverGames.Wins .compact .one .sequence Circle := by
  have i_160 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .one .history X) → TopologyByExample.CoverGames.Wins .compact .one .sequence X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X)
  exact (i_160 Circle v_circle__strategically_k_rothberger)
private theorem v_circle__k1_space : CompactlyCoherentSpace Circle := by
  have i_161 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOmega false X) → CompactlyCoherentSpace X := by
    intro h1
    exact (TopologyByExample.CompactTests.omega_one h1 : CompactlyCoherentSpace X)
  exact (i_161 Circle v_circle__k_omega_1_space)
private theorem v_circle__k2_hausdorff : TopologyByExample.CompactTests.KTwoHausdorff Circle := by
  have i_162 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOneHausdorff X) → TopologyByExample.CompactTests.KTwoHausdorff X := by
    intro h1
    exact (TopologyByExample.CompactTests.k1h_k2h : TopologyByExample.CompactTests.KTwoHausdorff X)
  exact (i_162 Circle v_circle__k1_hausdorff)
private theorem v_circle__k2_space : CompactlyGeneratedSpace Circle := by
  have i_163 (X : Type) [TopologicalSpace X] : (SequentialSpace X) → CompactlyGeneratedSpace X := by
    intro h1
    exact (TopologyByExample.compactlyGenerated_of_sequential : CompactlyGeneratedSpace X)
  exact (i_163 Circle v_circle__sequential)
private theorem v_circle__k3_space : TopologyByExample.CompactTests.KThree Circle := by
  have i_164 (X : Type) [TopologicalSpace X] : (FrechetUrysohnSpace X) → (TopologyByExample.KCSquare X) → TopologyByExample.CompactTests.KThree X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T368 _ _ inferInstance hn inferInstance) : TopologyByExample.CompactTests.KThree X)
  exact (i_164 Circle v_circle__frechet_urysohn v_circle__kc_square)
private theorem v_circle__kc_space : TopologyByExample.KCSpace Circle := by
  have i_165 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.KCSpace X := by
    intro h1
    exact (TopologyByExample.kcSpace_of_t2Space : TopologyByExample.KCSpace X)
  exact (i_165 Circle v_circle__t2)
private theorem v_circle__locally_contractible : TopologyByExample.LocalHomotopy.LocalContractible (Circle) := TopologyByExample.SatV3.circle_localContractible
private theorem v_circle__lc : LocallyContractibleSpace (Circle) := by
  have i_166 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.LocalContractible (X)) → LocallyContractibleSpace (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.lc_of_local h1 : LocallyContractibleSpace (X))
  exact (i_166 Circle v_circle__locally_contractible)
private theorem v_circle__lc_one : TopologyByExample.LocalHomotopy.LCOne (Circle) := by
  have i_167 (X : Type) [TopologicalSpace X] : (LocallyContractibleSpace (X)) → TopologyByExample.LocalHomotopy.LCOne (X) := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_3 _ _ h1 hn) : TopologyByExample.LocalHomotopy.LCOne (X))
  exact (i_167 Circle v_circle__lc)
private theorem v_circle__limit_point_compact : ∀ s : Set Circle, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have i_168 (X : Type) [TopologicalSpace X] : (CountablyCompactSpace X) → ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
    intro h1
    exact (TopologyByExample.limitPointCompact_of_countablyCompactSpace : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))
  exact (i_168 Circle v_circle__countably_compact)
private theorem v_circle__locally_connected : LocallyConnectedSpace Circle := by
  have i_169 (X : Type) [TopologicalSpace X] : (TopologyByExample.CWComplexSpace X) → LocallyConnectedSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace X)
  exact (i_169 Circle v_circle__cw_complex)
private theorem v_circle__locally_countable : ¬(TopologyByExample.LocallyCountableSpace Circle) := by
  have i_170 (X : Type) [TopologicalSpace X] : (T2Space X) → (TopologyByExample.LocallyCountableSpace X) → TopologyByExample.TotallyPathDisconnectedSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a6_1 _ _ inferInstance inferInstance hn) : TopologyByExample.TotallyPathDisconnectedSpace X)
  exact fun hj ↦ v_circle__totally_path_disconnected (i_170 Circle v_circle__t2 hj)
private theorem v_circle__locally_embedded_arc_connected : TopologyByExample.EmbeddedArcs.Local Circle := by
  have i_171 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyArcConnectedSpace X) → (T2Space X) → TopologyByExample.EmbeddedArcs.Local X := by
    intro h1 h2
    exact (TopologyByExample.EmbeddedArcs.of_local_arc : TopologyByExample.EmbeddedArcs.Local X)
  exact (i_171 Circle v_circle__locally_arc_connected v_circle__t2)
private theorem v_circle__locally_half_line : TopologyByExample.LocalModels.Charts Circle (Set.Ici (0 : ℝ)) := by
  have i_172 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Charts X ℝ) → TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) := by
    intro h1
    exact (TopologyByExample.TargetSpaceClosures.locallyHalfLine_of_locallyOneEuclidean h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))
  exact (i_172 Circle v_circle__locally_one_euclidean)
private theorem v_circle__locally_n_euclidean_half_space : TopologyByExample.LocalModels.Fixed true Circle := by
  have i_173 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) → TopologyByExample.LocalModels.Fixed true X := by
    intro h1
    exact (TopologyByExample.LocalModels.half_fixed h1 : TopologyByExample.LocalModels.Fixed true X)
  exact (i_173 Circle v_circle__locally_half_line)
private theorem v_circle__locally_euclidean_half_space : TopologyByExample.LocalModels.Variable true Circle := by
  have i_174 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed true X) → TopologyByExample.LocalModels.Variable true X := by
    intro h1
    exact (TopologyByExample.LocalModels.Fixed.variable h1 : TopologyByExample.LocalModels.Variable true X)
  exact (i_174 Circle v_circle__locally_n_euclidean_half_space)
private theorem v_circle__locally_n_euclidean : TopologyByExample.LocalModels.Fixed false Circle := by
  have i_175 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Charts X ℝ) → TopologyByExample.LocalModels.Fixed false X := by
    intro h1
    exact (TopologyByExample.LocalModels.real_fixed h1 : TopologyByExample.LocalModels.Fixed false X)
  exact (i_175 Circle v_circle__locally_one_euclidean)
private theorem v_circle__locally_euclidean : TopologyByExample.LocalModels.Variable false Circle := by
  have i_176 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed false X) → TopologyByExample.LocalModels.Variable false X := by
    intro h1
    exact (TopologyByExample.LocalModels.Fixed.variable h1 : TopologyByExample.LocalModels.Variable false X)
  exact (i_176 Circle v_circle__locally_n_euclidean)
private theorem v_circle__locally_finite : ¬(TopologyByExample.LocallyFiniteSpace Circle) := by
  have i_177 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyFiniteSpace X) → TopologyByExample.LocallyCountableSpace X := by
    intro h1
    exact (TopologyByExample.LocallyFiniteSpace.locally_countable : TopologyByExample.LocallyCountableSpace X)
  exact fun hj ↦ v_circle__locally_countable (i_177 Circle hj)
private theorem v_circle__locally_hausdorff : TopologyByExample.LocallyHausdorffSpace Circle := by
  have i_178 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.LocallyHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.LocallyHausdorffSpace.of_t2 : TopologyByExample.LocallyHausdorffSpace X)
  exact (i_178 Circle v_circle__t2)
private theorem v_circle__locally_metrizable : TopologyByExample.LocallyMetrizableSpace Circle := by
  have i_179 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.LocallyMetrizableSpace X := by
    intro h1
    exact (TopologyByExample.LocallyMetrizableSpace.of_metrizable : TopologyByExample.LocallyMetrizableSpace X)
  exact (i_179 Circle v_circle__metrizable)
private theorem v_circle__locally_orderable : TopologyByExample.LocallyOrderableSpace Circle := by
  have i_180 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Charts X ℝ) → TopologyByExample.LocallyOrderableSpace X := by
    intro h1
    exact (TopologyByExample.TargetSpaceClosures.locallyOrderable_of_locallyOneEuclidean h1 : TopologyByExample.LocallyOrderableSpace X)
  exact (i_180 Circle v_circle__locally_one_euclidean)
private theorem v_circle__locally_path_connected : LocallyPathConnectedSpace Circle := by
  have i_181 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyArcConnectedSpace X) → LocallyPathConnectedSpace X := by
    intro h1
    exact (inferInstance : LocallyPathConnectedSpace X)
  exact (i_181 Circle v_circle__locally_arc_connected)
private theorem v_circle__locally_pseudometrizable : TopologyByExample.LocallyPseudoMetrizableSpace Circle := by
  have i_182 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyMetrizableSpace X) → TopologyByExample.LocallyPseudoMetrizableSpace X := by
    intro h1
    exact (TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable : TopologyByExample.LocallyPseudoMetrizableSpace X)
  exact (i_182 Circle v_circle__locally_metrizable)
private theorem v_circle__locally_relatively_compact : TopologyByExample.LocallyRelativelyCompactSpace Circle := by
  have i_183 (X : Type) [TopologicalSpace X] : (CompactSpace X) → TopologyByExample.LocallyRelativelyCompactSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.LocallyRelativelyCompactSpace X)
  exact (i_183 Circle v_circle__compact)
private theorem v_circle__locally_simply_connected : TopologyByExample.LocalHomotopy.LocalSimple (Circle) := by
  have i_184 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.LocalContractible (X)) → TopologyByExample.LocalHomotopy.LocalSimple (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.simple_of_local h1 : TopologyByExample.LocalHomotopy.LocalSimple (X))
  exact (i_184 Circle v_circle__locally_contractible)
private theorem v_circle__markov_k_menger : TopologyByExample.CoverGames.Wins .compact .fin .current Circle := by
  have i_185 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .one .current X) → TopologyByExample.CoverGames.Wins .compact .fin .current X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X)
  exact (i_185 Circle v_circle__markov_k_rothberger)
private theorem v_circle__markov_rothberger : ¬(TopologyByExample.CoverGames.Wins .point .one .current Circle) := by
  have i_186 (X : Type) [TopologicalSpace X] : (T1Space X) → (TopologyByExample.CoverGames.Wins .point .one .current X) → Countable X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k10_1 _ _ inferInstance h2 hn) : Countable X)
  exact fun hj ↦ v_circle__countable (i_186 Circle v_circle__t1 hj)
private theorem v_circle__omega_menger : TopologyByExample.CoverGames.Wins .omega .fin .sequence Circle := by
  have i_187 (X : Type) [TopologicalSpace X] : (SigmaCompactSpace X) → TopologyByExample.CoverGames.Wins .omega .fin .sequence X := by
    intro h1
    exact (TopologyByExample.TargetSpaceClosures.omegaMenger_of_sigmaCompact : TopologyByExample.CoverGames.Wins .omega .fin .sequence X)
  exact (i_187 Circle v_circle__sigma_compact)
private theorem v_circle__menger : TopologyByExample.CoverGames.Wins .point .fin .sequence Circle := by
  have i_188 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) → TopologyByExample.CoverGames.Wins .point .fin .sequence X := by
    intro h1
    exact (TopologyByExample.TargetSpaceClosures.menger_of_omegaMenger h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X)
  exact (i_188 Circle v_circle__omega_menger)
private theorem v_circle__metacompact : TopologyByExample.MetacompactSpace Circle := by
  have i_189 (X : Type) [TopologicalSpace X] : (ParacompactSpace X) → TopologyByExample.MetacompactSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.MetacompactSpace X)
  exact (i_189 Circle v_circle__paracompact)
private theorem v_circle__meta_lindelof : TopologyByExample.MetaLindelofSpace Circle := by
  have i_190 (X : Type) [TopologicalSpace X] : (TopologyByExample.MetacompactSpace X) → TopologyByExample.MetaLindelofSpace X := by
    intro h1
    exact (TopologyByExample.meta_of_metacompact : TopologyByExample.MetaLindelofSpace X)
  exact (i_190 Circle v_circle__metacompact)
private theorem v_circle__moore_space : TopologyByExample.Develop.Moore Circle := by
  have i_191 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.Develop.Developable X) → TopologyByExample.Develop.Moore X := by
    intro h1 h2
    exact (TopologyByExample.Develop.moore h1 : TopologyByExample.Develop.Moore X)
  exact (i_191 Circle v_circle__regular_hausdorff v_circle__developable)
private theorem v_circle__noetherian : ¬(TopologicalSpace.NoetherianSpace Circle) := by
  have i_192 (X : Type) [TopologicalSpace X] : (TopologicalSpace.NoetherianSpace X) → (TopologyByExample.HasCountableDispersionSet X) → Countable X := by
    intro h1 h2
    exact (TopologyByExample.HasCountableDispersionSet.countable_of_noetherianSpace : Countable X)
  exact fun hj ↦ v_circle__countable (i_192 Circle hj v_circle__has_countable_dispersion_set)
private theorem v_circle__nondegenerate : Nontrivial Circle := by
  have i_193 (X : Type) [TopologicalSpace X] : (¬(Subsingleton X)) → Nontrivial X := by
    intro h1
    exact (not_subsingleton_iff_nontrivial.1 ‹¬ Subsingleton X› : Nontrivial X)
  exact (i_193 Circle v_circle__subsingleton)
private theorem v_circle__normal_hausdorff : NormalSpace Circle ∧ T2Space Circle := by
  have i_194 (X : Type) [TopologicalSpace X] : (NormalSpace X) → (T2Space X) → NormalSpace X ∧ T2Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.NormalHausdorff.intro : NormalSpace X ∧ T2Space X)
  exact (i_194 Circle v_circle__normal v_circle__t2)
private theorem v_circle__nowhere_locally_compact : ¬(TopologyByExample.NowhereLocallyCompactSpace Circle) := TopologyByExample.PolishSpaces.circle_not_nowhereLocallyCompact
private theorem v_circle__omega_bounded : ∀ s : Set Circle, s.Countable → IsCompact (closure s) := by
  have i_195 (X : Type) [TopologicalSpace X] : (CompactSpace X) → ∀ s : Set X, s.Countable → IsCompact (closure s) := by
    intro h1
    exact (fun _ _ ↦ isClosed_closure.isCompact : ∀ s : Set X, s.Countable → IsCompact (closure s))
  exact (i_195 Circle v_circle__compact)
private theorem v_circle__omega_lindelof : TopologyByExample.CoverGames.CountableSubcover .omega Circle := by
  have i_196 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.CoverGames.CountableSubcover .omega X := by
    intro h1
    exact (TopologyByExample.TargetSpaceClosures.omegaLindelof_of_secondCountable : TopologyByExample.CoverGames.CountableSubcover .omega X)
  exact (i_196 Circle v_circle__second_countable)
private theorem v_circle__omega_rothberger : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence Circle) := by
  have i_197 (X : Type) [TopologicalSpace X] : (TopologyByExample.EberleinCompactSpace X) → (TopologyByExample.CoverGames.Wins .omega .one .sequence X) → TopologyByExample.TotallyPathDisconnectedSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T471 _ _ inferInstance h2 hn) : TopologyByExample.TotallyPathDisconnectedSpace X)
  exact fun hj ↦ v_circle__totally_path_disconnected (i_197 Circle v_circle__eberlein_compact hj)
private theorem v_circle__open_components : TopologyByExample.LocalHomotopy.OpenComponents (Circle) := by
  have i_198 (X : Type) [TopologicalSpace X] : (TopologyByExample.FinitelyGeneratedHomologySpace X) → TopologyByExample.LocalHomotopy.OpenComponents (X) := by
    intro h1
    exact (TopologyByExample.SatH.openComponents_of_finitelyGeneratedHomology : TopologyByExample.LocalHomotopy.OpenComponents (X))
  exact (i_198 Circle v_circle__finitely_generated_homology)
private theorem v_circle__open_path_components : TopologyByExample.LocalHomotopy.OpenPathComponents (Circle) := by
  have i_199 (X : Type) [TopologicalSpace X] : (TopologyByExample.PathPreconnectedSpace X) → TopologyByExample.LocalHomotopy.OpenPathComponents (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.paths_of_connected : TopologyByExample.LocalHomotopy.OpenPathComponents (X))
  exact (i_199 Circle v_circle__path_connected)
private theorem v_circle__ordinal_space : ¬(TopologyByExample.OrdinalTopologySpace Circle) := by
  have i_200 (X : Type) [TopologicalSpace X] : (TopologyByExample.OrdinalTopologySpace X) → ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
    intro h1
    exact (TopologyByExample.orderable_of_ordinal : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
  exact fun hj ↦ v_circle__linearly_orderable (i_200 Circle hj)
private theorem v_circle__p_space : ¬(TopologyByExample.PSpace Circle) := by
  have i_201 (X : Type) [TopologicalSpace X] : (TopologyByExample.PSpace X) → (T1Space X) → TopologyByExample.AnticompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.anticompactSpace_of_pSpace_of_t1Space : TopologyByExample.AnticompactSpace X)
  exact fun hj ↦ v_circle__anticompact (i_201 Circle hj v_circle__t1)
private theorem v_circle__para_lindelof : TopologyByExample.ParaLindelofSpace Circle := by
  have i_202 (X : Type) [TopologicalSpace X] : (ParacompactSpace X) → TopologyByExample.ParaLindelofSpace X := by
    intro h1
    exact (TopologyByExample.para_of_paracompact : TopologyByExample.ParaLindelofSpace X)
  exact (i_202 Circle v_circle__paracompact)
private theorem v_circle__partition_topology : ¬(TopologyByExample.PartitionTopologySpace Circle) := by
  have i_203 (X : Type) [TopologicalSpace X] : (TopologyByExample.PartitionTopologySpace X) → AlexandrovDiscrete X := by
    intro h1
    exact (TopologyByExample.PartitionTopologySpace.alexandrov : AlexandrovDiscrete X)
  exact fun hj ↦ v_circle__alexandrov (i_203 Circle hj)
private theorem v_circle__perfectly_normal_t1 : PerfectlyNormalSpace Circle ∧ T1Space Circle := by
  have i_204 (X : Type) [TopologicalSpace X] : (PerfectlyNormalSpace X) → (T1Space X) → PerfectlyNormalSpace X ∧ T1Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro : PerfectlyNormalSpace X ∧ T1Space X)
  exact (i_204 Circle v_circle__perfectly_normal v_circle__t1)
private theorem v_circle__polish : TopologicalSpace.SeparableSpace Circle ∧ TopologicalSpace.IsCompletelyMetrizableSpace Circle := by
  have i_205 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → (TopologicalSpace.IsCompletelyMetrizableSpace X) → TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.Polish.intro : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)
  exact (i_205 Circle v_circle__separable v_circle__completely_metrizable)
private theorem v_circle__proximal : TopologyByExample.ProximalSpace Circle := by
  have i_206 (X : Type) [TopologicalSpace X] : (TopologicalSpace.PseudoMetrizableSpace X) → TopologyByExample.ProximalSpace X := by
    intro h1
    exact (TopologyByExample.ProximalSpace.of_pseudometrizable : TopologyByExample.ProximalSpace X)
  exact (i_206 Circle v_circle__pseudometrizable)
private theorem v_circle__pseudocompact : TopologyByExample.PseudocompactSpace Circle := by
  have i_207 (X : Type) [TopologicalSpace X] : (CountablyCompactSpace X) → TopologyByExample.PseudocompactSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.PseudocompactSpace X)
  exact (i_207 Circle v_circle__countably_compact)
private theorem v_circle__pseudonormal : TopologyByExample.PseudonormalSpace Circle := by
  have i_208 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOmega false X) → (RegularSpace X) → TopologyByExample.PseudonormalSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T260 _ _ h1 hn inferInstance) : TopologyByExample.PseudonormalSpace X)
  exact (i_208 Circle v_circle__k_omega_1_space v_circle__regular)
private theorem v_circle__pseudoradial : TopologyByExample.RadialMore.Pseudo Circle := by
  have i_209 (X : Type) [TopologicalSpace X] : (SequentialSpace X) → TopologyByExample.RadialMore.Pseudo X := by
    intro h1
    exact (TopologyByExample.RadialMore.pseudo_seq : TopologyByExample.RadialMore.Pseudo X)
  exact (i_209 Circle v_circle__sequential)
private theorem v_circle__quasi_sober : QuasiSober Circle := by
  have i_210 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyHausdorffSpace X) → QuasiSober X := by
    intro h1
    exact (TopologyByExample.LocallyHausdorffSpace.quasiSober : QuasiSober X)
  exact (i_210 Circle v_circle__locally_hausdorff)
private theorem v_circle__r0 : R0Space Circle := by
  have i_211 (X : Type) [TopologicalSpace X] : (RegularSpace X) → R0Space X := by
    intro h1
    exact (TopologyByExample.r0Space_of_regularSpace : R0Space X)
  exact (i_211 Circle v_circle__regular)
private theorem v_circle__r1 : R1Space Circle := by
  have i_212 (X : Type) [TopologicalSpace X] : (T2Space X) → R1Space X := by
    intro h1
    exact (inferInstance : R1Space X)
  exact (i_212 Circle v_circle__t2)
private theorem v_circle__radial : TopologyByExample.RadialSpace Circle := by
  have i_213 (X : Type) [TopologicalSpace X] : (FrechetUrysohnSpace X) → TopologyByExample.RadialSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.frechetUrysohn_radial : TopologyByExample.RadialSpace X)
  exact (i_213 Circle v_circle__frechet_urysohn)
private theorem v_circle__rationally_acyclic : ¬(TopologyByExample.RationallyAcyclicSpace Circle) := by
  have i_214 (X : Type) [TopologicalSpace X] : (TopologyByExample.RationallyAcyclicSpace X) → ¬(TopologyByExample.EulerCharacteristicZeroSpace X) := by
    intro h1
    exact (TopologyByExample.CWComplexes.rationallyAcyclic_not_eulerCharacteristicZero : ¬(TopologyByExample.EulerCharacteristicZeroSpace X))
  exact fun hj ↦ (i_214 Circle hj) v_circle__euler_characteristic_zero
private theorem v_circle__real_tvs_topology : ¬(TopologyByExample.RealVectorTopologySpace Circle) := by
  have i_215 (X : Type) [TopologicalSpace X] : (TopologyByExample.RealVectorTopologySpace X) → ContractibleSpace X := by
    intro h1
    exact (TopologyByExample.contractible_of_vector : ContractibleSpace X)
  exact fun hj ↦ v_circle__contractible (i_215 Circle hj)
private theorem v_circle__realcompact : TopologyByExample.RealcompactSpace Circle := by
  have i_216 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T2Space X) → TopologyByExample.RealcompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.RealcompactSpace.of_compactSpace : TopologyByExample.RealcompactSpace X)
  exact (i_216 Circle v_circle__compact v_circle__t2)
private theorem v_circle__rigid : ¬(TopologyByExample.RigidSpace Circle) := by
  have i_217 (X : Type) [TopologicalSpace X] : (TopologyByExample.RigidSpace X) → TopologyByExample.FiniteHomeomorphismGroup X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.rigid_finiteHomeomorphismGroup : TopologyByExample.FiniteHomeomorphismGroup X)
  exact fun hj ↦ v_circle__finite_homeomorphism_group (i_217 Circle hj)
private theorem v_circle__rothberger : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence Circle) := by
  have i_218 (X : Type) [TopologicalSpace X] : (T2Space X) → (TopologyByExample.CoverGames.Wins .point .one .sequence X) → TopologyByExample.TotallyPathDisconnectedSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a6_2 _ _ inferInstance h2 hn) : TopologyByExample.TotallyPathDisconnectedSpace X)
  exact fun hj ↦ v_circle__totally_path_disconnected (i_218 Circle v_circle__t2 hj)
private theorem v_circle__scott : ¬(TopologyByExample.ScottTopologySpace Circle) := by
  have i_219 (X : Type) [TopologicalSpace X] : (TopologyByExample.ScottTopologySpace X) → TopologyByExample.BasicallyDisconnectedSpace X := by
    intro h1
    exact (TopologyByExample.SatF.basicallyDisconnected_of_scott : TopologyByExample.BasicallyDisconnectedSpace X)
  exact fun hj ↦ v_circle__basically_disconnected (i_219 Circle hj)
private theorem v_circle__second_category : ¬ IsMeagre (Set.univ : Set Circle) := by
  have i_220 (X : Type) [TopologicalSpace X] : (BaireSpace X) → (Nonempty X) → ¬ IsMeagre (Set.univ : Set X) := by
    intro h1 c1
    exact (TopologyByExample.not_isMeagre_univ_of_baireSpace : ¬ IsMeagre (Set.univ : Set X))
  exact (i_220 Circle v_circle__baire c_circle__nonempty)
private theorem v_circle__semi_hausdorff : TopologyByExample.SemiHausdorffSpace Circle := by
  have i_221 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.SemiHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.SemiHausdorffSpace.of_t2 : TopologyByExample.SemiHausdorffSpace X)
  exact (i_221 Circle v_circle__t2)
private theorem v_circle__semilocally_contractible : TopologyByExample.LocalHomotopy.SemiContractible (Circle) := by
  have i_222 (X : Type) [TopologicalSpace X] : (LocallyContractibleSpace (X)) → TopologyByExample.LocalHomotopy.SemiContractible (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.semi_of_lc h1 : TopologyByExample.LocalHomotopy.SemiContractible (X))
  exact (i_222 Circle v_circle__lc)
private theorem v_circle__semilocally_simply_connected : TopologyByExample.LocalHomotopy.SemiSimple (Circle) := by
  have i_223 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.LCOne (X)) → TopologyByExample.LocalHomotopy.SemiSimple (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.semiSimple_of_one h1 : TopologyByExample.LocalHomotopy.SemiSimple (X))
  exact (i_223 Circle v_circle__lc_one)
private theorem v_circle__semimetrizable : TopologyByExample.Develop.Semi Circle := by
  have i_224 (X : Type) [TopologicalSpace X] : (TopologyByExample.Develop.Developable X) → (T1Space X) → TopologyByExample.Develop.Semi X := by
    intro h1 h2
    exact (TopologyByExample.Develop.semi : TopologyByExample.Develop.Semi X)
  exact (i_224 Circle v_circle__developable v_circle__t1)
private theorem v_circle__semiregular : TopologyByExample.SemiregularSpace Circle := by
  have i_225 (X : Type) [TopologicalSpace X] : (RegularSpace X) → TopologyByExample.SemiregularSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.SemiregularSpace X)
  exact (i_225 Circle v_circle__regular)
private theorem v_circle__separable_compression : TopologyByExample.SeparableCompression Circle := by
  have i_226 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace X) → (TopologicalSpace.SeparableSpace X) → TopologyByExample.SeparableCompression X := by
    intro h1 h2
    exact (TopologyByExample.SeparableCompression.of_separable : TopologyByExample.SeparableCompression X)
  exact (i_226 Circle v_circle__submetrizable v_circle__separable)
private theorem v_circle__sequentially_compact : SeqCompactSpace Circle := by
  have i_227 (X : Type) [TopologicalSpace X] : (SequentialSpace X) → (CountablyCompactSpace X) → SeqCompactSpace X := by
    intro h1 h2
    exact (inferInstance : SeqCompactSpace X)
  exact (i_227 Circle v_circle__sequential v_circle__countably_compact)
private theorem v_circle__shrinking : TopologyByExample.ShrinkingSpace Circle := by
  have i_228 (X : Type) [TopologicalSpace X] : (CompletelyRegularSpace X) → (TopologyByExample.CompactTests.KOmega false X) → TopologyByExample.ShrinkingSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T121 _ _ inferInstance h2 hn) : TopologyByExample.ShrinkingSpace X)
  exact (i_228 Circle v_circle__completely_regular v_circle__k_omega_1_space)
private theorem v_circle__sigma_connected : TopologyByExample.RadialMore.SigmaConnected Circle := by
  have i_229 (X : Type) [TopologicalSpace X] : (TopologyByExample.PathPreconnectedSpace X) → TopologyByExample.RadialMore.SigmaConnected X := by
    intro h1
    exact (TopologyByExample.RadialMore.path : TopologyByExample.RadialMore.SigmaConnected X)
  exact (i_229 Circle v_circle__path_connected)
private theorem v_circle__sigma_locally_compact : SigmaCompactSpace Circle ∧ WeaklyLocallyCompactSpace Circle := by
  have i_230 (X : Type) [TopologicalSpace X] : (SigmaCompactSpace X) → (WeaklyLocallyCompactSpace X) → SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)
  exact (i_230 Circle v_circle__sigma_compact v_circle__weakly_locally_compact)
private theorem v_circle__sigma_locally_finite_network : TopologyByExample.SigmaLocallyFiniteNetwork Circle := by
  have i_231 (X : Type) [TopologicalSpace X] : (TopologyByExample.SigmaLocallyFiniteKNetwork X) → TopologyByExample.SigmaLocallyFiniteNetwork X := by
    intro h1
    exact (TopologyByExample.SigmaLocallyFiniteKNetwork.network : TopologyByExample.SigmaLocallyFiniteNetwork X)
  exact (i_231 Circle v_circle__sigma_locally_finite_k_network)
private theorem v_circle__sigma_space : (RegularSpace Circle ∧ T2Space Circle) ∧ TopologyByExample.SigmaLocallyFiniteNetwork Circle := by
  have i_232 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.SigmaLocallyFiniteNetwork X) → (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X := by
    intro h1 h2
    exact (TopologyByExample.Networks.Sigma.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X)
  exact (i_232 Circle v_circle__regular_hausdorff v_circle__sigma_locally_finite_network)
private theorem v_circle__simply_connected : ¬(SimplyConnectedSpace Circle) := by
  have i_233 (X : Type) [TopologicalSpace X] : (SimplyConnectedSpace X) → TopologyByExample.FiniteFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.simplyConnected_finiteFundamentalGroup : TopologyByExample.FiniteFundamentalGroupSpace X)
  exact fun hj ↦ v_circle__finite_fundamental_group (i_233 Circle hj)
private theorem v_circle__sober : TopologyByExample.SoberSpace Circle := by
  have i_234 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.SoberSpace X := by
    intro h1
    exact (TopologyByExample.soberSpace_of_t2Space : TopologyByExample.SoberSpace X)
  exact (i_234 Circle v_circle__t2)
private theorem v_circle__spectral : ¬(SpectralSpace Circle) := by
  have i_235 (X : Type) [TopologicalSpace X] : (SpectralSpace X) → PrespectralSpace X := by
    intro h1
    exact (TopologyByExample.Spectral.prespectral : PrespectralSpace X)
  exact fun hj ↦ v_circle__compact_open_basis (i_235 Circle hj)
private theorem v_circle__stone_space : ¬(CompactSpace Circle ∧ T2Space Circle ∧ TotallyDisconnectedSpace Circle) := by
  have i_236 (X : Type) [TopologicalSpace X] : (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) → TotallyDisconnectedSpace X := by
    intro h1
    exact (TopologyByExample.PropertyCombinations.StoneSpace.toTotallyDisconnected h1 : TotallyDisconnectedSpace X)
  exact fun hj ↦ v_circle__totally_disconnected (i_236 Circle hj)
private theorem v_circle__weakly_locally_simply_connected : TopologyByExample.LocalHomotopy.WeakLocalSimple (Circle) := by
  have i_237 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.LocalSimple (X)) → TopologyByExample.LocalHomotopy.WeakLocalSimple (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.weak_of_localSimple h1 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X))
  exact (i_237 Circle v_circle__locally_simply_connected)
private theorem v_circle__stonean : ¬(CompactSpace Circle ∧ T2Space Circle ∧ ExtremallyDisconnected Circle) := by
  have i_238 (X : Type) [TopologicalSpace X] : (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) → Finite X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T001 _ _ hn h1 h2) : Finite X)
  exact fun hj ↦ v_circle__finite (i_238 Circle hj v_circle__weakly_locally_simply_connected)
private theorem v_circle__strategically_k_menger : TopologyByExample.CoverGames.Wins .compact .fin .history Circle := by
  have i_239 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .fin .current X) → TopologyByExample.CoverGames.Wins .compact .fin .history X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .compact .fin .history X)
  exact (i_239 Circle v_circle__markov_k_menger)
private theorem v_circle__strategically_menger : TopologyByExample.CoverGames.Wins .point .fin .history Circle := by
  have i_240 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .point .fin .two X) → TopologyByExample.CoverGames.Wins .point .fin .history X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.history h1 : TopologyByExample.CoverGames.Wins .point .fin .history X)
  exact (i_240 Circle v_circle__2_markov_menger)
private theorem v_circle__strategically_rothberger : ¬(TopologyByExample.CoverGames.Wins .point .one .history Circle) := by
  have i_241 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → (TopologyByExample.CoverGames.Wins .point .one .history X) → TopologyByExample.TotallyPathDisconnectedSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T677 _ _ inferInstance h2 hn) : TopologyByExample.TotallyPathDisconnectedSpace X)
  exact fun hj ↦ v_circle__totally_path_disconnected (i_241 Circle v_circle__metrizable hj)
private theorem v_circle__strongly_2_homogeneous : TopologyByExample.StronglyTwoHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_stronglyTwoHomogeneous
private theorem v_circle__strongly_choquet : TopologyByExample.StronglyChoquetSpace Circle := by
  have i_242 (X : Type) [TopologicalSpace X] : (TopologyByExample.CechCompleteSpace X) → TopologyByExample.StronglyChoquetSpace X := by
    intro h1
    exact (TopologyByExample.StronglyChoquetSpace.cech : TopologyByExample.StronglyChoquetSpace X)
  exact (i_242 Circle v_circle__cech_complete)
private theorem v_circle__strongly_collectionwise_normal : TopologyByExample.StronglyCollectionwiseNormalSpace Circle := by
  have i_243 (X : Type) [TopologicalSpace X] : (TopologyByExample.FullyT4Space X) → TopologyByExample.StronglyCollectionwiseNormalSpace X := by
    intro h1
    exact (TopologyByExample.strongCollectionwise_of_fullyT4 : TopologyByExample.StronglyCollectionwiseNormalSpace X)
  exact (i_243 Circle v_circle__fully_t4)
private theorem v_circle__strongly_connected : ¬(TopologyByExample.StronglyConnectedSpace Circle) := by
  have i_244 (X : Type) [TopologicalSpace X] : (NormalSpace X) → (TopologyByExample.StronglyConnectedSpace X) → TopologyByExample.UltraconnectedSpace X := by
    intro h1 h2
    exact (TopologyByExample.ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace : TopologyByExample.UltraconnectedSpace X)
  exact fun hj ↦ v_circle__ultraconnected (i_244 Circle v_circle__normal hj)
private theorem v_circle__strongly_kc : TopologyByExample.StronglyKCSpace Circle := by
  have i_245 (X : Type) [TopologicalSpace X] : (T2Space X) → (SequentialSpace X) → TopologyByExample.StronglyKCSpace X := by
    intro h1 h2
    exact (TopologyByExample.SatA.t2_sequential_stronglyKC : TopologyByExample.StronglyKCSpace X)
  exact (i_245 Circle v_circle__t2 v_circle__sequential)
private theorem v_circle__strongly_paracompact : TopologyByExample.StronglyParacompactSpace Circle := by
  have i_246 (X : Type) [TopologicalSpace X] : (ParacompactSpace X) → (WeaklyLocallyCompactSpace X) → TopologyByExample.StronglyParacompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.strong_of_paracompact : TopologyByExample.StronglyParacompactSpace X)
  exact (i_246 Circle v_circle__paracompact v_circle__weakly_locally_compact)
private theorem v_circle__strongly_zero_dimensional : ¬(TopologyByExample.StronglyZeroDimensionalSpace Circle) := by
  have i_247 (X : Type) [TopologicalSpace X] : (CompletelyRegularSpace X) → (TopologyByExample.StronglyZeroDimensionalSpace X) → ZeroDimensionalSpace X := by
    intro h1 h2
    exact (TopologyByExample.zeroDimensional_of_completelyRegular_strong : ZeroDimensionalSpace X)
  exact fun hj ↦ v_circle__zero_dimensional (i_247 Circle v_circle__completely_regular hj)
private theorem v_circle__submetacompact : TopologyByExample.SubmetacompactSpace Circle := by
  have i_248 (X : Type) [TopologicalSpace X] : (TopologyByExample.MetacompactSpace X) → TopologyByExample.SubmetacompactSpace X := by
    intro h1
    exact (TopologyByExample.submeta_of_metacompact : TopologyByExample.SubmetacompactSpace X)
  exact (i_248 Circle v_circle__metacompact)
private theorem v_circle__subparacompact : TopologyByExample.SubparacompactSpace Circle := by
  have i_249 (X : Type) [TopologicalSpace X] : (TopologyByExample.Develop.Semi X) → TopologyByExample.SubparacompactSpace X := by
    intro h1
    exact (TopologyByExample.SatV2.subparacompact_of_semi : TopologyByExample.SubparacompactSpace X)
  exact (i_249 Circle v_circle__semimetrizable)
private theorem v_circle__symmetrizable : TopologyByExample.Develop.Symmetrizable Circle := by
  have i_250 (X : Type) [TopologicalSpace X] : (TopologyByExample.Develop.Semi X) → TopologyByExample.Develop.Symmetrizable X := by
    intro h1
    exact (TopologyByExample.Develop.symm : TopologyByExample.Develop.Symmetrizable X)
  exact (i_250 Circle v_circle__semimetrizable)
private theorem v_circle__t_d : TopologyByExample.TDSpace Circle := by
  have i_251 (X : Type) [TopologicalSpace X] : (T1Space X) → TopologyByExample.TDSpace X := by
    intro h1
    exact (TopologyByExample.tdSpace_of_t1Space : TopologyByExample.TDSpace X)
  exact (i_251 Circle v_circle__t1)
private theorem v_circle__topological_manifold_with_boundary : TopologyByExample.LocalModels.Manifold true Circle := by
  have i_252 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed true X) → (T2Space X) → (SecondCountableTopology X) → TopologyByExample.LocalModels.Manifold true X := by
    intro h1 h2 h3
    exact (TopologyByExample.LocalModels.manifold h1 : TopologyByExample.LocalModels.Manifold true X)
  exact (i_252 Circle v_circle__locally_n_euclidean_half_space v_circle__t2 v_circle__second_countable)
private theorem v_circle__topological_manifold : TopologyByExample.LocalModels.Manifold false Circle := by
  have i_253 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed false X) → (T2Space X) → (SecondCountableTopology X) → TopologyByExample.LocalModels.Manifold false X := by
    intro h1 h2 h3
    exact (TopologyByExample.LocalModels.manifold h1 : TopologyByExample.LocalModels.Manifold false X)
  exact (i_253 Circle v_circle__locally_n_euclidean v_circle__t2 v_circle__second_countable)
private theorem v_circle__torsion_free_fundamental_group : TopologyByExample.TorsionFreeFundamentalGroupSpace Circle := TopologyByExample.CWManifolds.circle_torsionFreeFundamentalGroup
private theorem v_circle__torsion_free_homology : TopologyByExample.TorsionFreeHomologySpace Circle := TopologyByExample.CWManifolds.circle_torsionFreeHomology
private theorem v_circle__tychonoff_space : CompletelyRegularSpace Circle ∧ T2Space Circle := by
  have i_254 (X : Type) [TopologicalSpace X] : (CompletelyRegularSpace X) → (T2Space X) → CompletelyRegularSpace X ∧ T2Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.Tychonoff.intro : CompletelyRegularSpace X ∧ T2Space X)
  exact (i_254 Circle v_circle__completely_regular v_circle__t2)
private theorem v_circle__ultranormal : ¬(TopologyByExample.UltranormalSpace Circle) := by
  have i_255 (X : Type) [TopologicalSpace X] : (TopologyByExample.UltranormalSpace X) → TopologyByExample.StronglyZeroDimensionalSpace X := by
    intro h1
    exact (TopologyByExample.strong_of_ultranormal : TopologyByExample.StronglyZeroDimensionalSpace X)
  exact fun hj ↦ v_circle__strongly_zero_dimensional (i_255 Circle hj)
private theorem v_circle__ultrametrizable : ¬(TopologyByExample.UltrametrizableSpace Circle) := by
  have i_256 (X : Type) [TopologicalSpace X] : (TopologyByExample.UltrametrizableSpace X) → TopologyByExample.UltranormalSpace X := by
    intro h1
    exact (TopologyByExample.ultranormal_of_ultrametrizable : TopologyByExample.UltranormalSpace X)
  exact fun hj ↦ v_circle__ultranormal (i_256 Circle hj)
private theorem v_circle__ultraparacompact : ¬(TopologyByExample.UltraparacompactSpace Circle) := by
  have i_257 (X : Type) [TopologicalSpace X] : (TopologyByExample.EuclideanEmbeddable X) → (TopologyByExample.UltraparacompactSpace X) → ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T497 _ _ inferInstance hn inferInstance) : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
  exact fun hj ↦ v_circle__linearly_orderable (i_257 Circle v_circle__embeddable_in_euclidean_space hj)
private theorem v_circle__empty_space_property : ¬(IsEmpty Circle) := by
  have i_258 (X : Type) [TopologicalSpace X] : (IsEmpty X) → Subsingleton X := by
    intro h1
    exact (inferInstance : Subsingleton X)
  exact fun hj ↦ v_circle__subsingleton (i_258 Circle hj)
private theorem v_circle__unique_path_class : ¬(IsEmpty Circle ∨ SimplyConnectedSpace Circle) := by
  have i_259 (X : Type) [TopologicalSpace X] : (IsEmpty X ∨ SimplyConnectedSpace X) → (¬(IsEmpty X)) → SimplyConnectedSpace X := by
    intro h1 h2
    exact (TopologyByExample.simplyConnectedSpace_of_uniquePathClass h1 h2 : SimplyConnectedSpace X)
  exact fun hj ↦ v_circle__simply_connected (i_259 Circle hj v_circle__empty_space_property)
private theorem v_circle__unique_sequential_limits : TopologyByExample.UniqueSequentialLimitsSpace Circle := by
  have i_260 (X : Type) [TopologicalSpace X] : (TopologyByExample.KCSpace X) → TopologyByExample.UniqueSequentialLimitsSpace X := by
    intro h1
    exact (TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace : TopologyByExample.UniqueSequentialLimitsSpace X)
  exact (i_260 Circle v_circle__kc_space)
private theorem v_circle__uniquely_homogeneous : ¬(TopologyByExample.UniquelyHomogeneousSpace Circle) := by
  have i_261 (X : Type) [TopologicalSpace X] : (TopologyByExample.StronglyTwoHomogeneousSpace X) → (TopologyByExample.UniquelyHomogeneousSpace X) → Finite X := by
    intro h1 h2
    exact (TopologyByExample.SampleTrivialResolutions.finite_of_stronglyTwoHomogeneous_uniquelyHomogeneous : Finite X)
  exact fun hj ↦ v_circle__finite (i_261 Circle v_circle__strongly_2_homogeneous hj)
private theorem v_circle__urysohn : T25Space Circle := by
  have i_262 (X : Type) [TopologicalSpace X] : (TopologyByExample.FunctionallyHausdorffSpace X) → T25Space X := by
    intro h1
    exact (inferInstance : T25Space X)
  exact (i_262 Circle v_circle__functionally_hausdorff)
private theorem v_circle__van_douwen_d_space : TopologyByExample.VanDouwenDSpace (Circle) := by
  have i_263 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → (T1Space X) → TopologyByExample.VanDouwenDSpace (X) := by
    intro h1 h2
    exact (TopologyByExample.TargetSpaceClosures.vanDouwenDSpace_of_secondCountable_t1 : TopologyByExample.VanDouwenDSpace (X))
  exact (i_263 Circle v_circle__second_countable v_circle__t1)
private theorem v_circle__w_space : TopologyByExample.WSpace Circle := by
  have i_264 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.WSpace X := by
    intro h1
    exact (TopologyByExample.WSpace.of_first : TopologyByExample.WSpace X)
  exact (i_264 Circle v_circle__first_countable)
private theorem v_circle__weak_hausdorff : TopologyByExample.WeakHausdorffSpace Circle := by
  have i_265 (X : Type) [TopologicalSpace X] : (TopologyByExample.KCSpace X) → TopologyByExample.WeakHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.weakHausdorff_of_kc : TopologyByExample.WeakHausdorffSpace X)
  exact (i_265 Circle v_circle__kc_space)
private theorem v_circle__weakly_contractible : ¬(TopologyByExample.LocalHomotopy.WeakContractible (Circle)) := TopologyByExample.TargetSpaceClosures.not_weakContractible_circle
private theorem v_circle__weakly_first_countable : TopologyByExample.RadialMore.Weak Circle := by
  have i_266 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.RadialMore.Weak X := by
    intro h1
    exact (TopologyByExample.RadialMore.weak_first : TopologyByExample.RadialMore.Weak X)
  exact (i_266 Circle v_circle__first_countable)
private theorem v_circle__weakly_infinite_dimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle := by
  have i_267 (X : Type) [TopologicalSpace X] : (NormalSpace X) → (TopologyByExample.FiniteDimensionalSpace X) → TopologyByExample.WeaklyInfiniteDimensionalSpace X := by
    intro h1 h2
    exact (TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_of_normal_finiteDimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace X)
  exact (i_267 Circle v_circle__normal v_circle__finite_dimensional)
private theorem v_circle__weakly_lindelof : TopologyByExample.WeaklyLindelofSpace Circle := by
  have i_268 (X : Type) [TopologicalSpace X] : (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → TopologyByExample.WeaklyLindelofSpace X := by
    intro h1
    exact (TopologyByExample.WeaklyLindelofSpace.of_ccc h1 : TopologyByExample.WeaklyLindelofSpace X)
  exact (i_268 Circle v_circle__countable_chain_condition)
private theorem v_circle__weakly_locally_contractible : TopologyByExample.LocalHomotopy.WeakLocalContractible (Circle) := by
  have i_269 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.LocalContractible (X)) → TopologyByExample.LocalHomotopy.WeakLocalContractible (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.weak_of_local h1 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X))
  exact (i_269 Circle v_circle__locally_contractible)
private theorem v_circle__weight_at_most_c : TopologyByExample.WeightAtMostContinuum Circle := by
  have i_270 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.WeightAtMostContinuum X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.secondCountable_weightAtMostContinuum : TopologyByExample.WeightAtMostContinuum X)
  exact (i_270 Circle v_circle__second_countable)
private theorem v_circle__well_based : TopologyByExample.RadialMore.WellBased Circle := by
  have i_271 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.RadialMore.WellBased X := by
    intro h1
    exact (TopologyByExample.RadialMore.first : TopologyByExample.RadialMore.WellBased X)
  exact (i_271 Circle v_circle__first_countable)
private theorem v_circle__well_filtered : TopologyByExample.WellFilteredSpace Circle := by
  have i_272 (X : Type) [TopologicalSpace X] : (RegularSpace X) → TopologyByExample.WellFilteredSpace X := by
    intro h1
    exact (TopologyByExample.regular_wellFilteredSpace : TopologyByExample.WellFilteredSpace X)
  exact (i_272 Circle v_circle__regular)
private theorem v_circle__zero_set_f_space : ¬(TopologyByExample.ZeroSetFSpace Circle) := by
  have i_273 (X : Type) [TopologicalSpace X] : (TopologyByExample.ZeroSetFSpace X) → TopologyByExample.FSpace X := by
    intro h1
    exact (TopologyByExample.zeroSetF_fSpace : TopologyByExample.FSpace X)
  exact fun hj ↦ v_circle__f_space (i_273 Circle hj)

/-! ## Induced clauses with status `lean` -/

-- compact-connected-one-manifold-characterisation ⇒ 2-markov-menger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .point .fin .two X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_circle__2_markov_menger
-- compact-connected-one-manifold-characterisation ⇒ abelian-fundamental-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.AbelianFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff h.some).2 v_circle__abelian_fundamental_group
-- compact-connected-one-manifold-characterisation ⇒ ~abelian-homeomorphism-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.AbelianHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__abelian_homeomorphism_group ((TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~acyclic
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.AcyclicSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__acyclic ((TopologyByExample.Homeomorph.acyclicSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ admits-topological-group-structure
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff h.some).2 v_circle__admits_topological_group_structure
-- compact-connected-one-manifold-characterisation ⇒ aleph-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Networks.Aleph.invariant h.some).2 v_circle__aleph_space
-- compact-connected-one-manifold-characterisation ⇒ aleph-zero-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Networks.AlephZero.invariant h.some).2 v_circle__aleph_zero_space
-- compact-connected-one-manifold-characterisation ⇒ ~alexandrov
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(AlexandrovDiscrete X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__alexandrov ((TopologyByExample.Homeomorph.alexandrovDiscrete_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~almost-discrete
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.AlmostDiscreteSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__almost_discrete ((TopologyByExample.Homeomorph.almostDiscreteSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ alpha-1-5
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Alpha.Space .half X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_circle__alpha_1_5
-- compact-connected-one-manifold-characterisation ⇒ alpha-1
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Alpha.Space .one X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_circle__alpha_1
-- compact-connected-one-manifold-characterisation ⇒ alpha-2
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Alpha.Space .two X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_circle__alpha_2
-- compact-connected-one-manifold-characterisation ⇒ alpha-3
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Alpha.Space .three X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_circle__alpha_3
-- compact-connected-one-manifold-characterisation ⇒ alpha-4
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Alpha.Space .four X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_circle__alpha_4
-- compact-connected-one-manifold-characterisation ⇒ ~anticompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.AnticompactSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__anticompact ((TopologyByExample.Homeomorph.anticompactSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ arc-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.ArcConnectedSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.arcConnectedSpace_iff h.some).2 v_circle__arc_connected
-- compact-connected-one-manifold-characterisation ⇒ ~artinian
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.ArtinianSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__artinian ((TopologyByExample.ArtinianSpace.invariant h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ aspherical
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.AsphericalSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.asphericalSpace_iff h.some).2 v_circle__aspherical
-- compact-connected-one-manifold-characterisation ⇒ at-least-four-points
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    4 ≤ Cardinal.mk X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.SmallCardinalities.four_iff h.some).2 v_circle__at_least_four_points
-- compact-connected-one-manifold-characterisation ⇒ at-least-three-points
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    3 ≤ Cardinal.mk X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.SmallCardinalities.three_iff h.some).2 v_circle__at_least_three_points
-- compact-connected-one-manifold-characterisation ⇒ ~b-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.BSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__b_space ((TopologyByExample.Homeomorph.bSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ baire
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    BaireSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.baireSpace_iff h.some).2 v_circle__baire
-- compact-connected-one-manifold-characterisation ⇒ ~basically-disconnected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.BasicallyDisconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__basically_disconnected ((TopologyByExample.Homeomorph.basicallyDisconnectedSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ below-measurable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.BelowMeasurable X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.BelowMeasurable.congr h.some).2 v_circle__below_measurable
-- compact-connected-one-manifold-characterisation ⇒ ~biconnected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.BiconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__biconnected ((TopologyByExample.Homeomorph.biconnectedSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ bihomogeneous
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.BihomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.bihomogeneousSpace_iff h.some).2 v_circle__bihomogeneous
-- compact-connected-one-manifold-characterisation ⇒ ~c-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__c_space ((TopologyByExample.Homeomorph.cSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~cardinality-2-to-c
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__cardinality_2_to_c ((TopologyByExample.Homeomorph.powerContinuum_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ cardinality-at-most-2-to-c
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.cardinalityAtMostTwoToContinuum_iff h.some).2 v_circle__cardinality_at_most_2_to_c
-- compact-connected-one-manifold-characterisation ⇒ cardinality-at-most-c
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    Cardinal.mk X ≤ Cardinal.continuum := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.cardinalityAtMostContinuum_iff h.some).2 v_circle__cardinality_at_most_c
-- compact-connected-one-manifold-characterisation ⇒ cardinality-c
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    Cardinal.mk X = Cardinal.continuum := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.cardinalityContinuum_iff h.some).2 v_circle__cardinality_c
-- compact-connected-one-manifold-characterisation ⇒ cardinality-less-than-2-to-c
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    Cardinal.mk X < 2 ^ Cardinal.continuum := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.ltPowerContinuum_iff h.some).2 v_circle__cardinality_less_than_2_to_c
-- compact-connected-one-manifold-characterisation ⇒ ~cardinality-less-than-c
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(Cardinal.mk X < Cardinal.continuum) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__cardinality_less_than_c ((TopologyByExample.cardinalityLessThanContinuum_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ cech-complete
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CechCompleteSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.cechComplete_iff h.some).2 v_circle__cech_complete
-- compact-connected-one-manifold-characterisation ⇒ cgwh
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.cgwh_iff h.some).2 v_circle__cgwh
-- compact-connected-one-manifold-characterisation ⇒ ~closed-discrete-continuum
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__closed_discrete_continuum ((TopologyByExample.Homeomorph.exists_closed_discrete_continuum_le_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ closed-retracts
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.ClosedRetracts X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.closedRetracts_iff h.some).2 v_circle__closed_retracts
-- compact-connected-one-manifold-characterisation ⇒ coherent
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoherentSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.coherentSpace_iff h.some).2 v_circle__coherent
-- compact-connected-one-manifold-characterisation ⇒ collectionwise-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CollectionwiseHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.collectionwiseHausdorff_iff h.some).2 v_circle__collectionwise_hausdorff
-- compact-connected-one-manifold-characterisation ⇒ collectionwise-normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CollectionwiseNormalSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.collectionwiseNormal_iff h.some).2 v_circle__collectionwise_normal
-- compact-connected-one-manifold-characterisation ⇒ ~compact-open-basis
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(PrespectralSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__compact_open_basis ((TopologyByExample.Homeomorph.prespectralSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ compact-open-homeo-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CompactOpenHomeoGroup X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.compactOpenHomeoGroup_iff h.some).2 v_circle__compact_open_homeo_group
-- compact-connected-one-manifold-characterisation ⇒ ~complete-linearly-orderable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__complete_linearly_orderable ((TopologyByExample.Homeomorph.completeLinearlyOrderable_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ completely-metrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologicalSpace.IsCompletelyMetrizableSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.isCompletelyMetrizableSpace_iff h.some).2 v_circle__completely_metrizable
-- compact-connected-one-manifold-characterisation ⇒ completely-normal-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    CompletelyNormalSpace X ∧ T2Space X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.invariant h.some).2 v_circle__completely_normal_hausdorff
-- compact-connected-one-manifold-characterisation ⇒ completely-normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    CompletelyNormalSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.completelyNormalSpace_iff h.some).2 v_circle__completely_normal
-- compact-connected-one-manifold-characterisation ⇒ completely-regular
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    CompletelyRegularSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.completelyRegularSpace_iff h.some).2 v_circle__completely_regular
-- compact-connected-one-manifold-characterisation ⇒ connected-quasicomponents
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.ConnectedQuasicomponents X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.ConnectedQuasicomponents.invariant h.some).2 v_circle__connected_quasicomponents
-- compact-connected-one-manifold-characterisation ⇒ ~contains-beta-nat
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.ContainsBetaNat X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__contains_beta_nat ((TopologyByExample.Homeomorph.containsBetaNat_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ continuum-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.PropertyCombinations.ContinuumSpace.invariant h.some).2 v_circle__continuum_space
-- compact-connected-one-manifold-characterisation ⇒ ~contractible
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(ContractibleSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__contractible ((TopologyByExample.Homeomorph.contractibleSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ core-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoreCompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.coreCompactSpace_iff h.some).2 v_circle__core_compact
-- compact-connected-one-manifold-characterisation ⇒ corson-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CorsonCompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.corsonCompactSpace_iff h.some).2 v_circle__corson_compact
-- compact-connected-one-manifold-characterisation ⇒ cosmic
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Networks.Cosmic.invariant h.some).2 v_circle__cosmic
-- compact-connected-one-manifold-characterisation ⇒ countable-chain-condition
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countableChainCondition_iff h.some).2 v_circle__countable_chain_condition
-- compact-connected-one-manifold-characterisation ⇒ countable-dense-homogeneous
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countableDenseHomogeneousSpace_iff h.some).2 v_circle__countable_dense_homogeneous
-- compact-connected-one-manifold-characterisation ⇒ countable-dimensional
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountableDimensionalSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff h.some).2 v_circle__countable_dimensional
-- compact-connected-one-manifold-characterisation ⇒ ~countable-endomorphisms
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CountableEndomorphisms X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__countable_endomorphisms ((TopologyByExample.Homeomorph.countableEndomorphisms_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ countable-extent
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countableExtent_iff h.some).2 v_circle__countable_extent
-- compact-connected-one-manifold-characterisation ⇒ ~countable-homeomorphism-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CountableHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__countable_homeomorphism_group ((TopologyByExample.Homeomorph.countableHomeomorphismGroup_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ countable-k-network
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountableKNetwork X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CountableKNetwork.invariant h.some).2 v_circle__countable_k_network
-- compact-connected-one-manifold-characterisation ⇒ countable-network
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountableNetwork X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CountableNetwork.invariant h.some).2 v_circle__countable_network
-- compact-connected-one-manifold-characterisation ⇒ countable-pi-character
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountablePiCharacter X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CountablePiCharacter.congr h.some).2 v_circle__countable_pi_character
-- compact-connected-one-manifold-characterisation ⇒ countable-pi-weight
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountablePiWeight X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CountablePiWeight.congr h.some).2 v_circle__countable_pi_weight
-- compact-connected-one-manifold-characterisation ⇒ ~countable-sets-closed
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CountableSetsClosed X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__countable_sets_closed ((TopologyByExample.Homeomorph.countableSetsClosed_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ countable-spread
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountableSpread X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countableSpread_iff h.some).2 v_circle__countable_spread
-- compact-connected-one-manifold-characterisation ⇒ countable-tightness
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountablyTightSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countablyTightSpace_iff h.some).2 v_circle__countable_tightness
-- compact-connected-one-manifold-characterisation ⇒ ~countable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(Countable X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__countable ((TopologyByExample.Homeomorph.countable_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ countably-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    CountablyCompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countablyCompactSpace_iff h.some).2 v_circle__countably_compact
-- compact-connected-one-manifold-characterisation ⇒ ~countably-infinite
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(Cardinal.mk X = Cardinal.aleph0) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__countably_infinite ((TopologyByExample.Homeomorph.cardinalityAleph0_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ countably-metacompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountablyMetacompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff h.some).2 v_circle__countably_metacompact
-- compact-connected-one-manifold-characterisation ⇒ countably-paracompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountablyParacompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countablyParacompactSpace_iff h.some).2 v_circle__countably_paracompact
-- compact-connected-one-manifold-characterisation ⇒ cozero-complemented
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CozeroComplementedSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.cozeroComplementedSpace_iff h.some).2 v_circle__cozero_complemented
-- compact-connected-one-manifold-characterisation ⇒ ~cut-point-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CutPointSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__cut_point_space ((TopologyByExample.Homeomorph.cutPointSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ cw-complex
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CWComplexSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 v_circle__cw_complex
-- compact-connected-one-manifold-characterisation ⇒ d-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.DSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.dSpace_iff h.some).2 v_circle__d_space
-- compact-connected-one-manifold-characterisation ⇒ density-at-most-c
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.SmallDensity.congr h.some).2 v_circle__density_at_most_c
-- compact-connected-one-manifold-characterisation ⇒ developable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Develop.Developable X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Develop.dev_iff h.some).2 v_circle__developable
-- compact-connected-one-manifold-characterisation ⇒ dieudonne-complete
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.DieudonneCompleteSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.dieudonneComplete_iff h.some).2 v_circle__dieudonne_complete
-- compact-connected-one-manifold-characterisation ⇒ dim-at-most-one
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.DimAtMostOneSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff h.some).2 v_circle__dim_at_most_one
-- compact-connected-one-manifold-characterisation ⇒ ~discrete
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(DiscreteTopology X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__discrete ((TopologyByExample.Homeomorph.discreteTopology_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ dispersion-free
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬ TopologyByExample.HasDispersionPoint X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.not_hasDispersionPoint_iff h.some).2 v_circle__dispersion_free
-- compact-connected-one-manifold-characterisation ⇒ ~door
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.DoorSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__door ((TopologyByExample.DoorSpace.invariant h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~dowker
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.DowkerSpace (X)) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__dowker ((TopologyByExample.DowkerSpace.invariant h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ dyadic
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.DyadicSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.dyadicSpace_iff h.some).2 v_circle__dyadic
-- compact-connected-one-manifold-characterisation ⇒ eberlein-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.EberleinCompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.eberleinCompactSpace_iff h.some).2 v_circle__eberlein_compact
-- compact-connected-one-manifold-characterisation ⇒ embeddable-in-euclidean-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.EuclideanEmbeddable X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.euclideanEmbeddable_iff h.some).2 v_circle__embeddable_in_euclidean_space
-- compact-connected-one-manifold-characterisation ⇒ ~embeddable-in-real-line
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.EmbeddableInRealLine X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__embeddable_in_real_line ((TopologyByExample.Homeomorph.embeddableInRealLine_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ embedded-arc-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.EmbeddedArcs.Connected X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.EmbeddedArcs.connected_iff h.some).2 v_circle__embedded_arc_connected
-- compact-connected-one-manifold-characterisation ⇒ embeds-in-w-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.EmbedsInWGroup X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.EmbedsInWGroup.invariant h.some).2 v_circle__embeds_in_w_group
-- compact-connected-one-manifold-characterisation ⇒ euler-characteristic-zero
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff h.some).2 v_circle__euler_characteristic_zero
-- compact-connected-one-manifold-characterisation ⇒ ~extremally-disconnected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(ExtremallyDisconnected X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__extremally_disconnected ((TopologyByExample.Homeomorph.extremallyDisconnected_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~f-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.FSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__f_space ((TopologyByExample.Homeomorph.fSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~finite-cantor-bendixson-rank
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.FiniteCantorBendixsonRankSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__finite_cantor_bendixson_rank ((TopologyByExample.Homeomorph.finiteCantorBendixsonRankSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ finite-dimensional
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.FiniteDimensionalSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.finiteDimensionalSpace_iff h.some).2 v_circle__finite_dimensional
-- compact-connected-one-manifold-characterisation ⇒ ~finite-fundamental-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.FiniteFundamentalGroupSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__finite_fundamental_group ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~finite-homeomorphism-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.FiniteHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__finite_homeomorphism_group ((TopologyByExample.Homeomorph.finiteHomeomorphismGroup_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~finite
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(Finite X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__finite ((TopologyByExample.Homeomorph.finite_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ finitely-generated-fundamental-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff h.some).2 v_circle__finitely_generated_fundamental_group
-- compact-connected-one-manifold-characterisation ⇒ finitely-generated-homology
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.FinitelyGeneratedHomologySpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedHomologySpace_iff h.some).2 v_circle__finitely_generated_homology
-- compact-connected-one-manifold-characterisation ⇒ ~finitely-many-open-sets
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(Finite (TopologicalSpace.Opens X)) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__finitely_many_open_sets ((TopologyByExample.FiniteOpens.invariant h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ finitely-many-orbits
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.FinitelyManyOrbitsSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 v_circle__finitely_many_orbits
-- compact-connected-one-manifold-characterisation ⇒ first-countable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    FirstCountableTopology X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.firstCountableTopology_iff h.some).2 v_circle__first_countable
-- compact-connected-one-manifold-characterisation ⇒ ~fixed-point-property
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.FixedPointProperty X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__fixed_point_property ((TopologyByExample.Homeomorph.fixedPointProperty_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ frechet-urysohn
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    FrechetUrysohnSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff h.some).2 v_circle__frechet_urysohn
-- compact-connected-one-manifold-characterisation ⇒ fully-normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.FullyT4Space X ∧ T1Space X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.fullyNormalSpace_iff h.some).2 v_circle__fully_normal
-- compact-connected-one-manifold-characterisation ⇒ fully-t4
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.FullyT4Space X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.fullyT4Space_iff h.some).2 v_circle__fully_t4
-- compact-connected-one-manifold-characterisation ⇒ functionally-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.FunctionallyHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.functionallyHausdorffSpace_iff h.some).2 v_circle__functionally_hausdorff
-- compact-connected-one-manifold-characterisation ⇒ gdelta-diagonal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    IsGδ (Set.diagonal X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.gdeltaDiagonal_iff h.some).2 v_circle__gdelta_diagonal
-- compact-connected-one-manifold-characterisation ⇒ gdelta-points
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ∀ x : X, IsGδ ({x} : Set X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.gdeltaPoints_iff h.some).2 v_circle__gdelta_points
-- compact-connected-one-manifold-characterisation ⇒ gdelta-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.GDeltaSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.GDeltaSpace.invariant h.some).2 v_circle__gdelta_space
-- compact-connected-one-manifold-characterisation ⇒ ~go-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.GeneralizedOrderedSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__go_space ((TopologyByExample.Homeomorph.generalizedOrdered_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ h-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.AdmitsHSpaceStructure X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff h.some).2 v_circle__h_space
-- compact-connected-one-manifold-characterisation ⇒ has-closed-point
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HasClosedPoint X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hasClosedPoint_iff h.some).2 v_circle__has_closed_point
-- compact-connected-one-manifold-characterisation ⇒ ~has-cofinite-topology
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.HasCofiniteTopology X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__has_cofinite_topology ((TopologyByExample.HasCofiniteTopology.invariant h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ has-countable-dispersion-set
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HasCountableDispersionSet X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 v_circle__has_countable_dispersion_set
-- compact-connected-one-manifold-characterisation ⇒ ~has-cut-point
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.HasCutPoint X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__has_cut_point ((TopologyByExample.Homeomorph.hasCutPoint_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~has-dispersion-point
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.HasDispersionPoint X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__has_dispersion_point ((TopologyByExample.Homeomorph.hasDispersionPoint_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~has-focal-point
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.HasFocalPoint X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__has_focal_point ((TopologyByExample.Homeomorph.hasFocalPoint_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~has-generic-point
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.HasGenericPoint X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__has_generic_point ((TopologyByExample.Homeomorph.hasGenericPoint_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~has-isolated-point
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.HasIsolatedPoint X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__has_isolated_point ((TopologyByExample.Homeomorph.hasIsolatedPoint_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ has-nontrivial-convergent-sequence
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HasNontrivialConvergentSequence X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hasNontrivialConvergentSequence_iff h.some).2 v_circle__has_nontrivial_convergent_sequence
-- compact-connected-one-manifold-characterisation ⇒ hemicompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CompactTests.Hemicompact X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CompactTests.hemi_iff h.some).2 v_circle__hemicompact
-- compact-connected-one-manifold-characterisation ⇒ hereditarily-collectionwise-normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hereditaryCollectionwise_iff h.some).2 v_circle__hereditarily_collectionwise_normal
-- compact-connected-one-manifold-characterisation ⇒ ~hereditarily-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.HereditarilyConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__hereditarily_connected ((TopologyByExample.Homeomorph.hereditarilyConnectedSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ hereditarily-lindelof
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    HereditarilyLindelofSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hereditarilyLindelofSpace_iff h.some).2 v_circle__hereditarily_lindelof
-- compact-connected-one-manifold-characterisation ⇒ hereditarily-paracompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HereditarilyParacompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hereditarilyParacompactSpace_iff h.some).2 v_circle__hereditarily_paracompact
-- compact-connected-one-manifold-characterisation ⇒ hereditarily-realcompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HereditarilyRealcompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hereditaryRealcompact_iff h.some).2 v_circle__hereditarily_realcompact
-- compact-connected-one-manifold-characterisation ⇒ hereditarily-separable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HereditarilySeparableSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hereditarilySeparableSpace_iff h.some).2 v_circle__hereditarily_separable
-- compact-connected-one-manifold-characterisation ⇒ ~homeomorphism-fixed-point-property
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.HomeomorphismFixedPointProperty X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__homeomorphism_fixed_point_property ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ homogeneous
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.homogeneousSpace_iff h.some).2 v_circle__homogeneous
-- compact-connected-one-manifold-characterisation ⇒ ~hyperconnected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(PreirreducibleSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__hyperconnected ((TopologyByExample.Homeomorph.preirreducibleSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~indiscrete
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(IndiscreteTopology X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__indiscrete ((TopologyByExample.Homeomorph.indiscreteTopology_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ k-lindelof
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.CountableSubcover .compact X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.countableSubcover_iff h.some).2 v_circle__k_lindelof
-- compact-connected-one-manifold-characterisation ⇒ k-menger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_circle__k_menger
-- compact-connected-one-manifold-characterisation ⇒ k-omega-1-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CompactTests.KOmega false X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 v_circle__k_omega_1_space
-- compact-connected-one-manifold-characterisation ⇒ k-omega-3-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CompactTests.KOmega true X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 v_circle__k_omega_3_space
-- compact-connected-one-manifold-characterisation ⇒ k-rothberger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_circle__k_rothberger
-- compact-connected-one-manifold-characterisation ⇒ k1-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CompactTests.KOneHausdorff X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CompactTests.k1h_iff h.some).2 v_circle__k1_hausdorff
-- compact-connected-one-manifold-characterisation ⇒ k1-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    CompactlyCoherentSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CompactTests.coherent_iff h.some).2 v_circle__k1_space
-- compact-connected-one-manifold-characterisation ⇒ k2-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CompactTests.KTwoHausdorff X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CompactTests.k2h_iff h.some).2 v_circle__k2_hausdorff
-- compact-connected-one-manifold-characterisation ⇒ k2-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    CompactlyGeneratedSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.compactlyGenerated_iff h.some).2 v_circle__k2_space
-- compact-connected-one-manifold-characterisation ⇒ k3-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CompactTests.KThree X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CompactTests.three_iff h.some).2 v_circle__k3_space
-- compact-connected-one-manifold-characterisation ⇒ kc-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.KCSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.kcSpace_iff h.some).2 v_circle__kc_space
-- compact-connected-one-manifold-characterisation ⇒ kc-square
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.KCSquare X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.kcSquare_iff h.some).2 v_circle__kc_square
-- compact-connected-one-manifold-characterisation ⇒ lc-one
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalHomotopy.LCOne.congr h.some).2 v_circle__lc_one
-- compact-connected-one-manifold-characterisation ⇒ lc
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    LocallyContractibleSpace (X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalHomotopy.lc_iff h.some).2 v_circle__lc
-- compact-connected-one-manifold-characterisation ⇒ limit-point-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.limitPointCompact_iff h.some).2 v_circle__limit_point_compact
-- compact-connected-one-manifold-characterisation ⇒ lindelof
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    LindelofSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.lindelofSpace_iff h.some).2 v_circle__lindelof
-- compact-connected-one-manifold-characterisation ⇒ ~linearly-orderable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__linearly_orderable ((TopologyByExample.Homeomorph.linearlyOrderable_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ locally-arc-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocallyArcConnectedSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.locallyArcConnectedSpace_iff h.some).2 v_circle__locally_arc_connected
-- compact-connected-one-manifold-characterisation ⇒ locally-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    LocallyCompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.locallyCompactSpace_iff h.some).2 v_circle__locally_compact
-- compact-connected-one-manifold-characterisation ⇒ locally-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    LocallyConnectedSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.locallyConnectedSpace_iff h.some).2 v_circle__locally_connected
-- compact-connected-one-manifold-characterisation ⇒ locally-contractible
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalHomotopy.LocalContractible.congr h.some).2 v_circle__locally_contractible
-- compact-connected-one-manifold-characterisation ⇒ ~locally-countable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocallyCountableSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__locally_countable ((TopologyByExample.Homeomorph.locallyCountableSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ locally-embedded-arc-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.EmbeddedArcs.Local X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.EmbeddedArcs.local_iff h.some).2 v_circle__locally_embedded_arc_connected
-- compact-connected-one-manifold-characterisation ⇒ locally-euclidean-half-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalModels.Variable true X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalModels.variable_iff h.some).2 v_circle__locally_euclidean_half_space
-- compact-connected-one-manifold-characterisation ⇒ locally-euclidean
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalModels.Variable false X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalModels.variable_iff h.some).2 v_circle__locally_euclidean
-- compact-connected-one-manifold-characterisation ⇒ ~locally-finite
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocallyFiniteSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__locally_finite ((TopologyByExample.Homeomorph.locallyFiniteSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ locally-half-line
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalModels.charts_iff h.some).2 v_circle__locally_half_line
-- compact-connected-one-manifold-characterisation ⇒ locally-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocallyHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.locallyHausdorffSpace_iff h.some).2 v_circle__locally_hausdorff
-- compact-connected-one-manifold-characterisation ⇒ locally-metrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocallyMetrizableSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.locallyMetrizableSpace_iff h.some).2 v_circle__locally_metrizable
-- compact-connected-one-manifold-characterisation ⇒ locally-n-euclidean-half-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalModels.Fixed true X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalModels.fixed_iff h.some).2 v_circle__locally_n_euclidean_half_space
-- compact-connected-one-manifold-characterisation ⇒ locally-n-euclidean
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalModels.Fixed false X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalModels.fixed_iff h.some).2 v_circle__locally_n_euclidean
-- compact-connected-one-manifold-characterisation ⇒ locally-orderable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocallyOrderableSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.locallyOrderableSpace_iff h.some).2 v_circle__locally_orderable
-- compact-connected-one-manifold-characterisation ⇒ locally-path-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    LocallyPathConnectedSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.locallyPathConnectedSpace_iff h.some).2 v_circle__locally_path_connected
-- compact-connected-one-manifold-characterisation ⇒ locally-pseudometrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocallyPseudoMetrizableSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.locallyPseudoMetrizable_iff h.some).2 v_circle__locally_pseudometrizable
-- compact-connected-one-manifold-characterisation ⇒ locally-relatively-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocallyRelativelyCompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.locallyRelativelyCompactSpace_iff h.some).2 v_circle__locally_relatively_compact
-- compact-connected-one-manifold-characterisation ⇒ locally-simply-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalHomotopy.LocalSimple (X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalHomotopy.LocalSimple.congr h.some).2 v_circle__locally_simply_connected
-- compact-connected-one-manifold-characterisation ⇒ markov-k-menger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .compact .fin .current X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_circle__markov_k_menger
-- compact-connected-one-manifold-characterisation ⇒ markov-k-rothberger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .compact .one .current X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_circle__markov_k_rothberger
-- compact-connected-one-manifold-characterisation ⇒ markov-menger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .point .fin .current X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_circle__markov_menger
-- compact-connected-one-manifold-characterisation ⇒ ~markov-rothberger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CoverGames.Wins .point .one .current X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__markov_rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ menger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_circle__menger
-- compact-connected-one-manifold-characterisation ⇒ meta-lindelof
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.MetaLindelofSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.metaL_iff h.some).2 v_circle__meta_lindelof
-- compact-connected-one-manifold-characterisation ⇒ metacompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.MetacompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.metacompactSpace_iff h.some).2 v_circle__metacompact
-- compact-connected-one-manifold-characterisation ⇒ metrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologicalSpace.MetrizableSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.metrizableSpace_iff h.some).2 v_circle__metrizable
-- compact-connected-one-manifold-characterisation ⇒ monotonically-normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.MonotonicallyNormalSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.monotoneNormal_iff h.some).2 v_circle__monotonically_normal
-- compact-connected-one-manifold-characterisation ⇒ moore-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Develop.Moore X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Develop.moore_iff h.some).2 v_circle__moore_space
-- compact-connected-one-manifold-characterisation ⇒ ~noetherian
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologicalSpace.NoetherianSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__noetherian ((TopologyByExample.Homeomorph.noetherianSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ nondegenerate
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    Nontrivial X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.nontrivial_iff h.some).2 v_circle__nondegenerate
-- compact-connected-one-manifold-characterisation ⇒ normal-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    NormalSpace X ∧ T2Space X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.PropertyCombinations.NormalHausdorff.invariant h.some).2 v_circle__normal_hausdorff
-- compact-connected-one-manifold-characterisation ⇒ normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    NormalSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.normalSpace_iff h.some).2 v_circle__normal
-- compact-connected-one-manifold-characterisation ⇒ ~nowhere-locally-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__nowhere_locally_compact ((TopologyByExample.Homeomorph.nowhereLocallyCompactSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ omega-bounded
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ∀ s : Set X, s.Countable → IsCompact (closure s) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.omegaBounded_iff h.some).2 v_circle__omega_bounded
-- compact-connected-one-manifold-characterisation ⇒ omega-lindelof
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.CountableSubcover .omega X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.countableSubcover_iff h.some).2 v_circle__omega_lindelof
-- compact-connected-one-manifold-characterisation ⇒ omega-menger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_circle__omega_menger
-- compact-connected-one-manifold-characterisation ⇒ ~omega-rothberger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__omega_rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ open-components
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalHomotopy.OpenComponents (X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalHomotopy.OpenComponents.congr h.some).2 v_circle__open_components
-- compact-connected-one-manifold-characterisation ⇒ open-orbits
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.OpenOrbitsSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.openOrbitsSpace_iff h.some).2 v_circle__open_orbits
-- compact-connected-one-manifold-characterisation ⇒ open-path-components
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalHomotopy.OpenPathComponents.congr h.some).2 v_circle__open_path_components
-- compact-connected-one-manifold-characterisation ⇒ ~ordinal-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.OrdinalTopologySpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__ordinal_space ((TopologyByExample.Homeomorph.ordinalTopology_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~p-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.PSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__p_space ((TopologyByExample.Homeomorph.pSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ para-lindelof
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.ParaLindelofSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.para_iff h.some).2 v_circle__para_lindelof
-- compact-connected-one-manifold-characterisation ⇒ paracompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ParacompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.paracompactSpace_iff h.some).2 v_circle__paracompact
-- compact-connected-one-manifold-characterisation ⇒ ~partition-topology
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.PartitionTopologySpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__partition_topology ((TopologyByExample.Homeomorph.partitionTopology_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ path-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.PathPreconnectedSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.pathPreconnectedSpace_iff h.some).2 v_circle__path_connected
-- compact-connected-one-manifold-characterisation ⇒ perfectly-normal-t1
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    PerfectlyNormalSpace X ∧ T1Space X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.invariant h.some).2 v_circle__perfectly_normal_t1
-- compact-connected-one-manifold-characterisation ⇒ perfectly-normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    PerfectlyNormalSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.perfectlyNormalSpace_iff h.some).2 v_circle__perfectly_normal
-- compact-connected-one-manifold-characterisation ⇒ polish
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.PropertyCombinations.Polish.invariant h.some).2 v_circle__polish
-- compact-connected-one-manifold-characterisation ⇒ proximal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.ProximalSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.ProximalSpace.invariant h.some).2 v_circle__proximal
-- compact-connected-one-manifold-characterisation ⇒ pseudocompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.PseudocompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.pseudocompactSpace_iff h.some).2 v_circle__pseudocompact
-- compact-connected-one-manifold-characterisation ⇒ pseudometrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologicalSpace.PseudoMetrizableSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.pseudoMetrizable_iff h.some).2 v_circle__pseudometrizable
-- compact-connected-one-manifold-characterisation ⇒ pseudonormal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.PseudonormalSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.PseudonormalSpace.invariant h.some).2 v_circle__pseudonormal
-- compact-connected-one-manifold-characterisation ⇒ pseudoradial
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.RadialMore.Pseudo X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.RadialMore.pseudo_iff h.some).2 v_circle__pseudoradial
-- compact-connected-one-manifold-characterisation ⇒ ~punctiform
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.PunctiformSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__punctiform ((TopologyByExample.Homeomorph.punctiformSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ quasi-sober
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    QuasiSober X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.quasiSober_iff h.some).2 v_circle__quasi_sober
-- compact-connected-one-manifold-characterisation ⇒ r0
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    R0Space X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.r0Space_iff h.some).2 v_circle__r0
-- compact-connected-one-manifold-characterisation ⇒ r1
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    R1Space X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.r1_iff h.some).2 v_circle__r1
-- compact-connected-one-manifold-characterisation ⇒ radial
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.RadialSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.radialSpace_iff h.some).2 v_circle__radial
-- compact-connected-one-manifold-characterisation ⇒ ~rationally-acyclic
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.RationallyAcyclicSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__rationally_acyclic ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~real-tvs-topology
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.RealVectorTopologySpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__real_tvs_topology ((TopologyByExample.Homeomorph.vectorTopology_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ realcompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.RealcompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.realcompactSpace_iff h.some).2 v_circle__realcompact
-- compact-connected-one-manifold-characterisation ⇒ regular-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    RegularSpace X ∧ T2Space X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.PropertyCombinations.RegularHausdorff.invariant h.some).2 v_circle__regular_hausdorff
-- compact-connected-one-manifold-characterisation ⇒ regular
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    RegularSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.regularSpace_iff h.some).2 v_circle__regular
-- compact-connected-one-manifold-characterisation ⇒ ~rigid
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.RigidSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__rigid ((TopologyByExample.Homeomorph.rigidSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~rothberger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~scattered
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.ScatteredSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__scattered ((TopologyByExample.Homeomorph.scatteredSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~scott
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.ScottTopologySpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__scott ((TopologyByExample.Homeomorph.scottTopologySpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ second-category
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬ IsMeagre (Set.univ : Set X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.secondCategory_iff h.some).2 v_circle__second_category
-- compact-connected-one-manifold-characterisation ⇒ semi-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SemiHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.SemiHausdorffSpace.invariant h.some).2 v_circle__semi_hausdorff
-- compact-connected-one-manifold-characterisation ⇒ semilocally-contractible
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalHomotopy.SemiContractible (X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalHomotopy.SemiContractible.congr h.some).2 v_circle__semilocally_contractible
-- compact-connected-one-manifold-characterisation ⇒ semilocally-simply-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalHomotopy.SemiSimple (X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalHomotopy.SemiSimple.congr h.some).2 v_circle__semilocally_simply_connected
-- compact-connected-one-manifold-characterisation ⇒ semimetrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Develop.Semi X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Develop.semi_iff h.some).2 v_circle__semimetrizable
-- compact-connected-one-manifold-characterisation ⇒ semiregular
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SemiregularSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.semiregularSpace_iff h.some).2 v_circle__semiregular
-- compact-connected-one-manifold-characterisation ⇒ separable-compression
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SeparableCompression X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.separableCompression_iff h.some).2 v_circle__separable_compression
-- compact-connected-one-manifold-characterisation ⇒ separable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologicalSpace.SeparableSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.separableSpace_iff h.some).2 v_circle__separable
-- compact-connected-one-manifold-characterisation ⇒ sequential
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    SequentialSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.sequentialSpace_iff h.some).2 v_circle__sequential
-- compact-connected-one-manifold-characterisation ⇒ sequentially-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    SeqCompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.seqCompactSpace_iff h.some).2 v_circle__sequentially_compact
-- compact-connected-one-manifold-characterisation ⇒ ~sequentially-discrete
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.SequentiallyDiscreteSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__sequentially_discrete ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ shrinking
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.ShrinkingSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.shrinking_iff h.some).2 v_circle__shrinking
-- compact-connected-one-manifold-characterisation ⇒ sigma-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    SigmaCompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.sigmaCompactSpace_iff h.some).2 v_circle__sigma_compact
-- compact-connected-one-manifold-characterisation ⇒ sigma-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.RadialMore.SigmaConnected X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.RadialMore.sigma_iff h.some).2 v_circle__sigma_connected
-- compact-connected-one-manifold-characterisation ⇒ sigma-locally-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.sigmaLocallyCompact_iff h.some).2 v_circle__sigma_locally_compact
-- compact-connected-one-manifold-characterisation ⇒ sigma-locally-finite-base
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SigmaLocallyFiniteBase X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.sigmaLocallyFiniteBase_iff h.some).2 v_circle__sigma_locally_finite_base
-- compact-connected-one-manifold-characterisation ⇒ sigma-locally-finite-k-network
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SigmaLocallyFiniteKNetwork X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.SigmaLocallyFiniteKNetwork.invariant h.some).2 v_circle__sigma_locally_finite_k_network
-- compact-connected-one-manifold-characterisation ⇒ sigma-locally-finite-network
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SigmaLocallyFiniteNetwork X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.SigmaLocallyFiniteNetwork.invariant h.some).2 v_circle__sigma_locally_finite_network
-- compact-connected-one-manifold-characterisation ⇒ sigma-relatively-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.SigmaRelative X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.sigmaRelative_iff h.some).2 v_circle__sigma_relatively_compact
-- compact-connected-one-manifold-characterisation ⇒ sigma-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Networks.Sigma.invariant h.some).2 v_circle__sigma_space
-- compact-connected-one-manifold-characterisation ⇒ ~simply-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(SimplyConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__simply_connected ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ sober
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SoberSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.soberSpace_iff h.some).2 v_circle__sober
-- compact-connected-one-manifold-characterisation ⇒ ~spectral
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(SpectralSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__spectral ((TopologyByExample.Spectral.invariant h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~stone-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__stone_space ((TopologyByExample.PropertyCombinations.StoneSpace.invariant h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~stonean
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__stonean ((TopologyByExample.PropertyCombinations.Stonean.invariant h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ strategically-k-menger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .compact .fin .history X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_circle__strategically_k_menger
-- compact-connected-one-manifold-characterisation ⇒ strategically-k-rothberger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .compact .one .history X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_circle__strategically_k_rothberger
-- compact-connected-one-manifold-characterisation ⇒ strategically-menger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .point .fin .history X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_circle__strategically_menger
-- compact-connected-one-manifold-characterisation ⇒ ~strategically-rothberger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CoverGames.Wins .point .one .history X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__strategically_rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ strongly-2-homogeneous
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.StronglyTwoHomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.stronglyTwoHomogeneousSpace_iff h.some).2 v_circle__strongly_2_homogeneous
-- compact-connected-one-manifold-characterisation ⇒ strongly-choquet
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.StronglyChoquetSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.StronglyChoquetSpace.invariant h.some).2 v_circle__strongly_choquet
-- compact-connected-one-manifold-characterisation ⇒ strongly-collectionwise-normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.StronglyCollectionwiseNormalSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.stronglyCollectionwise_iff h.some).2 v_circle__strongly_collectionwise_normal
-- compact-connected-one-manifold-characterisation ⇒ ~strongly-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.StronglyConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__strongly_connected ((TopologyByExample.Homeomorph.stronglyConnectedSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ strongly-kc
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.StronglyKCSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.stronglyKCSpace_iff h.some).2 v_circle__strongly_kc
-- compact-connected-one-manifold-characterisation ⇒ strongly-locally-homogeneous
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.StronglyLocallyHomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.stronglyLocallyHomogeneousSpace_iff h.some).2 v_circle__strongly_locally_homogeneous
-- compact-connected-one-manifold-characterisation ⇒ strongly-paracompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.StronglyParacompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.strong_iff h.some).2 v_circle__strongly_paracompact
-- compact-connected-one-manifold-characterisation ⇒ ~strongly-zero-dimensional
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.StronglyZeroDimensionalSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__strongly_zero_dimensional ((TopologyByExample.Homeomorph.stronglyZeroDimensional_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ submetacompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SubmetacompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.submeta_iff h.some).2 v_circle__submetacompact
-- compact-connected-one-manifold-characterisation ⇒ submetrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SubmetrizableSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.submetrizableSpace_iff h.some).2 v_circle__submetrizable
-- compact-connected-one-manifold-characterisation ⇒ subparacompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SubparacompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.subpara_iff h.some).2 v_circle__subparacompact
-- compact-connected-one-manifold-characterisation ⇒ ~subsingleton
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(Subsingleton X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__subsingleton ((TopologyByExample.Homeomorph.subsingleton_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ symmetrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Develop.Symmetrizable X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Develop.symm_iff h.some).2 v_circle__symmetrizable
-- compact-connected-one-manifold-characterisation ⇒ t-d
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.TDSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.tdSpace_iff h.some).2 v_circle__t_d
-- compact-connected-one-manifold-characterisation ⇒ t0
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    T0Space X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.t0Space_iff h.some).2 v_circle__t0
-- compact-connected-one-manifold-characterisation ⇒ t1
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    T1Space X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.t1Space_iff h.some).2 v_circle__t1
-- compact-connected-one-manifold-characterisation ⇒ topological-manifold-with-boundary
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalModels.Manifold true X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalModels.manifold_iff h.some).2 v_circle__topological_manifold_with_boundary
-- compact-connected-one-manifold-characterisation ⇒ topological-manifold
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalModels.Manifold false X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalModels.manifold_iff h.some).2 v_circle__topological_manifold
-- compact-connected-one-manifold-characterisation ⇒ ~toronto
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.TorontoSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__toronto ((TopologyByExample.TorontoSpace.invariant h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ torsion-free-fundamental-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff h.some).2 v_circle__torsion_free_fundamental_group
-- compact-connected-one-manifold-characterisation ⇒ torsion-free-homology
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.TorsionFreeHomologySpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff h.some).2 v_circle__torsion_free_homology
-- compact-connected-one-manifold-characterisation ⇒ ~torsion-homeomorphism-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.TorsionHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__torsion_homeomorphism_group ((TopologyByExample.Homeomorph.torsionHomeomorphismGroup_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~totally-disconnected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TotallyDisconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__totally_disconnected ((TopologyByExample.Homeomorph.totallyDisconnectedSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~totally-path-disconnected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__totally_path_disconnected ((TopologyByExample.Homeomorph.totallyPathDisconnectedSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~totally-separated
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TotallySeparatedSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__totally_separated ((TopologyByExample.Homeomorph.totallySeparatedSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~trivial-first-homology
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.TrivialFirstHomologySpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__trivial_first_homology ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ tychonoff-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    CompletelyRegularSpace X ∧ T2Space X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.PropertyCombinations.Tychonoff.invariant h.some).2 v_circle__tychonoff_space
-- compact-connected-one-manifold-characterisation ⇒ ~ultraconnected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.UltraconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__ultraconnected ((TopologyByExample.Homeomorph.ultraconnectedSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~ultrametrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.UltrametrizableSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__ultrametrizable ((TopologyByExample.Homeomorph.ultrametrizable_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~ultranormal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.UltranormalSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__ultranormal ((TopologyByExample.Homeomorph.ultranormal_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~ultraparacompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.UltraparacompactSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__ultraparacompact ((TopologyByExample.Homeomorph.ultra_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~unique-path-class
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(IsEmpty X ∨ SimplyConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__unique_path_class ((TopologyByExample.Homeomorph.uniquePathClass_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ unique-sequential-limits
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.UniqueSequentialLimitsSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff h.some).2 v_circle__unique_sequential_limits
-- compact-connected-one-manifold-characterisation ⇒ ~uniquely-homogeneous
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.UniquelyHomogeneousSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__uniquely_homogeneous ((TopologyByExample.Homeomorph.uniquelyHomogeneousSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ urysohn
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    T25Space X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.t25Space_iff h.some).2 v_circle__urysohn
-- compact-connected-one-manifold-characterisation ⇒ van-douwen-d-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.VanDouwenDSpace (X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.TargetSpaceClosures.vanDouwenDSpace_iff h.some).2 v_circle__van_douwen_d_space
-- compact-connected-one-manifold-characterisation ⇒ w-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.WSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.WSpace.invariant h.some).2 v_circle__w_space
-- compact-connected-one-manifold-characterisation ⇒ weak-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.WeakHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.weakHausdorff_iff h.some).2 v_circle__weak_hausdorff
-- compact-connected-one-manifold-characterisation ⇒ ~weakly-contractible
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__weakly_contractible ((TopologyByExample.LocalHomotopy.WeakContractible.congr h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ weakly-first-countable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.RadialMore.Weak X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.RadialMore.weak_iff h.some).2 v_circle__weakly_first_countable
-- compact-connected-one-manifold-characterisation ⇒ weakly-infinite-dimensional
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.weaklyInfiniteDimensionalSpace_iff h.some).2 v_circle__weakly_infinite_dimensional
-- compact-connected-one-manifold-characterisation ⇒ weakly-lindelof
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.WeaklyLindelofSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.WeaklyLindelofSpace.invariant h.some).2 v_circle__weakly_lindelof
-- compact-connected-one-manifold-characterisation ⇒ weakly-locally-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    WeaklyLocallyCompactSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.weaklyLocallyCompactSpace_iff h.some).2 v_circle__weakly_locally_compact
-- compact-connected-one-manifold-characterisation ⇒ weakly-locally-contractible
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalHomotopy.WeakLocalContractible (X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalHomotopy.WeakLocalContractible.congr h.some).2 v_circle__weakly_locally_contractible
-- compact-connected-one-manifold-characterisation ⇒ weakly-locally-simply-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalHomotopy.WeakLocalSimple.congr h.some).2 v_circle__weakly_locally_simply_connected
-- compact-connected-one-manifold-characterisation ⇒ weight-at-most-c
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.WeightAtMostContinuum X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.weightAtMostContinuum_iff h.some).2 v_circle__weight_at_most_c
-- compact-connected-one-manifold-characterisation ⇒ well-based
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.RadialMore.WellBased X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.RadialMore.well_iff h.some).2 v_circle__well_based
-- compact-connected-one-manifold-characterisation ⇒ well-filtered
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.WellFilteredSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.wellFilteredSpace_iff h.some).2 v_circle__well_filtered
-- compact-connected-one-manifold-characterisation ⇒ ~zero-dimensional
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(ZeroDimensionalSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__zero_dimensional ((TopologyByExample.Homeomorph.zeroDimensionalSpace_iff h.some).1 hx)
-- compact-connected-one-manifold-characterisation ⇒ ~zero-set-f-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.ZeroSetFSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__zero_set_f_space ((TopologyByExample.Homeomorph.zeroSetFSpace_iff h.some).1 hx)

end TopologyByExample.Generated.ContentCheck.Induced04
