/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.ForbiddenTriples.Cardinals
public import TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.ForbiddenTriples.GamesCompact
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
public import TopologyByExample.ForbiddenTriples.LocalCharts
public import TopologyByExample.ForbiddenTriples.LocalPaths
public import TopologyByExample.ForbiddenTriples.LocalSpheres
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.DomainPowers
public import TopologyByExample.Operators.GapTransfers
public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.UniqueSequentialLimitsPower
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BinaryHomology
public import TopologyByExample.Theorems.BinaryHomotopy
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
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
public import TopologyByExample.Theorems.CoreCompactPower
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountablyInfinite
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CuratedHundredResolutions
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainProducts
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.DoubleUltrafilterWeakHausdorff
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExistingCharacterisations
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FunctionHomeoFixed
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HasClosedPoint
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
public import TopologyByExample.Theorems.LocallyOneEuclideanConnected
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MoreCompressions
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
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathClasses
public import TopologyByExample.Theorems.PathlessDegreeZero
public import TopologyByExample.Theorems.PathlessHomology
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
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerContinuum
public import TopologyByExample.Theorems.PrespectralPower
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
public import TopologyByExample.Theorems.SharpOrbits
public import TopologyByExample.Theorems.SigmaCompactMetacompact
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SmallPropertySets
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SumOpenPathComponents
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TargetSpaceClosures
public import TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TripleCuts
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
# Machine check of characterisation-induced clauses (shard 00)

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

namespace TopologyByExample.Generated.ContentCheck.Induced00

/-! ## Cached space values for characterisations -/

private theorem v_finite_discrete__finite : Finite Bool := by
  have fv_2 (X : Type) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] : Finite X := by
    exact inferInstance
  have hc_1 : Finite Bool := inferInstance
  have hc_2 : Nontrivial Bool := inferInstance
  exact fv_2 (X := Bool)
private theorem v_finite_discrete__compact : CompactSpace Bool := by
  have i_3 (X : Type) [TopologicalSpace X] : (Finite X) → CompactSpace X := by
    intro h1
    exact (Finite.compactSpace : CompactSpace X)
  exact (i_3 Bool v_finite_discrete__finite)
private theorem v_cantor_set__sigma_compact : SigmaCompactSpace (ℕ → Bool) := by
  have tr_1 (X : Type) [TopologicalSpace X] : ((SigmaCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (SigmaCompactSpace (ℕ → X))) := ⟨TopologyByExample.sigmaCompactSpace_pi_nat_iff.1, TopologyByExample.sigmaCompactSpace_pi_nat_iff.2⟩
  exact (((tr_1 Bool)).2 v_finite_discrete__compact)
private theorem v_cantor_set__sigma_relatively_compact : TopologyByExample.CoverGames.SigmaRelative (ℕ → Bool) := by
  have i_4 (X : Type) [TopologicalSpace X] : (SigmaCompactSpace X) → TopologyByExample.CoverGames.SigmaRelative X := by
    intro h1
    exact (TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact : TopologyByExample.CoverGames.SigmaRelative X)
  exact (i_4 (ℕ → Bool) v_cantor_set__sigma_compact)
private theorem v_cantor_set__markov_menger : TopologyByExample.CoverGames.Wins .point .fin .current (ℕ → Bool) := by
  have i_5 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.SigmaRelative X) → TopologyByExample.CoverGames.Wins .point .fin .current X := by
    intro h1
    exact (TopologyByExample.CoverGames.markov_of_sigmaRelative : TopologyByExample.CoverGames.Wins .point .fin .current X)
  exact (i_5 (ℕ → Bool) v_cantor_set__sigma_relatively_compact)
private theorem v_cantor_set__2_markov_menger : TopologyByExample.CoverGames.Wins .point .fin .two (ℕ → Bool) := by
  have i_6 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .point .fin .current X) → TopologyByExample.CoverGames.Wins .point .fin .two X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.two h1 : TopologyByExample.CoverGames.Wins .point .fin .two X)
  exact (i_6 (ℕ → Bool) v_cantor_set__markov_menger)
private theorem v_cantor_set__admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem v_cantor_set__abelian_fundamental_group : TopologyByExample.AbelianFundamentalGroupSpace (ℕ → Bool) := by
  have i_7 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.AbelianFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.admitsTopologicalGroupStructure_abelianFundamentalGroup : TopologyByExample.AbelianFundamentalGroupSpace X)
  exact (i_7 (ℕ → Bool) v_cantor_set__admits_topological_group_structure)
private theorem v_cantor_set__strongly_locally_homogeneous : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
private theorem v_finite_discrete__discrete : DiscreteTopology Bool := by
  have fv_9 (X : Type) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] : DiscreteTopology X := by
    exact inferInstance
  have hc_1 : Finite Bool := inferInstance
  have hc_2 : Nontrivial Bool := inferInstance
  exact fv_9 (X := Bool)
private theorem v_finite_discrete__scattered : TopologyByExample.ScatteredSpace Bool := by
  have i_10 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.ScatteredSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.ScatteredSpace X)
  exact (i_10 Bool v_finite_discrete__discrete)
private theorem v_finite_discrete__t0 : T0Space Bool := by
  have i_11 (X : Type) [TopologicalSpace X] : (TopologyByExample.ScatteredSpace X) → T0Space X := by
    intro h1
    exact (inferInstance : T0Space X)
  exact (i_11 Bool v_finite_discrete__scattered)
private theorem v_cantor_set__t0 : T0Space (ℕ → Bool) := by
  have tr_8 (X : Type) [TopologicalSpace X] : (T0Space (ℕ → X)) ↔ (T0Space X) := TopologyByExample.t0Space_pi_nat_iff
  exact (tr_8 Bool).mpr v_finite_discrete__t0
private theorem v_finite_discrete__subsingleton : ¬(Subsingleton Bool) := by
  have fv_13 (X : Type) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] : ¬(Subsingleton X) := by
    exact not_subsingleton X
  have hc_1 : Finite Bool := inferInstance
  have hc_2 : Nontrivial Bool := inferInstance
  exact fv_13 (X := Bool)
private theorem v_cantor_set__discrete : ¬(DiscreteTopology (ℕ → Bool)) := by
  have tr_12 (X : Type) [TopologicalSpace X] : ((DiscreteTopology (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (DiscreteTopology (ℕ → X))) := ⟨TopologyByExample.discreteTopology_pi_nat_iff.1, TopologyByExample.discreteTopology_pi_nat_iff.2⟩
  exact fun htarget ↦ v_finite_discrete__subsingleton (((tr_12 Bool)).1 htarget)
private theorem v_cantor_set__abelian_homeomorphism_group : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool)) := by
  have i_14 (X : Type) [TopologicalSpace X] : (TopologyByExample.StronglyLocallyHomogeneousSpace X) → (TopologyByExample.AbelianHomeomorphismGroup X) → (T0Space X) → DiscreteTopology X := by
    intro h1 h2 h3
    exact (TopologyByExample.HomeoGroups.slh_abelian_t0_discrete : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set__discrete (i_14 (ℕ → Bool) v_cantor_set__strongly_locally_homogeneous hj v_cantor_set__t0)
private theorem v_finite_discrete__connected : ¬(PreconnectedSpace Bool) := by
  have i_16 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → (PreconnectedSpace X) → Subsingleton X := by
    intro h1 h2
    exact (TopologyByExample.subsingleton_of_discreteTopology_of_preconnectedSpace : Subsingleton X)
  exact fun hj ↦ v_finite_discrete__subsingleton (i_16 Bool v_finite_discrete__discrete hj)
private theorem v_finite_discrete__acyclic : ¬(TopologyByExample.AcyclicSpace Bool) := by
  have i_17 (X : Type) [TopologicalSpace X] : (TopologyByExample.AcyclicSpace X) → PreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.acyclic_connected : PreconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__connected (i_17 Bool hj)
private theorem v_cantor_set__acyclic : ¬(TopologyByExample.AcyclicSpace (ℕ → Bool)) := by
  have tr_15 (X : Type) [TopologicalSpace X] : ((TopologyByExample.AcyclicSpace (ℕ → X)) → (TopologyByExample.AcyclicSpace X)) := TopologyByExample.CWComplexes.piNat_acyclic_reflect
  exact fun htarget ↦ v_finite_discrete__acyclic ((tr_15 Bool) htarget)
private theorem v_finite_discrete__admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
private theorem v_finite_discrete__completely_regular : CompletelyRegularSpace Bool := by
  have i_19 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → CompletelyRegularSpace X := by
    intro h1
    exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace X)
  exact (i_19 Bool v_finite_discrete__admits_topological_group_structure)
private theorem v_finite_discrete__regular : RegularSpace Bool := by
  have i_20 (X : Type) [TopologicalSpace X] : (CompletelyRegularSpace X) → RegularSpace X := by
    intro h1
    exact (inferInstance : RegularSpace X)
  exact (i_20 Bool v_finite_discrete__completely_regular)
private theorem v_cantor_set__regular : RegularSpace (ℕ → Bool) := by
  have tr_18 (X : Type) [TopologicalSpace X] : (RegularSpace (ℕ → X)) ↔ (RegularSpace X) := TopologyByExample.regularSpace_pi_nat_iff
  exact (tr_18 Bool).mpr v_finite_discrete__regular
private theorem v_finite_discrete__metrizable : TopologicalSpace.MetrizableSpace Bool := by
  have i_22 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologicalSpace.MetrizableSpace X := by
    intro h1
    exact (inferInstance : TopologicalSpace.MetrizableSpace X)
  exact (i_22 Bool v_finite_discrete__discrete)
private theorem v_finite_discrete__t2 : T2Space Bool := by
  have i_23 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → T2Space X := by
    intro h1
    exact (inferInstance : T2Space X)
  exact (i_23 Bool v_finite_discrete__metrizable)
private theorem v_cantor_set__t2 : T2Space (ℕ → Bool) := by
  have tr_21 (X : Type) [TopologicalSpace X] : (T2Space (ℕ → X)) ↔ (T2Space X) := TopologyByExample.t2Space_pi_nat_iff
  exact (tr_21 Bool).mpr v_finite_discrete__t2
private theorem v_cantor_set__regular_hausdorff : RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) := by
  have i_24 (X : Type) [TopologicalSpace X] : (RegularSpace X) → (T2Space X) → RegularSpace X ∧ T2Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace X ∧ T2Space X)
  exact (i_24 (ℕ → Bool) v_cantor_set__regular v_cantor_set__t2)
private theorem v_finite_discrete__sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase Bool := by
  have i_26 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.SigmaLocallyFiniteBase X := by
    intro h1
    exact (inferInstance : TopologyByExample.SigmaLocallyFiniteBase X)
  exact (i_26 Bool v_finite_discrete__discrete)
private theorem v_cantor_set__sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool) := by
  have tr_25 (X : Type) [TopologicalSpace X] : (TopologyByExample.SigmaLocallyFiniteBase (ℕ → X)) ↔ (TopologyByExample.SigmaLocallyFiniteBase X) := TopologyByExample.CorePowerTransfers.sigmaLocallyFiniteBase_pi_nat_iff
  exact (tr_25 Bool).mpr v_finite_discrete__sigma_locally_finite_base
private theorem v_cantor_set__sigma_locally_finite_k_network : TopologyByExample.SigmaLocallyFiniteKNetwork (ℕ → Bool) := by
  have i_27 (X : Type) [TopologicalSpace X] : (TopologyByExample.SigmaLocallyFiniteBase X) → TopologyByExample.SigmaLocallyFiniteKNetwork X := by
    intro h1
    exact (TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis : TopologyByExample.SigmaLocallyFiniteKNetwork X)
  exact (i_27 (ℕ → Bool) v_cantor_set__sigma_locally_finite_base)
private theorem v_cantor_set__aleph_space : (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork (ℕ → Bool) := by
  have i_28 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.SigmaLocallyFiniteKNetwork X) → (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X := by
    intro h1 h2
    exact (TopologyByExample.Networks.Aleph.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X)
  exact (i_28 (ℕ → Bool) v_cantor_set__regular_hausdorff v_cantor_set__sigma_locally_finite_k_network)
private theorem v_finite_discrete__embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
private theorem v_finite_discrete__second_countable : SecondCountableTopology Bool := by
  have i_30 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → SecondCountableTopology X := by
    intro h1
    exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology X)
  exact (i_30 Bool v_finite_discrete__embeddable_in_real_line)
private theorem v_cantor_set__second_countable : SecondCountableTopology (ℕ → Bool) := by
  have tr_29 (X : Type) [TopologicalSpace X] : (SecondCountableTopology (ℕ → X)) ↔ (SecondCountableTopology X) := TopologyByExample.secondCountableTopology_pi_nat_iff
  exact (tr_29 Bool).mpr v_finite_discrete__second_countable
private theorem v_cantor_set__countable_k_network : TopologyByExample.CountableKNetwork (ℕ → Bool) := by
  have i_31 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.CountableKNetwork X := by
    intro h1
    exact (TopologyByExample.CountableKNetwork.of_secondCountable : TopologyByExample.CountableKNetwork X)
  exact (i_31 (ℕ → Bool) v_cantor_set__second_countable)
private theorem v_cantor_set__aleph_zero_space : (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.CountableKNetwork (ℕ → Bool) := by
  have i_32 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.CountableKNetwork X) → (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X := by
    intro h1 h2
    exact (TopologyByExample.Networks.AlephZero.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X)
  exact (i_32 (ℕ → Bool) v_cantor_set__regular_hausdorff v_cantor_set__countable_k_network)
private theorem v_finite_discrete__path_connected : ¬(TopologyByExample.PathPreconnectedSpace Bool) := by
  have i_34 (X : Type) [TopologicalSpace X] : (TopologyByExample.PathPreconnectedSpace X) → PreconnectedSpace X := by
    intro h1
    exact (inferInstance : PreconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__connected (i_34 Bool hj)
private theorem v_cantor_set__locally_path_connected : ¬(LocallyPathConnectedSpace (ℕ → Bool)) := by
  have tr_33 (X : Type) [TopologicalSpace X] : ((LocallyPathConnectedSpace (ℕ → X)) → (LocallyPathConnectedSpace X)) ∧ ((LocallyPathConnectedSpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((LocallyPathConnectedSpace X) → (TopologyByExample.PathPreconnectedSpace X) → (LocallyPathConnectedSpace (ℕ → X))) := ⟨fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
  exact fun htarget ↦ v_finite_discrete__path_connected ((((tr_33 Bool)).2).1 htarget)
private theorem v_cantor_set__alexandrov : ¬(AlexandrovDiscrete (ℕ → Bool)) := by
  have i_35 (X : Type) [TopologicalSpace X] : (AlexandrovDiscrete X) → LocallyPathConnectedSpace X := by
    intro h1
    exact (inferInstance : LocallyPathConnectedSpace X)
  exact fun hj ↦ v_cantor_set__locally_path_connected (i_35 (ℕ → Bool) hj)
private theorem v_cantor_set__scattered : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) := by
  have tr_36 (X : Type) [TopologicalSpace X] : ((TopologyByExample.ScatteredSpace (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (TopologyByExample.ScatteredSpace (ℕ → X))) := ⟨TopologyByExample.scatteredSpace_pi_nat_iff.1, TopologyByExample.scatteredSpace_pi_nat_iff.2⟩
  exact fun htarget ↦ v_finite_discrete__subsingleton (((tr_36 Bool)).1 htarget)
private theorem v_cantor_set__almost_discrete : ¬(TopologyByExample.AlmostDiscreteSpace (ℕ → Bool)) := by
  have i_37 (X : Type) [TopologicalSpace X] : (TopologyByExample.AlmostDiscreteSpace X) → TopologyByExample.ScatteredSpace X := by
    intro h1
    exact (TopologyByExample.SampleTrivialResolutions.scattered_of_almostDiscrete : TopologyByExample.ScatteredSpace X)
  exact fun hj ↦ v_cantor_set__scattered (i_37 (ℕ → Bool) hj)
private theorem v_finite_discrete__first_countable : FirstCountableTopology Bool := by
  have i_39 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → FirstCountableTopology X := by
    intro h1
    exact (inferInstance : FirstCountableTopology X)
  exact (i_39 Bool v_finite_discrete__second_countable)
private theorem v_cantor_set__first_countable : FirstCountableTopology (ℕ → Bool) := by
  have tr_38 (X : Type) [TopologicalSpace X] : (FirstCountableTopology (ℕ → X)) ↔ (FirstCountableTopology X) := TopologyByExample.firstCountableTopology_pi_nat_iff
  exact (tr_38 Bool).mpr v_finite_discrete__first_countable
private theorem v_cantor_set__alpha_1 : TopologyByExample.Alpha.Space .one (ℕ → Bool) := by
  have i_40 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.Alpha.Space .one X := by
    intro h1
    exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one X)
  exact (i_40 (ℕ → Bool) v_cantor_set__first_countable)
private theorem v_cantor_set__alpha_1_5 : TopologyByExample.Alpha.Space .half (ℕ → Bool) := by
  have i_41 (X : Type) [TopologicalSpace X] : (TopologyByExample.Alpha.Space .one X) → TopologyByExample.Alpha.Space .half X := by
    intro h1
    exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half X)
  exact (i_41 (ℕ → Bool) v_cantor_set__alpha_1)
private theorem v_cantor_set__alpha_2 : TopologyByExample.Alpha.Space .two (ℕ → Bool) := by
  have i_42 (X : Type) [TopologicalSpace X] : (TopologyByExample.Alpha.Space .half X) → TopologyByExample.Alpha.Space .two X := by
    intro h1
    exact (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two X)
  exact (i_42 (ℕ → Bool) v_cantor_set__alpha_1_5)
private theorem v_cantor_set__alpha_3 : TopologyByExample.Alpha.Space .three (ℕ → Bool) := by
  have i_43 (X : Type) [TopologicalSpace X] : (TopologyByExample.Alpha.Space .two X) → TopologyByExample.Alpha.Space .three X := by
    intro h1
    exact (TopologyByExample.Alpha.two_three h1 : TopologyByExample.Alpha.Space .three X)
  exact (i_43 (ℕ → Bool) v_cantor_set__alpha_2)
private theorem v_cantor_set__alpha_4 : TopologyByExample.Alpha.Space .four (ℕ → Bool) := by
  have i_44 (X : Type) [TopologicalSpace X] : (TopologyByExample.Alpha.Space .three X) → TopologyByExample.Alpha.Space .four X := by
    intro h1
    exact (TopologyByExample.Alpha.three_four h1 : TopologyByExample.Alpha.Space .four X)
  exact (i_44 (ℕ → Bool) v_cantor_set__alpha_3)
private theorem v_cantor_set__countable : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem v_cantor_set__anticompact : ¬(TopologyByExample.AnticompactSpace (ℕ → Bool)) := by
  have i_45 (X : Type) [TopologicalSpace X] : (TopologyByExample.AnticompactSpace X) → (SigmaCompactSpace X) → Countable X := by
    intro h1 h2
    exact (TopologyByExample.AnticompactSpace.countable : Countable X)
  exact fun hj ↦ v_cantor_set__countable (i_45 (ℕ → Bool) hj v_cantor_set__sigma_compact)
private theorem v_cantor_set__path_connected : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) := by
  have tr_46 (X : Type) [TopologicalSpace X] : (TopologyByExample.PathPreconnectedSpace (ℕ → X)) ↔ (TopologyByExample.PathPreconnectedSpace X) := TopologyByExample.pathPreconnectedSpace_pi_nat_iff
  exact fun hr ↦ v_finite_discrete__path_connected ((tr_46 Bool).mp hr)
private theorem v_cantor_set__arc_connected : ¬(TopologyByExample.ArcConnectedSpace (ℕ → Bool)) := by
  have i_47 (X : Type) [TopologicalSpace X] : (TopologyByExample.ArcConnectedSpace X) → TopologyByExample.PathPreconnectedSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.PathPreconnectedSpace X)
  exact fun hj ↦ v_cantor_set__path_connected (i_47 (ℕ → Bool) hj)
private theorem v_cantor_set__artinian : ¬(TopologyByExample.ArtinianSpace (ℕ → Bool)) := by
  have i_48 (X : Type) [TopologicalSpace X] : (TopologyByExample.ArtinianSpace X) → (T0Space X) → TopologyByExample.ScatteredSpace X := by
    intro h1 h2
    exact (TopologyByExample.ArtinianSpace.scattered : TopologyByExample.ScatteredSpace X)
  exact fun hj ↦ v_cantor_set__scattered (i_48 (ℕ → Bool) hj v_cantor_set__t0)
private theorem v_finite_discrete__linearly_orderable : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  have i_50 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
    intro h1
    exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
  exact (i_50 Bool v_finite_discrete__discrete)
private theorem v_finite_discrete__aspherical : TopologyByExample.AsphericalSpace Bool := by
  have i_51 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.AsphericalSpace X := by
    intro h1
    exact (TopologyByExample.linearlyOrderable_aspherical h1 : TopologyByExample.AsphericalSpace X)
  exact (i_51 Bool v_finite_discrete__linearly_orderable)
private theorem v_cantor_set__aspherical : TopologyByExample.AsphericalSpace (ℕ → Bool) := by
  have tr_49 (X : Type) [TopologicalSpace X] : (TopologyByExample.AsphericalSpace (ℕ → X)) ↔ (TopologyByExample.AsphericalSpace X) := TopologyByExample.CWComplexes.piNat_aspherical_iff
  exact (tr_49 Bool).mpr v_finite_discrete__aspherical
private theorem v_cantor_set__finite : ¬(Finite (ℕ → Bool)) := by
  have i_52 (X : Type) [TopologicalSpace X] : (Finite X) → Countable X := by
    intro h1
    exact (inferInstance : Countable X)
  exact fun hj ↦ v_cantor_set__countable (i_52 (ℕ → Bool) hj)
private theorem v_cantor_set__at_least_four_points : 4 ≤ Cardinal.mk (ℕ → Bool) := by
  have i_53 (X : Type) [TopologicalSpace X] : (¬(Finite X)) → 4 ≤ Cardinal.mk X := by
    intro h1
    exact (TopologyByExample.SmallCardinalities.four_of_not_finite h1 : 4 ≤ Cardinal.mk X)
  exact (i_53 (ℕ → Bool) v_cantor_set__finite)
private theorem v_cantor_set__at_least_three_points : 3 ≤ Cardinal.mk (ℕ → Bool) := by
  have i_54 (X : Type) [TopologicalSpace X] : (4 ≤ Cardinal.mk X) → 3 ≤ Cardinal.mk X := by
    intro h1
    exact (TopologyByExample.SmallCardinalities.three_of_four h1 : 3 ≤ Cardinal.mk X)
  exact (i_54 (ℕ → Bool) v_cantor_set__at_least_four_points)
private theorem v_finite_discrete__ultraconnected : ¬(TopologyByExample.UltraconnectedSpace Bool) := by
  have i_56 (X : Type) [TopologicalSpace X] : (TopologyByExample.UltraconnectedSpace X) → TopologyByExample.PathPreconnectedSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.PathPreconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__path_connected (i_56 Bool hj)
private theorem v_cantor_set__b_space : ¬(TopologyByExample.BSpace (ℕ → Bool)) := by
  have tr_55 (X : Type) [TopologicalSpace X] : ((TopologyByExample.BSpace (ℕ → X)) → (TopologyByExample.BSpace X)) ∧ ((TopologyByExample.BSpace (ℕ → X)) → (CompactSpace X)) ∧ ((TopologyByExample.BSpace (ℕ → X)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.BSpace X) → (CompactSpace X) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.BSpace (ℕ → X))) := ⟨fun h ↦ (TopologyByExample.bSpace_countablePower_iff.mp h).1, fun h ↦ (TopologyByExample.bSpace_countablePower_iff.mp h).2.1, fun h ↦ (TopologyByExample.bSpace_countablePower_iff.mp h).2.2, fun h k l ↦ TopologyByExample.bSpace_countablePower_iff.mpr ⟨h, k, l⟩⟩
  exact fun htarget ↦ v_finite_discrete__ultraconnected (((((tr_55 Bool)).2).2).1 htarget)
private theorem v_finite_discrete__completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Bool := by
  have i_58 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologicalSpace.IsCompletelyMetrizableSpace X := by
    intro h1
    exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace X)
  exact (i_58 Bool v_finite_discrete__discrete)
private theorem v_cantor_set__completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) := by
  have tr_57 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace X) := TopologyByExample.isCompletelyMetrizableSpace_pi_nat_iff
  exact (tr_57 Bool).mpr v_finite_discrete__completely_metrizable
private theorem v_cantor_set__baire : BaireSpace (ℕ → Bool) := by
  have i_59 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) → BaireSpace X := by
    intro h1
    exact (TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace : BaireSpace X)
  exact (i_59 (ℕ → Bool) v_cantor_set__completely_metrizable)
private theorem v_finite_discrete__strongly_connected : ¬(TopologyByExample.StronglyConnectedSpace Bool) := by
  have i_61 (X : Type) [TopologicalSpace X] : (TopologyByExample.StronglyConnectedSpace X) → PreconnectedSpace X := by
    intro h1
    exact (inferInstance : PreconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__connected (i_61 Bool hj)
private theorem v_cantor_set__f_space : ¬(TopologyByExample.FSpace (ℕ → Bool)) := by
  have tr_60 (X : Type) [TopologicalSpace X] : ((TopologyByExample.FSpace (ℕ → X)) → (TopologyByExample.StronglyConnectedSpace X)) := TopologyByExample.stronglyConnected_of_fSpace_countablePower
  exact fun htarget ↦ v_finite_discrete__strongly_connected ((tr_60 Bool) htarget)
private theorem v_cantor_set__zero_set_f_space : ¬(TopologyByExample.ZeroSetFSpace (ℕ → Bool)) := by
  have i_62 (X : Type) [TopologicalSpace X] : (TopologyByExample.ZeroSetFSpace X) → TopologyByExample.FSpace X := by
    intro h1
    exact (TopologyByExample.zeroSetF_fSpace : TopologyByExample.FSpace X)
  exact fun hj ↦ v_cantor_set__f_space (i_62 (ℕ → Bool) hj)
private theorem v_cantor_set__basically_disconnected : ¬(TopologyByExample.BasicallyDisconnectedSpace (ℕ → Bool)) := by
  have i_63 (X : Type) [TopologicalSpace X] : (TopologyByExample.BasicallyDisconnectedSpace X) → TopologyByExample.ZeroSetFSpace X := by
    intro h1
    exact (TopologyByExample.basicallyDisconnected_zeroSetF : TopologyByExample.ZeroSetFSpace X)
  exact fun hj ↦ v_cantor_set__zero_set_f_space (i_63 (ℕ → Bool) hj)
private theorem v_cantor_set__cardinality_c : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem v_cantor_set__cardinality_at_most_2_to_c : Cardinal.mk (ℕ → Bool) ≤ 2 ^ Cardinal.continuum := by
  have i_64 (X : Type) [TopologicalSpace X] : (Cardinal.mk X = Cardinal.continuum) → Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
    intro h1
    exact (TopologyByExample.cardinalityContinuum_atMost h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum)
  exact (i_64 (ℕ → Bool) v_cantor_set__cardinality_c)
private theorem v_cantor_set__below_measurable : TopologyByExample.BelowMeasurable (ℕ → Bool) := by
  have i_65 (X : Type) [TopologicalSpace X] : (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) → TopologyByExample.BelowMeasurable X := by
    intro h1
    exact (TopologyByExample.BelowMeasurable.two_continuum h1 : TopologyByExample.BelowMeasurable X)
  exact (i_65 (ℕ → Bool) v_cantor_set__cardinality_at_most_2_to_c)
private theorem v_cantor_set__biconnected : ¬(TopologyByExample.BiconnectedSpace (ℕ → Bool)) := by
  have tr_66 (X : Type) [TopologicalSpace X] : ((TopologyByExample.BiconnectedSpace (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (TopologyByExample.BiconnectedSpace (ℕ → X))) := ⟨TopologyByExample.CorePowerTransfers.biconnectedSpace_pi_nat_iff.1, TopologyByExample.CorePowerTransfers.biconnectedSpace_pi_nat_iff.2⟩
  exact fun htarget ↦ v_finite_discrete__subsingleton (((tr_66 Bool)).1 htarget)
private theorem v_cantor_set__bihomogeneous : TopologyByExample.BihomogeneousSpace (ℕ → Bool) := by
  have i_67 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.BihomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous : TopologyByExample.BihomogeneousSpace X)
  exact (i_67 (ℕ → Bool) v_cantor_set__admits_topological_group_structure)
private theorem v_cantor_set__c_space : ¬(TopologyByExample.CSpace (ℕ → Bool)) := by
  have tr_68 (X : Type) [TopologicalSpace X] : ((TopologyByExample.CSpace (ℕ → X)) → (TopologyByExample.CSpace X)) ∧ ((TopologyByExample.CSpace (ℕ → X)) → (CompactSpace X)) ∧ ((TopologyByExample.CSpace (ℕ → X)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.CSpace X) → (CompactSpace X) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.CSpace (ℕ → X))) := ⟨fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).1, fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).2.1, fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).2.2, fun h k l ↦ TopologyByExample.cSpace_countablePower_iff.mpr ⟨h, k, l⟩⟩
  exact fun htarget ↦ v_finite_discrete__ultraconnected (((((tr_68 Bool)).2).2).1 htarget)
private theorem v_cantor_set__cardinality_at_most_c : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum := by
  have i_69 (X : Type) [TopologicalSpace X] : (Cardinal.mk X = Cardinal.continuum) → Cardinal.mk X ≤ Cardinal.continuum := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.cardinalityContinuum_le h1 : Cardinal.mk X ≤ Cardinal.continuum)
  exact (i_69 (ℕ → Bool) v_cantor_set__cardinality_c)
private theorem v_cantor_set__cardinality_less_than_2_to_c : Cardinal.mk (ℕ → Bool) < 2 ^ Cardinal.continuum := by
  have i_70 (X : Type) [TopologicalSpace X] : (Cardinal.mk X ≤ Cardinal.continuum) → Cardinal.mk X < 2 ^ Cardinal.continuum := by
    intro h1
    exact (TopologyByExample.ltPowerContinuum_of_le_continuum h1 : Cardinal.mk X < 2 ^ Cardinal.continuum)
  exact (i_70 (ℕ → Bool) v_cantor_set__cardinality_at_most_c)
private theorem v_cantor_set__cardinality_2_to_c : ¬(Cardinal.mk (ℕ → Bool) = 2 ^ Cardinal.continuum) := by
  have i_71 (X : Type) [TopologicalSpace X] : (Cardinal.mk X = 2 ^ Cardinal.continuum) → ¬(Cardinal.mk X < 2 ^ Cardinal.continuum) := by
    intro h1
    exact ((fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_3 _ h1 hn) : ¬(Cardinal.mk X < 2 ^ Cardinal.continuum))
  exact fun hj ↦ (i_71 (ℕ → Bool) hj) v_cantor_set__cardinality_less_than_2_to_c
private theorem v_cantor_set__cardinality_less_than_c : ¬(Cardinal.mk (ℕ → Bool) < Cardinal.continuum) := by
  have i_72 (X : Type) [TopologicalSpace X] : (Cardinal.mk X = Cardinal.continuum) → ¬(Cardinal.mk X < Cardinal.continuum) := by
    intro h1
    exact (TopologyByExample.cardinalityContinuum_not_less h1 : ¬(Cardinal.mk X < Cardinal.continuum))
  exact (i_72 (ℕ → Bool) v_cantor_set__cardinality_c)
private theorem v_cantor_set__cech_complete : TopologyByExample.CechCompleteSpace (ℕ → Bool) := by
  have i_73 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) → TopologyByExample.CechCompleteSpace X := by
    intro h1
    exact (TopologyByExample.CechCompleteSpace.of_completelyMetrizable : TopologyByExample.CechCompleteSpace X)
  exact (i_73 (ℕ → Bool) v_cantor_set__completely_metrizable)
private theorem v_cantor_set__compact : CompactSpace (ℕ → Bool) := by
  have tr_74 (X : Type) [TopologicalSpace X] : (CompactSpace (ℕ → X)) ↔ (CompactSpace X) := TopologyByExample.compactSpace_pi_nat_iff
  exact (tr_74 Bool).mpr v_finite_discrete__compact
private theorem v_cantor_set__k_omega_1_space : TopologyByExample.CompactTests.KOmega false (ℕ → Bool) := by
  have i_75 (X : Type) [TopologicalSpace X] : (CompactSpace X) → TopologyByExample.CompactTests.KOmega false X := by
    intro h1
    exact (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false X)
  exact (i_75 (ℕ → Bool) v_cantor_set__compact)
private theorem v_finite_discrete__kc_square : TopologyByExample.KCSquare Bool := by
  have i_77 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.KCSquare X := by
    intro h1
    exact (TopologyByExample.kcSquare_of_t2Space : TopologyByExample.KCSquare X)
  exact (i_77 Bool v_finite_discrete__t2)
private theorem v_cantor_set__kc_square : TopologyByExample.KCSquare (ℕ → Bool) := by
  have tr_76 (X : Type) [TopologicalSpace X] : (TopologyByExample.KCSquare (ℕ → X)) ↔ (TopologyByExample.KCSquare X) := TopologyByExample.CorePowerTransfers.kcSquare_pi_nat_iff
  exact (tr_76 Bool).mpr v_finite_discrete__kc_square
private theorem v_cantor_set__cgwh : CompactlyGeneratedSpace (ℕ → Bool) ∧ TopologyByExample.WeakHausdorffSpace (ℕ → Bool) := by
  have i_78 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOmega false X) → (TopologyByExample.KCSquare X) → CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T801 _ _ hn h1 inferInstance) : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)
  exact (i_78 (ℕ → Bool) v_cantor_set__k_omega_1_space v_cantor_set__kc_square)
private theorem v_finite_discrete__separable : TopologicalSpace.SeparableSpace Bool := by
  have i_80 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologicalSpace.SeparableSpace X := by
    intro h1
    exact (inferInstance : TopologicalSpace.SeparableSpace X)
  exact (i_80 Bool v_finite_discrete__second_countable)
private theorem v_cantor_set__separable : TopologicalSpace.SeparableSpace (ℕ → Bool) := by
  have tr_79 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace (ℕ → X)) ↔ (TopologicalSpace.SeparableSpace X) := TopologyByExample.separableSpace_pi_nat_iff
  exact (tr_79 Bool).mpr v_finite_discrete__separable
private theorem v_cantor_set__linearly_orderable : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
private theorem v_cantor_set__countably_paracompact : TopologyByExample.CountablyParacompactSpace (ℕ → Bool) := by
  have i_81 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.CountablyParacompactSpace X := by
    intro h1
    exact (by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.OrderTopology.countablyParacompactSpace : TopologyByExample.CountablyParacompactSpace X)
  exact (i_81 (ℕ → Bool) v_cantor_set__linearly_orderable)
private theorem v_cantor_set__closed_discrete_continuum : ¬(∃ s : Set (ℕ → Bool), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := by
  have i_82 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → ¬(TopologyByExample.CountablyParacompactSpace X) := by
    intro h1 h2
    exact (TopologyByExample.not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le h2 : ¬(TopologyByExample.CountablyParacompactSpace X))
  exact fun hj ↦ (i_82 (ℕ → Bool) v_cantor_set__separable hj) v_cantor_set__countably_paracompact
private theorem v_cantor_set__closed_retracts : TopologyByExample.ClosedRetracts (ℕ → Bool) := by
  have i_83 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.ClosedRetracts X := by
    intro h1
    exact (TopologyByExample.closedRetracts_of_t2 : TopologyByExample.ClosedRetracts X)
  exact (i_83 (ℕ → Bool) v_cantor_set__t2)
private theorem v_cantor_set__coherent : TopologyByExample.CoherentSpace (ℕ → Bool) := by
  have i_84 (X : Type) [TopologicalSpace X] : (RegularSpace X) → TopologyByExample.CoherentSpace X := by
    intro h1
    exact (TopologyByExample.SizeTwoGapResolutions.coherentSpace_of_regular : TopologyByExample.CoherentSpace X)
  exact (i_84 (ℕ → Bool) v_cantor_set__regular)
private theorem v_cantor_set__metrizable : TopologicalSpace.MetrizableSpace (ℕ → Bool) := by
  have tr_85 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.MetrizableSpace X) := TopologyByExample.metrizableSpace_pi_nat_iff
  exact (tr_85 Bool).mpr v_finite_discrete__metrizable
private theorem v_cantor_set__monotonically_normal : TopologyByExample.MonotonicallyNormalSpace (ℕ → Bool) := by
  have i_86 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.MonotonicallyNormalSpace X := by
    intro h1
    exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace X)
  exact (i_86 (ℕ → Bool) v_cantor_set__metrizable)
private theorem v_cantor_set__hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace (ℕ → Bool) := by
  have i_87 (X : Type) [TopologicalSpace X] : (TopologyByExample.MonotonicallyNormalSpace X) → TopologyByExample.HereditarilyCollectionwiseNormalSpace X := by
    intro h1
    exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace X)
  exact (i_87 (ℕ → Bool) v_cantor_set__monotonically_normal)
private theorem v_cantor_set__collectionwise_normal : TopologyByExample.CollectionwiseNormalSpace (ℕ → Bool) := by
  have i_88 (X : Type) [TopologicalSpace X] : (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) → TopologyByExample.CollectionwiseNormalSpace X := by
    intro h1
    exact (TopologyByExample.collectionwise_of_hereditary : TopologyByExample.CollectionwiseNormalSpace X)
  exact (i_88 (ℕ → Bool) v_cantor_set__hereditarily_collectionwise_normal)
private theorem v_cantor_set__collectionwise_hausdorff : TopologyByExample.CollectionwiseHausdorffSpace (ℕ → Bool) := by
  have i_89 (X : Type) [TopologicalSpace X] : (TopologyByExample.CollectionwiseNormalSpace X) → TopologyByExample.CollectionwiseHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.collectionwiseHausdorff_of_collectionwise : TopologyByExample.CollectionwiseHausdorffSpace X)
  exact (i_89 (ℕ → Bool) v_cantor_set__collectionwise_normal)
private theorem v_finite_discrete__noetherian : TopologicalSpace.NoetherianSpace Bool := by
  have i_91 (X : Type) [TopologicalSpace X] : (Finite X) → TopologicalSpace.NoetherianSpace X := by
    intro h1
    exact (inferInstance : TopologicalSpace.NoetherianSpace X)
  exact (i_91 Bool v_finite_discrete__finite)
private theorem v_finite_discrete__compact_open_basis : PrespectralSpace Bool := by
  have i_92 (X : Type) [TopologicalSpace X] : (TopologicalSpace.NoetherianSpace X) → PrespectralSpace X := by
    intro h1
    exact (inferInstance : PrespectralSpace X)
  exact (i_92 Bool v_finite_discrete__noetherian)
private theorem v_cantor_set__compact_open_basis : PrespectralSpace (ℕ → Bool) := by
  have tr_90 (X : Type) [TopologicalSpace X] : ((PrespectralSpace (ℕ → X)) → (PrespectralSpace X)) ∧ ((PrespectralSpace (ℕ → X)) → (CompactSpace X)) ∧ ((PrespectralSpace X) → (CompactSpace X) → (PrespectralSpace (ℕ → X))) := ⟨fun h ↦ (TopologyByExample.prespectralSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.prespectralSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.prespectralSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
  exact ((((tr_90 Bool)).2).2 v_finite_discrete__compact_open_basis v_finite_discrete__compact)
private theorem v_cantor_set__compact_open_homeo_group : TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool) := by
  have i_93 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T2Space X) → TopologyByExample.CompactOpenHomeoGroup X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.compact_t2_compactOpenHomeoGroup : TopologyByExample.CompactOpenHomeoGroup X)
  exact (i_93 (ℕ → Bool) v_cantor_set__compact v_cantor_set__t2)
private theorem c_cantor_set__nonempty : Nonempty (ℕ → Bool) := inferInstance
private theorem v_cantor_set__complete_linearly_orderable : ∃ o : CompleteLinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := by
  have i_94 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (Nonempty X) → ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder := by
    intro h1 h2 c1
    exact (TopologyByExample.exists_completeLinearOrder_of_compactSpace h2 : ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder)
  exact (i_94 (ℕ → Bool) v_cantor_set__compact v_cantor_set__linearly_orderable c_cantor_set__nonempty)
private theorem v_cantor_set__completely_normal : CompletelyNormalSpace (ℕ → Bool) := by
  have i_95 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → CompletelyNormalSpace X := by
    intro h1
    exact (by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact OrderTopology.completelyNormalSpace : CompletelyNormalSpace X)
  exact (i_95 (ℕ → Bool) v_cantor_set__linearly_orderable)
private theorem v_cantor_set__completely_normal_hausdorff : CompletelyNormalSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) := by
  have i_96 (X : Type) [TopologicalSpace X] : (CompletelyNormalSpace X) → (T2Space X) → CompletelyNormalSpace X ∧ T2Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.intro : CompletelyNormalSpace X ∧ T2Space X)
  exact (i_96 (ℕ → Bool) v_cantor_set__completely_normal v_cantor_set__t2)
private theorem v_cantor_set__completely_regular : CompletelyRegularSpace (ℕ → Bool) := by
  have tr_97 (X : Type) [TopologicalSpace X] : (CompletelyRegularSpace (ℕ → X)) ↔ (CompletelyRegularSpace X) := TopologyByExample.completelyRegularSpace_pi_nat_iff
  exact (tr_97 Bool).mpr v_finite_discrete__completely_regular
private theorem v_finite_discrete__strongly_2_homogeneous : TopologyByExample.StronglyTwoHomogeneousSpace Bool := by
  have i_99 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.StronglyTwoHomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.discrete_stronglyTwoHomogeneous : TopologyByExample.StronglyTwoHomogeneousSpace X)
  exact (i_99 Bool v_finite_discrete__discrete)
private theorem v_finite_discrete__totally_separated : TotallySeparatedSpace Bool := by
  have i_100 (X : Type) [TopologicalSpace X] : (TopologyByExample.StronglyTwoHomogeneousSpace X) → (¬(PreconnectedSpace X)) → TotallySeparatedSpace X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_not_connected_totallySeparated h2 : TotallySeparatedSpace X)
  exact (i_100 Bool v_finite_discrete__strongly_2_homogeneous v_finite_discrete__connected)
private theorem v_cantor_set__totally_separated : TotallySeparatedSpace (ℕ → Bool) := by
  have tr_98 (X : Type) [TopologicalSpace X] : (TotallySeparatedSpace (ℕ → X)) ↔ (TotallySeparatedSpace X) := TopologyByExample.totallySeparatedSpace_pi_nat_iff
  exact (tr_98 Bool).mpr v_finite_discrete__totally_separated
private theorem v_cantor_set__connected_quasicomponents : TopologyByExample.ConnectedQuasicomponents (ℕ → Bool) := by
  have i_101 (X : Type) [TopologicalSpace X] : (TotallySeparatedSpace X) → TopologyByExample.ConnectedQuasicomponents X := by
    intro h1
    exact (TopologyByExample.ConnectedQuasicomponents.of_totallySeparated : TopologyByExample.ConnectedQuasicomponents X)
  exact (i_101 (ℕ → Bool) v_cantor_set__totally_separated)
private theorem v_cantor_set__connected : ¬(PreconnectedSpace (ℕ → Bool)) := by
  have tr_102 (X : Type) [TopologicalSpace X] : (PreconnectedSpace (ℕ → X)) ↔ (PreconnectedSpace X) := TopologyByExample.preconnectedSpace_pi_nat_iff
  exact fun hr ↦ v_finite_discrete__connected ((tr_102 Bool).mp hr)
private theorem v_cantor_set__contains_beta_nat : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) := by
  have i_103 (X : Type) [TopologicalSpace X] : (TopologyByExample.ContainsBetaNat X) → ¬(CompletelyNormalSpace X) := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal : ¬(CompletelyNormalSpace X))
  exact fun hj ↦ (i_103 (ℕ → Bool) hj) v_cantor_set__completely_normal
private theorem v_cantor_set__continuum_space : ¬(CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧ PreconnectedSpace (ℕ → Bool)) := by
  have i_104 (X : Type) [TopologicalSpace X] : (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) → PreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.PropertyCombinations.ContinuumSpace.toConnected h1 : PreconnectedSpace X)
  exact fun hj ↦ v_cantor_set__connected (i_104 (ℕ → Bool) hj)
private theorem v_finite_discrete__contractible : ¬(ContractibleSpace Bool) := by
  have i_106 (X : Type) [TopologicalSpace X] : (ContractibleSpace X) → TopologyByExample.PathPreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.contractible_pathPreconnected : TopologyByExample.PathPreconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__path_connected (i_106 Bool hj)
private theorem v_cantor_set__contractible : ¬(ContractibleSpace (ℕ → Bool)) := by
  have tr_105 (X : Type) [TopologicalSpace X] : (ContractibleSpace (ℕ → X)) ↔ (ContractibleSpace X) := TopologyByExample.GapTransfers.contractibleSpace_power_iff
  exact fun hr ↦ v_finite_discrete__contractible ((tr_105 Bool).mp hr)
private theorem v_finite_discrete__alexandrov : AlexandrovDiscrete Bool := by
  have i_108 (X : Type) [TopologicalSpace X] : (Finite X) → AlexandrovDiscrete X := by
    intro h1
    exact (Finite.toAlexandrovDiscrete : AlexandrovDiscrete X)
  exact (i_108 Bool v_finite_discrete__finite)
private theorem v_finite_discrete__locally_compact : LocallyCompactSpace Bool := by
  have i_109 (X : Type) [TopologicalSpace X] : (AlexandrovDiscrete X) → LocallyCompactSpace X := by
    intro h1
    exact (inferInstance : LocallyCompactSpace X)
  exact (i_109 Bool v_finite_discrete__alexandrov)
private theorem v_finite_discrete__core_compact : TopologyByExample.CoreCompactSpace Bool := by
  have i_110 (X : Type) [TopologicalSpace X] : (LocallyCompactSpace X) → TopologyByExample.CoreCompactSpace X := by
    intro h1
    exact (TopologyByExample.coreCompactSpace_of_locallyCompactSpace : TopologyByExample.CoreCompactSpace X)
  exact (i_110 Bool v_finite_discrete__locally_compact)
private theorem v_cantor_set__core_compact : TopologyByExample.CoreCompactSpace (ℕ → Bool) := by
  have tr_107 (X : Type) [TopologicalSpace X] : ((TopologyByExample.CoreCompactSpace (ℕ → X)) → (TopologyByExample.CoreCompactSpace X)) ∧ ((TopologyByExample.CoreCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((TopologyByExample.CoreCompactSpace X) → (CompactSpace X) → (TopologyByExample.CoreCompactSpace (ℕ → X))) := ⟨fun h ↦ (TopologyByExample.coreCompactSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.coreCompactSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.coreCompactSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
  exact ((((tr_107 Bool)).2).2 v_finite_discrete__core_compact v_finite_discrete__compact)
private theorem v_finite_discrete__eberlein_compact : TopologyByExample.EberleinCompactSpace Bool := by
  have i_112 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (TopologicalSpace.MetrizableSpace X) → TopologyByExample.EberleinCompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.CompactHausdorff.compact_metrizable_eberleinCompact : TopologyByExample.EberleinCompactSpace X)
  exact (i_112 Bool v_finite_discrete__compact v_finite_discrete__metrizable)
private theorem v_finite_discrete__corson_compact : TopologyByExample.CorsonCompactSpace Bool := by
  have i_113 (X : Type) [TopologicalSpace X] : (TopologyByExample.EberleinCompactSpace X) → TopologyByExample.CorsonCompactSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact : TopologyByExample.CorsonCompactSpace X)
  exact (i_113 Bool v_finite_discrete__eberlein_compact)
private theorem v_cantor_set__corson_compact : TopologyByExample.CorsonCompactSpace (ℕ → Bool) := by
  have _ : TopologyByExample.CorsonCompactSpace Bool := v_finite_discrete__corson_compact
  have tr_111 (X : Type) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] : TopologyByExample.CorsonCompactSpace (ℕ → X) := TopologyByExample.CompactHausdorff.countablePower_corsonCompact
  exact tr_111 Bool
private theorem v_cantor_set__countable_network : TopologyByExample.CountableNetwork (ℕ → Bool) := by
  have i_114 (X : Type) [TopologicalSpace X] : (TopologyByExample.CountableKNetwork X) → TopologyByExample.CountableNetwork X := by
    intro h1
    exact (TopologyByExample.CountableKNetwork.network : TopologyByExample.CountableNetwork X)
  exact (i_114 (ℕ → Bool) v_cantor_set__countable_k_network)
private theorem v_cantor_set__cosmic : (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.CountableNetwork (ℕ → Bool) := by
  have i_115 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.CountableNetwork X) → (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X := by
    intro h1 h2
    exact (TopologyByExample.Networks.Cosmic.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)
  exact (i_115 (ℕ → Bool) v_cantor_set__regular_hausdorff v_cantor_set__countable_network)
private theorem v_cantor_set__countable_chain_condition : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have i_116 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
    intro h1
    exact (TopologyByExample.countableChainCondition_of_separableSpace : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  exact (i_116 (ℕ → Bool) v_cantor_set__separable)
private theorem v_cantor_set__countable_dense_homogeneous : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) := by
  have i_117 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologyByExample.StronglyLocallyHomogeneousSpace X) → TopologyByExample.CountableDenseHomogeneousSpace X := by
    intro h1 h2
    exact (TopologyByExample.HarvestedImplications.cdh_of_completelyMetrizable_stronglyLocallyHomogeneous : TopologyByExample.CountableDenseHomogeneousSpace X)
  exact (i_117 (ℕ → Bool) v_cantor_set__completely_metrizable v_cantor_set__strongly_locally_homogeneous)
private theorem v_cantor_set__embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem v_cantor_set__countable_dimensional : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) := by
  have i_118 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.CountableDimensionalSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.embeddableInRealLine_countableDimensional : TopologyByExample.CountableDimensionalSpace X)
  exact (i_118 (ℕ → Bool) v_cantor_set__embeddable_in_real_line)
private theorem v_cantor_set__countable_endomorphisms : ¬(TopologyByExample.CountableEndomorphisms (ℕ → Bool)) := by
  have i_119 (X : Type) [TopologicalSpace X] : (TopologyByExample.CountableEndomorphisms X) → Countable X := by
    intro h1
    exact (TopologyByExample.countable_of_countableEndomorphisms : Countable X)
  exact fun hj ↦ v_cantor_set__countable (i_119 (ℕ → Bool) hj)
private theorem v_cantor_set__lindelof : LindelofSpace (ℕ → Bool) := by
  have i_120 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → LindelofSpace X := by
    intro h1
    exact (inferInstance : LindelofSpace X)
  exact (i_120 (ℕ → Bool) v_cantor_set__second_countable)
private theorem v_cantor_set__countable_extent : ∀ s : Set (ℕ → Bool), ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  have i_121 (X : Type) [TopologicalSpace X] : (LindelofSpace X) → ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
    intro h1
    exact (TopologyByExample.countableExtent_of_lindelofSpace : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  exact (i_121 (ℕ → Bool) v_cantor_set__lindelof)
private theorem v_finite_discrete__bihomogeneous : TopologyByExample.BihomogeneousSpace Bool := by
  have i_123 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.BihomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous : TopologyByExample.BihomogeneousSpace X)
  exact (i_123 Bool v_finite_discrete__admits_topological_group_structure)
private theorem v_finite_discrete__homogeneous : TopologyByExample.HomogeneousSpace Bool := by
  have i_124 (X : Type) [TopologicalSpace X] : (TopologyByExample.BihomogeneousSpace X) → TopologyByExample.HomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.bihomogeneous_homogeneous : TopologyByExample.HomogeneousSpace X)
  exact (i_124 Bool v_finite_discrete__bihomogeneous)
private theorem v_cantor_set__homogeneous : TopologyByExample.HomogeneousSpace (ℕ → Bool) := by
  have _ : TopologyByExample.HomogeneousSpace Bool := v_finite_discrete__homogeneous
  have tr_122 (X : Type) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] : TopologyByExample.HomogeneousSpace (ℕ → X) := TopologyByExample.PolishSpaces.piNat_homogeneous
  exact tr_122 Bool
private theorem v_cantor_set__countable_homeomorphism_group : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool)) := by
  have i_125 (X : Type) [TopologicalSpace X] : (TopologyByExample.HomogeneousSpace X) → (TopologyByExample.CountableHomeomorphismGroup X) → Countable X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.homogeneous_countableHomeo_countable : Countable X)
  exact fun hj ↦ v_cantor_set__countable (i_125 (ℕ → Bool) v_cantor_set__homogeneous hj)
private theorem v_cantor_set__countable_pi_character : TopologyByExample.CountablePiCharacter (ℕ → Bool) := by
  have i_126 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.CountablePiCharacter X := by
    intro h1
    exact (TopologyByExample.CountablePiCharacter.of_first : TopologyByExample.CountablePiCharacter X)
  exact (i_126 (ℕ → Bool) v_cantor_set__first_countable)
private theorem v_cantor_set__countable_pi_weight : TopologyByExample.CountablePiWeight (ℕ → Bool) := by
  have i_127 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.CountablePiWeight X := by
    intro h1
    exact (TopologyByExample.CountablePiWeight.of_second : TopologyByExample.CountablePiWeight X)
  exact (i_127 (ℕ → Bool) v_cantor_set__second_countable)
private theorem v_finite_discrete__sequentially_compact : SeqCompactSpace Bool := by
  have i_129 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (TopologyByExample.ScatteredSpace X) → SeqCompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.OpenProblemTheorems.seqCompactSpace_of_compact_scattered : SeqCompactSpace X)
  exact (i_129 Bool v_finite_discrete__compact v_finite_discrete__scattered)
private theorem v_cantor_set__sequentially_compact : SeqCompactSpace (ℕ → Bool) := by
  have tr_128 (X : Type) [TopologicalSpace X] : (SeqCompactSpace (ℕ → X)) ↔ (SeqCompactSpace X) := TopologyByExample.seqCompactSpace_pi_nat_iff
  exact (tr_128 Bool).mpr v_finite_discrete__sequentially_compact
private theorem v_cantor_set__torsion_homeomorphism_group : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
private theorem v_cantor_set__finite_homeomorphism_group : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool)) := by
  have i_130 (X : Type) [TopologicalSpace X] : (TopologyByExample.FiniteHomeomorphismGroup X) → TopologyByExample.TorsionHomeomorphismGroup X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.finiteHomeomorphismGroup_torsionHomeomorphismGroup : TopologyByExample.TorsionHomeomorphismGroup X)
  exact fun hj ↦ v_cantor_set__torsion_homeomorphism_group (i_130 (ℕ → Bool) hj)
private theorem v_cantor_set__countable_sets_closed : ¬(TopologyByExample.CountableSetsClosed (ℕ → Bool)) := by
  have i_131 (X : Type) [TopologicalSpace X] : (TopologyByExample.CountableSetsClosed X) → (SeqCompactSpace X) → TopologyByExample.FiniteHomeomorphismGroup X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T562 _ _ inferInstance hn inferInstance) : TopologyByExample.FiniteHomeomorphismGroup X)
  exact fun hj ↦ v_cantor_set__finite_homeomorphism_group (i_131 (ℕ → Bool) hj v_cantor_set__sequentially_compact)
private theorem v_cantor_set__hereditarily_lindelof : HereditarilyLindelofSpace (ℕ → Bool) := by
  have i_132 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → HereditarilyLindelofSpace X := by
    intro h1
    exact (inferInstance : HereditarilyLindelofSpace X)
  exact (i_132 (ℕ → Bool) v_cantor_set__second_countable)
private theorem v_cantor_set__countable_spread : TopologyByExample.CountableSpread (ℕ → Bool) := by
  have i_133 (X : Type) [TopologicalSpace X] : (HereditarilyLindelofSpace X) → TopologyByExample.CountableSpread X := by
    intro h1
    exact (TopologyByExample.countableSpread_of_hereditarilyLindelof : TopologyByExample.CountableSpread X)
  exact (i_133 (ℕ → Bool) v_cantor_set__hereditarily_lindelof)
private theorem v_cantor_set__hereditarily_separable : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) := by
  have i_134 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.HereditarilySeparableSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace X)
  exact (i_134 (ℕ → Bool) v_cantor_set__second_countable)
private theorem v_cantor_set__countable_tightness : TopologyByExample.CountablyTightSpace (ℕ → Bool) := by
  have i_135 (X : Type) [TopologicalSpace X] : (TopologyByExample.HereditarilySeparableSpace X) → TopologyByExample.CountablyTightSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight : TopologyByExample.CountablyTightSpace X)
  exact (i_135 (ℕ → Bool) v_cantor_set__hereditarily_separable)
private theorem v_cantor_set__countably_compact : CountablyCompactSpace (ℕ → Bool) := by
  have i_136 (X : Type) [TopologicalSpace X] : (CompactSpace X) → CountablyCompactSpace X := by
    intro h1
    exact (inferInstance : CountablyCompactSpace X)
  exact (i_136 (ℕ → Bool) v_cantor_set__compact)
private theorem v_cantor_set__countably_infinite : ¬(Cardinal.mk (ℕ → Bool) = Cardinal.aleph0) := by
  have i_137 (X : Type) [TopologicalSpace X] : (Cardinal.mk X = Cardinal.aleph0) → Countable X := by
    intro h1
    exact (TopologyByExample.countable_of_cardinalityAleph0 h1 : Countable X)
  exact fun hj ↦ v_cantor_set__countable (i_137 (ℕ → Bool) hj)
private theorem v_cantor_set__countably_metacompact : TopologyByExample.CountablyMetacompactSpace (ℕ → Bool) := by
  have i_138 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.CountablyMetacompactSpace X := by
    intro h1
    exact (by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.OrderTopology.countablyMetacompactSpace : TopologyByExample.CountablyMetacompactSpace X)
  exact (i_138 (ℕ → Bool) v_cantor_set__linearly_orderable)
private theorem v_cantor_set__perfectly_normal : PerfectlyNormalSpace (ℕ → Bool) := by
  have i_139 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → PerfectlyNormalSpace X := by
    intro h1
    exact (inferInstance : PerfectlyNormalSpace X)
  exact (i_139 (ℕ → Bool) v_cantor_set__metrizable)
private theorem v_cantor_set__cozero_complemented : TopologyByExample.CozeroComplementedSpace (ℕ → Bool) := by
  have i_140 (X : Type) [TopologicalSpace X] : (PerfectlyNormalSpace X) → TopologyByExample.CozeroComplementedSpace X := by
    intro h1
    exact (TopologyByExample.perfectlyNormal_cozeroComplemented : TopologyByExample.CozeroComplementedSpace X)
  exact (i_140 (ℕ → Bool) v_cantor_set__perfectly_normal)
private theorem v_finite_discrete__has_cofinite_topology : TopologyByExample.HasCofiniteTopology Bool := by
  have i_142 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → (Finite X) → TopologyByExample.HasCofiniteTopology X := by
    intro h1 h2
    exact (TopologyByExample.HasCofiniteTopology.of_finite_discrete : TopologyByExample.HasCofiniteTopology X)
  exact (i_142 Bool v_finite_discrete__discrete v_finite_discrete__finite)
private theorem v_finite_discrete__t1 : T1Space Bool := by
  have i_143 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasCofiniteTopology X) → T1Space X := by
    intro h1
    exact (TopologyByExample.HasCofiniteTopology.t1 : T1Space X)
  exact (i_143 Bool v_finite_discrete__has_cofinite_topology)
private theorem v_cantor_set__t1 : T1Space (ℕ → Bool) := by
  have tr_141 (X : Type) [TopologicalSpace X] : (T1Space (ℕ → X)) ↔ (T1Space X) := TopologyByExample.t1Space_pi_nat_iff
  exact (tr_141 Bool).mpr v_finite_discrete__t1
private theorem v_cantor_set__cut_point_space : ¬(TopologyByExample.CutPointSpace (ℕ → Bool)) := by
  have i_144 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T1Space X) → ¬(TopologyByExample.CutPointSpace X) := by
    intro h1 h2
    exact (TopologyByExample.ForbiddenTriples.not_cutPointSpace_of_compact_t1 : ¬(TopologyByExample.CutPointSpace X))
  exact (i_144 (ℕ → Bool) v_cantor_set__compact v_cantor_set__t1)
private theorem v_cantor_set__locally_connected : ¬(LocallyConnectedSpace (ℕ → Bool)) := by
  have tr_145 (X : Type) [TopologicalSpace X] : ((LocallyConnectedSpace (ℕ → X)) → (LocallyConnectedSpace X)) ∧ ((LocallyConnectedSpace (ℕ → X)) → (PreconnectedSpace X)) ∧ ((LocallyConnectedSpace X) → (PreconnectedSpace X) → (LocallyConnectedSpace (ℕ → X))) := ⟨fun h ↦ (TopologyByExample.locallyConnectedSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyConnectedSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyConnectedSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
  exact fun htarget ↦ v_finite_discrete__connected ((((tr_145 Bool)).2).1 htarget)
private theorem v_cantor_set__cw_complex : ¬(TopologyByExample.CWComplexSpace (ℕ → Bool)) := by
  have i_146 (X : Type) [TopologicalSpace X] : (TopologyByExample.CWComplexSpace X) → LocallyConnectedSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace X)
  exact fun hj ↦ v_cantor_set__locally_connected (i_146 (ℕ → Bool) hj)
private theorem v_finite_discrete__d_space : TopologyByExample.DSpace Bool := by
  have i_148 (X : Type) [TopologicalSpace X] : (T1Space X) → TopologyByExample.DSpace X := by
    intro h1
    exact (TopologyByExample.dSpace_of_t1Space : TopologyByExample.DSpace X)
  exact (i_148 Bool v_finite_discrete__t1)
private theorem v_cantor_set__d_space : TopologyByExample.DSpace (ℕ → Bool) := by
  have tr_147 (X : Type) [TopologicalSpace X] : (TopologyByExample.DSpace (ℕ → X)) ↔ (TopologyByExample.DSpace X) := TopologyByExample.dSpace_countablePower_iff
  exact (tr_147 Bool).mpr v_finite_discrete__d_space
private theorem v_cantor_set__density_at_most_c : TopologyByExample.Cardinals.density (ℕ → Bool) ≤ Cardinal.continuum := by
  have i_149 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → TopologyByExample.Cardinals.density X ≤ Cardinal.continuum := by
    intro h1
    exact (TopologyByExample.SmallDensity.of_separable : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum)
  exact (i_149 (ℕ → Bool) v_cantor_set__separable)
private theorem v_cantor_set__developable : TopologyByExample.Develop.Developable (ℕ → Bool) := by
  have i_150 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.Develop.Developable X := by
    intro h1
    exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable X)
  exact (i_150 (ℕ → Bool) v_cantor_set__metrizable)
private theorem v_cantor_set__dieudonne_complete : TopologyByExample.DieudonneCompleteSpace (ℕ → Bool) := by
  have i_151 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) → TopologyByExample.DieudonneCompleteSpace X := by
    intro h1
    exact (TopologyByExample.dieudonneComplete_of_completelyMetrizable : TopologyByExample.DieudonneCompleteSpace X)
  exact (i_151 (ℕ → Bool) v_cantor_set__completely_metrizable)
private theorem v_cantor_set__dim_at_most_one : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) := by
  have i_152 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.DimAtMostOneSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne : TopologyByExample.DimAtMostOneSpace X)
  exact (i_152 (ℕ → Bool) v_cantor_set__embeddable_in_real_line)
private theorem v_finite_discrete__biconnected : ¬(TopologyByExample.BiconnectedSpace Bool) := by
  have i_154 (X : Type) [TopologicalSpace X] : (TopologyByExample.BiconnectedSpace X) → PreconnectedSpace X := by
    intro h1
    exact (inferInstance : PreconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__connected (i_154 Bool hj)
private theorem v_finite_discrete__has_dispersion_point : ¬(TopologyByExample.HasDispersionPoint Bool) := by
  have i_155 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasDispersionPoint X) → TopologyByExample.BiconnectedSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.BiconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__biconnected (i_155 Bool hj)
private theorem v_cantor_set__has_dispersion_point : ¬(TopologyByExample.HasDispersionPoint (ℕ → Bool)) := by
  have tr_153 (X : Type) [TopologicalSpace X] : ((TopologyByExample.HasDispersionPoint (ℕ → X)) → (TopologyByExample.HasDispersionPoint X)) ∧ ((TopologyByExample.HasDispersionPoint (ℕ → X)) → (Subsingleton X)) ∧ ((TopologyByExample.HasDispersionPoint X) → (Subsingleton X) → (TopologyByExample.HasDispersionPoint (ℕ → X))) := ⟨fun h ↦ by obtain ⟨h1, h2⟩ := TopologyByExample.CorePowerTransfers.hasDispersionPoint_pi_nat_iff.1 h; exact TopologyByExample.HasDispersionPoint.of_subsingleton, fun h ↦ (TopologyByExample.CorePowerTransfers.hasDispersionPoint_pi_nat_iff.1 h).2, fun h1 h2 ↦ TopologyByExample.CorePowerTransfers.hasDispersionPoint_pi_nat_iff.2 ⟨let ⟨p, _⟩ := h1.exists_point; ⟨p⟩, h2⟩⟩
  exact fun htarget ↦ v_finite_discrete__has_dispersion_point (((tr_153 Bool)).1 htarget)
private theorem v_cantor_set__dispersion_free : ¬ TopologyByExample.HasDispersionPoint (ℕ → Bool) := by
  have i_156 (X : Type) [TopologicalSpace X] : (¬(TopologyByExample.HasDispersionPoint X)) → ¬ TopologyByExample.HasDispersionPoint X := by
    intro h1
    exact (‹¬ TopologyByExample.HasDispersionPoint X› : ¬ TopologyByExample.HasDispersionPoint X)
  exact (i_156 (ℕ → Bool) v_cantor_set__has_dispersion_point)
private theorem v_cantor_set__door : ¬(TopologyByExample.DoorSpace (ℕ → Bool)) := by
  have i_157 (X : Type) [TopologicalSpace X] : (TopologyByExample.DoorSpace X) → (T2Space X) → (¬(DiscreteTopology X)) → TopologyByExample.AlmostDiscreteSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.DoorSpace.almostDiscrete h3 : TopologyByExample.AlmostDiscreteSpace X)
  exact fun hj ↦ v_cantor_set__almost_discrete (i_157 (ℕ → Bool) hj v_cantor_set__t2 v_cantor_set__discrete)
private theorem v_cantor_set__dowker : ¬(TopologyByExample.DowkerSpace ((ℕ → Bool))) := by
  have i_158 (X : Type) [TopologicalSpace X] : (TopologyByExample.DowkerSpace (X)) → ¬(TopologyByExample.CountablyParacompactSpace X) := by
    intro h1
    exact (TopologyByExample.DowkerSpace.not_countablyParacompact h1 : ¬(TopologyByExample.CountablyParacompactSpace X))
  exact fun hj ↦ (i_158 (ℕ → Bool) hj) v_cantor_set__countably_paracompact
private theorem v_finite_discrete__dyadic : TopologyByExample.DyadicSpace Bool := by
  have i_160 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (TopologicalSpace.MetrizableSpace X) → TopologyByExample.DyadicSpace X := by
    intro h1 h2
    exact (TopologyByExample.CompactHausdorff.compact_metrizable_dyadic : TopologyByExample.DyadicSpace X)
  exact (i_160 Bool v_finite_discrete__compact v_finite_discrete__metrizable)
private theorem v_cantor_set__dyadic : TopologyByExample.DyadicSpace (ℕ → Bool) := by
  have _ : TopologyByExample.DyadicSpace Bool := v_finite_discrete__dyadic
  have tr_159 (X : Type) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] : TopologyByExample.DyadicSpace (ℕ → X) := TopologyByExample.CompactHausdorff.countablePower_dyadic
  exact tr_159 Bool
private theorem v_cantor_set__eberlein_compact : TopologyByExample.EberleinCompactSpace (ℕ → Bool) := by
  have _ : TopologyByExample.EberleinCompactSpace Bool := v_finite_discrete__eberlein_compact
  have tr_161 (X : Type) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] : TopologyByExample.EberleinCompactSpace (ℕ → X) := TopologyByExample.CompactHausdorff.countablePower_eberleinCompact
  exact tr_161 Bool
private theorem v_cantor_set__embeddable_in_euclidean_space : TopologyByExample.EuclideanEmbeddable (ℕ → Bool) := by
  have i_162 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.EuclideanEmbeddable X := by
    intro h1
    exact (TopologyByExample.EuclideanEmbeddable.of_real_line : TopologyByExample.EuclideanEmbeddable X)
  exact (i_162 (ℕ → Bool) v_cantor_set__embeddable_in_real_line)
private theorem v_cantor_set__embedded_arc_connected : ¬(TopologyByExample.EmbeddedArcs.Connected (ℕ → Bool)) := by
  have i_163 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddedArcs.Connected X) → TopologyByExample.ArcConnectedSpace X := by
    intro h1
    exact (TopologyByExample.EmbeddedArcs.arc : TopologyByExample.ArcConnectedSpace X)
  exact fun hj ↦ v_cantor_set__arc_connected (i_163 (ℕ → Bool) hj)
private theorem v_cantor_set__embeds_in_w_group : TopologyByExample.EmbedsInWGroup (ℕ → Bool) := by
  have i_164 (X : Type) [TopologicalSpace X] : (TopologyByExample.CorsonCompactSpace X) → TopologyByExample.EmbedsInWGroup X := by
    intro h1
    exact (TopologyByExample.PointGames.corson_group : TopologyByExample.EmbedsInWGroup X)
  exact (i_164 (ℕ → Bool) v_cantor_set__corson_compact)
private theorem v_cantor_set__euler_characteristic_zero : ¬(TopologyByExample.EulerCharacteristicZeroSpace (ℕ → Bool)) := by
  have tr_165 (X : Type) [TopologicalSpace X] : ((TopologyByExample.FinitelyGeneratedHomologySpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((TopologyByExample.EulerCharacteristicZeroSpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) := ⟨TopologyByExample.CWComplexes.piNat_fgHomology_path, TopologyByExample.CWComplexes.piNat_euler_path⟩
  exact fun htarget ↦ v_finite_discrete__path_connected (((tr_165 Bool)).2 htarget)
private theorem v_finite_discrete__hyperconnected : ¬(PreirreducibleSpace Bool) := by
  have i_167 (X : Type) [TopologicalSpace X] : (PreirreducibleSpace X) → TopologyByExample.StronglyConnectedSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.StronglyConnectedSpace X)
  exact fun hj ↦ v_finite_discrete__strongly_connected (i_167 Bool hj)
private theorem v_cantor_set__extremally_disconnected : ¬(ExtremallyDisconnected (ℕ → Bool)) := by
  have tr_166 (X : Type) [TopologicalSpace X] : ((ExtremallyDisconnected (ℕ → X)) → (PreirreducibleSpace X)) ∧ ((PreirreducibleSpace X) → (ExtremallyDisconnected (ℕ → X))) := ⟨TopologyByExample.extremallyDisconnected_countablePower_iff.mp, TopologyByExample.extremallyDisconnected_countablePower_iff.mpr⟩
  exact fun htarget ↦ v_finite_discrete__hyperconnected (((tr_166 Bool)).1 htarget)
private theorem v_cantor_set__finite_cantor_bendixson_rank : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace (ℕ → Bool)) := by
  have i_168 (X : Type) [TopologicalSpace X] : (TopologyByExample.FiniteCantorBendixsonRankSpace X) → TopologyByExample.ScatteredSpace X := by
    intro h1
    exact (TopologyByExample.scatteredSpace_of_finiteCantorBendixsonRankSpace : TopologyByExample.ScatteredSpace X)
  exact fun hj ↦ v_cantor_set__scattered (i_168 (ℕ → Bool) hj)
private theorem v_cantor_set__finite_dimensional : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) := by
  have i_169 (X : Type) [TopologicalSpace X] : (TopologyByExample.DimAtMostOneSpace X) → TopologyByExample.FiniteDimensionalSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional : TopologyByExample.FiniteDimensionalSpace X)
  exact (i_169 (ℕ → Bool) v_cantor_set__dim_at_most_one)
private theorem v_finite_discrete__ultraparacompact : TopologyByExample.UltraparacompactSpace Bool := by
  have i_171 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.UltraparacompactSpace X := by
    intro h1
    exact (TopologyByExample.SmallPropertySets.ultraparacompactSpace_of_discreteTopology : TopologyByExample.UltraparacompactSpace X)
  exact (i_171 Bool v_finite_discrete__discrete)
private theorem v_finite_discrete__totally_disconnected : TotallyDisconnectedSpace Bool := by
  have i_172 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologyByExample.UltraparacompactSpace X) → TotallyDisconnectedSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T503 _ _ inferInstance hn inferInstance) : TotallyDisconnectedSpace X)
  exact (i_172 Bool v_finite_discrete__completely_metrizable v_finite_discrete__ultraparacompact)
private theorem v_finite_discrete__totally_path_disconnected : TopologyByExample.TotallyPathDisconnectedSpace Bool := by
  have i_173 (X : Type) [TopologicalSpace X] : (TotallyDisconnectedSpace X) → TopologyByExample.TotallyPathDisconnectedSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.TotallyPathDisconnectedSpace X)
  exact (i_173 Bool v_finite_discrete__totally_disconnected)
private theorem v_cantor_set__totally_path_disconnected : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) := by
  have tr_170 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → X)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) := TopologyByExample.totallyPathDisconnectedSpace_pi_nat_iff
  exact (tr_170 Bool).mpr v_finite_discrete__totally_path_disconnected
private theorem v_cantor_set__finite_fundamental_group : TopologyByExample.FiniteFundamentalGroupSpace (ℕ → Bool) := by
  have i_174 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → TopologyByExample.FiniteFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace : TopologyByExample.FiniteFundamentalGroupSpace X)
  exact (i_174 (ℕ → Bool) v_cantor_set__totally_path_disconnected)
private theorem v_cantor_set__finitely_generated_fundamental_group : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (ℕ → Bool) := by
  have i_175 (X : Type) [TopologicalSpace X] : (TopologyByExample.FiniteFundamentalGroupSpace X) → TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.finiteFundamentalGroup_finitelyGeneratedFundamentalGroup : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X)
  exact (i_175 (ℕ → Bool) v_cantor_set__finite_fundamental_group)
private theorem v_cantor_set__finitely_generated_homology : ¬(TopologyByExample.FinitelyGeneratedHomologySpace (ℕ → Bool)) := by
  have tr_176 (X : Type) [TopologicalSpace X] : ((TopologyByExample.FinitelyGeneratedHomologySpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((TopologyByExample.EulerCharacteristicZeroSpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) := ⟨TopologyByExample.CWComplexes.piNat_fgHomology_path, TopologyByExample.CWComplexes.piNat_euler_path⟩
  exact fun htarget ↦ v_finite_discrete__path_connected (((tr_176 Bool)).1 htarget)
private theorem v_finite_discrete__indiscrete : ¬(IndiscreteTopology Bool) := by
  have i_178 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → (IndiscreteTopology X) → Subsingleton X := by
    intro h1 h2
    exact (subsingleton_iff_discrete_and_indiscrete.2 ⟨inferInstance, inferInstance⟩ : Subsingleton X)
  exact fun hj ↦ v_finite_discrete__subsingleton (i_178 Bool v_finite_discrete__discrete hj)
private theorem v_cantor_set__noetherian : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) := by
  have tr_177 (X : Type) [TopologicalSpace X] : ((IndiscreteTopology X) → (IndiscreteTopology (ℕ → X))) ∧ ((TopologyByExample.PSpace (ℕ → X)) → (IndiscreteTopology X)) ∧ ((TopologicalSpace.NoetherianSpace (ℕ → X)) → (IndiscreteTopology X)) := ⟨TopologyByExample.indiscrete_countablePower, TopologyByExample.indiscrete_of_pSpace_countablePower, TopologyByExample.indiscrete_of_noetherian_countablePower⟩
  exact fun htarget ↦ v_finite_discrete__indiscrete ((((tr_177 Bool)).2).2 htarget)
private theorem v_cantor_set__finitely_many_open_sets : ¬(Finite (TopologicalSpace.Opens (ℕ → Bool))) := by
  have i_179 (X : Type) [TopologicalSpace X] : (Finite (TopologicalSpace.Opens X)) → TopologicalSpace.NoetherianSpace X := by
    intro h1
    exact (TopologyByExample.FiniteOpens.noetherian h1 : TopologicalSpace.NoetherianSpace X)
  exact fun hj ↦ v_cantor_set__noetherian (i_179 (ℕ → Bool) hj)
private theorem v_cantor_set__finitely_many_orbits : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool) := by
  have i_180 (X : Type) [TopologicalSpace X] : (TopologyByExample.HomogeneousSpace X) → TopologyByExample.FinitelyManyOrbitsSpace X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.homogeneous_finitelyManyOrbits : TopologyByExample.FinitelyManyOrbitsSpace X)
  exact (i_180 (ℕ → Bool) v_cantor_set__homogeneous)
private theorem v_finite_discrete__fixed_point_property : ¬(TopologyByExample.FixedPointProperty Bool) := by
  have i_182 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → (TopologyByExample.FixedPointProperty X) → Subsingleton X := by
    intro h1 h2
    exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_fixedPointProperty_subsingleton : Subsingleton X)
  exact fun hj ↦ v_finite_discrete__subsingleton (i_182 Bool v_finite_discrete__admits_topological_group_structure hj)
private theorem v_cantor_set__fixed_point_property : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) := by
  have tr_181 (X : Type) [TopologicalSpace X] : ((CompactSpace X) ∨ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → X))) ∧ ((TopologyByExample.FixedPointProperty (ℕ → X)) → (TopologyByExample.FixedPointProperty X)) := ⟨(Classical.em (CompactSpace X)).imp id fun h ↦ TopologyByExample.PolishSpaces.piNat_nowhereLocallyCompact h, fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.piNat_not_fixedPointProperty hX h⟩
  exact fun htarget ↦ v_finite_discrete__fixed_point_property (((tr_181 Bool)).2 htarget)
private theorem v_cantor_set__frechet_urysohn : FrechetUrysohnSpace (ℕ → Bool) := by
  have i_183 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → FrechetUrysohnSpace X := by
    intro h1
    exact (inferInstance : FrechetUrysohnSpace X)
  exact (i_183 (ℕ → Bool) v_cantor_set__first_countable)
private theorem v_cantor_set__normal : NormalSpace (ℕ → Bool) := by
  have i_184 (X : Type) [TopologicalSpace X] : (CompletelyNormalSpace X) → NormalSpace X := by
    intro h1
    exact (inferInstance : NormalSpace X)
  exact (i_184 (ℕ → Bool) v_cantor_set__completely_normal)
private theorem v_cantor_set__paracompact : ParacompactSpace (ℕ → Bool) := by
  have i_185 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → ParacompactSpace X := by
    intro h1
    exact (TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace : ParacompactSpace X)
  exact (i_185 (ℕ → Bool) v_cantor_set__metrizable)
private theorem v_cantor_set__fully_t4 : TopologyByExample.FullyT4Space (ℕ → Bool) := by
  have i_186 (X : Type) [TopologicalSpace X] : (NormalSpace X) → (ParacompactSpace X) → TopologyByExample.FullyT4Space X := by
    intro h1 h2
    exact (TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace : TopologyByExample.FullyT4Space X)
  exact (i_186 (ℕ → Bool) v_cantor_set__normal v_cantor_set__paracompact)
private theorem v_cantor_set__fully_normal : TopologyByExample.FullyT4Space (ℕ → Bool) ∧ T1Space (ℕ → Bool) := by
  have i_187 (X : Type) [TopologicalSpace X] : (TopologyByExample.FullyT4Space X) → (T1Space X) → TopologyByExample.FullyT4Space X ∧ T1Space X := by
    intro h1 h2
    exact (TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space : TopologyByExample.FullyT4Space X ∧ T1Space X)
  exact (i_187 (ℕ → Bool) v_cantor_set__fully_t4 v_cantor_set__t1)
private theorem v_finite_discrete__functionally_hausdorff : TopologyByExample.FunctionallyHausdorffSpace Bool := by
  have i_189 (X : Type) [TopologicalSpace X] : (TotallySeparatedSpace X) → TopologyByExample.FunctionallyHausdorffSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.FunctionallyHausdorffSpace X)
  exact (i_189 Bool v_finite_discrete__totally_separated)
private theorem v_cantor_set__functionally_hausdorff : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) := by
  have tr_188 (X : Type) [TopologicalSpace X] : (TopologyByExample.FunctionallyHausdorffSpace (ℕ → X)) ↔ (TopologyByExample.FunctionallyHausdorffSpace X) := TopologyByExample.functionallyHausdorffSpace_pi_nat_iff
  exact (tr_188 Bool).mpr v_finite_discrete__functionally_hausdorff
private theorem v_finite_discrete__submetrizable : TopologyByExample.SubmetrizableSpace Bool := by
  have i_191 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.SubmetrizableSpace X := by
    intro h1
    exact (TopologyByExample.SubmetrizableSpace.of_metrizableSpace : TopologyByExample.SubmetrizableSpace X)
  exact (i_191 Bool v_finite_discrete__metrizable)
private theorem v_cantor_set__submetrizable : TopologyByExample.SubmetrizableSpace (ℕ → Bool) := by
  have tr_190 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace (ℕ → X)) ↔ (TopologyByExample.SubmetrizableSpace X) := TopologyByExample.Factors.Power.submetrizable_iff
  exact (tr_190 Bool).mpr v_finite_discrete__submetrizable
private theorem v_cantor_set__gdelta_diagonal : IsGδ (Set.diagonal (ℕ → Bool)) := by
  have i_192 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace X) → IsGδ (Set.diagonal X) := by
    intro h1
    exact (TopologyByExample.gdeltaDiagonal_of_submetrizable : IsGδ (Set.diagonal X))
  exact (i_192 (ℕ → Bool) v_cantor_set__submetrizable)
private theorem v_cantor_set__gdelta_points : ∀ x : (ℕ → Bool), IsGδ ({x} : Set (ℕ → Bool)) := by
  have i_193 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → (T1Space X) → ∀ x : X, IsGδ ({x} : Set X) := by
    intro h1 h2
    exact (TopologyByExample.gdeltaPoints_of_firstCountable : ∀ x : X, IsGδ ({x} : Set X))
  exact (i_193 (ℕ → Bool) v_cantor_set__first_countable v_cantor_set__t1)
private theorem v_cantor_set__gdelta_space : TopologyByExample.GDeltaSpace (ℕ → Bool) := by
  have i_194 (X : Type) [TopologicalSpace X] : (PerfectlyNormalSpace X) → TopologyByExample.GDeltaSpace X := by
    intro h1
    exact (TopologyByExample.GDeltaSpace.of_perfectlyNormal : TopologyByExample.GDeltaSpace X)
  exact (i_194 (ℕ → Bool) v_cantor_set__perfectly_normal)
private theorem v_cantor_set__go_space : TopologyByExample.GeneralizedOrderedSpace (ℕ → Bool) := by
  have i_195 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.GeneralizedOrderedSpace X := by
    intro h1
    exact (TopologyByExample.generalizedOrdered_of_orderable h1 : TopologyByExample.GeneralizedOrderedSpace X)
  exact (i_195 (ℕ → Bool) v_cantor_set__linearly_orderable)
private theorem v_cantor_set__h_space : TopologyByExample.AdmitsHSpaceStructure (ℕ → Bool) := by
  have i_196 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.AdmitsHSpaceStructure X := by
    intro h1
    exact (TopologyByExample.CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure : TopologyByExample.AdmitsHSpaceStructure X)
  exact (i_196 (ℕ → Bool) v_cantor_set__admits_topological_group_structure)
private theorem v_finite_discrete__door : TopologyByExample.DoorSpace Bool := by
  have i_198 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.DoorSpace X := by
    intro h1
    exact (TopologyByExample.DoorSpace.of_discrete : TopologyByExample.DoorSpace X)
  exact (i_198 Bool v_finite_discrete__discrete)
private theorem c_finite_discrete__nonempty : Nonempty Bool := by
  have fv_199 (X : Type) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] : Nonempty X := by
    exact inferInstance
  have hc_1 : Finite Bool := inferInstance
  have hc_2 : Nontrivial Bool := inferInstance
  exact fv_199 (X := Bool)
private theorem v_finite_discrete__has_closed_point : TopologyByExample.HasClosedPoint Bool := by
  have i_200 (X : Type) [TopologicalSpace X] : (TopologyByExample.DoorSpace X) → (Nonempty X) → TopologyByExample.HasClosedPoint X := by
    intro h1 c1
    exact (TopologyByExample.DoorSpace.hasClosedPoint : TopologyByExample.HasClosedPoint X)
  exact (i_200 Bool v_finite_discrete__door c_finite_discrete__nonempty)
private theorem v_cantor_set__has_closed_point : TopologyByExample.HasClosedPoint (ℕ → Bool) := by
  have tr_197 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasClosedPoint (ℕ → X)) ↔ (TopologyByExample.HasClosedPoint X) := TopologyByExample.GapTransfers.hasClosedPoint_power_iff
  exact (tr_197 Bool).mpr v_finite_discrete__has_closed_point
private theorem v_cantor_set__has_cofinite_topology : ¬(TopologyByExample.HasCofiniteTopology (ℕ → Bool)) := by
  have i_201 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasCofiniteTopology X) → TopologicalSpace.NoetherianSpace X := by
    intro h1
    exact (TopologyByExample.HasCofiniteTopology.noetherian : TopologicalSpace.NoetherianSpace X)
  exact fun hj ↦ v_cantor_set__noetherian (i_201 (ℕ → Bool) hj)
private theorem v_cantor_set__has_countable_dispersion_set : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) := by
  have i_202 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.HasCountableDispersionSet X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet : TopologyByExample.HasCountableDispersionSet X)
  exact (i_202 (ℕ → Bool) v_cantor_set__embeddable_in_real_line)
private theorem v_cantor_set__has_cut_point : ¬(TopologyByExample.HasCutPoint (ℕ → Bool)) := by
  have i_203 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasCutPoint X) → PreconnectedSpace X := by
    intro h1
    exact (inferInstance : PreconnectedSpace X)
  exact fun hj ↦ v_cantor_set__connected (i_203 (ℕ → Bool) hj)
private theorem v_cantor_set__ultraconnected : ¬(TopologyByExample.UltraconnectedSpace (ℕ → Bool)) := by
  have tr_204 (X : Type) [TopologicalSpace X] : (TopologyByExample.UltraconnectedSpace (ℕ → X)) ↔ (TopologyByExample.UltraconnectedSpace X) := TopologyByExample.ultraconnectedSpace_pi_nat_iff
  exact fun hr ↦ v_finite_discrete__ultraconnected ((tr_204 Bool).mp hr)
private theorem v_cantor_set__has_focal_point : ¬(TopologyByExample.HasFocalPoint (ℕ → Bool)) := by
  have i_205 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasFocalPoint X) → TopologyByExample.UltraconnectedSpace X := by
    intro h1
    exact (TopologyByExample.HasFocalPoint.ultraconnected : TopologyByExample.UltraconnectedSpace X)
  exact fun hj ↦ v_cantor_set__ultraconnected (i_205 (ℕ → Bool) hj)
private theorem v_cantor_set__has_generic_point : ¬(TopologyByExample.HasGenericPoint (ℕ → Bool)) := by
  have i_206 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasGenericPoint X) → LocallyPathConnectedSpace X := by
    intro h1
    exact (TopologyByExample.HasGenericPoint.locally_path_connected : LocallyPathConnectedSpace X)
  exact fun hj ↦ v_cantor_set__locally_path_connected (i_206 (ℕ → Bool) hj)
private theorem v_cantor_set__has_nontrivial_convergent_sequence : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) := by
  have i_207 (X : Type) [TopologicalSpace X] : (SeqCompactSpace X) → (¬(Finite X)) → TopologyByExample.HasNontrivialConvergentSequence X := by
    intro h1 h2
    exact (TopologyByExample.CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence h2 : TopologyByExample.HasNontrivialConvergentSequence X)
  exact (i_207 (ℕ → Bool) v_cantor_set__sequentially_compact v_cantor_set__finite)
private theorem v_cantor_set__weakly_locally_compact : WeaklyLocallyCompactSpace (ℕ → Bool) := by
  have tr_208 (X : Type) [TopologicalSpace X] : ((WeaklyLocallyCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (WeaklyLocallyCompactSpace (ℕ → X))) := ⟨TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff.1, TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff.2⟩
  exact (((tr_208 Bool)).2 v_finite_discrete__compact)
private theorem v_cantor_set__hemicompact : TopologyByExample.CompactTests.Hemicompact (ℕ → Bool) := by
  have i_209 (X : Type) [TopologicalSpace X] : (WeaklyLocallyCompactSpace X) → (SigmaCompactSpace X) → TopologyByExample.CompactTests.Hemicompact X := by
    intro h1 h2
    exact (TopologyByExample.CompactTests.weak_sigma_hemi : TopologyByExample.CompactTests.Hemicompact X)
  exact (i_209 (ℕ → Bool) v_cantor_set__weakly_locally_compact v_cantor_set__sigma_compact)
private theorem v_finite_discrete__hereditarily_connected : ¬(TopologyByExample.HereditarilyConnectedSpace Bool) := by
  have i_211 (X : Type) [TopologicalSpace X] : (TopologyByExample.HereditarilyConnectedSpace X) → PreirreducibleSpace X := by
    intro h1
    exact (TopologyByExample.HereditarilyConnectedSpace.preirreducibleSpace : PreirreducibleSpace X)
  exact fun hj ↦ v_finite_discrete__hyperconnected (i_211 Bool hj)
private theorem v_cantor_set__hereditarily_connected : ¬(TopologyByExample.HereditarilyConnectedSpace (ℕ → Bool)) := by
  have tr_210 (X : Type) [TopologicalSpace X] : ((TopologyByExample.HereditarilyConnectedSpace (ℕ → X)) → (TopologyByExample.HereditarilyConnectedSpace X)) := fun h ↦ (let _ := h; TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_power)
  exact fun htarget ↦ v_finite_discrete__hereditarily_connected ((tr_210 Bool) htarget)
private theorem v_cantor_set__hereditarily_paracompact : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool) := by
  have i_212 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.HereditarilyParacompactSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.metrizable_hereditarilyParacompact : TopologyByExample.HereditarilyParacompactSpace X)
  exact (i_212 (ℕ → Bool) v_cantor_set__metrizable)
private theorem v_cantor_set__hereditarily_realcompact : TopologyByExample.HereditarilyRealcompactSpace (ℕ → Bool) := by
  have i_213 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace X) → (CompletelyRegularSpace X) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) → TopologyByExample.HereditarilyRealcompactSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.SatV3.hereditarilyRealcompactSpace_of_submetrizable h3 : TopologyByExample.HereditarilyRealcompactSpace X)
  exact (i_213 (ℕ → Bool) v_cantor_set__submetrizable v_cantor_set__completely_regular v_cantor_set__cardinality_at_most_2_to_c)
private theorem v_finite_discrete__homeomorphism_fixed_point_property : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) := by
  have i_215 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → (TopologyByExample.HomeomorphismFixedPointProperty X) → Subsingleton X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.discrete_hfpp_subsingleton : Subsingleton X)
  exact fun hj ↦ v_finite_discrete__subsingleton (i_215 Bool v_finite_discrete__discrete hj)
private theorem v_cantor_set__homeomorphism_fixed_point_property : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) := by
  have tr_214 (X : Type) [TopologicalSpace X] : ((TopologyByExample.HomeomorphismFixedPointProperty (ℕ → X)) → (TopologyByExample.HomeomorphismFixedPointProperty X)) := TopologyByExample.power_hfpp_reflects (ι := ℕ)
  exact fun htarget ↦ v_finite_discrete__homeomorphism_fixed_point_property ((tr_214 Bool) htarget)
private theorem v_cantor_set__hyperconnected : ¬(PreirreducibleSpace (ℕ → Bool)) := by
  have tr_216 (X : Type) [TopologicalSpace X] : (PreirreducibleSpace (ℕ → X)) ↔ (PreirreducibleSpace X) := TopologyByExample.preirreducibleSpace_pi_nat_iff
  exact fun hr ↦ v_finite_discrete__hyperconnected ((tr_216 Bool).mp hr)
private theorem v_cantor_set__indiscrete : ¬(IndiscreteTopology (ℕ → Bool)) := by
  have i_217 (X : Type) [TopologicalSpace X] : (IndiscreteTopology X) → PreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.IndiscreteTopology.preconnectedSpace : PreconnectedSpace X)
  exact fun hj ↦ v_cantor_set__connected (i_217 (ℕ → Bool) hj)
private theorem v_cantor_set__k_lindelof : TopologyByExample.CoverGames.CountableSubcover .compact (ℕ → Bool) := by
  have i_218 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.CoverGames.CountableSubcover .compact X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k4_1 _ _ inferInstance hn) : TopologyByExample.CoverGames.CountableSubcover .compact X)
  exact (i_218 (ℕ → Bool) v_cantor_set__second_countable)
private theorem v_cantor_set__k_menger : TopologyByExample.CoverGames.Wins .compact .fin .sequence (ℕ → Bool) := by
  have i_219 (X : Type) [TopologicalSpace X] : (CountablyCompactSpace X) → (TopologyByExample.DieudonneCompleteSpace X) → TopologyByExample.CoverGames.Wins .compact .fin .sequence X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T336 _ _ inferInstance inferInstance hn) : TopologyByExample.CoverGames.Wins .compact .fin .sequence X)
  exact (i_219 (ℕ → Bool) v_cantor_set__countably_compact v_cantor_set__dieudonne_complete)
private theorem v_cantor_set__k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff (ℕ → Bool) := by
  have i_220 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.CompactTests.KOneHausdorff X := by
    intro h1
    exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff X)
  exact (i_220 (ℕ → Bool) v_cantor_set__t2)
private theorem v_cantor_set__k_omega_3_space : TopologyByExample.CompactTests.KOmega true (ℕ → Bool) := by
  have i_221 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOmega false X) → (TopologyByExample.CompactTests.KOneHausdorff X) → TopologyByExample.CompactTests.KOmega true X := by
    intro h1 h2
    exact (TopologyByExample.CompactTests.omega_strong h1 : TopologyByExample.CompactTests.KOmega true X)
  exact (i_221 (ℕ → Bool) v_cantor_set__k_omega_1_space v_cantor_set__k1_hausdorff)
private theorem v_cantor_set__markov_k_rothberger : TopologyByExample.CoverGames.Wins .compact .one .current (ℕ → Bool) := by
  have i_222 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.Hemicompact X) → TopologyByExample.CoverGames.Wins .compact .one .current X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k1_1 _ _ inferInstance hn) : TopologyByExample.CoverGames.Wins .compact .one .current X)
  exact (i_222 (ℕ → Bool) v_cantor_set__hemicompact)
private theorem v_cantor_set__strategically_k_rothberger : TopologyByExample.CoverGames.Wins .compact .one .history (ℕ → Bool) := by
  have i_223 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .one .current X) → TopologyByExample.CoverGames.Wins .compact .one .history X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .compact .one .history X)
  exact (i_223 (ℕ → Bool) v_cantor_set__markov_k_rothberger)
private theorem v_cantor_set__k_rothberger : TopologyByExample.CoverGames.Wins .compact .one .sequence (ℕ → Bool) := by
  have i_224 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .one .history X) → TopologyByExample.CoverGames.Wins .compact .one .sequence X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X)
  exact (i_224 (ℕ → Bool) v_cantor_set__strategically_k_rothberger)
private theorem v_cantor_set__k1_space : CompactlyCoherentSpace (ℕ → Bool) := by
  have i_225 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOmega false X) → CompactlyCoherentSpace X := by
    intro h1
    exact (TopologyByExample.CompactTests.omega_one h1 : CompactlyCoherentSpace X)
  exact (i_225 (ℕ → Bool) v_cantor_set__k_omega_1_space)
private theorem v_cantor_set__k2_hausdorff : TopologyByExample.CompactTests.KTwoHausdorff (ℕ → Bool) := by
  have i_226 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOneHausdorff X) → TopologyByExample.CompactTests.KTwoHausdorff X := by
    intro h1
    exact (TopologyByExample.CompactTests.k1h_k2h : TopologyByExample.CompactTests.KTwoHausdorff X)
  exact (i_226 (ℕ → Bool) v_cantor_set__k1_hausdorff)
private theorem v_cantor_set__k2_space : CompactlyGeneratedSpace (ℕ → Bool) := by
  have i_227 (X : Type) [TopologicalSpace X] : (WeaklyLocallyCompactSpace X) → (T2Space X) → CompactlyGeneratedSpace X := by
    intro h1 h2
    exact (TopologyByExample.compactlyGenerated_of_weaklyLocallyCompact_t2 : CompactlyGeneratedSpace X)
  exact (i_227 (ℕ → Bool) v_cantor_set__weakly_locally_compact v_cantor_set__t2)
private theorem v_cantor_set__k3_space : TopologyByExample.CompactTests.KThree (ℕ → Bool) := by
  have i_228 (X : Type) [TopologicalSpace X] : (FrechetUrysohnSpace X) → (TopologyByExample.KCSquare X) → TopologyByExample.CompactTests.KThree X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T368 _ _ inferInstance hn inferInstance) : TopologyByExample.CompactTests.KThree X)
  exact (i_228 (ℕ → Bool) v_cantor_set__frechet_urysohn v_cantor_set__kc_square)
private theorem v_cantor_set__kc_space : TopologyByExample.KCSpace (ℕ → Bool) := by
  have tr_229 (X : Type) [TopologicalSpace X] : ((TopologyByExample.KCSpace (ℕ → X)) → (TopologyByExample.KCSquare X)) ∧ ((TopologyByExample.KCSquare X) → (TopologyByExample.KCSpace (ℕ → X))) := ⟨TopologyByExample.CorePowerTransfers.kcSpace_pi_nat_iff_kcSquare.1, TopologyByExample.CorePowerTransfers.kcSpace_pi_nat_iff_kcSquare.2⟩
  exact (((tr_229 Bool)).2 v_finite_discrete__kc_square)
private theorem v_cantor_set__lc_one : ¬(TopologyByExample.LocalHomotopy.LCOne ((ℕ → Bool))) := by
  have i_230 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.LCOne (X)) → LocallyPathConnectedSpace X := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.local_of_one h1 : LocallyPathConnectedSpace X)
  exact fun hj ↦ v_cantor_set__locally_path_connected (i_230 (ℕ → Bool) hj)
private theorem v_cantor_set__lc : ¬(LocallyContractibleSpace ((ℕ → Bool))) := by
  have i_231 (X : Type) [TopologicalSpace X] : (LocallyContractibleSpace (X)) → LocallyPathConnectedSpace X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_2 _ _ h1 hn) : LocallyPathConnectedSpace X)
  exact fun hj ↦ v_cantor_set__locally_path_connected (i_231 (ℕ → Bool) hj)
private theorem v_cantor_set__limit_point_compact : ∀ s : Set (ℕ → Bool), s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have i_232 (X : Type) [TopologicalSpace X] : (CountablyCompactSpace X) → ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
    intro h1
    exact (TopologyByExample.limitPointCompact_of_countablyCompactSpace : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))
  exact (i_232 (ℕ → Bool) v_cantor_set__countably_compact)
private theorem v_cantor_set__locally_arc_connected : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) := by
  have i_233 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyArcConnectedSpace X) → LocallyPathConnectedSpace X := by
    intro h1
    exact (inferInstance : LocallyPathConnectedSpace X)
  exact fun hj ↦ v_cantor_set__locally_path_connected (i_233 (ℕ → Bool) hj)
private theorem v_cantor_set__locally_compact : LocallyCompactSpace (ℕ → Bool) := by
  have tr_234 (X : Type) [TopologicalSpace X] : ((LocallyCompactSpace (ℕ → X)) → (LocallyCompactSpace X)) ∧ ((LocallyCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((LocallyCompactSpace X) → (CompactSpace X) → (LocallyCompactSpace (ℕ → X))) := ⟨fun h ↦ (TopologyByExample.locallyCompactSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyCompactSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyCompactSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
  exact ((((tr_234 Bool)).2).2 v_finite_discrete__locally_compact v_finite_discrete__compact)
private theorem v_cantor_set__locally_contractible : ¬(TopologyByExample.LocalHomotopy.LocalContractible ((ℕ → Bool))) := by
  have i_235 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.LocalContractible (X)) → LocallyContractibleSpace (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.lc_of_local h1 : LocallyContractibleSpace (X))
  exact fun hj ↦ v_cantor_set__lc (i_235 (ℕ → Bool) hj)
private theorem v_cantor_set__locally_countable : ¬(TopologyByExample.LocallyCountableSpace (ℕ → Bool)) := by
  have i_236 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyCountableSpace X) → (LindelofSpace X) → Countable X := by
    intro h1 h2
    exact (TopologyByExample.LocallyCountableSpace.countable : Countable X)
  exact fun hj ↦ v_cantor_set__countable (i_236 (ℕ → Bool) hj v_cantor_set__lindelof)
private theorem v_cantor_set__locally_embedded_arc_connected : ¬(TopologyByExample.EmbeddedArcs.Local (ℕ → Bool)) := by
  have i_237 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddedArcs.Local X) → TopologyByExample.LocallyArcConnectedSpace X := by
    intro h1
    exact (TopologyByExample.EmbeddedArcs.local_arc : TopologyByExample.LocallyArcConnectedSpace X)
  exact fun hj ↦ v_cantor_set__locally_arc_connected (i_237 (ℕ → Bool) hj)
private theorem v_cantor_set__locally_euclidean_half_space : ¬(TopologyByExample.LocalModels.Variable true (ℕ → Bool)) := by
  have i_238 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Variable true X) → TopologyByExample.LocalHomotopy.LocalContractible (X) := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_1 _ _ h1 hn) : TopologyByExample.LocalHomotopy.LocalContractible (X))
  exact fun hj ↦ v_cantor_set__locally_contractible (i_238 (ℕ → Bool) hj)
private theorem v_cantor_set__locally_euclidean : ¬(TopologyByExample.LocalModels.Variable false (ℕ → Bool)) := by
  have i_239 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Variable false X) → TopologyByExample.LocalHomotopy.LocalContractible (X) := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_3 _ _ h1 hn) : TopologyByExample.LocalHomotopy.LocalContractible (X))
  exact fun hj ↦ v_cantor_set__locally_contractible (i_239 (ℕ → Bool) hj)
private theorem v_cantor_set__locally_finite : ¬(TopologyByExample.LocallyFiniteSpace (ℕ → Bool)) := by
  have i_240 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyFiniteSpace X) → AlexandrovDiscrete X := by
    intro h1
    exact (TopologyByExample.LocallyFiniteSpace.alexandrov : AlexandrovDiscrete X)
  exact fun hj ↦ v_cantor_set__alexandrov (i_240 (ℕ → Bool) hj)
private theorem v_cantor_set__totally_disconnected : TotallyDisconnectedSpace (ℕ → Bool) := by
  have tr_241 (X : Type) [TopologicalSpace X] : (TotallyDisconnectedSpace (ℕ → X)) ↔ (TotallyDisconnectedSpace X) := TopologyByExample.totallyDisconnectedSpace_pi_nat_iff
  exact (tr_241 Bool).mpr v_finite_discrete__totally_disconnected
private theorem v_cantor_set__topological_manifold_with_boundary : ¬(TopologyByExample.LocalModels.Manifold true (ℕ → Bool)) := by
  have i_242 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Manifold true X) → (TotallyDisconnectedSpace X) → DiscreteTopology X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.m1_2 _ _ h1 inferInstance hn) : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set__discrete (i_242 (ℕ → Bool) hj v_cantor_set__totally_disconnected)
private theorem v_cantor_set__locally_n_euclidean_half_space : ¬(TopologyByExample.LocalModels.Fixed true (ℕ → Bool)) := by
  have i_243 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed true X) → (T2Space X) → (SecondCountableTopology X) → TopologyByExample.LocalModels.Manifold true X := by
    intro h1 h2 h3
    exact (TopologyByExample.LocalModels.manifold h1 : TopologyByExample.LocalModels.Manifold true X)
  exact fun hj ↦ v_cantor_set__topological_manifold_with_boundary (i_243 (ℕ → Bool) hj v_cantor_set__t2 v_cantor_set__second_countable)
private theorem v_cantor_set__locally_half_line : ¬(TopologyByExample.LocalModels.Charts (ℕ → Bool) (Set.Ici (0 : ℝ))) := by
  have i_244 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) → TopologyByExample.LocalModels.Fixed true X := by
    intro h1
    exact (TopologyByExample.LocalModels.half_fixed h1 : TopologyByExample.LocalModels.Fixed true X)
  exact fun hj ↦ v_cantor_set__locally_n_euclidean_half_space (i_244 (ℕ → Bool) hj)
private theorem v_cantor_set__locally_hausdorff : TopologyByExample.LocallyHausdorffSpace (ℕ → Bool) := by
  have i_245 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.LocallyHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.LocallyHausdorffSpace.of_t2 : TopologyByExample.LocallyHausdorffSpace X)
  exact (i_245 (ℕ → Bool) v_cantor_set__t2)
private theorem v_cantor_set__locally_metrizable : TopologyByExample.LocallyMetrizableSpace (ℕ → Bool) := by
  have i_246 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.LocallyMetrizableSpace X := by
    intro h1
    exact (TopologyByExample.LocallyMetrizableSpace.of_metrizable : TopologyByExample.LocallyMetrizableSpace X)
  exact (i_246 (ℕ → Bool) v_cantor_set__metrizable)
private theorem v_cantor_set__ultrametrizable : TopologyByExample.UltrametrizableSpace (ℕ → Bool) := by
  have tr_247 (X : Type) [TopologicalSpace X] : ((DiscreteTopology X) → (TopologyByExample.UltrametrizableSpace (ℕ → X))) := fun h ↦ let _ := h; TopologyByExample.ultrametrizable_nat_power
  exact ((tr_247 Bool) v_finite_discrete__discrete)
private theorem v_cantor_set__scott : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) := by
  have tr_248 (X : Type) [TopologicalSpace X] : ((TopologyByExample.ScottTopologySpace (ℕ → X)) → (TopologyByExample.ScottTopologySpace X)) ∧ ((TopologyByExample.ScottTopologySpace (ℕ → X)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.ScottTopologySpace X) → (FirstCountableTopology X) → (TopologyByExample.CSpace X) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.ScottTopologySpace (ℕ → X))) := ⟨TopologyByExample.scott_of_countablePower, TopologyByExample.ultraconnected_of_scott_countablePower, TopologyByExample.scott_countablePower_of_firstCountable_cSpace⟩
  exact fun htarget ↦ v_finite_discrete__ultraconnected ((((tr_248 Bool)).2).1 htarget)
private theorem v_cantor_set__topological_manifold : ¬(TopologyByExample.LocalModels.Manifold false (ℕ → Bool)) := by
  have i_249 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Manifold false X) → (TopologyByExample.UltrametrizableSpace X) → TopologyByExample.ScottTopologySpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T452 _ _ hn h1 inferInstance) : TopologyByExample.ScottTopologySpace X)
  exact fun hj ↦ v_cantor_set__scott (i_249 (ℕ → Bool) hj v_cantor_set__ultrametrizable)
private theorem v_cantor_set__locally_n_euclidean : ¬(TopologyByExample.LocalModels.Fixed false (ℕ → Bool)) := by
  have i_250 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed false X) → (T2Space X) → (SecondCountableTopology X) → TopologyByExample.LocalModels.Manifold false X := by
    intro h1 h2 h3
    exact (TopologyByExample.LocalModels.manifold h1 : TopologyByExample.LocalModels.Manifold false X)
  exact fun hj ↦ v_cantor_set__topological_manifold (i_250 (ℕ → Bool) hj v_cantor_set__t2 v_cantor_set__second_countable)
private theorem v_cantor_set__locally_one_euclidean : ¬(TopologyByExample.LocalModels.Charts (ℕ → Bool) ℝ) := by
  have i_251 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Charts X ℝ) → LocallyConnectedSpace X := by
    intro h1
    exact (TopologyByExample.locallyConnectedSpace_of_charts h1 : LocallyConnectedSpace X)
  exact fun hj ↦ v_cantor_set__locally_connected (i_251 (ℕ → Bool) hj)
private theorem v_cantor_set__locally_orderable : TopologyByExample.LocallyOrderableSpace (ℕ → Bool) := by
  have i_252 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.LocallyOrderableSpace X := by
    intro h1
    exact (TopologyByExample.LocallyOrderableSpace.of_orderable h1 : TopologyByExample.LocallyOrderableSpace X)
  exact (i_252 (ℕ → Bool) v_cantor_set__linearly_orderable)
private theorem v_cantor_set__locally_pseudometrizable : TopologyByExample.LocallyPseudoMetrizableSpace (ℕ → Bool) := by
  have i_253 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyMetrizableSpace X) → TopologyByExample.LocallyPseudoMetrizableSpace X := by
    intro h1
    exact (TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable : TopologyByExample.LocallyPseudoMetrizableSpace X)
  exact (i_253 (ℕ → Bool) v_cantor_set__locally_metrizable)
private theorem v_cantor_set__locally_relatively_compact : TopologyByExample.LocallyRelativelyCompactSpace (ℕ → Bool) := by
  have i_254 (X : Type) [TopologicalSpace X] : (CompactSpace X) → TopologyByExample.LocallyRelativelyCompactSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.LocallyRelativelyCompactSpace X)
  exact (i_254 (ℕ → Bool) v_cantor_set__compact)
private theorem v_cantor_set__locally_simply_connected : ¬(TopologyByExample.LocalHomotopy.LocalSimple ((ℕ → Bool))) := by
  have i_255 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.LocalSimple (X)) → TopologyByExample.LocalHomotopy.LCOne (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.one_of_simple h1 : TopologyByExample.LocalHomotopy.LCOne (X))
  exact fun hj ↦ v_cantor_set__lc_one (i_255 (ℕ → Bool) hj)
private theorem v_cantor_set__markov_k_menger : TopologyByExample.CoverGames.Wins .compact .fin .current (ℕ → Bool) := by
  have i_256 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .one .current X) → TopologyByExample.CoverGames.Wins .compact .fin .current X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X)
  exact (i_256 (ℕ → Bool) v_cantor_set__markov_k_rothberger)
private theorem v_cantor_set__markov_rothberger : ¬(TopologyByExample.CoverGames.Wins .point .one .current (ℕ → Bool)) := by
  have i_257 (X : Type) [TopologicalSpace X] : (T1Space X) → (TopologyByExample.CoverGames.Wins .point .one .current X) → Countable X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k10_1 _ _ inferInstance h2 hn) : Countable X)
  exact fun hj ↦ v_cantor_set__countable (i_257 (ℕ → Bool) v_cantor_set__t1 hj)
private theorem v_cantor_set__omega_menger : TopologyByExample.CoverGames.Wins .omega .fin .sequence (ℕ → Bool) := by
  have i_258 (X : Type) [TopologicalSpace X] : (SigmaCompactSpace X) → TopologyByExample.CoverGames.Wins .omega .fin .sequence X := by
    intro h1
    exact (TopologyByExample.TargetSpaceClosures.omegaMenger_of_sigmaCompact : TopologyByExample.CoverGames.Wins .omega .fin .sequence X)
  exact (i_258 (ℕ → Bool) v_cantor_set__sigma_compact)
private theorem v_cantor_set__menger : TopologyByExample.CoverGames.Wins .point .fin .sequence (ℕ → Bool) := by
  have i_259 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) → TopologyByExample.CoverGames.Wins .point .fin .sequence X := by
    intro h1
    exact (TopologyByExample.TargetSpaceClosures.menger_of_omegaMenger h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X)
  exact (i_259 (ℕ → Bool) v_cantor_set__omega_menger)
private theorem v_cantor_set__metacompact : TopologyByExample.MetacompactSpace (ℕ → Bool) := by
  have i_260 (X : Type) [TopologicalSpace X] : (SigmaCompactSpace X) → (T2Space X) → TopologyByExample.MetacompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.metacompactSpace_of_sigmaCompactSpace_of_t2Space : TopologyByExample.MetacompactSpace X)
  exact (i_260 (ℕ → Bool) v_cantor_set__sigma_compact v_cantor_set__t2)
private theorem v_cantor_set__meta_lindelof : TopologyByExample.MetaLindelofSpace (ℕ → Bool) := by
  have i_261 (X : Type) [TopologicalSpace X] : (TopologyByExample.MetacompactSpace X) → TopologyByExample.MetaLindelofSpace X := by
    intro h1
    exact (TopologyByExample.meta_of_metacompact : TopologyByExample.MetaLindelofSpace X)
  exact (i_261 (ℕ → Bool) v_cantor_set__metacompact)
private theorem v_cantor_set__moore_space : TopologyByExample.Develop.Moore (ℕ → Bool) := by
  have i_262 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.Develop.Developable X) → TopologyByExample.Develop.Moore X := by
    intro h1 h2
    exact (TopologyByExample.Develop.moore h1 : TopologyByExample.Develop.Moore X)
  exact (i_262 (ℕ → Bool) v_cantor_set__regular_hausdorff v_cantor_set__developable)
private theorem v_cantor_set__subsingleton : ¬(Subsingleton (ℕ → Bool)) := by
  have i_263 (X : Type) [TopologicalSpace X] : (Subsingleton X) → TopologyByExample.TorsionHomeomorphismGroup X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.subsingleton_torsionHomeomorphismGroup : TopologyByExample.TorsionHomeomorphismGroup X)
  exact fun hj ↦ v_cantor_set__torsion_homeomorphism_group (i_263 (ℕ → Bool) hj)
private theorem v_cantor_set__nondegenerate : Nontrivial (ℕ → Bool) := by
  have i_264 (X : Type) [TopologicalSpace X] : (¬(Subsingleton X)) → Nontrivial X := by
    intro h1
    exact (not_subsingleton_iff_nontrivial.1 ‹¬ Subsingleton X› : Nontrivial X)
  exact (i_264 (ℕ → Bool) v_cantor_set__subsingleton)
private theorem v_cantor_set__normal_hausdorff : NormalSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) := by
  have i_265 (X : Type) [TopologicalSpace X] : (NormalSpace X) → (T2Space X) → NormalSpace X ∧ T2Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.NormalHausdorff.intro : NormalSpace X ∧ T2Space X)
  exact (i_265 (ℕ → Bool) v_cantor_set__normal v_cantor_set__t2)
private theorem v_cantor_set__nowhere_locally_compact : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) := by
  have i_266 (X : Type) [TopologicalSpace X] : (WeaklyLocallyCompactSpace X) → (Nonempty X) → ¬(TopologyByExample.NowhereLocallyCompactSpace X) := by
    intro h1 c1
    exact (TopologyByExample.not_nowhere_of_weaklyLocallyCompact : ¬(TopologyByExample.NowhereLocallyCompactSpace X))
  exact (i_266 (ℕ → Bool) v_cantor_set__weakly_locally_compact c_cantor_set__nonempty)
private theorem v_finite_discrete__omega_bounded : ∀ s : Set Bool, s.Countable → IsCompact (closure s) := by
  have i_268 (X : Type) [TopologicalSpace X] : (CompactSpace X) → ∀ s : Set X, s.Countable → IsCompact (closure s) := by
    intro h1
    exact (fun _ _ ↦ isClosed_closure.isCompact : ∀ s : Set X, s.Countable → IsCompact (closure s))
  exact (i_268 Bool v_finite_discrete__compact)
private theorem v_cantor_set__omega_bounded : ∀ s : Set (ℕ → Bool), s.Countable → IsCompact (closure s) := by
  have tr_267 (X : Type) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Countable → IsCompact (closure s)) : ∀ s : Set (ℕ → X), s.Countable → IsCompact (closure s) := TopologyByExample.omegaBounded_pi_nat h1
  exact tr_267 Bool v_finite_discrete__omega_bounded
private theorem v_cantor_set__omega_lindelof : TopologyByExample.CoverGames.CountableSubcover .omega (ℕ → Bool) := by
  have i_269 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.CoverGames.CountableSubcover .omega X := by
    intro h1
    exact (TopologyByExample.TargetSpaceClosures.omegaLindelof_of_secondCountable : TopologyByExample.CoverGames.CountableSubcover .omega X)
  exact (i_269 (ℕ → Bool) v_cantor_set__second_countable)
private theorem v_cantor_set__rothberger : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence (ℕ → Bool)) := TopologyByExample.TargetSpaceClosures.not_rothberger_cantorSet
private theorem v_cantor_set__omega_rothberger : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence (ℕ → Bool)) := by
  have i_270 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .omega .one .sequence X) → TopologyByExample.CoverGames.Wins .point .one .sequence X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_4 _ _ h1 hn) : TopologyByExample.CoverGames.Wins .point .one .sequence X)
  exact fun hj ↦ v_cantor_set__rothberger (i_270 (ℕ → Bool) hj)
private theorem v_cantor_set__open_components : ¬(TopologyByExample.LocalHomotopy.OpenComponents ((ℕ → Bool))) := by
  have i_271 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.OpenComponents (X)) → (TotallyDisconnectedSpace X) → DiscreteTopology X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_2 _ _ h1 inferInstance hn) : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set__discrete (i_271 (ℕ → Bool) hj v_cantor_set__totally_disconnected)
private theorem v_cantor_set__open_orbits : TopologyByExample.OpenOrbitsSpace (ℕ → Bool) := by
  have i_272 (X : Type) [TopologicalSpace X] : (TopologyByExample.StronglyLocallyHomogeneousSpace X) → TopologyByExample.OpenOrbitsSpace X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.slh_openOrbits : TopologyByExample.OpenOrbitsSpace X)
  exact (i_272 (ℕ → Bool) v_cantor_set__strongly_locally_homogeneous)
private theorem v_cantor_set__open_path_components : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents ((ℕ → Bool))) := by
  have i_273 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) → DiscreteTopology X := by
    intro h1 h2
    exact (TopologyByExample.SatX2.discreteTopology_of_openPathComponents h2 : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set__discrete (i_273 (ℕ → Bool) v_cantor_set__totally_path_disconnected hj)
private theorem v_cantor_set__ordinal_space : ¬(TopologyByExample.OrdinalTopologySpace (ℕ → Bool)) := by
  have i_274 (X : Type) [TopologicalSpace X] : (TopologyByExample.OrdinalTopologySpace X) → TopologyByExample.ScatteredSpace X := by
    intro h1
    exact (TopologyByExample.scattered_of_ordinal : TopologyByExample.ScatteredSpace X)
  exact fun hj ↦ v_cantor_set__scattered (i_274 (ℕ → Bool) hj)
private theorem v_cantor_set__p_space : ¬(TopologyByExample.PSpace (ℕ → Bool)) := by
  have tr_275 (X : Type) [TopologicalSpace X] : ((IndiscreteTopology X) → (IndiscreteTopology (ℕ → X))) ∧ ((TopologyByExample.PSpace (ℕ → X)) → (IndiscreteTopology X)) ∧ ((TopologicalSpace.NoetherianSpace (ℕ → X)) → (IndiscreteTopology X)) := ⟨TopologyByExample.indiscrete_countablePower, TopologyByExample.indiscrete_of_pSpace_countablePower, TopologyByExample.indiscrete_of_noetherian_countablePower⟩
  exact fun htarget ↦ v_finite_discrete__indiscrete ((((tr_275 Bool)).2).1 htarget)
private theorem v_cantor_set__para_lindelof : TopologyByExample.ParaLindelofSpace (ℕ → Bool) := by
  have i_276 (X : Type) [TopologicalSpace X] : (LindelofSpace X) → TopologyByExample.ParaLindelofSpace X := by
    intro h1
    exact (TopologyByExample.para_of_lindelof : TopologyByExample.ParaLindelofSpace X)
  exact (i_276 (ℕ → Bool) v_cantor_set__lindelof)
private theorem v_cantor_set__partition_topology : ¬(TopologyByExample.PartitionTopologySpace (ℕ → Bool)) := by
  have i_277 (X : Type) [TopologicalSpace X] : (TopologyByExample.PartitionTopologySpace X) → AlexandrovDiscrete X := by
    intro h1
    exact (TopologyByExample.PartitionTopologySpace.alexandrov : AlexandrovDiscrete X)
  exact fun hj ↦ v_cantor_set__alexandrov (i_277 (ℕ → Bool) hj)
private theorem v_cantor_set__perfectly_normal_t1 : PerfectlyNormalSpace (ℕ → Bool) ∧ T1Space (ℕ → Bool) := by
  have i_278 (X : Type) [TopologicalSpace X] : (PerfectlyNormalSpace X) → (T1Space X) → PerfectlyNormalSpace X ∧ T1Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro : PerfectlyNormalSpace X ∧ T1Space X)
  exact (i_278 (ℕ → Bool) v_cantor_set__perfectly_normal v_cantor_set__t1)
private theorem v_cantor_set__polish : TopologicalSpace.SeparableSpace (ℕ → Bool) ∧ TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) := by
  have i_279 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → (TopologicalSpace.IsCompletelyMetrizableSpace X) → TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.Polish.intro : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)
  exact (i_279 (ℕ → Bool) v_cantor_set__separable v_cantor_set__completely_metrizable)
private theorem v_cantor_set__proximal : TopologyByExample.ProximalSpace (ℕ → Bool) := by
  have i_280 (X : Type) [TopologicalSpace X] : (TopologyByExample.CorsonCompactSpace X) → TopologyByExample.ProximalSpace X := by
    intro h1
    exact (TopologyByExample.PointGames.corson_proximal : TopologyByExample.ProximalSpace X)
  exact (i_280 (ℕ → Bool) v_cantor_set__corson_compact)
private theorem v_cantor_set__pseudocompact : TopologyByExample.PseudocompactSpace (ℕ → Bool) := by
  have i_281 (X : Type) [TopologicalSpace X] : (CountablyCompactSpace X) → TopologyByExample.PseudocompactSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.PseudocompactSpace X)
  exact (i_281 (ℕ → Bool) v_cantor_set__countably_compact)
private theorem v_cantor_set__pseudometrizable : TopologicalSpace.PseudoMetrizableSpace (ℕ → Bool) := by
  have i_282 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologicalSpace.PseudoMetrizableSpace X := by
    intro h1
    exact (inferInstance : TopologicalSpace.PseudoMetrizableSpace X)
  exact (i_282 (ℕ → Bool) v_cantor_set__metrizable)
private theorem v_cantor_set__pseudonormal : TopologyByExample.PseudonormalSpace (ℕ → Bool) := by
  have i_283 (X : Type) [TopologicalSpace X] : (NormalSpace X) → TopologyByExample.PseudonormalSpace X := by
    intro h1
    exact (TopologyByExample.PseudonormalSpace.of_normal : TopologyByExample.PseudonormalSpace X)
  exact (i_283 (ℕ → Bool) v_cantor_set__normal)
private theorem v_cantor_set__radial : TopologyByExample.RadialSpace (ℕ → Bool) := by
  have i_284 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.RadialSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.linearlyOrderable_radial h1 : TopologyByExample.RadialSpace X)
  exact (i_284 (ℕ → Bool) v_cantor_set__linearly_orderable)
private theorem v_cantor_set__pseudoradial : TopologyByExample.RadialMore.Pseudo (ℕ → Bool) := by
  have i_285 (X : Type) [TopologicalSpace X] : (TopologyByExample.RadialSpace X) → TopologyByExample.RadialMore.Pseudo X := by
    intro h1
    exact (TopologyByExample.RadialMore.pseudo_radial : TopologyByExample.RadialMore.Pseudo X)
  exact (i_285 (ℕ → Bool) v_cantor_set__radial)
private theorem v_finite_discrete__punctiform : TopologyByExample.PunctiformSpace Bool := by
  have i_287 (X : Type) [TopologicalSpace X] : (TotallyDisconnectedSpace X) → TopologyByExample.PunctiformSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.totallyDisconnected_punctiform : TopologyByExample.PunctiformSpace X)
  exact (i_287 Bool v_finite_discrete__totally_disconnected)
private theorem v_cantor_set__punctiform : TopologyByExample.PunctiformSpace (ℕ → Bool) := by
  have _ : TopologyByExample.PunctiformSpace Bool := v_finite_discrete__punctiform
  have tr_286 (X : Type) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] : TopologyByExample.PunctiformSpace (ℕ → X) := TopologyByExample.PolishSpaces.piNat_punctiform
  exact tr_286 Bool
private theorem v_finite_discrete__sober : TopologyByExample.SoberSpace Bool := by
  have i_289 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.SoberSpace X := by
    intro h1
    exact (TopologyByExample.soberSpace_of_t2Space : TopologyByExample.SoberSpace X)
  exact (i_289 Bool v_finite_discrete__t2)
private theorem v_cantor_set__sober : TopologyByExample.SoberSpace (ℕ → Bool) := by
  have tr_288 (X : Type) [TopologicalSpace X] : (TopologyByExample.SoberSpace (ℕ → X)) ↔ (TopologyByExample.SoberSpace X) := TopologyByExample.soberSpace_countablePower_iff
  exact (tr_288 Bool).mpr v_finite_discrete__sober
private theorem v_cantor_set__quasi_sober : QuasiSober (ℕ → Bool) := by
  have i_290 (X : Type) [TopologicalSpace X] : (TopologyByExample.SoberSpace X) → QuasiSober X := by
    intro h1
    exact (inferInstance : QuasiSober X)
  exact (i_290 (ℕ → Bool) v_cantor_set__sober)
private theorem v_finite_discrete__r0 : R0Space Bool := by
  have i_292 (X : Type) [TopologicalSpace X] : (T1Space X) → R0Space X := by
    intro h1
    exact (TopologyByExample.r0Space_of_t1Space : R0Space X)
  exact (i_292 Bool v_finite_discrete__t1)
private theorem v_cantor_set__r0 : R0Space (ℕ → Bool) := by
  have tr_291 (X : Type) [TopologicalSpace X] : (R0Space (ℕ → X)) ↔ (R0Space X) := TopologyByExample.r0Space_pi_nat_iff
  exact (tr_291 Bool).mpr v_finite_discrete__r0
private theorem v_cantor_set__r1 : R1Space (ℕ → Bool) := by
  have i_293 (X : Type) [TopologicalSpace X] : (T2Space X) → R1Space X := by
    intro h1
    exact (inferInstance : R1Space X)
  exact (i_293 (ℕ → Bool) v_cantor_set__t2)
private theorem v_finite_discrete__rationally_acyclic : ¬(TopologyByExample.RationallyAcyclicSpace Bool) := by
  have i_295 (X : Type) [TopologicalSpace X] : (TopologyByExample.RationallyAcyclicSpace X) → PreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.rationallyAcyclic_connected : PreconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__connected (i_295 Bool hj)
private theorem v_cantor_set__rationally_acyclic : ¬(TopologyByExample.RationallyAcyclicSpace (ℕ → Bool)) := by
  have tr_294 (X : Type) [TopologicalSpace X] : ((TopologyByExample.RationallyAcyclicSpace (ℕ → X)) → (TopologyByExample.RationallyAcyclicSpace X)) := TopologyByExample.CWComplexes.piNat_rationallyAcyclic_reflect
  exact fun htarget ↦ v_finite_discrete__rationally_acyclic ((tr_294 Bool) htarget)
private theorem v_cantor_set__real_tvs_topology : ¬(TopologyByExample.RealVectorTopologySpace (ℕ → Bool)) := by
  have i_296 (X : Type) [TopologicalSpace X] : (TopologyByExample.RealVectorTopologySpace X) → ContractibleSpace X := by
    intro h1
    exact (TopologyByExample.contractible_of_vector : ContractibleSpace X)
  exact fun hj ↦ v_cantor_set__contractible (i_296 (ℕ → Bool) hj)
private theorem v_finite_discrete__realcompact : TopologyByExample.RealcompactSpace Bool := by
  have i_298 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T2Space X) → TopologyByExample.RealcompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.RealcompactSpace.of_compactSpace : TopologyByExample.RealcompactSpace X)
  exact (i_298 Bool v_finite_discrete__compact v_finite_discrete__t2)
private theorem v_cantor_set__realcompact : TopologyByExample.RealcompactSpace (ℕ → Bool) := by
  have _ : TopologyByExample.RealcompactSpace Bool := v_finite_discrete__realcompact
  have tr_297 (X : Type) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] : TopologyByExample.RealcompactSpace (ℕ → X) := inferInstance
  exact tr_297 Bool
private theorem v_finite_discrete__zero_dimensional : ZeroDimensionalSpace Bool := by
  have i_300 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → ZeroDimensionalSpace X := by
    intro h1
    exact (inferInstance : ZeroDimensionalSpace X)
  exact (i_300 Bool v_finite_discrete__discrete)
private theorem v_cantor_set__zero_dimensional : ZeroDimensionalSpace (ℕ → Bool) := by
  have tr_299 (X : Type) [TopologicalSpace X] : (ZeroDimensionalSpace (ℕ → X)) ↔ (ZeroDimensionalSpace X) := TopologyByExample.zeroDimensionalSpace_pi_nat_iff
  exact (tr_299 Bool).mpr v_finite_discrete__zero_dimensional
private theorem v_cantor_set__rigid : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) := by
  have i_301 (X : Type) [TopologicalSpace X] : (ZeroDimensionalSpace X) → (TopologicalSpace.IsCompletelyMetrizableSpace X) → (SecondCountableTopology X) → (TopologyByExample.RigidSpace X) → DiscreteTopology X := by
    intro h1 h2 h3 h4
    exact (TopologyByExample.PolishSpaces.zeroDimensional_polish_rigid_discrete : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set__discrete (i_301 (ℕ → Bool) v_cantor_set__zero_dimensional v_cantor_set__completely_metrizable v_cantor_set__second_countable hj)
private theorem v_cantor_set__second_category : ¬ IsMeagre (Set.univ : Set (ℕ → Bool)) := by
  have i_302 (X : Type) [TopologicalSpace X] : (BaireSpace X) → (Nonempty X) → ¬ IsMeagre (Set.univ : Set X) := by
    intro h1 c1
    exact (TopologyByExample.not_isMeagre_univ_of_baireSpace : ¬ IsMeagre (Set.univ : Set X))
  exact (i_302 (ℕ → Bool) v_cantor_set__baire c_cantor_set__nonempty)
private theorem v_cantor_set__semi_hausdorff : TopologyByExample.SemiHausdorffSpace (ℕ → Bool) := by
  have i_303 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.SemiHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.SemiHausdorffSpace.of_t2 : TopologyByExample.SemiHausdorffSpace X)
  exact (i_303 (ℕ → Bool) v_cantor_set__t2)
private theorem v_cantor_set__semilocally_contractible : ¬(TopologyByExample.LocalHomotopy.SemiContractible ((ℕ → Bool))) := by
  have i_304 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.SemiContractible (X)) → (TopologyByExample.UltrametrizableSpace X) → TopologyByExample.ScottTopologySpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T288 _ _ hn h1 inferInstance) : TopologyByExample.ScottTopologySpace X)
  exact fun hj ↦ v_cantor_set__scott (i_304 (ℕ → Bool) hj v_cantor_set__ultrametrizable)
private theorem v_cantor_set__semilocally_simply_connected : TopologyByExample.LocalHomotopy.SemiSimple ((ℕ → Bool)) := by
  have i_305 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → TopologyByExample.LocalHomotopy.SemiSimple (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.semiSimple_of_disconnected : TopologyByExample.LocalHomotopy.SemiSimple (X))
  exact (i_305 (ℕ → Bool) v_cantor_set__totally_path_disconnected)
private theorem v_cantor_set__semimetrizable : TopologyByExample.Develop.Semi (ℕ → Bool) := by
  have i_306 (X : Type) [TopologicalSpace X] : (TopologyByExample.Develop.Developable X) → (T1Space X) → TopologyByExample.Develop.Semi X := by
    intro h1 h2
    exact (TopologyByExample.Develop.semi : TopologyByExample.Develop.Semi X)
  exact (i_306 (ℕ → Bool) v_cantor_set__developable v_cantor_set__t1)
private theorem v_finite_discrete__locally_n_euclidean_half_space : TopologyByExample.LocalModels.Fixed true Bool := by
  have i_308 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.LocalModels.Fixed true X := by
    intro h1
    exact (TopologyByExample.LocalModels.fixed_of_discrete : TopologyByExample.LocalModels.Fixed true X)
  exact (i_308 Bool v_finite_discrete__discrete)
private theorem v_finite_discrete__semiregular : TopologyByExample.SemiregularSpace Bool := by
  have i_309 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed true X) → (¬(TopologyByExample.SemiregularSpace X)) → ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) := by
    intro h1 h2
    exact ((fun hn ↦ @TopologyByExample.ForbiddenTriples.T691 _ _ h1 h2 hn) : ¬(TopologyByExample.StronglyTwoHomogeneousSpace X))
  exact Classical.byContradiction fun hj ↦ (i_309 Bool v_finite_discrete__locally_n_euclidean_half_space hj) v_finite_discrete__strongly_2_homogeneous
private theorem v_cantor_set__semiregular : TopologyByExample.SemiregularSpace (ℕ → Bool) := by
  have tr_307 (X : Type) [TopologicalSpace X] : (TopologyByExample.SemiregularSpace (ℕ → X)) ↔ (TopologyByExample.SemiregularSpace X) := TopologyByExample.CorePowerTransfers.semiregularSpace_pi_nat_iff
  exact (tr_307 Bool).mpr v_finite_discrete__semiregular
private theorem v_finite_discrete__separable_compression : TopologyByExample.SeparableCompression Bool := by
  have i_311 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace X) → (TopologicalSpace.SeparableSpace X) → TopologyByExample.SeparableCompression X := by
    intro h1 h2
    exact (TopologyByExample.SeparableCompression.of_separable : TopologyByExample.SeparableCompression X)
  exact (i_311 Bool v_finite_discrete__submetrizable v_finite_discrete__separable)
private theorem v_cantor_set__separable_compression : TopologyByExample.SeparableCompression (ℕ → Bool) := by
  have tr_310 (X : Type) [TopologicalSpace X] : ((TopologyByExample.SeparableCompression X) → (TopologyByExample.SeparableCompression (ℕ → X))) := TopologyByExample.SeparableCompression.power
  exact ((tr_310 Bool) v_finite_discrete__separable_compression)
private theorem v_cantor_set__sequential : SequentialSpace (ℕ → Bool) := by
  have i_312 (X : Type) [TopologicalSpace X] : (FrechetUrysohnSpace X) → SequentialSpace X := by
    intro h1
    exact (inferInstance : SequentialSpace X)
  exact (i_312 (ℕ → Bool) v_cantor_set__frechet_urysohn)
private theorem v_cantor_set__sequentially_discrete : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) := by
  have i_313 (X : Type) [TopologicalSpace X] : (TopologyByExample.SequentiallyDiscreteSpace X) → (SeqCompactSpace X) → Finite X := by
    intro h1 h2
    exact (TopologyByExample.SequentiallyDiscreteSpace.finite : Finite X)
  exact fun hj ↦ v_cantor_set__finite (i_313 (ℕ → Bool) hj v_cantor_set__sequentially_compact)
private theorem v_cantor_set__shrinking : TopologyByExample.ShrinkingSpace (ℕ → Bool) := by
  have i_314 (X : Type) [TopologicalSpace X] : (NormalSpace X) → (ParacompactSpace X) → TopologyByExample.ShrinkingSpace X := by
    intro h1 h2
    exact (TopologyByExample.shrinking_of_normal_paracompact : TopologyByExample.ShrinkingSpace X)
  exact (i_314 (ℕ → Bool) v_cantor_set__normal v_cantor_set__paracompact)
private theorem v_cantor_set__sigma_connected : ¬(TopologyByExample.RadialMore.SigmaConnected (ℕ → Bool)) := by
  have i_315 (X : Type) [TopologicalSpace X] : (TopologyByExample.RadialMore.SigmaConnected X) → PreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.RadialMore.connected : PreconnectedSpace X)
  exact fun hj ↦ v_cantor_set__connected (i_315 (ℕ → Bool) hj)
private theorem v_cantor_set__sigma_locally_compact : SigmaCompactSpace (ℕ → Bool) ∧ WeaklyLocallyCompactSpace (ℕ → Bool) := by
  have i_316 (X : Type) [TopologicalSpace X] : (SigmaCompactSpace X) → (WeaklyLocallyCompactSpace X) → SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)
  exact (i_316 (ℕ → Bool) v_cantor_set__sigma_compact v_cantor_set__weakly_locally_compact)
private theorem v_cantor_set__sigma_locally_finite_network : TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool) := by
  have i_317 (X : Type) [TopologicalSpace X] : (TopologyByExample.SigmaLocallyFiniteKNetwork X) → TopologyByExample.SigmaLocallyFiniteNetwork X := by
    intro h1
    exact (TopologyByExample.SigmaLocallyFiniteKNetwork.network : TopologyByExample.SigmaLocallyFiniteNetwork X)
  exact (i_317 (ℕ → Bool) v_cantor_set__sigma_locally_finite_k_network)
private theorem v_cantor_set__sigma_space : (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool) := by
  have i_318 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.SigmaLocallyFiniteNetwork X) → (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X := by
    intro h1 h2
    exact (TopologyByExample.Networks.Sigma.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X)
  exact (i_318 (ℕ → Bool) v_cantor_set__regular_hausdorff v_cantor_set__sigma_locally_finite_network)
private theorem v_finite_discrete__simply_connected : ¬(SimplyConnectedSpace Bool) := by
  have i_320 (X : Type) [TopologicalSpace X] : (SimplyConnectedSpace X) → PreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.simplyConnected_connected : PreconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__connected (i_320 Bool hj)
private theorem v_cantor_set__simply_connected : ¬(SimplyConnectedSpace (ℕ → Bool)) := by
  have tr_319 (X : Type) [TopologicalSpace X] : (SimplyConnectedSpace (ℕ → X)) ↔ (SimplyConnectedSpace X) := TopologyByExample.CWComplexes.piNat_simplyConnected_iff
  exact fun hr ↦ v_finite_discrete__simply_connected ((tr_319 Bool).mp hr)
private theorem v_cantor_set__stone_space : CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧ TotallyDisconnectedSpace (ℕ → Bool) := by
  have i_321 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T2Space X) → (TotallyDisconnectedSpace X) → CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.PropertyCombinations.StoneSpace.intro : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)
  exact (i_321 (ℕ → Bool) v_cantor_set__compact v_cantor_set__t2 v_cantor_set__totally_disconnected)
private theorem v_cantor_set__spectral : SpectralSpace (ℕ → Bool) := by
  have i_322 (X : Type) [TopologicalSpace X] : (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) → SpectralSpace X := by
    intro h1
    exact (TopologyByExample.Spectral.of_stone h1 : SpectralSpace X)
  exact (i_322 (ℕ → Bool) v_cantor_set__stone_space)
private theorem v_cantor_set__stonean : ¬(CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧ ExtremallyDisconnected (ℕ → Bool)) := by
  have i_323 (X : Type) [TopologicalSpace X] : (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) → ExtremallyDisconnected X := by
    intro h1
    exact (TopologyByExample.PropertyCombinations.Stonean.toExtremallyDisconnected h1 : ExtremallyDisconnected X)
  exact fun hj ↦ v_cantor_set__extremally_disconnected (i_323 (ℕ → Bool) hj)
private theorem v_cantor_set__strategically_k_menger : TopologyByExample.CoverGames.Wins .compact .fin .history (ℕ → Bool) := by
  have i_324 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .fin .current X) → TopologyByExample.CoverGames.Wins .compact .fin .history X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .compact .fin .history X)
  exact (i_324 (ℕ → Bool) v_cantor_set__markov_k_menger)
private theorem v_cantor_set__strategically_menger : TopologyByExample.CoverGames.Wins .point .fin .history (ℕ → Bool) := by
  have i_325 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .point .fin .two X) → TopologyByExample.CoverGames.Wins .point .fin .history X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.history h1 : TopologyByExample.CoverGames.Wins .point .fin .history X)
  exact (i_325 (ℕ → Bool) v_cantor_set__2_markov_menger)
private theorem v_cantor_set__strategically_rothberger : ¬(TopologyByExample.CoverGames.Wins .point .one .history (ℕ → Bool)) := by
  have i_326 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .point .one .history X) → TopologyByExample.CoverGames.Wins .point .one .sequence X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X)
  exact fun hj ↦ v_cantor_set__rothberger (i_326 (ℕ → Bool) hj)
private theorem v_cantor_set__strongly_2_homogeneous : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_stronglyTwoHomogeneous
private theorem v_cantor_set__strongly_choquet : TopologyByExample.StronglyChoquetSpace (ℕ → Bool) := by
  have i_327 (X : Type) [TopologicalSpace X] : (TopologyByExample.CechCompleteSpace X) → TopologyByExample.StronglyChoquetSpace X := by
    intro h1
    exact (TopologyByExample.StronglyChoquetSpace.cech : TopologyByExample.StronglyChoquetSpace X)
  exact (i_327 (ℕ → Bool) v_cantor_set__cech_complete)
private theorem v_cantor_set__strongly_collectionwise_normal : TopologyByExample.StronglyCollectionwiseNormalSpace (ℕ → Bool) := by
  have i_328 (X : Type) [TopologicalSpace X] : (TopologyByExample.FullyT4Space X) → TopologyByExample.StronglyCollectionwiseNormalSpace X := by
    intro h1
    exact (TopologyByExample.strongCollectionwise_of_fullyT4 : TopologyByExample.StronglyCollectionwiseNormalSpace X)
  exact (i_328 (ℕ → Bool) v_cantor_set__fully_t4)
private theorem v_cantor_set__strongly_connected : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) := by
  have tr_329 (X : Type) [TopologicalSpace X] : (TopologyByExample.StronglyConnectedSpace (ℕ → X)) ↔ (TopologyByExample.StronglyConnectedSpace X) := TopologyByExample.stronglyConnectedSpace_pi_nat_iff
  exact fun hr ↦ v_finite_discrete__strongly_connected ((tr_329 Bool).mp hr)
private theorem v_cantor_set__strongly_kc : TopologyByExample.StronglyKCSpace (ℕ → Bool) := by
  have i_330 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace X) → TopologyByExample.StronglyKCSpace X := by
    intro h1
    exact (TopologyByExample.stronglyKC_of_submetrizable : TopologyByExample.StronglyKCSpace X)
  exact (i_330 (ℕ → Bool) v_cantor_set__submetrizable)
private theorem v_cantor_set__strongly_paracompact : TopologyByExample.StronglyParacompactSpace (ℕ → Bool) := by
  have i_331 (X : Type) [TopologicalSpace X] : (RegularSpace X) → (LindelofSpace X) → TopologyByExample.StronglyParacompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.SatV1.stronglyParacompactSpace_of_regular_lindelof : TopologyByExample.StronglyParacompactSpace X)
  exact (i_331 (ℕ → Bool) v_cantor_set__regular v_cantor_set__lindelof)
private theorem v_cantor_set__ultranormal : TopologyByExample.UltranormalSpace (ℕ → Bool) := by
  have i_332 (X : Type) [TopologicalSpace X] : (TopologyByExample.UltrametrizableSpace X) → TopologyByExample.UltranormalSpace X := by
    intro h1
    exact (TopologyByExample.ultranormal_of_ultrametrizable : TopologyByExample.UltranormalSpace X)
  exact (i_332 (ℕ → Bool) v_cantor_set__ultrametrizable)
private theorem v_cantor_set__strongly_zero_dimensional : TopologyByExample.StronglyZeroDimensionalSpace (ℕ → Bool) := by
  have i_333 (X : Type) [TopologicalSpace X] : (TopologyByExample.UltranormalSpace X) → TopologyByExample.StronglyZeroDimensionalSpace X := by
    intro h1
    exact (TopologyByExample.strong_of_ultranormal : TopologyByExample.StronglyZeroDimensionalSpace X)
  exact (i_333 (ℕ → Bool) v_cantor_set__ultranormal)
private theorem v_cantor_set__submetacompact : TopologyByExample.SubmetacompactSpace (ℕ → Bool) := by
  have i_334 (X : Type) [TopologicalSpace X] : (TopologyByExample.MetacompactSpace X) → TopologyByExample.SubmetacompactSpace X := by
    intro h1
    exact (TopologyByExample.submeta_of_metacompact : TopologyByExample.SubmetacompactSpace X)
  exact (i_334 (ℕ → Bool) v_cantor_set__metacompact)
private theorem v_cantor_set__subparacompact : TopologyByExample.SubparacompactSpace (ℕ → Bool) := by
  have i_335 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOmega false X) → (TotallySeparatedSpace X) → TopologyByExample.SubparacompactSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T527 _ _ h1 hn inferInstance) : TopologyByExample.SubparacompactSpace X)
  exact (i_335 (ℕ → Bool) v_cantor_set__k_omega_1_space v_cantor_set__totally_separated)
private theorem v_cantor_set__symmetrizable : TopologyByExample.Develop.Symmetrizable (ℕ → Bool) := by
  have i_336 (X : Type) [TopologicalSpace X] : (TopologyByExample.Develop.Semi X) → TopologyByExample.Develop.Symmetrizable X := by
    intro h1
    exact (TopologyByExample.Develop.symm : TopologyByExample.Develop.Symmetrizable X)
  exact (i_336 (ℕ → Bool) v_cantor_set__semimetrizable)
private theorem v_cantor_set__t_d : TopologyByExample.TDSpace (ℕ → Bool) := by
  have tr_337 (X : Type) [TopologicalSpace X] : ((TopologyByExample.TDSpace (ℕ → X)) → (T1Space X)) ∧ ((T1Space X) → (TopologyByExample.TDSpace (ℕ → X))) := ⟨TopologyByExample.tdSpace_countablePower_iff.mp, TopologyByExample.tdSpace_countablePower_iff.mpr⟩
  exact (((tr_337 Bool)).2 v_finite_discrete__t1)
private theorem v_cantor_set__toronto : ¬(TopologyByExample.TorontoSpace (ℕ → Bool)) := by
  have i_338 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T2Space X) → (¬(Finite X)) → ¬(TopologyByExample.TorontoSpace X) := by
    intro h1 h2 h3
    exact (TopologyByExample.TargetSpaceClosures.not_toronto_of_compact_t2_infinite h3 : ¬(TopologyByExample.TorontoSpace X))
  exact (i_338 (ℕ → Bool) v_cantor_set__compact v_cantor_set__t2 v_cantor_set__finite)
private theorem v_finite_discrete__torsion_free_fundamental_group : TopologyByExample.TorsionFreeFundamentalGroupSpace Bool := by
  have i_340 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.TorsionFreeFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.linearlyOrderable_torsionFreeFundamentalGroup h1 : TopologyByExample.TorsionFreeFundamentalGroupSpace X)
  exact (i_340 Bool v_finite_discrete__linearly_orderable)
private theorem v_cantor_set__torsion_free_fundamental_group : TopologyByExample.TorsionFreeFundamentalGroupSpace (ℕ → Bool) := by
  have tr_339 (X : Type) [TopologicalSpace X] : (TopologyByExample.TorsionFreeFundamentalGroupSpace (ℕ → X)) ↔ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) := TopologyByExample.CWComplexes.piNat_torsionFreeFundamentalGroup_iff
  exact (tr_339 Bool).mpr v_finite_discrete__torsion_free_fundamental_group
private theorem v_cantor_set__torsion_free_homology : TopologyByExample.TorsionFreeHomologySpace (ℕ → Bool) := by
  have i_341 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → TopologyByExample.TorsionFreeHomologySpace X := by
    intro h1
    exact (TopologyByExample.TotallyPathDisconnectedSpace.torsionFreeHomologySpace : TopologyByExample.TorsionFreeHomologySpace X)
  exact (i_341 (ℕ → Bool) v_cantor_set__totally_path_disconnected)
private theorem v_cantor_set__trivial_first_homology : TopologyByExample.TrivialFirstHomologySpace (ℕ → Bool) := by
  have i_342 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → TopologyByExample.TrivialFirstHomologySpace X := by
    intro h1
    exact (TopologyByExample.TotallyPathDisconnectedSpace.trivialFirstHomologySpace : TopologyByExample.TrivialFirstHomologySpace X)
  exact (i_342 (ℕ → Bool) v_cantor_set__totally_path_disconnected)
private theorem v_cantor_set__tychonoff_space : CompletelyRegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) := by
  have i_343 (X : Type) [TopologicalSpace X] : (CompletelyRegularSpace X) → (T2Space X) → CompletelyRegularSpace X ∧ T2Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.Tychonoff.intro : CompletelyRegularSpace X ∧ T2Space X)
  exact (i_343 (ℕ → Bool) v_cantor_set__completely_regular v_cantor_set__t2)
private theorem v_cantor_set__ultraparacompact : TopologyByExample.UltraparacompactSpace (ℕ → Bool) := by
  have i_344 (X : Type) [TopologicalSpace X] : (ZeroDimensionalSpace X) → (LindelofSpace X) → TopologyByExample.UltraparacompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.ultra_of_zero_lindelof : TopologyByExample.UltraparacompactSpace X)
  exact (i_344 (ℕ → Bool) v_cantor_set__zero_dimensional v_cantor_set__lindelof)
private theorem v_cantor_set__unique_path_class : ¬(IsEmpty (ℕ → Bool) ∨ SimplyConnectedSpace (ℕ → Bool)) := by
  have i_345 (X : Type) [TopologicalSpace X] : (IsEmpty X ∨ SimplyConnectedSpace X) → TopologyByExample.PathPreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.pathPreconnectedSpace_of_uniquePathClass h1 : TopologyByExample.PathPreconnectedSpace X)
  exact fun hj ↦ v_cantor_set__path_connected (i_345 (ℕ → Bool) hj)
private theorem v_finite_discrete__locally_n_euclidean : TopologyByExample.LocalModels.Fixed false Bool := by
  have i_347 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.LocalModels.Fixed false X := by
    intro h1
    exact (TopologyByExample.LocalModels.fixed_of_discrete : TopologyByExample.LocalModels.Fixed false X)
  exact (i_347 Bool v_finite_discrete__discrete)
private theorem v_finite_discrete__kc_space : TopologyByExample.KCSpace Bool := by
  have i_348 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed false X) → (TopologyByExample.UltraparacompactSpace X) → TopologyByExample.KCSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T808 _ _ hn h1 inferInstance) : TopologyByExample.KCSpace X)
  exact (i_348 Bool v_finite_discrete__locally_n_euclidean v_finite_discrete__ultraparacompact)
private theorem v_finite_discrete__unique_sequential_limits : TopologyByExample.UniqueSequentialLimitsSpace Bool := by
  have i_349 (X : Type) [TopologicalSpace X] : (TopologyByExample.KCSpace X) → TopologyByExample.UniqueSequentialLimitsSpace X := by
    intro h1
    exact (TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace : TopologyByExample.UniqueSequentialLimitsSpace X)
  exact (i_349 Bool v_finite_discrete__kc_space)
private theorem v_cantor_set__unique_sequential_limits : TopologyByExample.UniqueSequentialLimitsSpace (ℕ → Bool) := by
  have tr_346 (X : Type) [TopologicalSpace X] : (TopologyByExample.UniqueSequentialLimitsSpace (ℕ → X)) ↔ (TopologyByExample.UniqueSequentialLimitsSpace X) := TopologyByExample.uniqueSequentialLimitsSpace_pi_nat_iff
  exact (tr_346 Bool).mpr v_finite_discrete__unique_sequential_limits
private theorem v_cantor_set__uniquely_homogeneous : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool)) := by
  have i_350 (X : Type) [TopologicalSpace X] : (TopologyByExample.UniquelyHomogeneousSpace X) → (¬(PreconnectedSpace X)) → DiscreteTopology X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.uniquelyHomogeneous_disconnected_discrete h2 : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set__discrete (i_350 (ℕ → Bool) hj v_cantor_set__connected)
private theorem v_finite_discrete__urysohn : T25Space Bool := by
  have i_352 (X : Type) [TopologicalSpace X] : (TotallySeparatedSpace X) → T25Space X := by
    intro h1
    exact (inferInstance : T25Space X)
  exact (i_352 Bool v_finite_discrete__totally_separated)
private theorem v_cantor_set__urysohn : T25Space (ℕ → Bool) := by
  have tr_351 (X : Type) [TopologicalSpace X] : (T25Space (ℕ → X)) ↔ (T25Space X) := TopologyByExample.t25Space_pi_nat_iff
  exact (tr_351 Bool).mpr v_finite_discrete__urysohn
private theorem v_cantor_set__van_douwen_d_space : TopologyByExample.VanDouwenDSpace ((ℕ → Bool)) := by
  have i_353 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → (T1Space X) → TopologyByExample.VanDouwenDSpace (X) := by
    intro h1 h2
    exact (TopologyByExample.TargetSpaceClosures.vanDouwenDSpace_of_secondCountable_t1 : TopologyByExample.VanDouwenDSpace (X))
  exact (i_353 (ℕ → Bool) v_cantor_set__second_countable v_cantor_set__t1)
private theorem v_cantor_set__w_space : TopologyByExample.WSpace (ℕ → Bool) := by
  have i_354 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.WSpace X := by
    intro h1
    exact (TopologyByExample.WSpace.of_first : TopologyByExample.WSpace X)
  exact (i_354 (ℕ → Bool) v_cantor_set__first_countable)
private theorem v_cantor_set__weak_hausdorff : TopologyByExample.WeakHausdorffSpace (ℕ → Bool) := by
  have i_355 (X : Type) [TopologicalSpace X] : (TopologyByExample.KCSpace X) → TopologyByExample.WeakHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.weakHausdorff_of_kc : TopologyByExample.WeakHausdorffSpace X)
  exact (i_355 (ℕ → Bool) v_cantor_set__kc_space)
private theorem v_cantor_set__weakly_contractible : ¬(TopologyByExample.LocalHomotopy.WeakContractible ((ℕ → Bool))) := by
  have i_356 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.WeakContractible (X)) → TopologyByExample.PathPreconnectedSpace X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a12_1 _ _ h1 hn) : TopologyByExample.PathPreconnectedSpace X)
  exact fun hj ↦ v_cantor_set__path_connected (i_356 (ℕ → Bool) hj)
private theorem v_cantor_set__weakly_first_countable : TopologyByExample.RadialMore.Weak (ℕ → Bool) := by
  have i_357 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.RadialMore.Weak X := by
    intro h1
    exact (TopologyByExample.RadialMore.weak_first : TopologyByExample.RadialMore.Weak X)
  exact (i_357 (ℕ → Bool) v_cantor_set__first_countable)
private theorem v_cantor_set__weakly_infinite_dimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) := by
  have i_358 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → (CompletelyNormalSpace X) → (TopologyByExample.CountableDimensionalSpace X) → TopologyByExample.WeaklyInfiniteDimensionalSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace X)
  exact (i_358 (ℕ → Bool) v_cantor_set__second_countable v_cantor_set__completely_normal v_cantor_set__countable_dimensional)
private theorem v_cantor_set__weakly_lindelof : TopologyByExample.WeaklyLindelofSpace (ℕ → Bool) := by
  have i_359 (X : Type) [TopologicalSpace X] : (LindelofSpace X) → TopologyByExample.WeaklyLindelofSpace X := by
    intro h1
    exact (TopologyByExample.WeaklyLindelofSpace.of_lindelof : TopologyByExample.WeaklyLindelofSpace X)
  exact (i_359 (ℕ → Bool) v_cantor_set__lindelof)
private theorem v_cantor_set__weakly_locally_contractible : ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible ((ℕ → Bool))) := by
  have i_360 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) → TopologyByExample.LocalHomotopy.SemiContractible (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.semi_of_weak h1 : TopologyByExample.LocalHomotopy.SemiContractible (X))
  exact fun hj ↦ v_cantor_set__semilocally_contractible (i_360 (ℕ → Bool) hj)
private theorem v_cantor_set__weakly_locally_simply_connected : ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple ((ℕ → Bool))) := by
  have i_361 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) → TopologyByExample.LocalHomotopy.OpenPathComponents (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.paths_of_weak h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X))
  exact fun hj ↦ v_cantor_set__open_path_components (i_361 (ℕ → Bool) hj)
private theorem v_finite_discrete__weight_at_most_c : TopologyByExample.WeightAtMostContinuum Bool := by
  have i_363 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.WeightAtMostContinuum X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.secondCountable_weightAtMostContinuum : TopologyByExample.WeightAtMostContinuum X)
  exact (i_363 Bool v_finite_discrete__second_countable)
private theorem v_cantor_set__weight_at_most_c : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) := by
  have _ : TopologyByExample.WeightAtMostContinuum Bool := v_finite_discrete__weight_at_most_c
  have tr_362 (X : Type) [TopologicalSpace X] [TopologyByExample.WeightAtMostContinuum X] : TopologyByExample.WeightAtMostContinuum (ℕ → X) := TopologyByExample.CompactHausdorff.countablePower_weightAtMostContinuum
  exact tr_362 Bool
private theorem v_cantor_set__well_based : TopologyByExample.RadialMore.WellBased (ℕ → Bool) := by
  have i_364 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.RadialMore.WellBased X := by
    intro h1
    exact (TopologyByExample.RadialMore.first : TopologyByExample.RadialMore.WellBased X)
  exact (i_364 (ℕ → Bool) v_cantor_set__first_countable)
private theorem v_finite_discrete__well_filtered : TopologyByExample.WellFilteredSpace Bool := by
  have i_366 (X : Type) [TopologicalSpace X] : (Finite X) → TopologyByExample.WellFilteredSpace X := by
    intro h1
    exact (TopologyByExample.finite_wellFilteredSpace : TopologyByExample.WellFilteredSpace X)
  exact (i_366 Bool v_finite_discrete__finite)
private theorem v_cantor_set__well_filtered : TopologyByExample.WellFilteredSpace (ℕ → Bool) := by
  have tr_365 (X : Type) [TopologicalSpace X] : (TopologyByExample.WellFilteredSpace (ℕ → X)) ↔ (TopologyByExample.WellFilteredSpace X) := TopologyByExample.wellFilteredSpace_countablePower_iff
  exact (tr_365 Bool).mpr v_finite_discrete__well_filtered

/-! ## Induced clauses with status `lean` -/

-- brouwer-cantor-characterisation ⇒ 2-markov-menger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .point .fin .two X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__2_markov_menger
-- brouwer-cantor-characterisation ⇒ abelian-fundamental-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.AbelianFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff h.some).2 v_cantor_set__abelian_fundamental_group
-- brouwer-cantor-characterisation ⇒ ~abelian-homeomorphism-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.AbelianHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__abelian_homeomorphism_group ((TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~acyclic
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.AcyclicSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__acyclic ((TopologyByExample.Homeomorph.acyclicSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ admits-topological-group-structure
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff h.some).2 v_cantor_set__admits_topological_group_structure
-- brouwer-cantor-characterisation ⇒ aleph-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Networks.Aleph.invariant h.some).2 v_cantor_set__aleph_space
-- brouwer-cantor-characterisation ⇒ aleph-zero-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Networks.AlephZero.invariant h.some).2 v_cantor_set__aleph_zero_space
-- brouwer-cantor-characterisation ⇒ ~alexandrov
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(AlexandrovDiscrete X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__alexandrov ((TopologyByExample.Homeomorph.alexandrovDiscrete_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~almost-discrete
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.AlmostDiscreteSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__almost_discrete ((TopologyByExample.Homeomorph.almostDiscreteSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ alpha-1-5
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Alpha.Space .half X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_cantor_set__alpha_1_5
-- brouwer-cantor-characterisation ⇒ alpha-1
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Alpha.Space .one X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_cantor_set__alpha_1
-- brouwer-cantor-characterisation ⇒ alpha-2
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Alpha.Space .two X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_cantor_set__alpha_2
-- brouwer-cantor-characterisation ⇒ alpha-3
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Alpha.Space .three X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_cantor_set__alpha_3
-- brouwer-cantor-characterisation ⇒ alpha-4
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Alpha.Space .four X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_cantor_set__alpha_4
-- brouwer-cantor-characterisation ⇒ ~anticompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.AnticompactSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__anticompact ((TopologyByExample.Homeomorph.anticompactSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~arc-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.ArcConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__arc_connected ((TopologyByExample.Homeomorph.arcConnectedSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~artinian
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.ArtinianSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__artinian ((TopologyByExample.ArtinianSpace.invariant h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ aspherical
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.AsphericalSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.asphericalSpace_iff h.some).2 v_cantor_set__aspherical
-- brouwer-cantor-characterisation ⇒ at-least-four-points
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    4 ≤ Cardinal.mk X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.SmallCardinalities.four_iff h.some).2 v_cantor_set__at_least_four_points
-- brouwer-cantor-characterisation ⇒ at-least-three-points
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    3 ≤ Cardinal.mk X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.SmallCardinalities.three_iff h.some).2 v_cantor_set__at_least_three_points
-- brouwer-cantor-characterisation ⇒ ~b-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.BSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__b_space ((TopologyByExample.Homeomorph.bSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ baire
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    BaireSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.baireSpace_iff h.some).2 v_cantor_set__baire
-- brouwer-cantor-characterisation ⇒ ~basically-disconnected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.BasicallyDisconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__basically_disconnected ((TopologyByExample.Homeomorph.basicallyDisconnectedSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ below-measurable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.BelowMeasurable X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.BelowMeasurable.congr h.some).2 v_cantor_set__below_measurable
-- brouwer-cantor-characterisation ⇒ ~biconnected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.BiconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__biconnected ((TopologyByExample.Homeomorph.biconnectedSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ bihomogeneous
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.BihomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.bihomogeneousSpace_iff h.some).2 v_cantor_set__bihomogeneous
-- brouwer-cantor-characterisation ⇒ ~c-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__c_space ((TopologyByExample.Homeomorph.cSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~cardinality-2-to-c
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__cardinality_2_to_c ((TopologyByExample.Homeomorph.powerContinuum_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ cardinality-at-most-2-to-c
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.cardinalityAtMostTwoToContinuum_iff h.some).2 v_cantor_set__cardinality_at_most_2_to_c
-- brouwer-cantor-characterisation ⇒ cardinality-at-most-c
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    Cardinal.mk X ≤ Cardinal.continuum := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.cardinalityAtMostContinuum_iff h.some).2 v_cantor_set__cardinality_at_most_c
-- brouwer-cantor-characterisation ⇒ cardinality-c
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    Cardinal.mk X = Cardinal.continuum := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.cardinalityContinuum_iff h.some).2 v_cantor_set__cardinality_c
-- brouwer-cantor-characterisation ⇒ cardinality-less-than-2-to-c
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    Cardinal.mk X < 2 ^ Cardinal.continuum := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.ltPowerContinuum_iff h.some).2 v_cantor_set__cardinality_less_than_2_to_c
-- brouwer-cantor-characterisation ⇒ ~cardinality-less-than-c
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(Cardinal.mk X < Cardinal.continuum) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__cardinality_less_than_c ((TopologyByExample.cardinalityLessThanContinuum_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ cech-complete
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CechCompleteSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.cechComplete_iff h.some).2 v_cantor_set__cech_complete
-- brouwer-cantor-characterisation ⇒ cgwh
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.cgwh_iff h.some).2 v_cantor_set__cgwh
-- brouwer-cantor-characterisation ⇒ ~closed-discrete-continuum
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__closed_discrete_continuum ((TopologyByExample.Homeomorph.exists_closed_discrete_continuum_le_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ closed-retracts
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.ClosedRetracts X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.closedRetracts_iff h.some).2 v_cantor_set__closed_retracts
-- brouwer-cantor-characterisation ⇒ coherent
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoherentSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.coherentSpace_iff h.some).2 v_cantor_set__coherent
-- brouwer-cantor-characterisation ⇒ collectionwise-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CollectionwiseHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.collectionwiseHausdorff_iff h.some).2 v_cantor_set__collectionwise_hausdorff
-- brouwer-cantor-characterisation ⇒ collectionwise-normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CollectionwiseNormalSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.collectionwiseNormal_iff h.some).2 v_cantor_set__collectionwise_normal
-- brouwer-cantor-characterisation ⇒ compact-open-basis
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    PrespectralSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.prespectralSpace_iff h.some).2 v_cantor_set__compact_open_basis
-- brouwer-cantor-characterisation ⇒ compact-open-homeo-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CompactOpenHomeoGroup X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.compactOpenHomeoGroup_iff h.some).2 v_cantor_set__compact_open_homeo_group
-- brouwer-cantor-characterisation ⇒ complete-linearly-orderable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.completeLinearlyOrderable_iff h.some).2 v_cantor_set__complete_linearly_orderable
-- brouwer-cantor-characterisation ⇒ completely-metrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologicalSpace.IsCompletelyMetrizableSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.isCompletelyMetrizableSpace_iff h.some).2 v_cantor_set__completely_metrizable
-- brouwer-cantor-characterisation ⇒ completely-normal-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    CompletelyNormalSpace X ∧ T2Space X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.invariant h.some).2 v_cantor_set__completely_normal_hausdorff
-- brouwer-cantor-characterisation ⇒ completely-normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    CompletelyNormalSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.completelyNormalSpace_iff h.some).2 v_cantor_set__completely_normal
-- brouwer-cantor-characterisation ⇒ completely-regular
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    CompletelyRegularSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.completelyRegularSpace_iff h.some).2 v_cantor_set__completely_regular
-- brouwer-cantor-characterisation ⇒ connected-quasicomponents
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.ConnectedQuasicomponents X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.ConnectedQuasicomponents.invariant h.some).2 v_cantor_set__connected_quasicomponents
-- brouwer-cantor-characterisation ⇒ ~connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(PreconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__connected ((TopologyByExample.Homeomorph.preconnectedSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~contains-beta-nat
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.ContainsBetaNat X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__contains_beta_nat ((TopologyByExample.Homeomorph.containsBetaNat_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~continuum-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__continuum_space ((TopologyByExample.PropertyCombinations.ContinuumSpace.invariant h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~contractible
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(ContractibleSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__contractible ((TopologyByExample.Homeomorph.contractibleSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ core-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoreCompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.coreCompactSpace_iff h.some).2 v_cantor_set__core_compact
-- brouwer-cantor-characterisation ⇒ corson-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CorsonCompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.corsonCompactSpace_iff h.some).2 v_cantor_set__corson_compact
-- brouwer-cantor-characterisation ⇒ cosmic
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Networks.Cosmic.invariant h.some).2 v_cantor_set__cosmic
-- brouwer-cantor-characterisation ⇒ countable-chain-condition
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countableChainCondition_iff h.some).2 v_cantor_set__countable_chain_condition
-- brouwer-cantor-characterisation ⇒ countable-dense-homogeneous
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countableDenseHomogeneousSpace_iff h.some).2 v_cantor_set__countable_dense_homogeneous
-- brouwer-cantor-characterisation ⇒ countable-dimensional
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountableDimensionalSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff h.some).2 v_cantor_set__countable_dimensional
-- brouwer-cantor-characterisation ⇒ ~countable-endomorphisms
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CountableEndomorphisms X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__countable_endomorphisms ((TopologyByExample.Homeomorph.countableEndomorphisms_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ countable-extent
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countableExtent_iff h.some).2 v_cantor_set__countable_extent
-- brouwer-cantor-characterisation ⇒ ~countable-homeomorphism-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CountableHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__countable_homeomorphism_group ((TopologyByExample.Homeomorph.countableHomeomorphismGroup_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ countable-k-network
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountableKNetwork X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CountableKNetwork.invariant h.some).2 v_cantor_set__countable_k_network
-- brouwer-cantor-characterisation ⇒ countable-network
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountableNetwork X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CountableNetwork.invariant h.some).2 v_cantor_set__countable_network
-- brouwer-cantor-characterisation ⇒ countable-pi-character
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountablePiCharacter X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CountablePiCharacter.congr h.some).2 v_cantor_set__countable_pi_character
-- brouwer-cantor-characterisation ⇒ countable-pi-weight
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountablePiWeight X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CountablePiWeight.congr h.some).2 v_cantor_set__countable_pi_weight
-- brouwer-cantor-characterisation ⇒ ~countable-sets-closed
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CountableSetsClosed X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__countable_sets_closed ((TopologyByExample.Homeomorph.countableSetsClosed_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ countable-spread
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountableSpread X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countableSpread_iff h.some).2 v_cantor_set__countable_spread
-- brouwer-cantor-characterisation ⇒ countable-tightness
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountablyTightSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countablyTightSpace_iff h.some).2 v_cantor_set__countable_tightness
-- brouwer-cantor-characterisation ⇒ ~countable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(Countable X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__countable ((TopologyByExample.Homeomorph.countable_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ countably-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    CountablyCompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countablyCompactSpace_iff h.some).2 v_cantor_set__countably_compact
-- brouwer-cantor-characterisation ⇒ ~countably-infinite
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(Cardinal.mk X = Cardinal.aleph0) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__countably_infinite ((TopologyByExample.Homeomorph.cardinalityAleph0_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ countably-metacompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountablyMetacompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff h.some).2 v_cantor_set__countably_metacompact
-- brouwer-cantor-characterisation ⇒ countably-paracompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountablyParacompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countablyParacompactSpace_iff h.some).2 v_cantor_set__countably_paracompact
-- brouwer-cantor-characterisation ⇒ cozero-complemented
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CozeroComplementedSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.cozeroComplementedSpace_iff h.some).2 v_cantor_set__cozero_complemented
-- brouwer-cantor-characterisation ⇒ ~cut-point-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CutPointSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__cut_point_space ((TopologyByExample.Homeomorph.cutPointSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~cw-complex
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CWComplexSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__cw_complex ((TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ d-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.DSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.dSpace_iff h.some).2 v_cantor_set__d_space
-- brouwer-cantor-characterisation ⇒ density-at-most-c
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.SmallDensity.congr h.some).2 v_cantor_set__density_at_most_c
-- brouwer-cantor-characterisation ⇒ developable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Develop.Developable X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Develop.dev_iff h.some).2 v_cantor_set__developable
-- brouwer-cantor-characterisation ⇒ dieudonne-complete
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.DieudonneCompleteSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.dieudonneComplete_iff h.some).2 v_cantor_set__dieudonne_complete
-- brouwer-cantor-characterisation ⇒ dim-at-most-one
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.DimAtMostOneSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff h.some).2 v_cantor_set__dim_at_most_one
-- brouwer-cantor-characterisation ⇒ ~discrete
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(DiscreteTopology X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__discrete ((TopologyByExample.Homeomorph.discreteTopology_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ dispersion-free
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬ TopologyByExample.HasDispersionPoint X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.not_hasDispersionPoint_iff h.some).2 v_cantor_set__dispersion_free
-- brouwer-cantor-characterisation ⇒ ~door
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.DoorSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__door ((TopologyByExample.DoorSpace.invariant h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~dowker
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.DowkerSpace (X)) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__dowker ((TopologyByExample.DowkerSpace.invariant h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ dyadic
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.DyadicSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.dyadicSpace_iff h.some).2 v_cantor_set__dyadic
-- brouwer-cantor-characterisation ⇒ eberlein-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.EberleinCompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.eberleinCompactSpace_iff h.some).2 v_cantor_set__eberlein_compact
-- brouwer-cantor-characterisation ⇒ embeddable-in-euclidean-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.EuclideanEmbeddable X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.euclideanEmbeddable_iff h.some).2 v_cantor_set__embeddable_in_euclidean_space
-- brouwer-cantor-characterisation ⇒ embeddable-in-real-line
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.EmbeddableInRealLine X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.embeddableInRealLine_iff h.some).2 v_cantor_set__embeddable_in_real_line
-- brouwer-cantor-characterisation ⇒ ~embedded-arc-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.EmbeddedArcs.Connected X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__embedded_arc_connected ((TopologyByExample.EmbeddedArcs.connected_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ embeds-in-w-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.EmbedsInWGroup X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.EmbedsInWGroup.invariant h.some).2 v_cantor_set__embeds_in_w_group
-- brouwer-cantor-characterisation ⇒ ~euler-characteristic-zero
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__euler_characteristic_zero ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~extremally-disconnected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(ExtremallyDisconnected X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__extremally_disconnected ((TopologyByExample.Homeomorph.extremallyDisconnected_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~f-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.FSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__f_space ((TopologyByExample.Homeomorph.fSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~finite-cantor-bendixson-rank
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.FiniteCantorBendixsonRankSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__finite_cantor_bendixson_rank ((TopologyByExample.Homeomorph.finiteCantorBendixsonRankSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ finite-dimensional
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.FiniteDimensionalSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.finiteDimensionalSpace_iff h.some).2 v_cantor_set__finite_dimensional
-- brouwer-cantor-characterisation ⇒ finite-fundamental-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.FiniteFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff h.some).2 v_cantor_set__finite_fundamental_group
-- brouwer-cantor-characterisation ⇒ ~finite-homeomorphism-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.FiniteHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__finite_homeomorphism_group ((TopologyByExample.Homeomorph.finiteHomeomorphismGroup_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~finite
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(Finite X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__finite ((TopologyByExample.Homeomorph.finite_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ finitely-generated-fundamental-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff h.some).2 v_cantor_set__finitely_generated_fundamental_group
-- brouwer-cantor-characterisation ⇒ ~finitely-generated-homology
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.FinitelyGeneratedHomologySpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__finitely_generated_homology ((TopologyByExample.Homeomorph.finitelyGeneratedHomologySpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~finitely-many-open-sets
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(Finite (TopologicalSpace.Opens X)) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__finitely_many_open_sets ((TopologyByExample.FiniteOpens.invariant h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ finitely-many-orbits
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.FinitelyManyOrbitsSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 v_cantor_set__finitely_many_orbits
-- brouwer-cantor-characterisation ⇒ first-countable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    FirstCountableTopology X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.firstCountableTopology_iff h.some).2 v_cantor_set__first_countable
-- brouwer-cantor-characterisation ⇒ ~fixed-point-property
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.FixedPointProperty X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__fixed_point_property ((TopologyByExample.Homeomorph.fixedPointProperty_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ frechet-urysohn
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    FrechetUrysohnSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff h.some).2 v_cantor_set__frechet_urysohn
-- brouwer-cantor-characterisation ⇒ fully-normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.FullyT4Space X ∧ T1Space X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.fullyNormalSpace_iff h.some).2 v_cantor_set__fully_normal
-- brouwer-cantor-characterisation ⇒ fully-t4
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.FullyT4Space X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.fullyT4Space_iff h.some).2 v_cantor_set__fully_t4
-- brouwer-cantor-characterisation ⇒ functionally-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.FunctionallyHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.functionallyHausdorffSpace_iff h.some).2 v_cantor_set__functionally_hausdorff
-- brouwer-cantor-characterisation ⇒ gdelta-diagonal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    IsGδ (Set.diagonal X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.gdeltaDiagonal_iff h.some).2 v_cantor_set__gdelta_diagonal
-- brouwer-cantor-characterisation ⇒ gdelta-points
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ∀ x : X, IsGδ ({x} : Set X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.gdeltaPoints_iff h.some).2 v_cantor_set__gdelta_points
-- brouwer-cantor-characterisation ⇒ gdelta-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.GDeltaSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.GDeltaSpace.invariant h.some).2 v_cantor_set__gdelta_space
-- brouwer-cantor-characterisation ⇒ go-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.GeneralizedOrderedSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.generalizedOrdered_iff h.some).2 v_cantor_set__go_space
-- brouwer-cantor-characterisation ⇒ h-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.AdmitsHSpaceStructure X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff h.some).2 v_cantor_set__h_space
-- brouwer-cantor-characterisation ⇒ has-closed-point
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HasClosedPoint X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hasClosedPoint_iff h.some).2 v_cantor_set__has_closed_point
-- brouwer-cantor-characterisation ⇒ ~has-cofinite-topology
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.HasCofiniteTopology X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__has_cofinite_topology ((TopologyByExample.HasCofiniteTopology.invariant h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ has-countable-dispersion-set
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HasCountableDispersionSet X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 v_cantor_set__has_countable_dispersion_set
-- brouwer-cantor-characterisation ⇒ ~has-cut-point
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.HasCutPoint X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__has_cut_point ((TopologyByExample.Homeomorph.hasCutPoint_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~has-dispersion-point
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.HasDispersionPoint X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__has_dispersion_point ((TopologyByExample.Homeomorph.hasDispersionPoint_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~has-focal-point
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.HasFocalPoint X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__has_focal_point ((TopologyByExample.Homeomorph.hasFocalPoint_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~has-generic-point
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.HasGenericPoint X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__has_generic_point ((TopologyByExample.Homeomorph.hasGenericPoint_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ has-nontrivial-convergent-sequence
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HasNontrivialConvergentSequence X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hasNontrivialConvergentSequence_iff h.some).2 v_cantor_set__has_nontrivial_convergent_sequence
-- brouwer-cantor-characterisation ⇒ hemicompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CompactTests.Hemicompact X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CompactTests.hemi_iff h.some).2 v_cantor_set__hemicompact
-- brouwer-cantor-characterisation ⇒ hereditarily-collectionwise-normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hereditaryCollectionwise_iff h.some).2 v_cantor_set__hereditarily_collectionwise_normal
-- brouwer-cantor-characterisation ⇒ ~hereditarily-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.HereditarilyConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__hereditarily_connected ((TopologyByExample.Homeomorph.hereditarilyConnectedSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ hereditarily-lindelof
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    HereditarilyLindelofSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hereditarilyLindelofSpace_iff h.some).2 v_cantor_set__hereditarily_lindelof
-- brouwer-cantor-characterisation ⇒ hereditarily-paracompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HereditarilyParacompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hereditarilyParacompactSpace_iff h.some).2 v_cantor_set__hereditarily_paracompact
-- brouwer-cantor-characterisation ⇒ hereditarily-realcompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HereditarilyRealcompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hereditaryRealcompact_iff h.some).2 v_cantor_set__hereditarily_realcompact
-- brouwer-cantor-characterisation ⇒ hereditarily-separable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HereditarilySeparableSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hereditarilySeparableSpace_iff h.some).2 v_cantor_set__hereditarily_separable
-- brouwer-cantor-characterisation ⇒ ~homeomorphism-fixed-point-property
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.HomeomorphismFixedPointProperty X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__homeomorphism_fixed_point_property ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ homogeneous
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.homogeneousSpace_iff h.some).2 v_cantor_set__homogeneous
-- brouwer-cantor-characterisation ⇒ ~hyperconnected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(PreirreducibleSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__hyperconnected ((TopologyByExample.Homeomorph.preirreducibleSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~indiscrete
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(IndiscreteTopology X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__indiscrete ((TopologyByExample.Homeomorph.indiscreteTopology_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ k-lindelof
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.CountableSubcover .compact X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.countableSubcover_iff h.some).2 v_cantor_set__k_lindelof
-- brouwer-cantor-characterisation ⇒ k-menger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__k_menger
-- brouwer-cantor-characterisation ⇒ k-omega-1-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CompactTests.KOmega false X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 v_cantor_set__k_omega_1_space
-- brouwer-cantor-characterisation ⇒ k-omega-3-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CompactTests.KOmega true X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 v_cantor_set__k_omega_3_space
-- brouwer-cantor-characterisation ⇒ k-rothberger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__k_rothberger
-- brouwer-cantor-characterisation ⇒ k1-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CompactTests.KOneHausdorff X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CompactTests.k1h_iff h.some).2 v_cantor_set__k1_hausdorff
-- brouwer-cantor-characterisation ⇒ k1-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    CompactlyCoherentSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CompactTests.coherent_iff h.some).2 v_cantor_set__k1_space
-- brouwer-cantor-characterisation ⇒ k2-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CompactTests.KTwoHausdorff X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CompactTests.k2h_iff h.some).2 v_cantor_set__k2_hausdorff
-- brouwer-cantor-characterisation ⇒ k2-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    CompactlyGeneratedSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.compactlyGenerated_iff h.some).2 v_cantor_set__k2_space
-- brouwer-cantor-characterisation ⇒ k3-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CompactTests.KThree X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CompactTests.three_iff h.some).2 v_cantor_set__k3_space
-- brouwer-cantor-characterisation ⇒ kc-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.KCSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.kcSpace_iff h.some).2 v_cantor_set__kc_space
-- brouwer-cantor-characterisation ⇒ kc-square
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.KCSquare X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.kcSquare_iff h.some).2 v_cantor_set__kc_square
-- brouwer-cantor-characterisation ⇒ ~lc-one
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalHomotopy.LCOne (X)) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__lc_one ((TopologyByExample.LocalHomotopy.LCOne.congr h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~lc
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(LocallyContractibleSpace (X)) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__lc ((TopologyByExample.LocalHomotopy.lc_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ limit-point-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.limitPointCompact_iff h.some).2 v_cantor_set__limit_point_compact
-- brouwer-cantor-characterisation ⇒ lindelof
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    LindelofSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.lindelofSpace_iff h.some).2 v_cantor_set__lindelof
-- brouwer-cantor-characterisation ⇒ linearly-orderable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.linearlyOrderable_iff h.some).2 v_cantor_set__linearly_orderable
-- brouwer-cantor-characterisation ⇒ ~locally-arc-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocallyArcConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__locally_arc_connected ((TopologyByExample.Homeomorph.locallyArcConnectedSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ locally-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    LocallyCompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.locallyCompactSpace_iff h.some).2 v_cantor_set__locally_compact
-- brouwer-cantor-characterisation ⇒ ~locally-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(LocallyConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__locally_connected ((TopologyByExample.Homeomorph.locallyConnectedSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~locally-contractible
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalHomotopy.LocalContractible (X)) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__locally_contractible ((TopologyByExample.LocalHomotopy.LocalContractible.congr h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~locally-countable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocallyCountableSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__locally_countable ((TopologyByExample.Homeomorph.locallyCountableSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~locally-embedded-arc-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.EmbeddedArcs.Local X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__locally_embedded_arc_connected ((TopologyByExample.EmbeddedArcs.local_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~locally-euclidean-half-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalModels.Variable true X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__locally_euclidean_half_space ((TopologyByExample.LocalModels.variable_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~locally-euclidean
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalModels.Variable false X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__locally_euclidean ((TopologyByExample.LocalModels.variable_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~locally-finite
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocallyFiniteSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__locally_finite ((TopologyByExample.Homeomorph.locallyFiniteSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~locally-half-line
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__locally_half_line ((TopologyByExample.LocalModels.charts_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ locally-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocallyHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.locallyHausdorffSpace_iff h.some).2 v_cantor_set__locally_hausdorff
-- brouwer-cantor-characterisation ⇒ locally-metrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocallyMetrizableSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.locallyMetrizableSpace_iff h.some).2 v_cantor_set__locally_metrizable
-- brouwer-cantor-characterisation ⇒ ~locally-n-euclidean-half-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalModels.Fixed true X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__locally_n_euclidean_half_space ((TopologyByExample.LocalModels.fixed_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~locally-n-euclidean
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalModels.Fixed false X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__locally_n_euclidean ((TopologyByExample.LocalModels.fixed_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~locally-one-euclidean
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalModels.Charts X ℝ) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__locally_one_euclidean ((TopologyByExample.LocalModels.charts_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ locally-orderable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocallyOrderableSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.locallyOrderableSpace_iff h.some).2 v_cantor_set__locally_orderable
-- brouwer-cantor-characterisation ⇒ ~locally-path-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(LocallyPathConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__locally_path_connected ((TopologyByExample.Homeomorph.locallyPathConnectedSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ locally-pseudometrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocallyPseudoMetrizableSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.locallyPseudoMetrizable_iff h.some).2 v_cantor_set__locally_pseudometrizable
-- brouwer-cantor-characterisation ⇒ locally-relatively-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocallyRelativelyCompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.locallyRelativelyCompactSpace_iff h.some).2 v_cantor_set__locally_relatively_compact
-- brouwer-cantor-characterisation ⇒ ~locally-simply-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalHomotopy.LocalSimple (X)) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__locally_simply_connected ((TopologyByExample.LocalHomotopy.LocalSimple.congr h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ markov-k-menger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .compact .fin .current X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__markov_k_menger
-- brouwer-cantor-characterisation ⇒ markov-k-rothberger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .compact .one .current X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__markov_k_rothberger
-- brouwer-cantor-characterisation ⇒ markov-menger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .point .fin .current X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__markov_menger
-- brouwer-cantor-characterisation ⇒ ~markov-rothberger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CoverGames.Wins .point .one .current X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__markov_rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ menger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__menger
-- brouwer-cantor-characterisation ⇒ meta-lindelof
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.MetaLindelofSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.metaL_iff h.some).2 v_cantor_set__meta_lindelof
-- brouwer-cantor-characterisation ⇒ metacompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.MetacompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.metacompactSpace_iff h.some).2 v_cantor_set__metacompact
-- brouwer-cantor-characterisation ⇒ metrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologicalSpace.MetrizableSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.metrizableSpace_iff h.some).2 v_cantor_set__metrizable
-- brouwer-cantor-characterisation ⇒ monotonically-normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.MonotonicallyNormalSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.monotoneNormal_iff h.some).2 v_cantor_set__monotonically_normal
-- brouwer-cantor-characterisation ⇒ moore-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Develop.Moore X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Develop.moore_iff h.some).2 v_cantor_set__moore_space
-- brouwer-cantor-characterisation ⇒ ~noetherian
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologicalSpace.NoetherianSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__noetherian ((TopologyByExample.Homeomorph.noetherianSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ nondegenerate
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    Nontrivial X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.nontrivial_iff h.some).2 v_cantor_set__nondegenerate
-- brouwer-cantor-characterisation ⇒ normal-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    NormalSpace X ∧ T2Space X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.PropertyCombinations.NormalHausdorff.invariant h.some).2 v_cantor_set__normal_hausdorff
-- brouwer-cantor-characterisation ⇒ normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    NormalSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.normalSpace_iff h.some).2 v_cantor_set__normal
-- brouwer-cantor-characterisation ⇒ ~nowhere-locally-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__nowhere_locally_compact ((TopologyByExample.Homeomorph.nowhereLocallyCompactSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ omega-bounded
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ∀ s : Set X, s.Countable → IsCompact (closure s) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.omegaBounded_iff h.some).2 v_cantor_set__omega_bounded
-- brouwer-cantor-characterisation ⇒ omega-lindelof
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.CountableSubcover .omega X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.countableSubcover_iff h.some).2 v_cantor_set__omega_lindelof
-- brouwer-cantor-characterisation ⇒ omega-menger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__omega_menger
-- brouwer-cantor-characterisation ⇒ ~omega-rothberger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__omega_rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~open-components
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__open_components ((TopologyByExample.LocalHomotopy.OpenComponents.congr h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ open-orbits
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.OpenOrbitsSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.openOrbitsSpace_iff h.some).2 v_cantor_set__open_orbits
-- brouwer-cantor-characterisation ⇒ ~open-path-components
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__open_path_components ((TopologyByExample.LocalHomotopy.OpenPathComponents.congr h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~ordinal-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.OrdinalTopologySpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__ordinal_space ((TopologyByExample.Homeomorph.ordinalTopology_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~p-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.PSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__p_space ((TopologyByExample.Homeomorph.pSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ para-lindelof
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.ParaLindelofSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.para_iff h.some).2 v_cantor_set__para_lindelof
-- brouwer-cantor-characterisation ⇒ paracompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ParacompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.paracompactSpace_iff h.some).2 v_cantor_set__paracompact
-- brouwer-cantor-characterisation ⇒ ~partition-topology
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.PartitionTopologySpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__partition_topology ((TopologyByExample.Homeomorph.partitionTopology_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~path-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.PathPreconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__path_connected ((TopologyByExample.Homeomorph.pathPreconnectedSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ perfectly-normal-t1
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    PerfectlyNormalSpace X ∧ T1Space X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.invariant h.some).2 v_cantor_set__perfectly_normal_t1
-- brouwer-cantor-characterisation ⇒ perfectly-normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    PerfectlyNormalSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.perfectlyNormalSpace_iff h.some).2 v_cantor_set__perfectly_normal
-- brouwer-cantor-characterisation ⇒ polish
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.PropertyCombinations.Polish.invariant h.some).2 v_cantor_set__polish
-- brouwer-cantor-characterisation ⇒ proximal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.ProximalSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.ProximalSpace.invariant h.some).2 v_cantor_set__proximal
-- brouwer-cantor-characterisation ⇒ pseudocompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.PseudocompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.pseudocompactSpace_iff h.some).2 v_cantor_set__pseudocompact
-- brouwer-cantor-characterisation ⇒ pseudometrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologicalSpace.PseudoMetrizableSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.pseudoMetrizable_iff h.some).2 v_cantor_set__pseudometrizable
-- brouwer-cantor-characterisation ⇒ pseudonormal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.PseudonormalSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.PseudonormalSpace.invariant h.some).2 v_cantor_set__pseudonormal
-- brouwer-cantor-characterisation ⇒ pseudoradial
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.RadialMore.Pseudo X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.RadialMore.pseudo_iff h.some).2 v_cantor_set__pseudoradial
-- brouwer-cantor-characterisation ⇒ punctiform
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.PunctiformSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.punctiformSpace_iff h.some).2 v_cantor_set__punctiform
-- brouwer-cantor-characterisation ⇒ quasi-sober
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    QuasiSober X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.quasiSober_iff h.some).2 v_cantor_set__quasi_sober
-- brouwer-cantor-characterisation ⇒ r0
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    R0Space X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.r0Space_iff h.some).2 v_cantor_set__r0
-- brouwer-cantor-characterisation ⇒ r1
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    R1Space X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.r1_iff h.some).2 v_cantor_set__r1
-- brouwer-cantor-characterisation ⇒ radial
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.RadialSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.radialSpace_iff h.some).2 v_cantor_set__radial
-- brouwer-cantor-characterisation ⇒ ~rationally-acyclic
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.RationallyAcyclicSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__rationally_acyclic ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~real-tvs-topology
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.RealVectorTopologySpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__real_tvs_topology ((TopologyByExample.Homeomorph.vectorTopology_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ realcompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.RealcompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.realcompactSpace_iff h.some).2 v_cantor_set__realcompact
-- brouwer-cantor-characterisation ⇒ regular-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    RegularSpace X ∧ T2Space X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.PropertyCombinations.RegularHausdorff.invariant h.some).2 v_cantor_set__regular_hausdorff
-- brouwer-cantor-characterisation ⇒ regular
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    RegularSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.regularSpace_iff h.some).2 v_cantor_set__regular
-- brouwer-cantor-characterisation ⇒ ~rigid
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.RigidSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__rigid ((TopologyByExample.Homeomorph.rigidSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~rothberger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~scattered
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.ScatteredSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__scattered ((TopologyByExample.Homeomorph.scatteredSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~scott
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.ScottTopologySpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__scott ((TopologyByExample.Homeomorph.scottTopologySpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ second-category
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬ IsMeagre (Set.univ : Set X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.secondCategory_iff h.some).2 v_cantor_set__second_category
-- brouwer-cantor-characterisation ⇒ semi-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SemiHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.SemiHausdorffSpace.invariant h.some).2 v_cantor_set__semi_hausdorff
-- brouwer-cantor-characterisation ⇒ ~semilocally-contractible
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__semilocally_contractible ((TopologyByExample.LocalHomotopy.SemiContractible.congr h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ semilocally-simply-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.LocalHomotopy.SemiSimple (X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.LocalHomotopy.SemiSimple.congr h.some).2 v_cantor_set__semilocally_simply_connected
-- brouwer-cantor-characterisation ⇒ semimetrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Develop.Semi X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Develop.semi_iff h.some).2 v_cantor_set__semimetrizable
-- brouwer-cantor-characterisation ⇒ semiregular
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SemiregularSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.semiregularSpace_iff h.some).2 v_cantor_set__semiregular
-- brouwer-cantor-characterisation ⇒ separable-compression
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SeparableCompression X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.separableCompression_iff h.some).2 v_cantor_set__separable_compression
-- brouwer-cantor-characterisation ⇒ separable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologicalSpace.SeparableSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.separableSpace_iff h.some).2 v_cantor_set__separable
-- brouwer-cantor-characterisation ⇒ sequential
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    SequentialSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.sequentialSpace_iff h.some).2 v_cantor_set__sequential
-- brouwer-cantor-characterisation ⇒ sequentially-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    SeqCompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.seqCompactSpace_iff h.some).2 v_cantor_set__sequentially_compact
-- brouwer-cantor-characterisation ⇒ ~sequentially-discrete
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.SequentiallyDiscreteSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__sequentially_discrete ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ shrinking
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.ShrinkingSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.shrinking_iff h.some).2 v_cantor_set__shrinking
-- brouwer-cantor-characterisation ⇒ sigma-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    SigmaCompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.sigmaCompactSpace_iff h.some).2 v_cantor_set__sigma_compact
-- brouwer-cantor-characterisation ⇒ ~sigma-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.RadialMore.SigmaConnected X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__sigma_connected ((TopologyByExample.RadialMore.sigma_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ sigma-locally-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.sigmaLocallyCompact_iff h.some).2 v_cantor_set__sigma_locally_compact
-- brouwer-cantor-characterisation ⇒ sigma-locally-finite-base
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SigmaLocallyFiniteBase X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.sigmaLocallyFiniteBase_iff h.some).2 v_cantor_set__sigma_locally_finite_base
-- brouwer-cantor-characterisation ⇒ sigma-locally-finite-k-network
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SigmaLocallyFiniteKNetwork X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.SigmaLocallyFiniteKNetwork.invariant h.some).2 v_cantor_set__sigma_locally_finite_k_network
-- brouwer-cantor-characterisation ⇒ sigma-locally-finite-network
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SigmaLocallyFiniteNetwork X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.SigmaLocallyFiniteNetwork.invariant h.some).2 v_cantor_set__sigma_locally_finite_network
-- brouwer-cantor-characterisation ⇒ sigma-relatively-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.SigmaRelative X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.sigmaRelative_iff h.some).2 v_cantor_set__sigma_relatively_compact
-- brouwer-cantor-characterisation ⇒ sigma-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Networks.Sigma.invariant h.some).2 v_cantor_set__sigma_space
-- brouwer-cantor-characterisation ⇒ ~simply-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(SimplyConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__simply_connected ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ sober
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SoberSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.soberSpace_iff h.some).2 v_cantor_set__sober
-- brouwer-cantor-characterisation ⇒ spectral
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    SpectralSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Spectral.invariant h.some).2 v_cantor_set__spectral
-- brouwer-cantor-characterisation ⇒ stone-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.PropertyCombinations.StoneSpace.invariant h.some).2 v_cantor_set__stone_space
-- brouwer-cantor-characterisation ⇒ ~stonean
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__stonean ((TopologyByExample.PropertyCombinations.Stonean.invariant h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ strategically-k-menger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .compact .fin .history X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__strategically_k_menger
-- brouwer-cantor-characterisation ⇒ strategically-k-rothberger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .compact .one .history X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__strategically_k_rothberger
-- brouwer-cantor-characterisation ⇒ strategically-menger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CoverGames.Wins .point .fin .history X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__strategically_menger
-- brouwer-cantor-characterisation ⇒ ~strategically-rothberger
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CoverGames.Wins .point .one .history X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__strategically_rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ strongly-2-homogeneous
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.StronglyTwoHomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.stronglyTwoHomogeneousSpace_iff h.some).2 v_cantor_set__strongly_2_homogeneous
-- brouwer-cantor-characterisation ⇒ strongly-choquet
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.StronglyChoquetSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.StronglyChoquetSpace.invariant h.some).2 v_cantor_set__strongly_choquet
-- brouwer-cantor-characterisation ⇒ strongly-collectionwise-normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.StronglyCollectionwiseNormalSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.stronglyCollectionwise_iff h.some).2 v_cantor_set__strongly_collectionwise_normal
-- brouwer-cantor-characterisation ⇒ ~strongly-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.StronglyConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__strongly_connected ((TopologyByExample.Homeomorph.stronglyConnectedSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ strongly-kc
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.StronglyKCSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.stronglyKCSpace_iff h.some).2 v_cantor_set__strongly_kc
-- brouwer-cantor-characterisation ⇒ strongly-locally-homogeneous
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.StronglyLocallyHomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.stronglyLocallyHomogeneousSpace_iff h.some).2 v_cantor_set__strongly_locally_homogeneous
-- brouwer-cantor-characterisation ⇒ strongly-paracompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.StronglyParacompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.strong_iff h.some).2 v_cantor_set__strongly_paracompact
-- brouwer-cantor-characterisation ⇒ strongly-zero-dimensional
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.StronglyZeroDimensionalSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.stronglyZeroDimensional_iff h.some).2 v_cantor_set__strongly_zero_dimensional
-- brouwer-cantor-characterisation ⇒ submetacompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SubmetacompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.submeta_iff h.some).2 v_cantor_set__submetacompact
-- brouwer-cantor-characterisation ⇒ submetrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SubmetrizableSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.submetrizableSpace_iff h.some).2 v_cantor_set__submetrizable
-- brouwer-cantor-characterisation ⇒ subparacompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.SubparacompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.subpara_iff h.some).2 v_cantor_set__subparacompact
-- brouwer-cantor-characterisation ⇒ ~subsingleton
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(Subsingleton X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__subsingleton ((TopologyByExample.Homeomorph.subsingleton_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ symmetrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.Develop.Symmetrizable X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Develop.symm_iff h.some).2 v_cantor_set__symmetrizable
-- brouwer-cantor-characterisation ⇒ t-d
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.TDSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.tdSpace_iff h.some).2 v_cantor_set__t_d
-- brouwer-cantor-characterisation ⇒ t0
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    T0Space X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.t0Space_iff h.some).2 v_cantor_set__t0
-- brouwer-cantor-characterisation ⇒ t2
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    T2Space X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.t2Space_iff h.some).2 v_cantor_set__t2
-- brouwer-cantor-characterisation ⇒ ~topological-manifold-with-boundary
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalModels.Manifold true X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__topological_manifold_with_boundary ((TopologyByExample.LocalModels.manifold_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~topological-manifold
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalModels.Manifold false X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__topological_manifold ((TopologyByExample.LocalModels.manifold_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~toronto
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.TorontoSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__toronto ((TopologyByExample.TorontoSpace.invariant h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ torsion-free-fundamental-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff h.some).2 v_cantor_set__torsion_free_fundamental_group
-- brouwer-cantor-characterisation ⇒ torsion-free-homology
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.TorsionFreeHomologySpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff h.some).2 v_cantor_set__torsion_free_homology
-- brouwer-cantor-characterisation ⇒ ~torsion-homeomorphism-group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.TorsionHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__torsion_homeomorphism_group ((TopologyByExample.Homeomorph.torsionHomeomorphismGroup_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ totally-disconnected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TotallyDisconnectedSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.totallyDisconnectedSpace_iff h.some).2 v_cantor_set__totally_disconnected
-- brouwer-cantor-characterisation ⇒ totally-path-disconnected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.TotallyPathDisconnectedSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.totallyPathDisconnectedSpace_iff h.some).2 v_cantor_set__totally_path_disconnected
-- brouwer-cantor-characterisation ⇒ totally-separated
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TotallySeparatedSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.totallySeparatedSpace_iff h.some).2 v_cantor_set__totally_separated
-- brouwer-cantor-characterisation ⇒ trivial-first-homology
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.TrivialFirstHomologySpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff h.some).2 v_cantor_set__trivial_first_homology
-- brouwer-cantor-characterisation ⇒ tychonoff-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    CompletelyRegularSpace X ∧ T2Space X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.PropertyCombinations.Tychonoff.invariant h.some).2 v_cantor_set__tychonoff_space
-- brouwer-cantor-characterisation ⇒ ~ultraconnected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.UltraconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__ultraconnected ((TopologyByExample.Homeomorph.ultraconnectedSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ultrametrizable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.UltrametrizableSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.ultrametrizable_iff h.some).2 v_cantor_set__ultrametrizable
-- brouwer-cantor-characterisation ⇒ ultranormal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.UltranormalSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.ultranormal_iff h.some).2 v_cantor_set__ultranormal
-- brouwer-cantor-characterisation ⇒ ultraparacompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.UltraparacompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.ultra_iff h.some).2 v_cantor_set__ultraparacompact
-- brouwer-cantor-characterisation ⇒ ~unique-path-class
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(IsEmpty X ∨ SimplyConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__unique_path_class ((TopologyByExample.Homeomorph.uniquePathClass_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ unique-sequential-limits
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.UniqueSequentialLimitsSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff h.some).2 v_cantor_set__unique_sequential_limits
-- brouwer-cantor-characterisation ⇒ ~uniquely-homogeneous
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.UniquelyHomogeneousSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__uniquely_homogeneous ((TopologyByExample.Homeomorph.uniquelyHomogeneousSpace_iff h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ urysohn
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    T25Space X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.t25Space_iff h.some).2 v_cantor_set__urysohn
-- brouwer-cantor-characterisation ⇒ van-douwen-d-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.VanDouwenDSpace (X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.TargetSpaceClosures.vanDouwenDSpace_iff h.some).2 v_cantor_set__van_douwen_d_space
-- brouwer-cantor-characterisation ⇒ w-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.WSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.WSpace.invariant h.some).2 v_cantor_set__w_space
-- brouwer-cantor-characterisation ⇒ weak-hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.WeakHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.weakHausdorff_iff h.some).2 v_cantor_set__weak_hausdorff
-- brouwer-cantor-characterisation ⇒ ~weakly-contractible
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__weakly_contractible ((TopologyByExample.LocalHomotopy.WeakContractible.congr h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ weakly-first-countable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.RadialMore.Weak X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.RadialMore.weak_iff h.some).2 v_cantor_set__weakly_first_countable
-- brouwer-cantor-characterisation ⇒ weakly-infinite-dimensional
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.weaklyInfiniteDimensionalSpace_iff h.some).2 v_cantor_set__weakly_infinite_dimensional
-- brouwer-cantor-characterisation ⇒ weakly-lindelof
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.WeaklyLindelofSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.WeaklyLindelofSpace.invariant h.some).2 v_cantor_set__weakly_lindelof
-- brouwer-cantor-characterisation ⇒ weakly-locally-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    WeaklyLocallyCompactSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.weaklyLocallyCompactSpace_iff h.some).2 v_cantor_set__weakly_locally_compact
-- brouwer-cantor-characterisation ⇒ ~weakly-locally-contractible
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__weakly_locally_contractible ((TopologyByExample.LocalHomotopy.WeakLocalContractible.congr h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ ~weakly-locally-simply-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__weakly_locally_simply_connected ((TopologyByExample.LocalHomotopy.WeakLocalSimple.congr h.some).1 hx)
-- brouwer-cantor-characterisation ⇒ weight-at-most-c
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.WeightAtMostContinuum X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.weightAtMostContinuum_iff h.some).2 v_cantor_set__weight_at_most_c
-- brouwer-cantor-characterisation ⇒ well-based
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.RadialMore.WellBased X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.RadialMore.well_iff h.some).2 v_cantor_set__well_based
-- brouwer-cantor-characterisation ⇒ well-filtered
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.WellFilteredSpace X := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.wellFilteredSpace_iff h.some).2 v_cantor_set__well_filtered
-- brouwer-cantor-characterisation ⇒ ~zero-set-f-space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.ZeroSetFSpace X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__zero_set_f_space ((TopologyByExample.Homeomorph.zeroSetFSpace_iff h.some).1 hx)

end TopologyByExample.Generated.ContentCheck.Induced00
