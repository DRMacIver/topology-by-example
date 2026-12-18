/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.Sparse
public import TopologyByExample.Generated.StudyTheory.Core
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Cardinals.Basic
import TopologyByExample.ForbiddenTriples.Cardinals
import TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
import TopologyByExample.ForbiddenTriples.LocalCharts
import TopologyByExample.ForbiddenTriples.LocalSpheres
import TopologyByExample.ForbiddenTriples.LocalTransitive
import TopologyByExample.ForbiddenTriples.Separation
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.BaireSpace
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
import TopologyByExample.Spaces.CWCompactLandmarks
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.CWThetaProductsCircle
import TopologyByExample.Spaces.CWWild
import TopologyByExample.Spaces.CWWildCylinder
import TopologyByExample.Spaces.CWWildOrbits
import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
import TopologyByExample.Spaces.ClosureComplementOriginal
import TopologyByExample.Spaces.CollapsedBernstein
import TopologyByExample.Spaces.DiscreteNat
import TopologyByExample.Spaces.DuncanSpace
import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
import TopologyByExample.Spaces.FranklinRajagopalanSums
import TopologyByExample.Spaces.HalfOpenInterval
import TopologyByExample.Spaces.NovakCompleteNormal
import TopologyByExample.Spaces.NovakPair
import TopologyByExample.Spaces.NovakProperties
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
import TopologyByExample.Spaces.RigidContinuumCube
import TopologyByExample.Spaces.SplitIntervalPseudoArc
import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcObstructions
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.AuxiliaryStudyTheorems
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.CWCompactTheorems
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.CdhOrbits
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
import TopologyByExample.Theorems.CompactBiconnectedObstructions
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactInterior
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.ConvexLocalArcs
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.CutMore
import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryLandmarks
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.DoubleUltrafilterWeakHausdorff
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.EuclideanEmbedding
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExistingCharacterisations
import TopologyByExample.Theorems.ExtensionHSpace
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FewOrbitActions
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.GeneralTopologyDefinitions
import TopologyByExample.Theorems.GoSpaceAndStronglyParacompact
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HemicompactKOmega
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphInvariance
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LocalOrder
import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.NormalDimension
import TopologyByExample.Theorems.OneManifoldClassification
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.OrderTopology
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PathClasses
import TopologyByExample.Theorems.PathlessDegreeZero
import TopologyByExample.Theorems.PathlessHomology
import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesOrderDim
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PropertyCombinations
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.PunctiformActions
import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.SampleTrivialResolutions
import TopologyByExample.Theorems.SemimetrizableProperties
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SharpOrbits
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SizeThreeGapResolutions
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
import TopologyByExample.Theorems.SmallCardinalityPathDisconnected
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SmallPropertySets
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SumOpenPathComponents
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TargetSpaceClosures
import TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy
import TopologyByExample.Theorems.TotallySeparatedInversion
import TopologyByExample.Theorems.TriageBatch2Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedBiconnected
import TopologyByExample.Theorems.UltraconnectedDispersion
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UltranormalAndRealcompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UniqueTranslations
import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.WeightBounds
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroDimAndScatteredChar
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets

/-!
# Shared study theory proof shard 07 (clauses 2422..2766)

Generated by `tools/gen_study_bundles.py`.

The generator was written by Codex (OpenAI's AI model), Claude (Anthropic's AI model),
and Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/
-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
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
open TopologyByExample.Slices TopologyByExample.Slices.Sparse TopologyByExample.Generated.StudyTheory.Core
set_option maxRecDepth 20000
public section
namespace TopologyByExample.Generated.StudyTheory.Shard07
universe u
open Set Filter Topology Cardinal
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_discrete_naturals__discrete : DiscreteTopology ℕ := by
  have fv_2 (X : Type) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] : DiscreteTopology X := by
    exact inferInstance
  have hc_1 : Countable ℕ := inferInstance
  have hc_2 : Infinite ℕ := inferInstance
  exact fv_2 (X := ℕ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_discrete_naturals__finite : ¬(Finite ℕ) := by
  have fv_3 (X : Type) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] : ¬(Finite X) := by
    exact Infinite.not_finite
  have hc_1 : Countable ℕ := inferInstance
  have hc_2 : Infinite ℕ := inferInstance
  exact fv_3 (X := ℕ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_discrete_naturals__compact : ¬(CompactSpace ℕ) := by
  have i_4 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → (CompactSpace X) → Finite X := by
    intro h1 h2
    exact (finite_of_compact_of_discrete : Finite X)
  exact fun hj ↦ v_discrete_naturals__finite (i_4 ℕ v_discrete_naturals__discrete hj)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_baire_space__menger : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence (ℕ → ℕ)) := by
  have tr_1 (X : Type) [TopologicalSpace X] : ((TopologyByExample.CoverGames.Wins .point .fin .sequence (ℕ → X)) → (CompactSpace X)) := TopologyByExample.CoverGames.compact_of_power
  exact fun htarget ↦ v_discrete_naturals__compact ((tr_1 ℕ) htarget)
private theorem v_baire_space__toronto : ¬(TopologyByExample.TorontoSpace (ℕ → ℕ)) := TopologyByExample.TargetSpaceClosures.not_toronto_baireSpace
private theorem v_cantor_set__admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem v_rationals__admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_cantor_set_times_rationals__admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × ℚ) := by
  have _ : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := v_cantor_set__admits_topological_group_structure
  have _ : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := v_rationals__admits_topological_group_structure
  have tr_5 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.AdmitsTopologicalGroupStructure Y] : TopologyByExample.AdmitsTopologicalGroupStructure (X × Y) := TopologyByExample.PolishSpaces.prod_admitsTopologicalGroupStructure
  exact tr_5 (ℕ → Bool) ℚ
private theorem v_cantor_set_times_rationals__rothberger : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence ((ℕ → Bool) × ℚ)) := TopologyByExample.TargetSpaceClosures.not_rothberger_cantorSet_prod
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_cantor_set_times_rationals__omega_rothberger : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence ((ℕ → Bool) × ℚ)) := by
  have i_6 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .omega .one .sequence X) → TopologyByExample.CoverGames.Wins .point .one .sequence X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_4 _ _ h1 hn) : TopologyByExample.CoverGames.Wins .point .one .sequence X)
  exact fun hj ↦ v_cantor_set_times_rationals__rothberger (i_6 ((ℕ → Bool) × ℚ) hj)
private theorem v_cantor_set_times_rationals__toronto : ¬(TopologyByExample.TorontoSpace ((ℕ → Bool) × ℚ)) := TopologyByExample.TargetSpaceClosures.not_toronto_cantorSet_prod_rat
private theorem v_cantor_set__rothberger : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence (ℕ → Bool)) := TopologyByExample.TargetSpaceClosures.not_rothberger_cantorSet
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_cantor_set__omega_rothberger : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence (ℕ → Bool)) := by
  have i_7 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .omega .one .sequence X) → TopologyByExample.CoverGames.Wins .point .one .sequence X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_4 _ _ h1 hn) : TopologyByExample.CoverGames.Wins .point .one .sequence X)
  exact fun hj ↦ v_cantor_set__rothberger (i_7 (ℕ → Bool) hj)
private theorem v_circle__admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_circle__abelian_fundamental_group : TopologyByExample.AbelianFundamentalGroupSpace Circle := by
  have i_8 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.AbelianFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.admitsTopologicalGroupStructure_abelianFundamentalGroup : TopologyByExample.AbelianFundamentalGroupSpace X)
  exact (i_8 Circle v_circle__admits_topological_group_structure)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_circle__bihomogeneous : TopologyByExample.BihomogeneousSpace Circle := by
  have i_9 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.BihomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous : TopologyByExample.BihomogeneousSpace X)
  exact (i_9 Circle v_circle__admits_topological_group_structure)
private theorem v_circle__torsion_homeomorphism_group : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_circle__abelian_homeomorphism_group : ¬(TopologyByExample.AbelianHomeomorphismGroup Circle) := by
  have i_10 (X : Type) [TopologicalSpace X] : (TopologyByExample.BihomogeneousSpace X) → (TopologyByExample.AbelianHomeomorphismGroup X) → TopologyByExample.TorsionHomeomorphismGroup X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.bihomogeneous_abelian_torsion : TopologyByExample.TorsionHomeomorphismGroup X)
  exact fun hj ↦ v_circle__torsion_homeomorphism_group (i_10 Circle v_circle__bihomogeneous hj)
private theorem v_circle__trivial_first_homology : ¬(TopologyByExample.TrivialFirstHomologySpace Circle) := TopologyByExample.CWManifolds.circle_not_trivialFirstHomology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_circle__acyclic : ¬(TopologyByExample.AcyclicSpace Circle) := by
  have i_11 (X : Type) [TopologicalSpace X] : (TopologyByExample.AcyclicSpace X) → TopologyByExample.TrivialFirstHomologySpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.acyclic_trivialFirstHomology : TopologyByExample.TrivialFirstHomologySpace X)
  exact fun hj ↦ v_circle__trivial_first_homology (i_11 Circle hj)
private theorem v_circle__aspherical : TopologyByExample.AsphericalSpace Circle := TopologyByExample.CWManifolds.circle_aspherical
private theorem v_circle__countable_dense_homogeneous : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
private theorem v_circle__dim_at_most_one : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_circle__finite_dimensional : TopologyByExample.FiniteDimensionalSpace Circle := by
  have i_12 (X : Type) [TopologicalSpace X] : (TopologyByExample.DimAtMostOneSpace X) → TopologyByExample.FiniteDimensionalSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional : TopologyByExample.FiniteDimensionalSpace X)
  exact (i_12 Circle v_circle__dim_at_most_one)
private theorem v_circle__embeddable_in_euclidean_space : TopologyByExample.EuclideanEmbeddable Circle := TopologyByExample.TargetSpaceClosures.euclideanEmbeddable_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_circle__second_countable : SecondCountableTopology Circle := by
  have i_13 (X : Type) [TopologicalSpace X] : (TopologyByExample.EuclideanEmbeddable X) → SecondCountableTopology X := by
    intro h1
    exact (TopologyByExample.EuclideanEmbeddable.second_countable : SecondCountableTopology X)
  exact (i_13 Circle v_circle__embeddable_in_euclidean_space)
private theorem v_circle__metrizable : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_circle__regular : RegularSpace Circle := by
  have i_14 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → RegularSpace X := by
    intro h1
    exact (inferInstance : RegularSpace X)
  exact (i_14 Circle v_circle__metrizable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_circle__countable_dimensional : TopologyByExample.CountableDimensionalSpace Circle := by
  have i_15 (X : Type) [TopologicalSpace X] : (TopologyByExample.FiniteDimensionalSpace X) → (SecondCountableTopology X) → (RegularSpace X) → TopologyByExample.CountableDimensionalSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional : TopologyByExample.CountableDimensionalSpace X)
  exact (i_15 Circle v_circle__finite_dimensional v_circle__second_countable v_circle__regular)
private theorem v_circle__cw_complex : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
private theorem v_circle__has_countable_dispersion_set : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
private theorem v_circle__weakly_contractible : ¬(TopologyByExample.LocalHomotopy.WeakContractible (Circle)) := TopologyByExample.TargetSpaceClosures.not_weakContractible_circle
private theorem v_unit_interval__linearly_orderable : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__abelian_fundamental_group : TopologyByExample.AbelianFundamentalGroupSpace unitInterval := by
  have i_16 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.AbelianFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.linearlyOrderable_abelianFundamentalGroup h1 : TopologyByExample.AbelianFundamentalGroupSpace X)
  exact (i_16 unitInterval v_unit_interval__linearly_orderable)
private theorem v_unit_interval__abelian_homeomorphism_group : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
private theorem v_unit_interval__contractible : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__acyclic : TopologyByExample.AcyclicSpace unitInterval := by
  have i_17 (X : Type) [TopologicalSpace X] : (ContractibleSpace X) → TopologyByExample.AcyclicSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.contractible_acyclic : TopologyByExample.AcyclicSpace X)
  exact (i_17 unitInterval v_unit_interval__contractible)
private theorem v_unit_interval__homogeneous : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__bihomogeneous : ¬(TopologyByExample.BihomogeneousSpace unitInterval) := by
  have i_18 (X : Type) [TopologicalSpace X] : (TopologyByExample.BihomogeneousSpace X) → TopologyByExample.HomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.bihomogeneous_homogeneous : TopologyByExample.HomogeneousSpace X)
  exact fun hj ↦ v_unit_interval__homogeneous (i_18 unitInterval hj)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__admits_topological_group_structure : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) := by
  have i_19 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.BihomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous : TopologyByExample.BihomogeneousSpace X)
  exact fun hj ↦ v_unit_interval__bihomogeneous (i_19 unitInterval hj)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__aspherical : TopologyByExample.AsphericalSpace unitInterval := by
  have i_20 (X : Type) [TopologicalSpace X] : (ContractibleSpace X) → TopologyByExample.AsphericalSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.contractible_aspherical : TopologyByExample.AsphericalSpace X)
  exact (i_20 unitInterval v_unit_interval__contractible)
private theorem v_unit_interval__compact : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
private theorem c_unit_interval__nonempty : Nonempty unitInterval := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__complete_linearly_orderable : ∃ o : CompleteLinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := by
  have i_21 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (Nonempty X) → ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder := by
    intro h1 h2 c1
    exact (TopologyByExample.exists_completeLinearOrder_of_compactSpace h2 : ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder)
  exact (i_21 unitInterval v_unit_interval__compact v_unit_interval__linearly_orderable c_unit_interval__nonempty)
private theorem v_unit_interval__countable_homeomorphism_group : ¬(TopologyByExample.CountableHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_countableHomeo
private theorem v_unit_interval__cw_complex : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
private theorem v_unit_interval__locally_euclidean : ¬(TopologyByExample.LocalModels.Variable false unitInterval) := TopologyByExample.TargetSpaceClosures.not_locallyEuclidean_unitInterval
private theorem v_unit_interval__torsion_homeomorphism_group : ¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_torsion
private theorem v_unit_interval__locally_half_line : TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ)) := TopologyByExample.LocalModels.interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__locally_n_euclidean_half_space : TopologyByExample.LocalModels.Fixed true unitInterval := by
  have i_22 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) → TopologyByExample.LocalModels.Fixed true X := by
    intro h1
    exact (TopologyByExample.LocalModels.half_fixed h1 : TopologyByExample.LocalModels.Fixed true X)
  exact (i_22 unitInterval v_unit_interval__locally_half_line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__locally_euclidean_half_space : TopologyByExample.LocalModels.Variable true unitInterval := by
  have i_23 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed true X) → TopologyByExample.LocalModels.Variable true X := by
    intro h1
    exact (TopologyByExample.LocalModels.Fixed.variable h1 : TopologyByExample.LocalModels.Variable true X)
  exact (i_23 unitInterval v_unit_interval__locally_n_euclidean_half_space)
private theorem v_real_line__sigma_locally_compact : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__sigma_compact : SigmaCompactSpace ℝ := by
  have i_24 (X : Type) [TopologicalSpace X] : (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) → SigmaCompactSpace X := by
    intro h1
    exact (TopologyByExample.sigmaCompactSpace_of_sigmaLocallyCompact h1 : SigmaCompactSpace X)
  exact (i_24 ℝ v_real_line__sigma_locally_compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__sigma_relatively_compact : TopologyByExample.CoverGames.SigmaRelative ℝ := by
  have i_25 (X : Type) [TopologicalSpace X] : (SigmaCompactSpace X) → TopologyByExample.CoverGames.SigmaRelative X := by
    intro h1
    exact (TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact : TopologyByExample.CoverGames.SigmaRelative X)
  exact (i_25 ℝ v_real_line__sigma_compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__markov_menger : TopologyByExample.CoverGames.Wins .point .fin .current ℝ := by
  have i_26 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.SigmaRelative X) → TopologyByExample.CoverGames.Wins .point .fin .current X := by
    intro h1
    exact (TopologyByExample.CoverGames.markov_of_sigmaRelative : TopologyByExample.CoverGames.Wins .point .fin .current X)
  exact (i_26 ℝ v_real_line__sigma_relatively_compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__2_markov_menger : TopologyByExample.CoverGames.Wins .point .fin .two ℝ := by
  have i_27 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .point .fin .current X) → TopologyByExample.CoverGames.Wins .point .fin .two X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.two h1 : TopologyByExample.CoverGames.Wins .point .fin .two X)
  exact (i_27 ℝ v_real_line__markov_menger)
private theorem v_real_line__admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__abelian_fundamental_group : TopologyByExample.AbelianFundamentalGroupSpace ℝ := by
  have i_28 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.AbelianFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.admitsTopologicalGroupStructure_abelianFundamentalGroup : TopologyByExample.AbelianFundamentalGroupSpace X)
  exact (i_28 ℝ v_real_line__admits_topological_group_structure)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__bihomogeneous : TopologyByExample.BihomogeneousSpace ℝ := by
  have i_29 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.BihomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous : TopologyByExample.BihomogeneousSpace X)
  exact (i_29 ℝ v_real_line__admits_topological_group_structure)
private theorem v_real_line__torsion_homeomorphism_group : ¬(TopologyByExample.TorsionHomeomorphismGroup ℝ) := TopologyByExample.HomeoGroups.real_not_torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__abelian_homeomorphism_group : ¬(TopologyByExample.AbelianHomeomorphismGroup ℝ) := by
  have i_30 (X : Type) [TopologicalSpace X] : (TopologyByExample.BihomogeneousSpace X) → (TopologyByExample.AbelianHomeomorphismGroup X) → TopologyByExample.TorsionHomeomorphismGroup X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.bihomogeneous_abelian_torsion : TopologyByExample.TorsionHomeomorphismGroup X)
  exact fun hj ↦ v_real_line__torsion_homeomorphism_group (i_30 ℝ v_real_line__bihomogeneous hj)
private theorem v_real_line__contractible : ContractibleSpace ℝ := TopologyByExample.PolishSpaces.realLine_contractible
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__acyclic : TopologyByExample.AcyclicSpace ℝ := by
  have i_31 (X : Type) [TopologicalSpace X] : (ContractibleSpace X) → TopologyByExample.AcyclicSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.contractible_acyclic : TopologyByExample.AcyclicSpace X)
  exact (i_31 ℝ v_real_line__contractible)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__aspherical : TopologyByExample.AsphericalSpace ℝ := by
  have i_32 (X : Type) [TopologicalSpace X] : (ContractibleSpace X) → TopologyByExample.AsphericalSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.contractible_aspherical : TopologyByExample.AsphericalSpace X)
  exact (i_32 ℝ v_real_line__contractible)
private theorem v_real_line__countable_dense_homogeneous : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
private theorem v_real_line__embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__countable_dimensional : TopologyByExample.CountableDimensionalSpace ℝ := by
  have i_33 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.CountableDimensionalSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.embeddableInRealLine_countableDimensional : TopologyByExample.CountableDimensionalSpace X)
  exact (i_33 ℝ v_real_line__embeddable_in_real_line)
private theorem v_real_line__cw_complex : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__dim_at_most_one : TopologyByExample.DimAtMostOneSpace ℝ := by
  have i_34 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.DimAtMostOneSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne : TopologyByExample.DimAtMostOneSpace X)
  exact (i_34 ℝ v_real_line__embeddable_in_real_line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__embeddable_in_euclidean_space : TopologyByExample.EuclideanEmbeddable ℝ := by
  have i_35 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.EuclideanEmbeddable X := by
    intro h1
    exact (TopologyByExample.EuclideanEmbeddable.of_real_line : TopologyByExample.EuclideanEmbeddable X)
  exact (i_35 ℝ v_real_line__embeddable_in_real_line)
private theorem v_real_line__topological_manifold_with_boundary : TopologyByExample.LocalModels.Manifold true ℝ := TopologyByExample.ForbiddenTriples.real_manifold
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__locally_n_euclidean_half_space : TopologyByExample.LocalModels.Fixed true ℝ := by
  have i_36 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Manifold true X) → TopologyByExample.LocalModels.Fixed true X := by
    intro h1
    exact (TopologyByExample.LocalModels.dimension h1 : TopologyByExample.LocalModels.Fixed true X)
  exact (i_36 ℝ v_real_line__topological_manifold_with_boundary)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__locally_euclidean_half_space : TopologyByExample.LocalModels.Variable true ℝ := by
  have i_37 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed true X) → TopologyByExample.LocalModels.Variable true X := by
    intro h1
    exact (TopologyByExample.LocalModels.Fixed.variable h1 : TopologyByExample.LocalModels.Variable true X)
  exact (i_37 ℝ v_real_line__locally_n_euclidean_half_space)
private theorem v_real_line__locally_one_euclidean : TopologyByExample.LocalModels.Charts ℝ ℝ := TopologyByExample.LocalModels.line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__locally_n_euclidean : TopologyByExample.LocalModels.Fixed false ℝ := by
  have i_38 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Charts X ℝ) → TopologyByExample.LocalModels.Fixed false X := by
    intro h1
    exact (TopologyByExample.LocalModels.real_fixed h1 : TopologyByExample.LocalModels.Fixed false X)
  exact (i_38 ℝ v_real_line__locally_one_euclidean)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__locally_euclidean : TopologyByExample.LocalModels.Variable false ℝ := by
  have i_39 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed false X) → TopologyByExample.LocalModels.Variable false X := by
    intro h1
    exact (TopologyByExample.LocalModels.Fixed.variable h1 : TopologyByExample.LocalModels.Variable false X)
  exact (i_39 ℝ v_real_line__locally_n_euclidean)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__locally_half_line : TopologyByExample.LocalModels.Charts ℝ (Set.Ici (0 : ℝ)) := by
  have i_40 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Charts X ℝ) → TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) := by
    intro h1
    exact (TopologyByExample.TargetSpaceClosures.locallyHalfLine_of_locallyOneEuclidean h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))
  exact (i_40 ℝ v_real_line__locally_one_euclidean)
private theorem v_real_line__real_tvs_topology : TopologyByExample.RealVectorTopologySpace ℝ := TopologyByExample.vectorTopology
private theorem v_real_line__strongly_2_homogeneous : TopologyByExample.StronglyTwoHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_stronglyTwoHomogeneous
private theorem v_real_line__toronto : ¬(TopologyByExample.TorontoSpace ℝ) := TopologyByExample.TargetSpaceClosures.not_toronto_real
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__simply_connected : SimplyConnectedSpace ℝ := by
  have i_41 (X : Type) [TopologicalSpace X] : (ContractibleSpace X) → SimplyConnectedSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.contractible_simplyConnected : SimplyConnectedSpace X)
  exact (i_41 ℝ v_real_line__contractible)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__finitely_generated_fundamental_group : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace ℝ := by
  have i_42 (X : Type) [TopologicalSpace X] : (SimplyConnectedSpace X) → TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.simplyConnected_finitelyGeneratedFundamentalGroup : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X)
  exact (i_42 ℝ v_real_line__simply_connected)
private theorem v_circle__finitely_generated_fundamental_group : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace Circle := TopologyByExample.CWManifolds.circle_finitelyGeneratedFundamentalGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__finitely_generated_homology : TopologyByExample.FinitelyGeneratedHomologySpace ℝ := by
  have i_43 (X : Type) [TopologicalSpace X] : (TopologyByExample.AcyclicSpace X) → TopologyByExample.FinitelyGeneratedHomologySpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.acyclic_finitelyGeneratedHomology : TopologyByExample.FinitelyGeneratedHomologySpace X)
  exact (i_43 ℝ v_real_line__acyclic)
private theorem v_circle__finitely_generated_homology : TopologyByExample.FinitelyGeneratedHomologySpace Circle := TopologyByExample.CWManifolds.circle_finitelyGeneratedHomology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__has_countable_dispersion_set : TopologyByExample.HasCountableDispersionSet ℝ := by
  have i_44 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.HasCountableDispersionSet X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet : TopologyByExample.HasCountableDispersionSet X)
  exact (i_44 ℝ v_real_line__embeddable_in_real_line)
private theorem v_circle__strongly_2_homogeneous : TopologyByExample.StronglyTwoHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_stronglyTwoHomogeneous
private theorem v_circle__compact : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_circle__t2 : T2Space Circle := by
  have i_45 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → T2Space X := by
    intro h1
    exact (inferInstance : T2Space X)
  exact (i_45 Circle v_circle__metrizable)
private theorem v_circle__finite : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_circle__toronto : ¬(TopologyByExample.TorontoSpace Circle) := by
  have i_46 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T2Space X) → (¬(Finite X)) → ¬(TopologyByExample.TorontoSpace X) := by
    intro h1 h2 h3
    exact (TopologyByExample.TargetSpaceClosures.not_toronto_of_compact_t2_infinite h3 : ¬(TopologyByExample.TorontoSpace X))
  exact (i_46 Circle v_circle__compact v_circle__t2 v_circle__finite)
private theorem v_real_line__linearly_orderable : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__torsion_free_fundamental_group : TopologyByExample.TorsionFreeFundamentalGroupSpace ℝ := by
  have i_47 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.TorsionFreeFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.linearlyOrderable_torsionFreeFundamentalGroup h1 : TopologyByExample.TorsionFreeFundamentalGroupSpace X)
  exact (i_47 ℝ v_real_line__linearly_orderable)
private theorem v_circle__torsion_free_fundamental_group : TopologyByExample.TorsionFreeFundamentalGroupSpace Circle := TopologyByExample.CWManifolds.circle_torsionFreeFundamentalGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__torsion_free_homology : TopologyByExample.TorsionFreeHomologySpace ℝ := by
  have i_48 (X : Type) [TopologicalSpace X] : (TopologyByExample.AcyclicSpace X) → TopologyByExample.TorsionFreeHomologySpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.acyclic_torsionFreeHomology : TopologyByExample.TorsionFreeHomologySpace X)
  exact (i_48 ℝ v_real_line__acyclic)
private theorem v_circle__torsion_free_homology : TopologyByExample.TorsionFreeHomologySpace Circle := TopologyByExample.CWManifolds.circle_torsionFreeHomology
private theorem v_half_open_interval__linearly_orderable : ∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder := TopologyByExample.PolishSpaces.halfOpenInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__abelian_fundamental_group : TopologyByExample.AbelianFundamentalGroupSpace (Set.Ico (0 : ℝ) 1) := by
  have i_49 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.AbelianFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.linearlyOrderable_abelianFundamentalGroup h1 : TopologyByExample.AbelianFundamentalGroupSpace X)
  exact (i_49 (Set.Ico (0 : ℝ) 1) v_half_open_interval__linearly_orderable)
private theorem v_half_open_interval__abelian_homeomorphism_group : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__aspherical : TopologyByExample.AsphericalSpace (Set.Ico (0 : ℝ) 1) := by
  have i_50 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.AsphericalSpace X := by
    intro h1
    exact (TopologyByExample.linearlyOrderable_aspherical h1 : TopologyByExample.AsphericalSpace X)
  exact (i_50 (Set.Ico (0 : ℝ) 1) v_half_open_interval__linearly_orderable)
private theorem v_unit_interval__embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__countable_dimensional : TopologyByExample.CountableDimensionalSpace unitInterval := by
  have i_51 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.CountableDimensionalSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.embeddableInRealLine_countableDimensional : TopologyByExample.CountableDimensionalSpace X)
  exact (i_51 unitInterval v_unit_interval__embeddable_in_real_line)
private theorem v_half_open_interval__embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__countable_dimensional : TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1) := by
  have i_52 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.CountableDimensionalSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.embeddableInRealLine_countableDimensional : TopologyByExample.CountableDimensionalSpace X)
  exact (i_52 (Set.Ico (0 : ℝ) 1) v_half_open_interval__embeddable_in_real_line)
private theorem v_half_open_interval__countable_homeomorphism_group : ¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_countableHomeo
private theorem v_real_line__strongly_locally_homogeneous : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_slh
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__open_orbits : TopologyByExample.OpenOrbitsSpace ℝ := by
  have i_53 (X : Type) [TopologicalSpace X] : (TopologyByExample.StronglyLocallyHomogeneousSpace X) → TopologyByExample.OpenOrbitsSpace X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.slh_openOrbits : TopologyByExample.OpenOrbitsSpace X)
  exact (i_53 ℝ v_real_line__strongly_locally_homogeneous)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__weakly_contractible : TopologyByExample.LocalHomotopy.WeakContractible (ℝ) := by
  have i_54 (X : Type) [TopologicalSpace X] : (ContractibleSpace X) → TopologyByExample.LocalHomotopy.WeakContractible (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.weakContractible_of_contractible : TopologyByExample.LocalHomotopy.WeakContractible (X))
  exact (i_54 ℝ v_real_line__contractible)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__finitely_many_orbits : TopologyByExample.FinitelyManyOrbitsSpace ℝ := by
  have i_55 (X : Type) [TopologicalSpace X] : (TopologyByExample.OpenOrbitsSpace X) → (TopologyByExample.LocalHomotopy.WeakContractible (X)) → TopologyByExample.FinitelyManyOrbitsSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T694 _ _ hn inferInstance h2) : TopologyByExample.FinitelyManyOrbitsSpace X)
  exact (i_55 ℝ v_real_line__open_orbits v_real_line__weakly_contractible)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__discrete : ¬(DiscreteTopology ℝ) := by
  have i_56 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.TorontoSpace X := by
    intro h1
    exact (TopologyByExample.TorontoSpace.of_discrete : TopologyByExample.TorontoSpace X)
  exact fun hj ↦ v_real_line__toronto (i_56 ℝ hj)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__countable : ¬(Countable ℝ) := by
  have i_57 (X : Type) [TopologicalSpace X] : (Countable X) → (¬(DiscreteTopology X)) → ¬(TopologyByExample.CountableDenseHomogeneousSpace X) := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.countable_not_discrete_not_cdh h2 : ¬(TopologyByExample.CountableDenseHomogeneousSpace X))
  exact fun hj ↦ (i_57 ℝ hj v_real_line__discrete) v_real_line__countable_dense_homogeneous
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__countable_homeomorphism_group : ¬(TopologyByExample.CountableHomeomorphismGroup ℝ) := by
  have i_58 (X : Type) [TopologicalSpace X] : (TopologyByExample.CountableHomeomorphismGroup X) → (TopologyByExample.FinitelyManyOrbitsSpace X) → Countable X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.countableHomeo_finitelyManyOrbits_countable : Countable X)
  exact fun hj ↦ v_real_line__countable (i_58 ℝ hj v_real_line__finitely_many_orbits)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_circle__finitely_many_orbits : TopologyByExample.FinitelyManyOrbitsSpace Circle := by
  have i_59 (X : Type) [TopologicalSpace X] : (TopologyByExample.CWComplexSpace X) → (CompactSpace X) → (TopologyByExample.DimAtMostOneSpace X) → TopologyByExample.FinitelyManyOrbitsSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.CWComplexes.cw_compact_dimAtMostOne_finitelyManyOrbits : TopologyByExample.FinitelyManyOrbitsSpace X)
  exact (i_59 Circle v_circle__cw_complex v_circle__compact v_circle__dim_at_most_one)
private theorem v_circle__linearly_orderable : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_circle__discrete : ¬(DiscreteTopology Circle) := by
  have i_60 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
    intro h1
    exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
  exact fun hj ↦ v_circle__linearly_orderable (i_60 Circle hj)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_circle__countable : ¬(Countable Circle) := by
  have i_61 (X : Type) [TopologicalSpace X] : (Countable X) → (¬(DiscreteTopology X)) → ¬(TopologyByExample.CountableDenseHomogeneousSpace X) := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.countable_not_discrete_not_cdh h2 : ¬(TopologyByExample.CountableDenseHomogeneousSpace X))
  exact fun hj ↦ (i_61 Circle hj v_circle__discrete) v_circle__countable_dense_homogeneous
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_circle__countable_homeomorphism_group : ¬(TopologyByExample.CountableHomeomorphismGroup Circle) := by
  have i_62 (X : Type) [TopologicalSpace X] : (TopologyByExample.CountableHomeomorphismGroup X) → (TopologyByExample.FinitelyManyOrbitsSpace X) → Countable X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.countableHomeo_finitelyManyOrbits_countable : Countable X)
  exact fun hj ↦ v_circle__countable (i_62 Circle hj v_circle__finitely_many_orbits)
private theorem v_half_open_interval__cw_complex : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
private theorem v_unit_interval__dim_at_most_one : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__dim_at_most_one : TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1) := by
  have i_63 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.DimAtMostOneSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne : TopologyByExample.DimAtMostOneSpace X)
  exact (i_63 (Set.Ico (0 : ℝ) 1) v_half_open_interval__embeddable_in_real_line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__embeddable_in_euclidean_space : TopologyByExample.EuclideanEmbeddable unitInterval := by
  have i_64 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.EuclideanEmbeddable X := by
    intro h1
    exact (TopologyByExample.EuclideanEmbeddable.of_real_line : TopologyByExample.EuclideanEmbeddable X)
  exact (i_64 unitInterval v_unit_interval__embeddable_in_real_line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__embeddable_in_euclidean_space : TopologyByExample.EuclideanEmbeddable (Set.Ico (0 : ℝ) 1) := by
  have i_65 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.EuclideanEmbeddable X := by
    intro h1
    exact (TopologyByExample.EuclideanEmbeddable.of_real_line : TopologyByExample.EuclideanEmbeddable X)
  exact (i_65 (Set.Ico (0 : ℝ) 1) v_half_open_interval__embeddable_in_real_line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__finitely_generated_fundamental_group : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace unitInterval := by
  have i_66 (X : Type) [TopologicalSpace X] : (TopologyByExample.CWComplexSpace X) → (CompactSpace X) → TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X := by
    intro h1 h2
    exact (TopologyByExample.CWComplexes.cw_compact_finitelyGeneratedFundamentalGroup : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X)
  exact (i_66 unitInterval v_unit_interval__cw_complex v_unit_interval__compact)
private theorem v_half_open_interval__arc_connected : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__path_connected : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) := by
  have i_67 (X : Type) [TopologicalSpace X] : (TopologyByExample.ArcConnectedSpace X) → TopologyByExample.PathPreconnectedSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.PathPreconnectedSpace X)
  exact (i_67 (Set.Ico (0 : ℝ) 1) v_half_open_interval__arc_connected)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__connected : PreconnectedSpace (Set.Ico (0 : ℝ) 1) := by
  have i_68 (X : Type) [TopologicalSpace X] : (TopologyByExample.PathPreconnectedSpace X) → PreconnectedSpace X := by
    intro h1
    exact (inferInstance : PreconnectedSpace X)
  exact (i_68 (Set.Ico (0 : ℝ) 1) v_half_open_interval__path_connected)
private theorem c_half_open_interval__nonempty : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__contractible : ContractibleSpace (Set.Ico (0 : ℝ) 1) := by
  have i_69 (X : Type) [TopologicalSpace X] : (PreconnectedSpace X) → (TopologyByExample.EmbeddableInRealLine X) → (Nonempty X) → ContractibleSpace X := by
    intro h1 h2 c1
    exact (TopologyByExample.PolishSpaces.connected_nonempty_embeddableInRealLine_contractible : ContractibleSpace X)
  exact (i_69 (Set.Ico (0 : ℝ) 1) v_half_open_interval__connected v_half_open_interval__embeddable_in_real_line c_half_open_interval__nonempty)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__simply_connected : SimplyConnectedSpace (Set.Ico (0 : ℝ) 1) := by
  have i_70 (X : Type) [TopologicalSpace X] : (ContractibleSpace X) → SimplyConnectedSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.contractible_simplyConnected : SimplyConnectedSpace X)
  exact (i_70 (Set.Ico (0 : ℝ) 1) v_half_open_interval__contractible)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__finitely_generated_fundamental_group : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (Set.Ico (0 : ℝ) 1) := by
  have i_71 (X : Type) [TopologicalSpace X] : (SimplyConnectedSpace X) → TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.simplyConnected_finitelyGeneratedFundamentalGroup : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X)
  exact (i_71 (Set.Ico (0 : ℝ) 1) v_half_open_interval__simply_connected)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__finitely_generated_homology : TopologyByExample.FinitelyGeneratedHomologySpace unitInterval := by
  have i_72 (X : Type) [TopologicalSpace X] : (TopologyByExample.CWComplexSpace X) → (CompactSpace X) → TopologyByExample.FinitelyGeneratedHomologySpace X := by
    intro h1 h2
    exact (TopologyByExample.CWComplexes.cw_compact_finitelyGeneratedHomology : TopologyByExample.FinitelyGeneratedHomologySpace X)
  exact (i_72 unitInterval v_unit_interval__cw_complex v_unit_interval__compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__acyclic : TopologyByExample.AcyclicSpace (Set.Ico (0 : ℝ) 1) := by
  have i_73 (X : Type) [TopologicalSpace X] : (ContractibleSpace X) → TopologyByExample.AcyclicSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.contractible_acyclic : TopologyByExample.AcyclicSpace X)
  exact (i_73 (Set.Ico (0 : ℝ) 1) v_half_open_interval__contractible)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__finitely_generated_homology : TopologyByExample.FinitelyGeneratedHomologySpace (Set.Ico (0 : ℝ) 1) := by
  have i_74 (X : Type) [TopologicalSpace X] : (TopologyByExample.AcyclicSpace X) → TopologyByExample.FinitelyGeneratedHomologySpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.acyclic_finitelyGeneratedHomology : TopologyByExample.FinitelyGeneratedHomologySpace X)
  exact (i_74 (Set.Ico (0 : ℝ) 1) v_half_open_interval__acyclic)
private theorem v_unit_interval__finitely_many_orbits : TopologyByExample.FinitelyManyOrbitsSpace unitInterval := TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
private theorem v_half_open_interval__finitely_many_orbits : TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_finitelyManyOrbits
private theorem v_unit_interval__h_space : TopologyByExample.AdmitsHSpaceStructure unitInterval := TopologyByExample.CWManifolds.unitInterval_admitsHSpaceStructure
private theorem v_half_open_interval__h_space : TopologyByExample.AdmitsHSpaceStructure (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_admitsHSpaceStructure
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__h_space : TopologyByExample.AdmitsHSpaceStructure ℝ := by
  have i_75 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.AdmitsHSpaceStructure X := by
    intro h1
    exact (TopologyByExample.CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure : TopologyByExample.AdmitsHSpaceStructure X)
  exact (i_75 ℝ v_real_line__admits_topological_group_structure)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_circle__h_space : TopologyByExample.AdmitsHSpaceStructure Circle := by
  have i_76 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.AdmitsHSpaceStructure X := by
    intro h1
    exact (TopologyByExample.CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure : TopologyByExample.AdmitsHSpaceStructure X)
  exact (i_76 Circle v_circle__admits_topological_group_structure)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__has_countable_dispersion_set : TopologyByExample.HasCountableDispersionSet unitInterval := by
  have i_77 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.HasCountableDispersionSet X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet : TopologyByExample.HasCountableDispersionSet X)
  exact (i_77 unitInterval v_unit_interval__embeddable_in_real_line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__has_countable_dispersion_set : TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1) := by
  have i_78 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.HasCountableDispersionSet X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet : TopologyByExample.HasCountableDispersionSet X)
  exact (i_78 (Set.Ico (0 : ℝ) 1) v_half_open_interval__embeddable_in_real_line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__locally_orderable : TopologyByExample.LocallyOrderableSpace unitInterval := by
  have i_79 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.LocallyOrderableSpace X := by
    intro h1
    exact (TopologyByExample.LocallyOrderableSpace.of_orderable h1 : TopologyByExample.LocallyOrderableSpace X)
  exact (i_79 unitInterval v_unit_interval__linearly_orderable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__locally_orderable : TopologyByExample.LocallyOrderableSpace (Set.Ico (0 : ℝ) 1) := by
  have i_80 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.LocallyOrderableSpace X := by
    intro h1
    exact (TopologyByExample.LocallyOrderableSpace.of_orderable h1 : TopologyByExample.LocallyOrderableSpace X)
  exact (i_80 (Set.Ico (0 : ℝ) 1) v_half_open_interval__linearly_orderable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__locally_orderable : TopologyByExample.LocallyOrderableSpace ℝ := by
  have i_81 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.LocallyOrderableSpace X := by
    intro h1
    exact (TopologyByExample.LocallyOrderableSpace.of_orderable h1 : TopologyByExample.LocallyOrderableSpace X)
  exact (i_81 ℝ v_real_line__linearly_orderable)
private theorem v_circle__locally_one_euclidean : TopologyByExample.LocalModels.Charts Circle ℝ := TopologyByExample.LocalModels.circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_circle__locally_orderable : TopologyByExample.LocallyOrderableSpace Circle := by
  have i_82 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Charts X ℝ) → TopologyByExample.LocallyOrderableSpace X := by
    intro h1
    exact (TopologyByExample.TargetSpaceClosures.locallyOrderable_of_locallyOneEuclidean h1 : TopologyByExample.LocallyOrderableSpace X)
  exact (i_82 Circle v_circle__locally_one_euclidean)
private theorem v_unit_interval__metrizable : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__t2 : T2Space unitInterval := by
  have i_83 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → T2Space X := by
    intro h1
    exact (inferInstance : T2Space X)
  exact (i_83 unitInterval v_unit_interval__metrizable)
private theorem v_unit_interval__finite : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__toronto : ¬(TopologyByExample.TorontoSpace unitInterval) := by
  have i_84 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T2Space X) → (¬(Finite X)) → ¬(TopologyByExample.TorontoSpace X) := by
    intro h1 h2 h3
    exact (TopologyByExample.TargetSpaceClosures.not_toronto_of_compact_t2_infinite h3 : ¬(TopologyByExample.TorontoSpace X))
  exact (i_84 unitInterval v_unit_interval__compact v_unit_interval__t2 v_unit_interval__finite)
private theorem v_half_open_interval__toronto : ¬(TopologyByExample.TorontoSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.TargetSpaceClosures.not_toronto_halfOpenInterval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__torsion_free_fundamental_group : TopologyByExample.TorsionFreeFundamentalGroupSpace unitInterval := by
  have i_85 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.TorsionFreeFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.linearlyOrderable_torsionFreeFundamentalGroup h1 : TopologyByExample.TorsionFreeFundamentalGroupSpace X)
  exact (i_85 unitInterval v_unit_interval__linearly_orderable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__torsion_free_fundamental_group : TopologyByExample.TorsionFreeFundamentalGroupSpace (Set.Ico (0 : ℝ) 1) := by
  have i_86 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.TorsionFreeFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.linearlyOrderable_torsionFreeFundamentalGroup h1 : TopologyByExample.TorsionFreeFundamentalGroupSpace X)
  exact (i_86 (Set.Ico (0 : ℝ) 1) v_half_open_interval__linearly_orderable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_unit_interval__torsion_free_homology : TopologyByExample.TorsionFreeHomologySpace unitInterval := by
  have i_87 (X : Type) [TopologicalSpace X] : (TopologyByExample.CWComplexSpace X) → (CompactSpace X) → (TopologyByExample.DimAtMostOneSpace X) → TopologyByExample.TorsionFreeHomologySpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.CWComplexes.cw_compact_dimAtMostOne_torsionFreeHomology : TopologyByExample.TorsionFreeHomologySpace X)
  exact (i_87 unitInterval v_unit_interval__cw_complex v_unit_interval__compact v_unit_interval__dim_at_most_one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__torsion_free_homology : TopologyByExample.TorsionFreeHomologySpace (Set.Ico (0 : ℝ) 1) := by
  have i_88 (X : Type) [TopologicalSpace X] : (TopologyByExample.AcyclicSpace X) → TopologyByExample.TorsionFreeHomologySpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.acyclic_torsionFreeHomology : TopologyByExample.TorsionFreeHomologySpace X)
  exact (i_88 (Set.Ico (0 : ℝ) 1) v_half_open_interval__acyclic)
private theorem v_half_open_interval__torsion_homeomorphism_group : ¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_torsion
private theorem v_empty_space__cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
private theorem v_one_point_space__cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
private theorem v_empty_space__homogeneous : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_empty_space__finitely_many_orbits : TopologyByExample.FinitelyManyOrbitsSpace Empty := by
  have i_89 (X : Type) [TopologicalSpace X] : (TopologyByExample.HomogeneousSpace X) → TopologyByExample.FinitelyManyOrbitsSpace X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.homogeneous_finitelyManyOrbits : TopologyByExample.FinitelyManyOrbitsSpace X)
  exact (i_89 Empty v_empty_space__homogeneous)
private theorem v_one_point_space__subsingleton : Subsingleton Unit := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_one_point_space__finitely_many_orbits : TopologyByExample.FinitelyManyOrbitsSpace Unit := by
  have i_90 (X : Type) [TopologicalSpace X] : (Subsingleton X) → TopologyByExample.FinitelyManyOrbitsSpace X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.subsingleton_finitelyManyOrbitsSpace : TopologyByExample.FinitelyManyOrbitsSpace X)
  exact (i_90 Unit v_one_point_space__subsingleton)
private theorem v_empty_space__subsingleton : Subsingleton Empty := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_empty_space__discrete : DiscreteTopology Empty := by
  have i_91 (X : Type) [TopologicalSpace X] : (Subsingleton X) → DiscreteTopology X := by
    intro h1
    exact (inferInstance : DiscreteTopology X)
  exact (i_91 Empty v_empty_space__subsingleton)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_empty_space__locally_n_euclidean_half_space : TopologyByExample.LocalModels.Fixed true Empty := by
  have i_92 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.LocalModels.Fixed true X := by
    intro h1
    exact (TopologyByExample.LocalModels.fixed_of_discrete : TopologyByExample.LocalModels.Fixed true X)
  exact (i_92 Empty v_empty_space__discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_empty_space__locally_euclidean_half_space : TopologyByExample.LocalModels.Variable true Empty := by
  have i_93 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed true X) → TopologyByExample.LocalModels.Variable true X := by
    intro h1
    exact (TopologyByExample.LocalModels.Fixed.variable h1 : TopologyByExample.LocalModels.Variable true X)
  exact (i_93 Empty v_empty_space__locally_n_euclidean_half_space)
private theorem v_one_point_space__topological_manifold_with_boundary : TopologyByExample.LocalModels.Manifold true Unit := TopologyByExample.ForbiddenTriples.point_manifold
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_one_point_space__locally_n_euclidean_half_space : TopologyByExample.LocalModels.Fixed true Unit := by
  have i_94 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Manifold true X) → TopologyByExample.LocalModels.Fixed true X := by
    intro h1
    exact (TopologyByExample.LocalModels.dimension h1 : TopologyByExample.LocalModels.Fixed true X)
  exact (i_94 Unit v_one_point_space__topological_manifold_with_boundary)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_one_point_space__locally_euclidean_half_space : TopologyByExample.LocalModels.Variable true Unit := by
  have i_95 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed true X) → TopologyByExample.LocalModels.Variable true X := by
    intro h1
    exact (TopologyByExample.LocalModels.Fixed.variable h1 : TopologyByExample.LocalModels.Variable true X)
  exact (i_95 Unit v_one_point_space__locally_n_euclidean_half_space)
private theorem v_half_open_interval__locally_half_line : TopologyByExample.LocalModels.Charts (Set.Ico (0 : ℝ) 1) (Set.Ici (0 : ℝ)) := TopologyByExample.LocalModels.half_open
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__locally_n_euclidean_half_space : TopologyByExample.LocalModels.Fixed true (Set.Ico (0 : ℝ) 1) := by
  have i_96 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) → TopologyByExample.LocalModels.Fixed true X := by
    intro h1
    exact (TopologyByExample.LocalModels.half_fixed h1 : TopologyByExample.LocalModels.Fixed true X)
  exact (i_96 (Set.Ico (0 : ℝ) 1) v_half_open_interval__locally_half_line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__locally_euclidean_half_space : TopologyByExample.LocalModels.Variable true (Set.Ico (0 : ℝ) 1) := by
  have i_97 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed true X) → TopologyByExample.LocalModels.Variable true X := by
    intro h1
    exact (TopologyByExample.LocalModels.Fixed.variable h1 : TopologyByExample.LocalModels.Variable true X)
  exact (i_97 (Set.Ico (0 : ℝ) 1) v_half_open_interval__locally_n_euclidean_half_space)
private theorem v_half_open_interval__cut_point_space : ¬(TopologyByExample.CutPointSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.CutMore.half
private theorem v_half_open_interval__homeomorphism_fixed_point_property : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem v_half_open_interval__locally_euclidean : ¬(TopologyByExample.LocalModels.Variable false (Set.Ico (0 : ℝ) 1)) := TopologyByExample.TargetSpaceClosures.not_locallyEuclidean_halfOpenInterval
private theorem v_cantor_set_times_naturals__compact_open_homeo_group : ¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) × ℕ)) := TopologyByExample.TargetSpaceClosures.not_compactOpenHomeoGroup_cantorSet_prod_nat
private theorem v_cantor_set_times_naturals__rothberger : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence ((ℕ → Bool) × ℕ)) := TopologyByExample.TargetSpaceClosures.not_rothberger_cantorSet_prod
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_cantor_set_times_naturals__omega_rothberger : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence ((ℕ → Bool) × ℕ)) := by
  have i_98 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .omega .one .sequence X) → TopologyByExample.CoverGames.Wins .point .one .sequence X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_4 _ _ h1 hn) : TopologyByExample.CoverGames.Wins .point .one .sequence X)
  exact fun hj ↦ v_cantor_set_times_naturals__rothberger (i_98 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set_times_naturals__toronto : ¬(TopologyByExample.TorontoSpace ((ℕ → Bool) × ℕ)) := TopologyByExample.TargetSpaceClosures.not_toronto_cantorSet_prod_nat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__homogeneous : TopologyByExample.HomogeneousSpace ℝ := by
  have i_99 (X : Type) [TopologicalSpace X] : (TopologyByExample.BihomogeneousSpace X) → TopologyByExample.HomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.bihomogeneous_homogeneous : TopologyByExample.HomogeneousSpace X)
  exact (i_99 ℝ v_real_line__bihomogeneous)
private theorem v_real_line__path_connected : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__connected : PreconnectedSpace ℝ := by
  have i_100 (X : Type) [TopologicalSpace X] : (TopologyByExample.PathPreconnectedSpace X) → PreconnectedSpace X := by
    intro h1
    exact (inferInstance : PreconnectedSpace X)
  exact (i_100 ℝ v_real_line__path_connected)
private theorem v_real_line__fixed_point_property : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
private theorem c_real_line__nonempty : Nonempty ℝ := TopologyByExample.RealLine.nonempty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__subsingleton : ¬(Subsingleton ℝ) := by
  have i_101 (X : Type) [TopologicalSpace X] : (Subsingleton X) → (Nonempty X) → TopologyByExample.FixedPointProperty X := by
    intro h1 c1
    exact (TopologyByExample.PolishSpaces.nonempty_subsingleton_fixedPointProperty : TopologyByExample.FixedPointProperty X)
  exact fun hj ↦ v_real_line__fixed_point_property (i_101 ℝ hj c_real_line__nonempty)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__go_space : TopologyByExample.GeneralizedOrderedSpace ℝ := by
  have i_102 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.GeneralizedOrderedSpace X := by
    intro h1
    exact (TopologyByExample.generalizedOrdered_of_orderable h1 : TopologyByExample.GeneralizedOrderedSpace X)
  exact (i_102 ℝ v_real_line__linearly_orderable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__has_cut_point : TopologyByExample.HasCutPoint ℝ := by
  have i_103 (X : Type) [TopologicalSpace X] : (PreconnectedSpace X) → (¬(Subsingleton X)) → (TopologyByExample.GeneralizedOrderedSpace X) → TopologyByExample.HasCutPoint X := by
    intro h1 h2 h3
    exact (TopologyByExample.SatV1.hasCutPoint_of_generalizedOrdered h2 : TopologyByExample.HasCutPoint X)
  exact (i_103 ℝ v_real_line__connected v_real_line__subsingleton v_real_line__go_space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_real_line__cut_point_space : TopologyByExample.CutPointSpace ℝ := by
  have i_104 (X : Type) [TopologicalSpace X] : (TopologyByExample.HomogeneousSpace X) → (TopologyByExample.HasCutPoint X) → TopologyByExample.CutPointSpace X := by
    intro h1 h2
    exact (TopologyByExample.HasCutPoint.cutPointSpace : TopologyByExample.CutPointSpace X)
  exact (i_104 ℝ v_real_line__homogeneous v_real_line__has_cut_point)
private theorem v_half_open_interval__homogeneous : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__bihomogeneous : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) := by
  have i_105 (X : Type) [TopologicalSpace X] : (TopologyByExample.BihomogeneousSpace X) → TopologyByExample.HomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.bihomogeneous_homogeneous : TopologyByExample.HomogeneousSpace X)
  exact fun hj ↦ v_half_open_interval__homogeneous (i_105 (Set.Ico (0 : ℝ) 1) hj)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_half_open_interval__admits_topological_group_structure : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) := by
  have i_106 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.BihomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous : TopologyByExample.BihomogeneousSpace X)
  exact fun hj ↦ v_half_open_interval__bihomogeneous (i_106 (Set.Ico (0 : ℝ) 1) hj)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_rationals__bihomogeneous : TopologyByExample.BihomogeneousSpace ℚ := by
  have i_107 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.BihomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous : TopologyByExample.BihomogeneousSpace X)
  exact (i_107 ℚ v_rationals__admits_topological_group_structure)
private theorem v_rationals__torsion_homeomorphism_group : ¬(TopologyByExample.TorsionHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem v_rationals__abelian_homeomorphism_group : ¬(TopologyByExample.AbelianHomeomorphismGroup ℚ) := by
  have i_108 (X : Type) [TopologicalSpace X] : (TopologyByExample.BihomogeneousSpace X) → (TopologyByExample.AbelianHomeomorphismGroup X) → TopologyByExample.TorsionHomeomorphismGroup X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.bihomogeneous_abelian_torsion : TopologyByExample.TorsionHomeomorphismGroup X)
  exact fun hj ↦ v_rationals__torsion_homeomorphism_group (i_108 ℚ v_rationals__bihomogeneous hj)
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2422 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.torsionFreeFundamentalGroupSpace
private theorem clause2422 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2422 X t h0)) Or.inl
private theorem satisfies2422 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2422 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2423 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.torsionFreeHomologySpace
private theorem clause2423 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.TorsionFreeHomologySpace X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2423 X t h0)) Or.inl
private theorem satisfies2423 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2423 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2424 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.trivialFirstHomologySpace
private theorem clause2424 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.TrivialFirstHomologySpace X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2424 X t h0)) Or.inl
private theorem satisfies2424 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2424 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2425 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [LocallyPathConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.TotallyPathDisconnectedSpace.discreteTopology
private theorem clause2425 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ ¬(LocallyPathConnectedSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyPathConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2425 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2425 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2425 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2426 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :
    DiscreteTopology X :=
    TopologyByExample.SatX2.discreteTopology_of_openPathComponents h2
private theorem clause2426 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h1 ↦ Or.inr (@rule2426 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2426 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2426 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2427 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.TotallyPathDisconnectedSpace.subsingleton
private theorem clause2427 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ ¬(TopologyByExample.PathPreconnectedSpace X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2427 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2427 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2427 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2428 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.CompactTests.KTwoHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T274 _ _ hn inferInstance inferInstance)
private theorem clause2428 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.CompactTests.KTwoHausdorff X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2428 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2428 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2428 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2429 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(TopologyByExample.HasCutPoint X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T546 _ _ hn inferInstance h2)
private theorem clause2429 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(TopologyByExample.HasCutPoint X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2429 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2429 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2429 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2430 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T587 _ _ inferInstance hn h2)
private theorem clause2430 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.UniqueSequentialLimitsSpace X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2430 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2430 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2430 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2431 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.Alpha.Space .three X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T522 _ _ hn inferInstance h2)
private theorem clause2431 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (TopologyByExample.Alpha.Space .three X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h1 ↦ Or.inr (@rule2431 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2431 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2431 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2432 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.CountablyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T579 _ _ hn inferInstance h2)
private theorem clause2432 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (TopologyByExample.CountablyParacompactSpace X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h1 ↦ Or.inr (@rule2432 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2432 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2432 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2433 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.CompactTests.KTwoHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T439 _ _ hn inferInstance h2)
private theorem clause2433 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (TopologyByExample.CompactTests.KTwoHausdorff X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h1 ↦ Or.inr (@rule2433 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2433 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2433 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2434 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.KCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T444 _ _ hn inferInstance h2)
private theorem clause2434 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (TopologyByExample.KCSpace X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h1 ↦ Or.inr (@rule2434 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2434 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2434 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2435 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    ¬(TopologyByExample.ContainsBetaNat X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T526 _ _ hn inferInstance h2)
private theorem clause2435 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ ¬(TopologyByExample.ContainsBetaNat X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h1 ↦ Or.inr (@rule2435 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2435 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2435 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2436 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    QuasiSober X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T370 _ _ hn inferInstance h2)
private theorem clause2436 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (QuasiSober X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h1 ↦ Or.inr (@rule2436 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2436 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2436 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2437 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.CompactOpenHomeoGroup X] :
    LocallyCompactSpace X :=
    TopologyByExample.HomeoGroups.locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup
private theorem clause2437 (X : Type u) [t : TopologicalSpace X] : ¬(TotallySeparatedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.CompactOpenHomeoGroup X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TotallySeparatedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CompactOpenHomeoGroup X)).elim (fun h2 ↦ Or.inr (@rule2437 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2437 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨279, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2437 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2438 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_totallySeparated
private theorem clause2438 (X : Type u) [t : TopologicalSpace X] : ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.ConnectedQuasicomponents X) :=
  (Classical.em (TotallySeparatedSpace X)).elim (fun h0 ↦ Or.inr (@rule2438 X t h0)) Or.inl
private theorem satisfies2438 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨279, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2438 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2439 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance
private theorem clause2439 (X : Type u) [t : TopologicalSpace X] : ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.FunctionallyHausdorffSpace X) :=
  (Classical.em (TotallySeparatedSpace X)).elim (fun h0 ↦ Or.inr (@rule2439 X t h0)) Or.inl
private theorem satisfies2439 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨279, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2439 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2440 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T2Space X :=
    inferInstance
private theorem clause2440 (X : Type u) [t : TopologicalSpace X] : ¬(TotallySeparatedSpace X) ∨ (T2Space X) :=
  (Classical.em (TotallySeparatedSpace X)).elim (fun h0 ↦ Or.inr (@rule2440 X t h0)) Or.inl
private theorem satisfies2440 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨279, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2440 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2441 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TotallyDisconnectedSpace X :=
    inferInstance
private theorem clause2441 (X : Type u) [t : TopologicalSpace X] : ¬(TotallySeparatedSpace X) ∨ (TotallyDisconnectedSpace X) :=
  (Classical.em (TotallySeparatedSpace X)).elim (fun h0 ↦ Or.inr (@rule2441 X t h0)) Or.inl
private theorem satisfies2441 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨279, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2441 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2442 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T25Space X :=
    inferInstance
private theorem clause2442 (X : Type u) [t : TopologicalSpace X] : ¬(TotallySeparatedSpace X) ∨ (T25Space X) :=
  (Classical.em (TotallySeparatedSpace X)).elim (fun h0 ↦ Or.inr (@rule2442 X t h0)) Or.inl
private theorem satisfies2442 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨279, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2442 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2443 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T799 _ _ hn inferInstance h2)
private theorem clause2443 (X : Type u) [t : TopologicalSpace X] : ¬(TotallySeparatedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.FiniteDimensionalSpace X) :=
  (Classical.em (TotallySeparatedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2443 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2443 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨279, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2443 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2444 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T695 _ _ hn inferInstance h2)
private theorem clause2444 (X : Type u) [t : TopologicalSpace X] : ¬(TotallySeparatedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  (Classical.em (TotallySeparatedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2444 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2444 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨279, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2444 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2445 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(Nontrivial X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T197 _ _ hn inferInstance h2)
private theorem clause2445 (X : Type u) [t : TopologicalSpace X] : ¬(TotallySeparatedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(Nontrivial X) :=
  (Classical.em (TotallySeparatedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2445 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2445 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨279, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2445 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2446 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.Alpha.Space .half X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T524 _ _ hn inferInstance h2)
private theorem clause2446 (X : Type u) [t : TopologicalSpace X] : ¬(TotallySeparatedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ∨ (TopologyByExample.Alpha.Space .half X) :=
  (Classical.em (TotallySeparatedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalSimple (X))).elim (fun h1 ↦ Or.inr (@rule2446 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2446 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨279, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2446 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2447 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.PseudonormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T580 _ _ hn inferInstance h2)
private theorem clause2447 (X : Type u) [t : TopologicalSpace X] : ¬(TotallySeparatedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ∨ (TopologyByExample.PseudonormalSpace X) :=
  (Classical.em (TotallySeparatedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalSimple (X))).elim (fun h1 ↦ Or.inr (@rule2447 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2447 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨279, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2447 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2448 (X : Type u) [TopologicalSpace X] (h1 : CompletelyRegularSpace X ∧ T2Space X) :
    CompletelyRegularSpace X :=
    TopologyByExample.PropertyCombinations.Tychonoff.toCompletelyRegular h1
private theorem clause2448 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyRegularSpace X ∧ T2Space X) ∨ (CompletelyRegularSpace X) :=
  (Classical.em (CompletelyRegularSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr (@rule2448 X t h0)) Or.inl
private theorem satisfies2448 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨281, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2448 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2449 (X : Type u) [TopologicalSpace X] (h1 : CompletelyRegularSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.Tychonoff.toT2 h1
private theorem clause2449 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyRegularSpace X ∧ T2Space X) ∨ (T2Space X) :=
  (Classical.em (CompletelyRegularSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr (@rule2449 X t h0)) Or.inl
private theorem satisfies2449 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨281, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2449 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2450 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_ultraconnected_biconnected_not_dispersion h3
private theorem clause2450 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraconnectedSpace X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.HasDispersionPoint X) ∨ (CompletelyNormalSpace X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h2 ↦ Or.inr (@rule2450 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies2450 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2450 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2451 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) :
    Finite X :=
    TopologyByExample.finite_of_ultraconnected_biconnected_not_dispersion h3
private theorem clause2451 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraconnectedSpace X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.HasDispersionPoint X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h2 ↦ Or.inr (@rule2451 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies2451 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2451 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2452 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] [TopologyByExample.DSpace X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.SpecializationContractions.ultraconnected_closedPoint_fixedPoint
private theorem clause2452 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraconnectedSpace X) ∨ ¬(TopologyByExample.HasClosedPoint X) ∨ ¬(TopologyByExample.DSpace X) ∨ (TopologyByExample.FixedPointProperty X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasClosedPoint X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.DSpace X)).elim (fun h2 ↦ Or.inr (@rule2452 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2452 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2452 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2453 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.ultraconnected_hasClosedPoint_admitsHSpace
private theorem clause2453 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraconnectedSpace X) ∨ ¬(TopologyByExample.HasClosedPoint X) ∨ (TopologyByExample.AdmitsHSpaceStructure X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasClosedPoint X)).elim (fun h1 ↦ Or.inr (@rule2453 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2453 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2453 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2454 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_ultraconnectedSpace_of_countablyMetacompactSpace
private theorem clause2454 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraconnectedSpace X) ∨ ¬(TopologyByExample.CountablyMetacompactSpace X) ∨ (CountablyCompactSpace X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountablyMetacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2454 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2454 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2454 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2455 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasDispersionPoint X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_ultraconnectedSpace_of_hasDispersionPoint
private theorem clause2455 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraconnectedSpace X) ∨ ¬(TopologyByExample.HasDispersionPoint X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h1 ↦ Or.inr (@rule2455 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2455 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2455 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2456 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_ultraconnectedSpace_of_hasClosedPoint
private theorem clause2456 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraconnectedSpace X) ∨ ¬(TopologyByExample.HasClosedPoint X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasClosedPoint X)).elim (fun h1 ↦ Or.inr (@rule2456 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2456 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2456 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2457 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.dimAtMostOne_of_ultraconnected
private theorem clause2457 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraconnectedSpace X) ∨ (TopologyByExample.DimAtMostOneSpace X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2457 X t h0)) Or.inl
private theorem satisfies2457 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2457 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2458 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_ultraconnectedSpace
private theorem clause2458 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraconnectedSpace X) ∨ (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2458 X t h0)) Or.inl
private theorem satisfies2458 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2458 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2459 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    NormalSpace X :=
    inferInstance
private theorem clause2459 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraconnectedSpace X) ∨ (NormalSpace X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2459 X t h0)) Or.inl
private theorem satisfies2459 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2459 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2460 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    inferInstance
private theorem clause2460 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraconnectedSpace X) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2460 X t h0)) Or.inl
private theorem satisfies2460 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2460 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2461 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    TopologyByExample.SatV3.stronglyCollectionwiseNormalSpace_of_ultraconnected
private theorem clause2461 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraconnectedSpace X) ∨ (TopologyByExample.StronglyCollectionwiseNormalSpace X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2461 X t h0)) Or.inl
private theorem satisfies2461 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2461 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2462 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    inferInstance
private theorem clause2462 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraconnectedSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2462 X t h0)) Or.inl
private theorem satisfies2462 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2462 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2463 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnectedSpace_of_ultraconnected_locallyArcConnected
private theorem clause2463 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraconnectedSpace X) ∨ ¬(TopologyByExample.LocallyArcConnectedSpace X) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyArcConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2463 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2463 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2463 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2464 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.MetacompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_ultraconnectedSpace_of_metacompactSpace
private theorem clause2464 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraconnectedSpace X) ∨ ¬(TopologyByExample.MetacompactSpace X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.MetacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2464 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2464 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2464 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2465 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [R0Space X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_ultraconnectedSpace_of_r0Space
private theorem clause2465 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraconnectedSpace X) ∨ ¬(R0Space X) ∨ (IndiscreteTopology X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (R0Space X)).elim (fun h1 ↦ Or.inr (@rule2465 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2465 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2465 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2466 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltrametrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizable_of_ultrametrizable
private theorem clause2466 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltrametrizableSpace X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologyByExample.UltrametrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule2466 X t h0)) Or.inl
private theorem satisfies2466 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨283, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2466 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2467 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltrametrizableSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.ultranormal_of_ultrametrizable
private theorem clause2467 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltrametrizableSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.UltrametrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule2467 X t h0)) Or.inl
private theorem satisfies2467 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨283, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2467 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2468 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.Characterisations.dimAtMostOneSpace_of_ultranormal
private theorem clause2468 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltranormalSpace X) ∨ (TopologyByExample.DimAtMostOneSpace X) :=
  (Classical.em (TopologyByExample.UltranormalSpace X)).elim (fun h0 ↦ Or.inr (@rule2468 X t h0)) Or.inl
private theorem satisfies2468 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨284, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2468 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2469 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    NormalSpace X :=
    TopologyByExample.normal_of_ultranormal
private theorem clause2469 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltranormalSpace X) ∨ (NormalSpace X) :=
  (Classical.em (TopologyByExample.UltranormalSpace X)).elim (fun h0 ↦ Or.inr (@rule2469 X t h0)) Or.inl
private theorem satisfies2469 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨284, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2469 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2470 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    TopologyByExample.strong_of_ultranormal
private theorem clause2470 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltranormalSpace X) ∨ (TopologyByExample.StronglyZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.UltranormalSpace X)).elim (fun h0 ↦ Or.inr (@rule2470 X t h0)) Or.inl
private theorem satisfies2470 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨284, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2470 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2471 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    TopologyByExample.SatV3.weaklyInfiniteDimensional_of_ultranormal
private theorem clause2471 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltranormalSpace X) ∨ (TopologyByExample.WeaklyInfiniteDimensionalSpace X) :=
  (Classical.em (TopologyByExample.UltranormalSpace X)).elim (fun h0 ↦ Or.inr (@rule2471 X t h0)) Or.inl
private theorem satisfies2471 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨284, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2471 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2472 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] [PreconnectedSpace X] [T1Space X] :
    Subsingleton X :=
    TopologyByExample.SatV1.subsingleton_of_ultraparacompact_preconnected
private theorem clause2472 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraparacompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(T1Space X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr (@rule2472 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2472 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨285, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2472 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2473 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.strong_of_ultra
private theorem clause2473 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.StronglyParacompactSpace X) :=
  (Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h0 ↦ Or.inr (@rule2473 X t h0)) Or.inl
private theorem satisfies2473 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨285, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2473 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2474 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.SubparacompactSpace X :=
    TopologyByExample.subpara_of_ultra
private theorem clause2474 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.SubparacompactSpace X) :=
  (Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h0 ↦ Or.inr (@rule2474 X t h0)) Or.inl
private theorem satisfies2474 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨285, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2474 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2475 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f7_1 _ _ inferInstance hn)
private theorem clause2475 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h0 ↦ Or.inr (@rule2475 X t h0)) Or.inl
private theorem satisfies2475 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨285, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2475 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2476 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T266 _ _ hn inferInstance inferInstance)
private theorem clause2476 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraparacompactSpace X) ∨ ¬(TopologyByExample.UniqueSequentialLimitsSpace X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniqueSequentialLimitsSpace X)).elim (fun h1 ↦ Or.inr (@rule2476 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2476 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨285, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2476 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2477 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    T25Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T123 _ _ inferInstance inferInstance hn)
private theorem clause2477 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraparacompactSpace X) ∨ ¬(TopologyByExample.UniqueSequentialLimitsSpace X) ∨ (T25Space X) :=
  (Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniqueSequentialLimitsSpace X)).elim (fun h1 ↦ Or.inr (@rule2477 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2477 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨285, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2477 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2478 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.SoberSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T229 _ _ hn inferInstance inferInstance)
private theorem clause2478 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UltraparacompactSpace X) ∨ ¬(TopologyByExample.WeakHausdorffSpace X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeakHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule2478 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2478 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨285, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2478 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2479 (X : Type u) [TopologicalSpace X] (h1 : IsEmpty X ∨ SimplyConnectedSpace X) :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathPreconnectedSpace_of_uniquePathClass h1
private theorem clause2479 (X : Type u) [t : TopologicalSpace X] : ¬(IsEmpty X ∨ SimplyConnectedSpace X) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (IsEmpty X ∨ SimplyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2479 X t h0)) Or.inl
private theorem satisfies2479 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨286, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2479 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2480 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.SatH.totallyPathDisconnectedSpace_of_uniqueSequentialLimits_of_mk_lt_continuum h1
private theorem clause2480 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X < Cardinal.continuum) ∨ ¬(TopologyByExample.UniqueSequentialLimitsSpace X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (Cardinal.mk X < Cardinal.continuum)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniqueSequentialLimitsSpace X)).elim (fun h1 ↦ Or.inr (@rule2480 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2480 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨33, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2480 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2481 (X : Type u) [TopologicalSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    T1Space X :=
    TopologyByExample.t1Space_of_uniqueSequentialLimitsSpace
private theorem clause2481 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UniqueSequentialLimitsSpace X) ∨ (T1Space X) :=
  (Classical.em (TopologyByExample.UniqueSequentialLimitsSpace X)).elim (fun h0 ↦ Or.inr (@rule2481 X t h0)) Or.inl
private theorem satisfies2481 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨287, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2481 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2482 (X : Type u) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.compactOpenHomeoGroup_of_unique_group
private theorem clause2482 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h1 ↦ Or.inr (@rule2482 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2482 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨288, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2482 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2483 (X : Type u) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.uniquelyHomogeneous_bihomogeneous_abelian
private theorem clause2483 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ ¬(TopologyByExample.BihomogeneousSpace X) ∨ (TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BihomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule2483 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2483 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨288, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2483 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2484 (X : Type u) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.uniquelyHomogeneous_hfpp_subsingleton
private theorem clause2484 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)).elim (fun h1 ↦ Or.inr (@rule2484 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2484 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨288, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2484 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2485 (X : Type u) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    Finite X :=
    TopologyByExample.SampleTrivialResolutions.finite_of_uniquelyHomogeneous_homeomorphismFixedPointProperty
private theorem clause2485 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)).elim (fun h1 ↦ Or.inr (@rule2485 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2485 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨288, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2485 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2486 (X : Type u) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.HomeoGroups.uniquelyHomogeneous_homogeneous
private theorem clause2486 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ (TopologyByExample.HomogeneousSpace X) :=
  (Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h0 ↦ Or.inr (@rule2486 X t h0)) Or.inl
private theorem satisfies2486 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨288, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2486 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2487 (X : Type u) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] (h2 : ¬(PreconnectedSpace X)) :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.uniquelyHomogeneous_disconnected_discrete h2
private theorem clause2487 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ (PreconnectedSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2487 X t h0 h1)))) Or.inl
private theorem satisfies2487 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨288, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2487 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2488 (X : Type u) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] (h2 : ¬(T0Space X)) :
    ¬(3 ≤ Cardinal.mk X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.s2_2 _ _ inferInstance h2 hn)
private theorem clause2488 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ (T0Space X) ∨ ¬(3 ≤ Cardinal.mk X) :=
  (Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2488 X t h0 h1)))) Or.inl
private theorem satisfies2488 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨288, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨19, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2488 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2489 (X : Type u) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
    inferInstance
private theorem clause2489 (X : Type u) [t : TopologicalSpace X] : ¬(T25Space X) ∨ (T2Space X) :=
  (Classical.em (T25Space X)).elim (fun h0 ↦ Or.inr (@rule2489 X t h0)) Or.inl
private theorem satisfies2489 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨289, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2489 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2490 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.VanDouwenDSpace (X)) (h2 : ¬(IsEmpty X)) :
    TopologyByExample.HasClosedPoint X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_3 _ _ h1 h2 hn)
private theorem clause2490 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.VanDouwenDSpace (X)) ∨ (IsEmpty X) ∨ (TopologyByExample.HasClosedPoint X) :=
  (Classical.em (TopologyByExample.VanDouwenDSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2490 X t h0 h1)))) Or.inl
private theorem satisfies2490 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨290, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2490 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2491 (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.SatA.wSpace_hemicompact_weaklyLocallyCompact
private theorem clause2491 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.WSpace X) ∨ ¬(TopologyByExample.CompactTests.Hemicompact X) ∨ (WeaklyLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.WSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.Hemicompact X)).elim (fun h1 ↦ Or.inr (@rule2491 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2491 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨291, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2491 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2492 (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.WSpace.alpha
private theorem clause2492 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.WSpace X) ∨ (TopologyByExample.Alpha.Space .one X) :=
  (Classical.em (TopologyByExample.WSpace X)).elim (fun h0 ↦ Or.inr (@rule2492 X t h0)) Or.inl
private theorem satisfies2492 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨291, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2492 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2493 (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.WSpace.frechet
private theorem clause2493 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.WSpace X) ∨ (FrechetUrysohnSpace X) :=
  (Classical.em (TopologyByExample.WSpace X)).elim (fun h0 ↦ Or.inr (@rule2493 X t h0)) Or.inl
private theorem satisfies2493 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨291, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2493 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2494 (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] [TopologyByExample.LocallyCountableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.WSpace.of_locally_countable
private theorem clause2494 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.WSpace X) ∨ ¬(TopologyByExample.LocallyCountableSpace X) ∨ (FirstCountableTopology X) :=
  (Classical.em (TopologyByExample.WSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyCountableSpace X)).elim (fun h1 ↦ Or.inr (@rule2494 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2494 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨291, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2494 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2495 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.SatH.totallyPathDisconnectedSpace_of_weakHausdorff_of_mk_lt_continuum h1
private theorem clause2495 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X < Cardinal.continuum) ∨ ¬(TopologyByExample.WeakHausdorffSpace X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (Cardinal.mk X < Cardinal.continuum)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeakHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule2495 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2495 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨33, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2495 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2496 (X : Type u) [TopologicalSpace X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.CompactTests.KTwoHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f15_1 _ _ inferInstance hn)
private theorem clause2496 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.WeakHausdorffSpace X) ∨ (TopologyByExample.CompactTests.KTwoHausdorff X) :=
  (Classical.em (TopologyByExample.WeakHausdorffSpace X)).elim (fun h0 ↦ Or.inr (@rule2496 X t h0)) Or.inl
private theorem satisfies2496 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨292, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2496 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2497 (X : Type u) [TopologicalSpace X] [TopologyByExample.WeakHausdorffSpace X] :
    T1Space X :=
    TopologyByExample.t1_of_weakHausdorff
private theorem clause2497 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.WeakHausdorffSpace X) ∨ (T1Space X) :=
  (Classical.em (TopologyByExample.WeakHausdorffSpace X)).elim (fun h0 ↦ Or.inr (@rule2497 X t h0)) Or.inl
private theorem satisfies2497 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨292, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2497 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2498 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(IsEmpty X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.a12_2 _ _ h1 hn)
private theorem clause2498 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(IsEmpty X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h0 ↦ Or.inr (@rule2498 X t h0)) Or.inl
private theorem satisfies2498 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨293, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause2498 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2499 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a12_1 _ _ h1 hn)
private theorem clause2499 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h0 ↦ Or.inr (@rule2499 X t h0)) Or.inl
private theorem satisfies2499 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨293, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2499 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2500 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    BaireSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T232 _ _ hn h1 inferInstance)
private theorem clause2500 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (BaireSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule2500 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2500 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2500 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2501 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T354 _ _ hn h1 inferInstance)
private theorem clause2501 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule2501 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2501 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2501 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2502 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T252 _ _ hn h1 inferInstance)
private theorem clause2502 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.CountablyMetacompactSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule2502 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2502 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2502 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2503 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T276 _ _ hn h1 inferInstance)
private theorem clause2503 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.HomogeneousSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule2503 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2503 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2503 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2504 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T878 _ _ hn h1 inferInstance)
private theorem clause2504 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.LocalHomotopy.LocalSimple (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule2504 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2504 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2504 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2505 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    NormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T262 _ _ hn h1 inferInstance)
private theorem clause2505 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (NormalSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule2505 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2505 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2505 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2506 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T750 _ _ hn h1 inferInstance)
private theorem clause2506 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule2506 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2506 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2506 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2507 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.PSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T486 _ _ hn h1 inferInstance)
private theorem clause2507 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.PSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule2507 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2507 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2507 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2508 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T208 _ _ hn h1 inferInstance)
private theorem clause2508 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.ParaLindelofSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule2508 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2508 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2508 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2509 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T757 _ _ hn h1 inferInstance)
private theorem clause2509 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.SigmaLocallyFiniteBase X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule2509 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2509 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2509 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2510 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.SubparacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T198 _ _ hn h1 inferInstance)
private theorem clause2510 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.SubparacompactSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule2510 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2510 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2510 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2511 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.WSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T247 _ _ hn h1 inferInstance)
private theorem clause2511 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.WSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule2511 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2511 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2511 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2512 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.RadialMore.Weak X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T254 _ _ h1 hn inferInstance)
private theorem clause2512 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.RadialMore.Weak X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule2512 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2512 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2512 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2513 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T214 _ _ h1 hn inferInstance)
private theorem clause2513 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.WeaklyLindelofSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule2513 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2513 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨293, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2513 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2514 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Weak X] :
    SequentialSpace X :=
    TopologyByExample.RadialMore.sequential
private theorem clause2514 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RadialMore.Weak X) ∨ (SequentialSpace X) :=
  (Classical.em (TopologyByExample.RadialMore.Weak X)).elim (fun h0 ↦ Or.inr (@rule2514 X t h0)) Or.inl
private theorem satisfies2514 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨294, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2514 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2515 (X : Type u) [TopologicalSpace X] [TopologyByExample.WeaklyInfiniteDimensionalSpace X] :
    NormalSpace X :=
    TopologyByExample.PolishSpaces.normalSpace_of_weaklyInfiniteDimensional
private theorem clause2515 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X) ∨ (NormalSpace X) :=
  (Classical.em (TopologyByExample.WeaklyInfiniteDimensionalSpace X)).elim (fun h0 ↦ Or.inr (@rule2515 X t h0)) Or.inl
private theorem satisfies2515 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨295, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2515 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2516 (X : Type u) [TopologicalSpace X] [TopologyByExample.WeaklyLindelofSpace X] [ParacompactSpace X] :
    LindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.lindelof
private theorem clause2516 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.WeaklyLindelofSpace X) ∨ ¬(ParacompactSpace X) ∨ (LindelofSpace X) :=
  (Classical.em (TopologyByExample.WeaklyLindelofSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ParacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2516 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2516 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨296, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2516 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2517 (X : Type u) [TopologicalSpace X] [TopologyByExample.WeaklyLindelofSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
    TopologyByExample.WeaklyLindelofSpace.second_countable
private theorem clause2517 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.WeaklyLindelofSpace X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteBase X) ∨ (SecondCountableTopology X) :=
  (Classical.em (TopologyByExample.WeaklyLindelofSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteBase X)).elim (fun h1 ↦ Or.inr (@rule2517 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2517 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨296, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2517 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2518 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.SizeThreeGapResolutions.locallyRelativelyCompactSpace_of_weaklyLocallyCompact_kc
private theorem clause2518 (X : Type u) [t : TopologicalSpace X] : ¬(WeaklyLocallyCompactSpace X) ∨ ¬(TopologyByExample.KCSpace X) ∨ (TopologyByExample.LocallyRelativelyCompactSpace X) :=
  (Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSpace X)).elim (fun h1 ↦ Or.inr (@rule2518 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2518 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨297, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2518 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2519 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_weaklyLocallyCompact_nowhere
private theorem clause2519 (X : Type u) [t : TopologicalSpace X] : ¬(WeaklyLocallyCompactSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ (Subsingleton X) :=
  (Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2519 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2519 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨297, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2519 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2520 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace
private theorem clause2520 (X : Type u) [t : TopologicalSpace X] : ¬(WeaklyLocallyCompactSpace X) ∨ ¬(PerfectlyNormalSpace X) ∨ (FirstCountableTopology X) :=
  (Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PerfectlyNormalSpace X)).elim (fun h1 ↦ Or.inr (@rule2520 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2520 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨297, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2520 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2521 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [R1Space X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.weak
private theorem clause2521 (X : Type u) [t : TopologicalSpace X] : ¬(WeaklyLocallyCompactSpace X) ∨ ¬(R1Space X) ∨ (TopologyByExample.StronglyChoquetSpace X) :=
  (Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (R1Space X)).elim (fun h1 ↦ Or.inr (@rule2521 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2521 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨297, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2521 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2522 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CompactTests.weak_sigma_hemi
private theorem clause2522 (X : Type u) [t : TopologicalSpace X] : ¬(WeaklyLocallyCompactSpace X) ∨ ¬(SigmaCompactSpace X) ∨ (TopologyByExample.CompactTests.Hemicompact X) :=
  (Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SigmaCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2522 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2522 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨297, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2522 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2523 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_weaklyLocallyCompactSpace_of_t2Space_of_biconnectedSpace
private theorem clause2523 (X : Type u) [t : TopologicalSpace X] : ¬(WeaklyLocallyCompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (Subsingleton X) :=
  (Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h2 ↦ Or.inr (@rule2523 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2523 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2523 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2524 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] (h3 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.weaklyLocallyCompact_t2_cardAtMostContinuum_weightAtMostContinuum h3
private theorem clause2524 (X : Type u) [t : TopologicalSpace X] : ¬(WeaklyLocallyCompactSpace X) ∨ ¬(T2Space X) ∨ ¬(Cardinal.mk X ≤ Cardinal.continuum) ∨ (TopologyByExample.WeightAtMostContinuum X) :=
  (Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (Cardinal.mk X ≤ Cardinal.continuum)).elim (fun h2 ↦ Or.inr (@rule2524 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2524 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2524 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2525 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints h3
private theorem clause2525 (X : Type u) [t : TopologicalSpace X] : ¬(WeaklyLocallyCompactSpace X) ∨ ¬(T2Space X) ∨ ¬(∀ x : X, IsGδ ({x} : Set X)) ∨ (FirstCountableTopology X) :=
  (Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (∀ x : X, IsGδ ({x} : Set X))).elim (fun h2 ↦ Or.inr (@rule2525 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2525 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2525 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2526 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] :
    TopologyByExample.CechCompleteSpace X :=
    TopologyByExample.CechCompleteSpace.of_weaklyLocallyCompact
private theorem clause2526 (X : Type u) [t : TopologicalSpace X] : ¬(WeaklyLocallyCompactSpace X) ∨ ¬(T2Space X) ∨ (TopologyByExample.CechCompleteSpace X) :=
  (Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule2526 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2526 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2526 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2527 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] :
    CompactlyGeneratedSpace X :=
    TopologyByExample.compactlyGenerated_of_weaklyLocallyCompact_t2
private theorem clause2527 (X : Type u) [t : TopologicalSpace X] : ¬(WeaklyLocallyCompactSpace X) ∨ ¬(T2Space X) ∨ (CompactlyGeneratedSpace X) :=
  (Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule2527 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2527 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨297, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2527 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2528 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.LocalHomotopy.SemiContractible (X) :=
    TopologyByExample.LocalHomotopy.semi_of_weak h1
private theorem clause2528 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (TopologyByExample.LocalHomotopy.SemiContractible (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h0 ↦ Or.inr (@rule2528 X t h0)) Or.inl
private theorem satisfies2528 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨298, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2528 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2529 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X) :=
    TopologyByExample.LocalHomotopy.simple_of_weak h1
private theorem clause2529 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h0 ↦ Or.inr (@rule2529 X t h0)) Or.inl
private theorem satisfies2529 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨298, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2529 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2530 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.LocalHomotopy.paths_of_weak h1
private theorem clause2530 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ∨ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakLocalSimple (X))).elim (fun h0 ↦ Or.inr (@rule2530 X t h0)) Or.inl
private theorem satisfies2530 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨299, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2530 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2531 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_weak h1
private theorem clause2531 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ∨ (TopologyByExample.LocalHomotopy.SemiSimple (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.WeakLocalSimple (X))).elim (fun h0 ↦ Or.inr (@rule2531 X t h0)) Or.inl
private theorem satisfies2531 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨299, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2531 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2532 (X : Type u) [TopologicalSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c2_1 _ _ inferInstance hn)
private theorem clause2532 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.WeightAtMostContinuum X) ∨ (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.WeightAtMostContinuum X)).elim (fun h0 ↦ Or.inr (@rule2532 X t h0)) Or.inl
private theorem satisfies2532 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨300, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2532 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2533 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.WeightAtMostContinuum X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum
private theorem clause2533 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(TopologyByExample.WeightAtMostContinuum X) ∨ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeightAtMostContinuum X)).elim (fun h1 ↦ Or.inr (@rule2533 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2533 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2533 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2534 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.WellBased X] [TopologyByExample.CountablyTightSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.RadialMore.tight
private theorem clause2534 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RadialMore.WellBased X) ∨ ¬(TopologyByExample.CountablyTightSpace X) ∨ (FirstCountableTopology X) :=
  (Classical.em (TopologyByExample.RadialMore.WellBased X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountablyTightSpace X)).elim (fun h1 ↦ Or.inr (@rule2534 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2534 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨301, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2534 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2535 (X : Type u) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) [TopologyByExample.RadialMore.WellBased X] :
    FirstCountableTopology X :=
    TopologyByExample.SatD.wellBased_gdeltaPoints_firstCountable h1
private theorem clause2535 (X : Type u) [t : TopologicalSpace X] : ¬(∀ x : X, IsGδ ({x} : Set X)) ∨ ¬(TopologyByExample.RadialMore.WellBased X) ∨ (FirstCountableTopology X) :=
  (Classical.em (∀ x : X, IsGδ ({x} : Set X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RadialMore.WellBased X)).elim (fun h1 ↦ Or.inr (@rule2535 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2535 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨113, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2535 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2536 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.WellBased X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.RadialMore.radial
private theorem clause2536 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RadialMore.WellBased X) ∨ (TopologyByExample.RadialSpace X) :=
  (Classical.em (TopologyByExample.RadialMore.WellBased X)).elim (fun h0 ↦ Or.inr (@rule2536 X t h0)) Or.inl
private theorem satisfies2536 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨301, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2536 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2537 (X : Type u) [TopologicalSpace X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoreCompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_wellFiltered_of_coreCompact
private theorem clause2537 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.WellFilteredSpace X) ∨ ¬(TopologyByExample.CoreCompactSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.WellFilteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoreCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2537 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2537 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨302, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2537 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2538 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoreCompactSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_wellFiltered_of_coreCompact
private theorem clause2538 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(TopologyByExample.WellFilteredSpace X) ∨ ¬(TopologyByExample.CoreCompactSpace X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WellFilteredSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CoreCompactSpace X)).elim (fun h2 ↦ Or.inr (@rule2538 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2538 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2538 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2539 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.WellFilteredSpace X] [LocallyCompactSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_wellFiltered_of_locallyCompact
private theorem clause2539 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(TopologyByExample.WellFilteredSpace X) ∨ ¬(LocallyCompactSpace X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WellFilteredSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h2 ↦ Or.inr (@rule2539 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2539 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2539 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2540 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.WellFilteredSpace X] :
    TopologyByExample.DSpace X :=
    TopologyByExample.dSpace_of_wellFilteredSpace
private theorem clause2540 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(TopologyByExample.WellFilteredSpace X) ∨ (TopologyByExample.DSpace X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WellFilteredSpace X)).elim (fun h1 ↦ Or.inr (@rule2540 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2540 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2540 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2541 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [SecondCountableTopology X] [TopologyByExample.RigidSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.zeroDimensional_polish_rigid_discrete
private theorem clause2541 (X : Type u) [t : TopologicalSpace X] : ¬(ZeroDimensionalSpace X) ∨ ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(TopologyByExample.RigidSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (ZeroDimensionalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.RigidSpace X)).elim (fun h3 ↦ Or.inr (@rule2541 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2541 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨303, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2541 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2542 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    CompletelyRegularSpace X :=
    inferInstance
private theorem clause2542 (X : Type u) [t : TopologicalSpace X] : ¬(ZeroDimensionalSpace X) ∨ (CompletelyRegularSpace X) :=
  (Classical.em (ZeroDimensionalSpace X)).elim (fun h0 ↦ Or.inr (@rule2542 X t h0)) Or.inl
private theorem satisfies2542 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨303, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2542 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2543 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_zeroDimensional
private theorem clause2543 (X : Type u) [t : TopologicalSpace X] : ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.ConnectedQuasicomponents X) :=
  (Classical.em (ZeroDimensionalSpace X)).elim (fun h0 ↦ Or.inr (@rule2543 X t h0)) Or.inl
private theorem satisfies2543 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨303, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2543 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2544 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.PolishSpaces.zeroDimensional_countableDimensional
private theorem clause2544 (X : Type u) [t : TopologicalSpace X] : ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (ZeroDimensionalSpace X)).elim (fun h0 ↦ Or.inr (@rule2544 X t h0)) Or.inl
private theorem satisfies2544 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨303, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2544 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2545 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.zeroDimensional_lindelof_dimAtMostOne
private theorem clause2545 (X : Type u) [t : TopologicalSpace X] : ¬(LindelofSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.DimAtMostOneSpace X) :=
  (Classical.em (LindelofSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule2545 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2545 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨152, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2545 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2546 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.ultra_of_zero_lindelof
private theorem clause2546 (X : Type u) [t : TopologicalSpace X] : ¬(ZeroDimensionalSpace X) ∨ ¬(LindelofSpace X) ∨ (TopologyByExample.UltraparacompactSpace X) :=
  (Classical.em (ZeroDimensionalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule2546 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2546 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨303, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2546 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2547 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [LocallyCompactSpace X] :
    PrespectralSpace X :=
    TopologyByExample.prespectralSpace_of_zeroDimensional_of_locallyCompact
private theorem clause2547 (X : Type u) [t : TopologicalSpace X] : ¬(ZeroDimensionalSpace X) ∨ ¬(LocallyCompactSpace X) ∨ (PrespectralSpace X) :=
  (Classical.em (ZeroDimensionalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2547 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2547 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨303, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2547 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2548 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [SecondCountableTopology X] [ZeroDimensionalSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.polish_zeroDim_abelian_finite
private theorem clause2548 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule2548 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2548 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2548 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2549 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [SecondCountableTopology X] [ZeroDimensionalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.polish_zeroDim_countableHomeo_finite
private theorem clause2549 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule2549 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2549 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2549 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2550 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [SecondCountableTopology X] [ZeroDimensionalSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.polish_zeroDim_torsion_finite
private theorem clause2550 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule2550 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2550 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2550 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2551 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] :
    TopologyByExample.EmbeddableInRealLine X :=
    TopologyByExample.PolishSpaces.zeroDimensional_secondCountable_t1_embeddableInRealLine
private theorem clause2551 (X : Type u) [t : TopologicalSpace X] : ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ (TopologyByExample.EmbeddableInRealLine X) :=
  (Classical.em (ZeroDimensionalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr (@rule2551 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2551 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2551 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2552 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.PolishSpaces.zeroDimensional_secondCountable_t1_linearlyOrderable
private theorem clause2552 (X : Type u) [t : TopologicalSpace X] : ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :=
  (Classical.em (ZeroDimensionalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr (@rule2552 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2552 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2552 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2553 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] :
    TopologyByExample.UltrametrizableSpace X :=
    TopologyByExample.SmallPropertySets.ultrametrizableSpace_of_zeroDimensional_secondCountable_t2
private theorem clause2553 (X : Type u) [t : TopologicalSpace X] : ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ (TopologyByExample.UltrametrizableSpace X) :=
  (Classical.em (ZeroDimensionalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr (@rule2553 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2553 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2553 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2554 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] :
    TotallySeparatedSpace X :=
    inferInstance
private theorem clause2554 (X : Type u) [t : TopologicalSpace X] : ¬(ZeroDimensionalSpace X) ∨ ¬(T0Space X) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (ZeroDimensionalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule2554 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2554 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨303, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2554 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2555 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [T2Space X] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_zeroDimensional_fewOrbits
private theorem clause2555 (X : Type u) [t : TopologicalSpace X] : ¬(ZeroDimensionalSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (ZeroDimensionalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.FinitelyManyOrbitsSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule2555 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2555 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨303, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2555 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2556 (X : Type u) [TopologicalSpace X] [TopologyByExample.ZeroSetFSpace X] :
    TopologyByExample.FSpace X :=
    TopologyByExample.zeroSetF_fSpace
private theorem clause2556 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ZeroSetFSpace X) ∨ (TopologyByExample.FSpace X) :=
  (Classical.em (TopologyByExample.ZeroSetFSpace X)).elim (fun h0 ↦ Or.inr (@rule2556 X t h0)) Or.inl
private theorem satisfies2556 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨304, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2556 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2557 (X : Type u) [TopologicalSpace X] : (¬(FirstCountableTopology X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2557 (X : Type u) [t : TopologicalSpace X] : (FirstCountableTopology X) ∨ (Nonempty X) :=
  (Classical.em (FirstCountableTopology X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2557 X t h0))
private theorem satisfies2557 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2557 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2558 (X : Type u) [TopologicalSpace X] : (¬(SecondCountableTopology X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2558 (X : Type u) [t : TopologicalSpace X] : (SecondCountableTopology X) ∨ (Nonempty X) :=
  (Classical.em (SecondCountableTopology X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2558 X t h0))
private theorem satisfies2558 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2558 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2559 (X : Type u) [TopologicalSpace X] : (¬(TopologicalSpace.SeparableSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2559 (X : Type u) [t : TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) ∨ (Nonempty X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2559 X t h0))
private theorem satisfies2559 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2559 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2560 (X : Type u) [TopologicalSpace X] : (¬(LindelofSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2560 (X : Type u) [t : TopologicalSpace X] : (LindelofSpace X) ∨ (Nonempty X) :=
  (Classical.em (LindelofSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2560 X t h0))
private theorem satisfies2560 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨152, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2560 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2561 (X : Type u) [TopologicalSpace X] : (¬(TopologicalSpace.MetrizableSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2561 (X : Type u) [t : TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) ∨ (Nonempty X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2561 X t h0))
private theorem satisfies2561 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2561 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2562 (X : Type u) [TopologicalSpace X] : (¬(T2Space X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2562 (X : Type u) [t : TopologicalSpace X] : (T2Space X) ∨ (Nonempty X) :=
  (Classical.em (T2Space X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2562 X t h0))
private theorem satisfies2562 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2562 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2563 (X : Type u) [TopologicalSpace X] : (¬(CompactSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2563 (X : Type u) [t : TopologicalSpace X] : (CompactSpace X) ∨ (Nonempty X) :=
  (Classical.em (CompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2563 X t h0))
private theorem satisfies2563 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2563 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2564 (X : Type u) [TopologicalSpace X] : (¬(SigmaCompactSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2564 (X : Type u) [t : TopologicalSpace X] : (SigmaCompactSpace X) ∨ (Nonempty X) :=
  (Classical.em (SigmaCompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2564 X t h0))
private theorem satisfies2564 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2564 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2565 (X : Type u) [TopologicalSpace X] : (¬(CountablyCompactSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2565 (X : Type u) [t : TopologicalSpace X] : (CountablyCompactSpace X) ∨ (Nonempty X) :=
  (Classical.em (CountablyCompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2565 X t h0))
private theorem satisfies2565 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2565 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2566 (X : Type u) [TopologicalSpace X] : (¬(SeqCompactSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2566 (X : Type u) [t : TopologicalSpace X] : (SeqCompactSpace X) ∨ (Nonempty X) :=
  (Classical.em (SeqCompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2566 X t h0))
private theorem satisfies2566 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨234, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2566 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2567 (X : Type u) [TopologicalSpace X] : (¬(WeaklyLocallyCompactSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2567 (X : Type u) [t : TopologicalSpace X] : (WeaklyLocallyCompactSpace X) ∨ (Nonempty X) :=
  (Classical.em (WeaklyLocallyCompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2567 X t h0))
private theorem satisfies2567 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨297, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2567 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2568 (X : Type u) [TopologicalSpace X] : (¬(T0Space X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2568 (X : Type u) [t : TopologicalSpace X] : (T0Space X) ∨ (Nonempty X) :=
  (Classical.em (T0Space X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2568 X t h0))
private theorem satisfies2568 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2568 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2569 (X : Type u) [TopologicalSpace X] : (¬(T1Space X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2569 (X : Type u) [t : TopologicalSpace X] : (T1Space X) ∨ (Nonempty X) :=
  (Classical.em (T1Space X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2569 X t h0))
private theorem satisfies2569 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2569 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2570 (X : Type u) [TopologicalSpace X] : (¬(T25Space X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2570 (X : Type u) [t : TopologicalSpace X] : (T25Space X) ∨ (Nonempty X) :=
  (Classical.em (T25Space X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2570 X t h0))
private theorem satisfies2570 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨289, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2570 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2571 (X : Type u) [TopologicalSpace X] : (¬(RegularSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2571 (X : Type u) [t : TopologicalSpace X] : (RegularSpace X) ∨ (Nonempty X) :=
  (Classical.em (RegularSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2571 X t h0))
private theorem satisfies2571 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2571 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2572 (X : Type u) [TopologicalSpace X] : (¬(CompletelyRegularSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2572 (X : Type u) [t : TopologicalSpace X] : (CompletelyRegularSpace X) ∨ (Nonempty X) :=
  (Classical.em (CompletelyRegularSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2572 X t h0))
private theorem satisfies2572 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨48, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2572 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2573 (X : Type u) [TopologicalSpace X] : (¬(NormalSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2573 (X : Type u) [t : TopologicalSpace X] : (NormalSpace X) ∨ (Nonempty X) :=
  (Classical.em (NormalSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2573 X t h0))
private theorem satisfies2573 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2573 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2574 (X : Type u) [TopologicalSpace X] : (¬(CompletelyNormalSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2574 (X : Type u) [t : TopologicalSpace X] : (CompletelyNormalSpace X) ∨ (Nonempty X) :=
  (Classical.em (CompletelyNormalSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2574 X t h0))
private theorem satisfies2574 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨47, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2574 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2575 (X : Type u) [TopologicalSpace X] : (¬(PerfectlyNormalSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2575 (X : Type u) [t : TopologicalSpace X] : (PerfectlyNormalSpace X) ∨ (Nonempty X) :=
  (Classical.em (PerfectlyNormalSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2575 X t h0))
private theorem satisfies2575 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨203, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2575 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2576 (X : Type u) [TopologicalSpace X] : (¬(PreconnectedSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2576 (X : Type u) [t : TopologicalSpace X] : (PreconnectedSpace X) ∨ (Nonempty X) :=
  (Classical.em (PreconnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2576 X t h0))
private theorem satisfies2576 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2576 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2577 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.PathPreconnectedSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2577 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.PathPreconnectedSpace X) ∨ (Nonempty X) :=
  (Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2577 X t h0))
private theorem satisfies2577 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨201, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2577 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2578 (X : Type u) [TopologicalSpace X] : (¬(LocallyConnectedSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2578 (X : Type u) [t : TopologicalSpace X] : (LocallyConnectedSpace X) ∨ (Nonempty X) :=
  (Classical.em (LocallyConnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2578 X t h0))
private theorem satisfies2578 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2578 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2579 (X : Type u) [TopologicalSpace X] : (¬(LocallyPathConnectedSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2579 (X : Type u) [t : TopologicalSpace X] : (LocallyPathConnectedSpace X) ∨ (Nonempty X) :=
  (Classical.em (LocallyPathConnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2579 X t h0))
private theorem satisfies2579 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨170, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2579 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2580 (X : Type u) [TopologicalSpace X] : (¬(TotallyDisconnectedSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2580 (X : Type u) [t : TopologicalSpace X] : (TotallyDisconnectedSpace X) ∨ (Nonempty X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2580 X t h0))
private theorem satisfies2580 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2580 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2581 (X : Type u) [TopologicalSpace X] : (¬(TotallySeparatedSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2581 (X : Type u) [t : TopologicalSpace X] : (TotallySeparatedSpace X) ∨ (Nonempty X) :=
  (Classical.em (TotallySeparatedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2581 X t h0))
private theorem satisfies2581 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨279, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2581 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2582 (X : Type u) [TopologicalSpace X] : (¬(ZeroDimensionalSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2582 (X : Type u) [t : TopologicalSpace X] : (ZeroDimensionalSpace X) ∨ (Nonempty X) :=
  (Classical.em (ZeroDimensionalSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2582 X t h0))
private theorem satisfies2582 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨303, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2582 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2583 (X : Type u) [TopologicalSpace X] : (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2583 (X : Type u) [t : TopologicalSpace X] : (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∨ (Nonempty X) :=
  (Classical.em (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))).elim Or.inl (fun h0 ↦ Or.inr (@rule2583 X t h0))
private theorem satisfies2583 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨151, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2583 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2584 (X : Type u) [TopologicalSpace X] : (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2584 (X : Type u) [t : TopologicalSpace X] : (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (Nonempty X) :=
  (Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim Or.inl (fun h0 ↦ Or.inr (@rule2584 X t h0))
private theorem satisfies2584 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨57, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2584 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2585 (X : Type u) [TopologicalSpace X] : (¬(DiscreteTopology X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2585 (X : Type u) [t : TopologicalSpace X] : (DiscreteTopology X) ∨ (Nonempty X) :=
  (Classical.em (DiscreteTopology X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2585 X t h0))
private theorem satisfies2585 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2585 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2586 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.FunctionallyHausdorffSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2586 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.FunctionallyHausdorffSpace X) ∨ (Nonempty X) :=
  (Classical.em (TopologyByExample.FunctionallyHausdorffSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2586 X t h0))
private theorem satisfies2586 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨111, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2586 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2587 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.SemiregularSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2587 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.SemiregularSpace X) ∨ (Nonempty X) :=
  (Classical.em (TopologyByExample.SemiregularSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2587 X t h0))
private theorem satisfies2587 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨230, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2587 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2588 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.PseudocompactSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2588 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.PseudocompactSpace X) ∨ (Nonempty X) :=
  (Classical.em (TopologyByExample.PseudocompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2588 X t h0))
private theorem satisfies2588 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨206, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2588 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2589 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.LocallyRelativelyCompactSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2589 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.LocallyRelativelyCompactSpace X) ∨ (Nonempty X) :=
  (Classical.em (TopologyByExample.LocallyRelativelyCompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2589 X t h0))
private theorem satisfies2589 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨172, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2589 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2590 (X : Type u) [TopologicalSpace X] : (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2590 (X : Type u) [t : TopologicalSpace X] : (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∨ (Nonempty X) :=
  (Classical.em (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2590 X t h0))
private theorem satisfies2590 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨239, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2590 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2591 (X : Type u) [TopologicalSpace X] : (¬(ParacompactSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2591 (X : Type u) [t : TopologicalSpace X] : (ParacompactSpace X) ∨ (Nonempty X) :=
  (Classical.em (ParacompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2591 X t h0))
private theorem satisfies2591 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨199, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2591 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2592 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.CountablyParacompactSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2592 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.CountablyParacompactSpace X) ∨ (Nonempty X) :=
  (Classical.em (TopologyByExample.CountablyParacompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2592 X t h0))
private theorem satisfies2592 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨74, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2592 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2593 (X : Type u) [TopologicalSpace X] : (¬(PreirreducibleSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2593 (X : Type u) [t : TopologicalSpace X] : (PreirreducibleSpace X) ∨ (Nonempty X) :=
  (Classical.em (PreirreducibleSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2593 X t h0))
private theorem satisfies2593 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2593 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2594 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.UltraconnectedSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2594 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.UltraconnectedSpace X) ∨ (Nonempty X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2594 X t h0))
private theorem satisfies2594 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2594 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2595 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.StronglyConnectedSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2595 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.StronglyConnectedSpace X) ∨ (Nonempty X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2595 X t h0))
private theorem satisfies2595 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2595 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2596 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2596 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (Nonempty X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2596 X t h0))
private theorem satisfies2596 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2596 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2597 (X : Type u) [TopologicalSpace X] : (¬(ExtremallyDisconnected X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2597 (X : Type u) [t : TopologicalSpace X] : (ExtremallyDisconnected X) ∨ (Nonempty X) :=
  (Classical.em (ExtremallyDisconnected X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2597 X t h0))
private theorem satisfies2597 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨95, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2597 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2598 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.ScatteredSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2598 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.ScatteredSpace X) ∨ (Nonempty X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2598 X t h0))
private theorem satisfies2598 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2598 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2599 (X : Type u) [TopologicalSpace X] : (¬(TopologicalSpace.IsCompletelyMetrizableSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2599 (X : Type u) [t : TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ (Nonempty X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2599 X t h0))
private theorem satisfies2599 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2599 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2600 (X : Type u) [TopologicalSpace X] : ((¬ IsMeagre (Set.univ : Set X))) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2600 (X : Type u) [t : TopologicalSpace X] : ¬(¬ IsMeagre (Set.univ : Set X)) ∨ (Nonempty X) :=
  (Classical.em (¬ IsMeagre (Set.univ : Set X))).elim (fun h0 ↦ Or.inr (@rule2600 X t h0)) Or.inl
private theorem satisfies2600 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨224, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2600 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2601 (X : Type u) [TopologicalSpace X] : (¬(AlexandrovDiscrete X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2601 (X : Type u) [t : TopologicalSpace X] : (AlexandrovDiscrete X) ∨ (Nonempty X) :=
  (Classical.em (AlexandrovDiscrete X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2601 X t h0))
private theorem satisfies2601 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨7, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2601 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2602 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.HereditarilyConnectedSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2602 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.HereditarilyConnectedSpace X) ∨ (Nonempty X) :=
  (Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2602 X t h0))
private theorem satisfies2602 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨128, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2602 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2603 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.AnticompactSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2603 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.AnticompactSpace X) ∨ (Nonempty X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2603 X t h0))
private theorem satisfies2603 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2603 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2604 (X : Type u) [TopologicalSpace X] : ((TopologyByExample.AlmostDiscreteSpace X)) → (Nonempty X) :=
  fun h ↦ by nonempty_of_literal h
private theorem clause2604 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ (Nonempty X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr (@rule2604 X t h0)) Or.inl
private theorem satisfies2604 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2604 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2605 (X : Type u) [TopologicalSpace X] : (¬(FirstCountableTopology X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2605 (X : Type u) [t : TopologicalSpace X] : (FirstCountableTopology X) ∨ (Nontrivial X) :=
  (Classical.em (FirstCountableTopology X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2605 X t h0))
private theorem satisfies2605 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2605 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2606 (X : Type u) [TopologicalSpace X] : (¬(SecondCountableTopology X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2606 (X : Type u) [t : TopologicalSpace X] : (SecondCountableTopology X) ∨ (Nontrivial X) :=
  (Classical.em (SecondCountableTopology X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2606 X t h0))
private theorem satisfies2606 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2606 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2607 (X : Type u) [TopologicalSpace X] : (¬(TopologicalSpace.SeparableSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2607 (X : Type u) [t : TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2607 X t h0))
private theorem satisfies2607 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2607 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2608 (X : Type u) [TopologicalSpace X] : (¬(LindelofSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2608 (X : Type u) [t : TopologicalSpace X] : (LindelofSpace X) ∨ (Nontrivial X) :=
  (Classical.em (LindelofSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2608 X t h0))
private theorem satisfies2608 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨152, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2608 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2609 (X : Type u) [TopologicalSpace X] : (¬(TopologicalSpace.MetrizableSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2609 (X : Type u) [t : TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2609 X t h0))
private theorem satisfies2609 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2609 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2610 (X : Type u) [TopologicalSpace X] : (¬(T2Space X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2610 (X : Type u) [t : TopologicalSpace X] : (T2Space X) ∨ (Nontrivial X) :=
  (Classical.em (T2Space X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2610 X t h0))
private theorem satisfies2610 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2610 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2611 (X : Type u) [TopologicalSpace X] : (¬(CompactSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2611 (X : Type u) [t : TopologicalSpace X] : (CompactSpace X) ∨ (Nontrivial X) :=
  (Classical.em (CompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2611 X t h0))
private theorem satisfies2611 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2611 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2612 (X : Type u) [TopologicalSpace X] : (¬(SigmaCompactSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2612 (X : Type u) [t : TopologicalSpace X] : (SigmaCompactSpace X) ∨ (Nontrivial X) :=
  (Classical.em (SigmaCompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2612 X t h0))
private theorem satisfies2612 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2612 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2613 (X : Type u) [TopologicalSpace X] : (¬(CountablyCompactSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2613 (X : Type u) [t : TopologicalSpace X] : (CountablyCompactSpace X) ∨ (Nontrivial X) :=
  (Classical.em (CountablyCompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2613 X t h0))
private theorem satisfies2613 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2613 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2614 (X : Type u) [TopologicalSpace X] : (¬(SeqCompactSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2614 (X : Type u) [t : TopologicalSpace X] : (SeqCompactSpace X) ∨ (Nontrivial X) :=
  (Classical.em (SeqCompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2614 X t h0))
private theorem satisfies2614 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨234, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2614 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2615 (X : Type u) [TopologicalSpace X] : (¬(WeaklyLocallyCompactSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2615 (X : Type u) [t : TopologicalSpace X] : (WeaklyLocallyCompactSpace X) ∨ (Nontrivial X) :=
  (Classical.em (WeaklyLocallyCompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2615 X t h0))
private theorem satisfies2615 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨297, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2615 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2616 (X : Type u) [TopologicalSpace X] : (¬(T0Space X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2616 (X : Type u) [t : TopologicalSpace X] : (T0Space X) ∨ (Nontrivial X) :=
  (Classical.em (T0Space X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2616 X t h0))
private theorem satisfies2616 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2616 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2617 (X : Type u) [TopologicalSpace X] : (¬(T1Space X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2617 (X : Type u) [t : TopologicalSpace X] : (T1Space X) ∨ (Nontrivial X) :=
  (Classical.em (T1Space X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2617 X t h0))
private theorem satisfies2617 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2617 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2618 (X : Type u) [TopologicalSpace X] : (¬(T25Space X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2618 (X : Type u) [t : TopologicalSpace X] : (T25Space X) ∨ (Nontrivial X) :=
  (Classical.em (T25Space X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2618 X t h0))
private theorem satisfies2618 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨289, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2618 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2619 (X : Type u) [TopologicalSpace X] : (¬(RegularSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2619 (X : Type u) [t : TopologicalSpace X] : (RegularSpace X) ∨ (Nontrivial X) :=
  (Classical.em (RegularSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2619 X t h0))
private theorem satisfies2619 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2619 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2620 (X : Type u) [TopologicalSpace X] : (¬(CompletelyRegularSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2620 (X : Type u) [t : TopologicalSpace X] : (CompletelyRegularSpace X) ∨ (Nontrivial X) :=
  (Classical.em (CompletelyRegularSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2620 X t h0))
private theorem satisfies2620 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨48, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2620 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2621 (X : Type u) [TopologicalSpace X] : (¬(NormalSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2621 (X : Type u) [t : TopologicalSpace X] : (NormalSpace X) ∨ (Nontrivial X) :=
  (Classical.em (NormalSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2621 X t h0))
private theorem satisfies2621 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2621 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2622 (X : Type u) [TopologicalSpace X] : (¬(CompletelyNormalSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2622 (X : Type u) [t : TopologicalSpace X] : (CompletelyNormalSpace X) ∨ (Nontrivial X) :=
  (Classical.em (CompletelyNormalSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2622 X t h0))
private theorem satisfies2622 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨47, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2622 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2623 (X : Type u) [TopologicalSpace X] : (¬(PerfectlyNormalSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2623 (X : Type u) [t : TopologicalSpace X] : (PerfectlyNormalSpace X) ∨ (Nontrivial X) :=
  (Classical.em (PerfectlyNormalSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2623 X t h0))
private theorem satisfies2623 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨203, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2623 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2624 (X : Type u) [TopologicalSpace X] : (¬(PreconnectedSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2624 (X : Type u) [t : TopologicalSpace X] : (PreconnectedSpace X) ∨ (Nontrivial X) :=
  (Classical.em (PreconnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2624 X t h0))
private theorem satisfies2624 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2624 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2625 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.PathPreconnectedSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2625 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.PathPreconnectedSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2625 X t h0))
private theorem satisfies2625 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨201, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2625 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2626 (X : Type u) [TopologicalSpace X] : (¬(LocallyConnectedSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2626 (X : Type u) [t : TopologicalSpace X] : (LocallyConnectedSpace X) ∨ (Nontrivial X) :=
  (Classical.em (LocallyConnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2626 X t h0))
private theorem satisfies2626 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2626 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2627 (X : Type u) [TopologicalSpace X] : (¬(LocallyPathConnectedSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2627 (X : Type u) [t : TopologicalSpace X] : (LocallyPathConnectedSpace X) ∨ (Nontrivial X) :=
  (Classical.em (LocallyPathConnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2627 X t h0))
private theorem satisfies2627 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨170, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2627 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2628 (X : Type u) [TopologicalSpace X] : (¬(TotallyDisconnectedSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2628 (X : Type u) [t : TopologicalSpace X] : (TotallyDisconnectedSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2628 X t h0))
private theorem satisfies2628 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2628 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2629 (X : Type u) [TopologicalSpace X] : (¬(TotallySeparatedSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2629 (X : Type u) [t : TopologicalSpace X] : (TotallySeparatedSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TotallySeparatedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2629 X t h0))
private theorem satisfies2629 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨279, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2629 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2630 (X : Type u) [TopologicalSpace X] : (¬(ZeroDimensionalSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2630 (X : Type u) [t : TopologicalSpace X] : (ZeroDimensionalSpace X) ∨ (Nontrivial X) :=
  (Classical.em (ZeroDimensionalSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2630 X t h0))
private theorem satisfies2630 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨303, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2630 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2631 (X : Type u) [TopologicalSpace X] : (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2631 (X : Type u) [t : TopologicalSpace X] : (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∨ (Nontrivial X) :=
  (Classical.em (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))).elim Or.inl (fun h0 ↦ Or.inr (@rule2631 X t h0))
private theorem satisfies2631 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨151, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2631 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2632 (X : Type u) [TopologicalSpace X] : (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2632 (X : Type u) [t : TopologicalSpace X] : (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (Nontrivial X) :=
  (Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim Or.inl (fun h0 ↦ Or.inr (@rule2632 X t h0))
private theorem satisfies2632 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨57, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2632 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2633 (X : Type u) [TopologicalSpace X] : (¬(DiscreteTopology X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2633 (X : Type u) [t : TopologicalSpace X] : (DiscreteTopology X) ∨ (Nontrivial X) :=
  (Classical.em (DiscreteTopology X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2633 X t h0))
private theorem satisfies2633 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2633 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2634 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.FunctionallyHausdorffSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2634 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.FunctionallyHausdorffSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TopologyByExample.FunctionallyHausdorffSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2634 X t h0))
private theorem satisfies2634 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨111, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2634 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2635 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.SemiregularSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2635 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.SemiregularSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TopologyByExample.SemiregularSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2635 X t h0))
private theorem satisfies2635 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨230, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2635 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2636 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.PseudocompactSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2636 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.PseudocompactSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TopologyByExample.PseudocompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2636 X t h0))
private theorem satisfies2636 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨206, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2636 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2637 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.LocallyRelativelyCompactSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2637 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.LocallyRelativelyCompactSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TopologyByExample.LocallyRelativelyCompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2637 X t h0))
private theorem satisfies2637 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨172, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2637 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2638 (X : Type u) [TopologicalSpace X] : (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2638 (X : Type u) [t : TopologicalSpace X] : (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∨ (Nontrivial X) :=
  (Classical.em (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2638 X t h0))
private theorem satisfies2638 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨239, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2638 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2639 (X : Type u) [TopologicalSpace X] : (¬(ParacompactSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2639 (X : Type u) [t : TopologicalSpace X] : (ParacompactSpace X) ∨ (Nontrivial X) :=
  (Classical.em (ParacompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2639 X t h0))
private theorem satisfies2639 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨199, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2639 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2640 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.CountablyParacompactSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2640 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.CountablyParacompactSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TopologyByExample.CountablyParacompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2640 X t h0))
private theorem satisfies2640 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨74, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2640 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2641 (X : Type u) [TopologicalSpace X] : (¬(PreirreducibleSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2641 (X : Type u) [t : TopologicalSpace X] : (PreirreducibleSpace X) ∨ (Nontrivial X) :=
  (Classical.em (PreirreducibleSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2641 X t h0))
private theorem satisfies2641 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2641 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2642 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.UltraconnectedSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2642 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.UltraconnectedSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TopologyByExample.UltraconnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2642 X t h0))
private theorem satisfies2642 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨282, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2642 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2643 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.StronglyConnectedSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2643 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.StronglyConnectedSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2643 X t h0))
private theorem satisfies2643 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2643 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2644 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2644 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2644 X t h0))
private theorem satisfies2644 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2644 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2645 (X : Type u) [TopologicalSpace X] : (¬(ExtremallyDisconnected X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2645 (X : Type u) [t : TopologicalSpace X] : (ExtremallyDisconnected X) ∨ (Nontrivial X) :=
  (Classical.em (ExtremallyDisconnected X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2645 X t h0))
private theorem satisfies2645 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨95, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2645 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2646 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.ScatteredSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2646 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.ScatteredSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2646 X t h0))
private theorem satisfies2646 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2646 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2647 (X : Type u) [TopologicalSpace X] : (¬(TopologicalSpace.IsCompletelyMetrizableSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2647 (X : Type u) [t : TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2647 X t h0))
private theorem satisfies2647 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2647 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2648 (X : Type u) [TopologicalSpace X] : (¬(AlexandrovDiscrete X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2648 (X : Type u) [t : TopologicalSpace X] : (AlexandrovDiscrete X) ∨ (Nontrivial X) :=
  (Classical.em (AlexandrovDiscrete X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2648 X t h0))
private theorem satisfies2648 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨7, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2648 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2649 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.HereditarilyConnectedSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2649 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.HereditarilyConnectedSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2649 X t h0))
private theorem satisfies2649 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨128, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2649 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2650 (X : Type u) [TopologicalSpace X] : (¬(TopologyByExample.AnticompactSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2650 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.AnticompactSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule2650 X t h0))
private theorem satisfies2650 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, true), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2650 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2651 (X : Type u) [TopologicalSpace X] : ((TopologyByExample.AlmostDiscreteSpace X)) → (Nontrivial X) :=
  fun h ↦ by nontrivial_of_literal h
private theorem clause2651 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ (Nontrivial X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr (@rule2651 X t h0)) Or.inl
private theorem satisfies2651 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨306, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2651 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2652 (X : Type u) [TopologicalSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [ZeroDimensionalSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) (h4 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence X) := by
  rcases TopologyByExample.Characterisations.alexandroff_urysohn_baireSpace (X := X) h3 h4 with h
  · exact fun hx ↦ v_baire_space__menger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
private theorem clause2652 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ (IsEmpty X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence X) :=
  (Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h3 ↦ Or.inr (@rule2652 X t h0 h1 h2 h3)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2652 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨188, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨178, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause2652 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2653 (X : Type u) [TopologicalSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [ZeroDimensionalSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) (h4 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.TorontoSpace X) := by
  rcases TopologyByExample.Characterisations.alexandroff_urysohn_baireSpace (X := X) h3 h4 with h
  · exact fun hx ↦ v_baire_space__toronto ((TopologyByExample.TorontoSpace.invariant h.some).1 hx)
private theorem clause2653 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ (IsEmpty X) ∨ ¬(TopologyByExample.TorontoSpace X) :=
  (Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h3 ↦ Or.inr (@rule2653 X t h0 h1 h2 h3)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2653 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨188, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨273, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause2653 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2654 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] [TopologyByExample.HomogeneousSpace X] (h7 : ¬(Countable X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X := by
  rcases TopologyByExample.Characterisations.alexandroff_urysohn_cantorSet_prod_rat (X := X) h7 with h
  · exact (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff h.some).2 v_cantor_set_times_rationals__admits_topological_group_structure
private theorem clause2654 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (Countable X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h3 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h5 ↦ Or.inr ((Classical.em (Countable X)).elim Or.inl (fun h6 ↦ Or.inr (@rule2654 X t h0 h1 h2 h3 h4 h5 h6)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2654 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) h)) (clause2654 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2655 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] [TopologyByExample.HomogeneousSpace X] (h7 : ¬(Countable X)) :
    ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  rcases TopologyByExample.Characterisations.alexandroff_urysohn_cantorSet_prod_rat (X := X) h7 with h
  · exact fun hx ↦ v_cantor_set_times_rationals__omega_rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
private theorem clause2655 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (Countable X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h3 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h5 ↦ Or.inr ((Classical.em (Countable X)).elim Or.inl (fun h6 ↦ Or.inr (@rule2655 X t h0 h1 h2 h3 h4 h5 h6)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2655 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨192, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) h)) (clause2655 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2656 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] [TopologyByExample.HomogeneousSpace X] (h7 : ¬(Countable X)) :
    ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) := by
  rcases TopologyByExample.Characterisations.alexandroff_urysohn_cantorSet_prod_rat (X := X) h7 with h
  · exact fun hx ↦ v_cantor_set_times_rationals__rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
private theorem clause2656 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (Countable X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h3 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h5 ↦ Or.inr ((Classical.em (Countable X)).elim Or.inl (fun h6 ↦ Or.inr (@rule2656 X t h0 h1 h2 h3 h4 h5 h6)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2656 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨221, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) h)) (clause2656 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2657 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] [TopologyByExample.HomogeneousSpace X] (h7 : ¬(Countable X)) :
    ¬(TopologyByExample.TorontoSpace X) := by
  rcases TopologyByExample.Characterisations.alexandroff_urysohn_cantorSet_prod_rat (X := X) h7 with h
  · exact fun hx ↦ v_cantor_set_times_rationals__toronto ((TopologyByExample.TorontoSpace.invariant h.some).1 hx)
private theorem clause2657 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (Countable X) ∨ ¬(TopologyByExample.TorontoSpace X) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h3 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h5 ↦ Or.inr ((Classical.em (Countable X)).elim Or.inl (fun h6 ↦ Or.inr (@rule2657 X t h0 h1 h2 h3 h4 h5 h6)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2657 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨273, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) h)) (clause2657 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2658 (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__omega_rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
private theorem clause2658 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ (IsEmpty X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h4 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2658 X t h0 h1 h2 h3 h4 h5)))))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2658 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true), (⟨192, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2658 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2659 (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) := by
  rcases TopologyByExample.Characterisations.brouwer_cantorSet (X := X) h5 h6 with h
  · exact fun hx ↦ v_cantor_set__rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
private theorem clause2659 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ (IsEmpty X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h4 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2659 X t h0 h1 h2 h3 h4 h5)))))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2659 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true), (⟨221, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2659 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2660 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.AbelianFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff h.some).2 v_circle__abelian_fundamental_group
private theorem clause2660 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.AbelianFundamentalGroupSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h4 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2660 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2660 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨1, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2660 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2661 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.AbelianHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__abelian_homeomorphism_group ((TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).1 hx)
private theorem clause2661 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h4 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2661 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2661 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨2, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2661 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2662 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.AcyclicSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__acyclic ((TopologyByExample.Homeomorph.acyclicSpace_iff h.some).1 hx)
private theorem clause2662 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ ¬(TopologyByExample.AcyclicSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h4 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2662 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2662 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2662 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2663 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff h.some).2 v_circle__admits_topological_group_structure
private theorem clause2663 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h4 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2663 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2663 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2663 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2664 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.AsphericalSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.asphericalSpace_iff h.some).2 v_circle__aspherical
private theorem clause2664 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.AsphericalSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h4 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2664 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2664 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨17, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2664 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2665 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countableDenseHomogeneousSpace_iff h.some).2 v_circle__countable_dense_homogeneous
private theorem clause2665 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h4 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2665 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2665 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2665 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2666 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CountableDimensionalSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff h.some).2 v_circle__countable_dimensional
private theorem clause2666 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h4 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2666 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2666 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2666 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2667 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.CWComplexSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 v_circle__cw_complex
private theorem clause2667 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.CWComplexSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h4 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2667 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2667 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨77, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2667 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2668 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.DimAtMostOneSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff h.some).2 v_circle__dim_at_most_one
private theorem clause2668 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.DimAtMostOneSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h4 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2668 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2668 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨82, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2668 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2669 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.EuclideanEmbeddable X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.euclideanEmbeddable_iff h.some).2 v_circle__embeddable_in_euclidean_space
private theorem clause2669 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.EuclideanEmbeddable X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h4 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2669 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2669 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨89, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2669 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2670 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    TopologyByExample.HasCountableDispersionSet X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 v_circle__has_countable_dispersion_set
private theorem clause2670 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h4 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2670 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2670 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2670 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2671 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X ℝ) (h6 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_circle__weakly_contractible ((TopologyByExample.LocalHomotopy.WeakContractible.congr h.some).1 hx)
private theorem clause2671 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h4 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2671 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2671 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨293, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2671 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2672 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h6 : ¬(TopologyByExample.LocalModels.Charts X ℝ)) :
    TopologyByExample.AbelianFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold_with_boundary_not_manifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff h.some).2 v_unit_interval__abelian_fundamental_group
private theorem clause2672 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Charts X ℝ) ∨ (TopologyByExample.AbelianFundamentalGroupSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim Or.inl (fun h5 ↦ Or.inr (@rule2672 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2672 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨1, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2672 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2673 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h6 : ¬(TopologyByExample.LocalModels.Charts X ℝ)) :
    ¬(TopologyByExample.AbelianHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold_with_boundary_not_manifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_unit_interval__abelian_homeomorphism_group ((TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).1 hx)
private theorem clause2673 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Charts X ℝ) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim Or.inl (fun h5 ↦ Or.inr (@rule2673 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2673 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨2, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2673 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2674 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h6 : ¬(TopologyByExample.LocalModels.Charts X ℝ)) :
    TopologyByExample.AcyclicSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold_with_boundary_not_manifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.acyclicSpace_iff h.some).2 v_unit_interval__acyclic
private theorem clause2674 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Charts X ℝ) ∨ (TopologyByExample.AcyclicSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim Or.inl (fun h5 ↦ Or.inr (@rule2674 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2674 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2674 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2675 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h6 : ¬(TopologyByExample.LocalModels.Charts X ℝ)) :
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold_with_boundary_not_manifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_unit_interval__admits_topological_group_structure ((TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff h.some).1 hx)
private theorem clause2675 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Charts X ℝ) ∨ ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim Or.inl (fun h5 ↦ Or.inr (@rule2675 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2675 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2675 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2676 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h6 : ¬(TopologyByExample.LocalModels.Charts X ℝ)) :
    TopologyByExample.AsphericalSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold_with_boundary_not_manifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.asphericalSpace_iff h.some).2 v_unit_interval__aspherical
private theorem clause2676 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Charts X ℝ) ∨ (TopologyByExample.AsphericalSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim Or.inl (fun h5 ↦ Or.inr (@rule2676 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2676 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨17, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2676 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2677 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h6 : ¬(TopologyByExample.LocalModels.Charts X ℝ)) :
    ¬(TopologyByExample.BihomogeneousSpace X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold_with_boundary_not_manifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_unit_interval__bihomogeneous ((TopologyByExample.Homeomorph.bihomogeneousSpace_iff h.some).1 hx)
private theorem clause2677 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Charts X ℝ) ∨ ¬(TopologyByExample.BihomogeneousSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim Or.inl (fun h5 ↦ Or.inr (@rule2677 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2677 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2677 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2678 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h6 : ¬(TopologyByExample.LocalModels.Charts X ℝ)) :
    ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold_with_boundary_not_manifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.completeLinearlyOrderable_iff h.some).2 v_unit_interval__complete_linearly_orderable
private theorem clause2678 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Charts X ℝ) ∨ (∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim Or.inl (fun h5 ↦ Or.inr (@rule2678 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2678 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨44, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2678 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2679 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h6 : ¬(TopologyByExample.LocalModels.Charts X ℝ)) :
    ¬(TopologyByExample.CountableHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold_with_boundary_not_manifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_unit_interval__countable_homeomorphism_group ((TopologyByExample.Homeomorph.countableHomeomorphismGroup_iff h.some).1 hx)
private theorem clause2679 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Charts X ℝ) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim Or.inl (fun h5 ↦ Or.inr (@rule2679 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2679 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2679 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2680 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h6 : ¬(TopologyByExample.LocalModels.Charts X ℝ)) :
    TopologyByExample.CWComplexSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold_with_boundary_not_manifold (X := X) h5 h6 with h
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 v_unit_interval__cw_complex
private theorem clause2680 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Charts X ℝ) ∨ (TopologyByExample.CWComplexSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim Or.inl (fun h5 ↦ Or.inr (@rule2680 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2680 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨77, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2680 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2681 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h6 : ¬(TopologyByExample.LocalModels.Charts X ℝ)) :
    ¬(TopologyByExample.LocalModels.Variable false X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold_with_boundary_not_manifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_unit_interval__locally_euclidean ((TopologyByExample.LocalModels.variable_iff h.some).1 hx)
private theorem clause2681 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Charts X ℝ) ∨ ¬(TopologyByExample.LocalModels.Variable false X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim Or.inl (fun h5 ↦ Or.inr (@rule2681 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2681 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨161, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2681 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2682 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h5 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h6 : ¬(TopologyByExample.LocalModels.Charts X ℝ)) :
    ¬(TopologyByExample.TorsionHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.compact_connected_oneManifold_with_boundary_not_manifold (X := X) h5 h6 with h
  · exact fun hx ↦ v_unit_interval__torsion_homeomorphism_group ((TopologyByExample.Homeomorph.torsionHomeomorphismGroup_iff h.some).1 hx)
private theorem clause2682 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Charts X ℝ) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim Or.inl (fun h5 ↦ Or.inr (@rule2682 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2682 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨276, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2682 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2683 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h4 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h5 : ¬(Subsingleton X)) :
    ¬(TopologyByExample.AbelianHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.compact_connected_separable_lots_nontrivial (X := X) h4 h5 with h
  · exact fun hx ↦ v_unit_interval__abelian_homeomorphism_group ((TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).1 hx)
private theorem clause2683 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (Subsingleton X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h3 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2683 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2683 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨2, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause2683 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2684 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h4 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h5 : ¬(Subsingleton X)) :
    ¬(TopologyByExample.CountableHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.compact_connected_separable_lots_nontrivial (X := X) h4 h5 with h
  · exact fun hx ↦ v_unit_interval__countable_homeomorphism_group ((TopologyByExample.Homeomorph.countableHomeomorphismGroup_iff h.some).1 hx)
private theorem clause2684 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (Subsingleton X) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h3 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2684 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2684 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause2684 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2685 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h4 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h5 : ¬(Subsingleton X)) :
    TopologyByExample.CWComplexSpace X := by
  rcases TopologyByExample.Characterisations.compact_connected_separable_lots_nontrivial (X := X) h4 h5 with h
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 v_unit_interval__cw_complex
private theorem clause2685 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (Subsingleton X) ∨ (TopologyByExample.CWComplexSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h3 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2685 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2685 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨77, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2685 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2686 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h4 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h5 : ¬(Subsingleton X)) :
    TopologyByExample.LocalModels.Variable true X := by
  rcases TopologyByExample.Characterisations.compact_connected_separable_lots_nontrivial (X := X) h4 h5 with h
  · exact (TopologyByExample.LocalModels.variable_iff h.some).2 v_unit_interval__locally_euclidean_half_space
private theorem clause2686 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (Subsingleton X) ∨ (TopologyByExample.LocalModels.Variable true X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h3 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2686 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2686 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨160, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2686 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2687 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h4 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h5 : ¬(Subsingleton X)) :
    ¬(TopologyByExample.LocalModels.Variable false X) := by
  rcases TopologyByExample.Characterisations.compact_connected_separable_lots_nontrivial (X := X) h4 h5 with h
  · exact fun hx ↦ v_unit_interval__locally_euclidean ((TopologyByExample.LocalModels.variable_iff h.some).1 hx)
private theorem clause2687 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (Subsingleton X) ∨ ¬(TopologyByExample.LocalModels.Variable false X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h3 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2687 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2687 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨161, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause2687 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2688 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h4 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h5 : ¬(Subsingleton X)) :
    TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) := by
  rcases TopologyByExample.Characterisations.compact_connected_separable_lots_nontrivial (X := X) h4 h5 with h
  · exact (TopologyByExample.LocalModels.charts_iff h.some).2 v_unit_interval__locally_half_line
private theorem clause2688 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (Subsingleton X) ∨ (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h3 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2688 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2688 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨163, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2688 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2689 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.CoverGames.Wins .point .fin .two X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_real_line__2_markov_menger
private theorem clause2689 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.CoverGames.Wins .point .fin .two X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2689 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2689 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2689 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2690 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.AbelianFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff h.some).2 v_real_line__abelian_fundamental_group
private theorem clause2690 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.AbelianFundamentalGroupSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2690 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2690 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2690 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2691 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    ¬(TopologyByExample.AbelianHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact fun hx ↦ v_real_line__abelian_homeomorphism_group ((TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).1 hx)
private theorem clause2691 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2691 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2691 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause2691 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2692 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.AcyclicSpace X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.Homeomorph.acyclicSpace_iff h.some).2 v_real_line__acyclic
private theorem clause2692 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.AcyclicSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2692 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2692 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2692 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2693 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff h.some).2 v_real_line__admits_topological_group_structure
private theorem clause2693 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2693 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2693 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2693 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2694 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.AsphericalSpace X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.Homeomorph.asphericalSpace_iff h.some).2 v_real_line__aspherical
private theorem clause2694 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.AsphericalSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2694 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2694 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2694 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2695 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    ContractibleSpace X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.Homeomorph.contractibleSpace_iff h.some).2 v_real_line__contractible
private theorem clause2695 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (ContractibleSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2695 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2695 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2695 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2696 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.CountableDenseHomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.Homeomorph.countableDenseHomogeneousSpace_iff h.some).2 v_real_line__countable_dense_homogeneous
private theorem clause2696 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2696 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2696 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2696 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2697 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.CountableDimensionalSpace X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff h.some).2 v_real_line__countable_dimensional
private theorem clause2697 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2697 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2697 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2697 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2698 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.CWComplexSpace X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 v_real_line__cw_complex
private theorem clause2698 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.CWComplexSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2698 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2698 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2698 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2699 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.DimAtMostOneSpace X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff h.some).2 v_real_line__dim_at_most_one
private theorem clause2699 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.DimAtMostOneSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2699 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2699 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2699 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2700 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.EuclideanEmbeddable X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.Homeomorph.euclideanEmbeddable_iff h.some).2 v_real_line__embeddable_in_euclidean_space
private theorem clause2700 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.EuclideanEmbeddable X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2700 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2700 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2700 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2701 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.EmbeddableInRealLine X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.Homeomorph.embeddableInRealLine_iff h.some).2 v_real_line__embeddable_in_real_line
private theorem clause2701 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.EmbeddableInRealLine X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2701 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2701 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2701 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2702 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.LocalModels.Variable true X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.LocalModels.variable_iff h.some).2 v_real_line__locally_euclidean_half_space
private theorem clause2702 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.LocalModels.Variable true X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2702 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2702 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2702 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2703 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.LocalModels.Variable false X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.LocalModels.variable_iff h.some).2 v_real_line__locally_euclidean
private theorem clause2703 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.LocalModels.Variable false X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2703 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2703 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2703 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2704 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.LocalModels.charts_iff h.some).2 v_real_line__locally_half_line
private theorem clause2704 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2704 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2704 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2704 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2705 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.LocalModels.Fixed false X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.LocalModels.fixed_iff h.some).2 v_real_line__locally_n_euclidean
private theorem clause2705 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.LocalModels.Fixed false X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2705 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2705 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2705 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2706 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.LocalModels.Charts X ℝ := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.LocalModels.charts_iff h.some).2 v_real_line__locally_one_euclidean
private theorem clause2706 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.LocalModels.Charts X ℝ) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2706 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2706 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2706 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2707 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.RealVectorTopologySpace X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.Homeomorph.vectorTopology_iff h.some).2 v_real_line__real_tvs_topology
private theorem clause2707 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.RealVectorTopologySpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2707 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2707 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2707 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2708 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact (TopologyByExample.Homeomorph.stronglyTwoHomogeneousSpace_iff h.some).2 v_real_line__strongly_2_homogeneous
private theorem clause2708 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.StronglyTwoHomogeneousSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2708 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2708 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2708 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2709 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] (h3 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.HasCutPoint X] :
    ¬(TopologyByExample.TorontoSpace X) := by
  rcases TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint (X := X) h3 with h
  · exact fun hx ↦ v_real_line__toronto ((TopologyByExample.TorontoSpace.invariant h.some).1 hx)
private theorem clause2709 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ ¬(TopologyByExample.TorontoSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h3 ↦ Or.inr (@rule2709 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2709 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause2709 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2710 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X ℝ) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.AbelianFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold (X := X) h4 h5 with h | h
  · exact (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff h.some).2 v_real_line__abelian_fundamental_group
  · exact (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff h.some).2 v_circle__abelian_fundamental_group
private theorem clause2710 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.AbelianFundamentalGroupSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2710 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2710 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨1, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2710 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2711 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X ℝ) (h5 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.AbelianHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.connected_oneManifold (X := X) h4 h5 with h | h
  · exact fun hx ↦ v_real_line__abelian_homeomorphism_group ((TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).1 hx)
  · exact fun hx ↦ v_circle__abelian_homeomorphism_group ((TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).1 hx)
private theorem clause2711 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2711 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2711 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨2, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause2711 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2712 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X ℝ) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold (X := X) h4 h5 with h | h
  · exact (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff h.some).2 v_real_line__admits_topological_group_structure
  · exact (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff h.some).2 v_circle__admits_topological_group_structure
private theorem clause2712 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2712 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2712 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2712 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2713 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X ℝ) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.AsphericalSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold (X := X) h4 h5 with h | h
  · exact (TopologyByExample.Homeomorph.asphericalSpace_iff h.some).2 v_real_line__aspherical
  · exact (TopologyByExample.Homeomorph.asphericalSpace_iff h.some).2 v_circle__aspherical
private theorem clause2713 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.AsphericalSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2713 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2713 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨17, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2713 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2714 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X ℝ) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold (X := X) h4 h5 with h | h
  · exact (TopologyByExample.Homeomorph.countableDenseHomogeneousSpace_iff h.some).2 v_real_line__countable_dense_homogeneous
  · exact (TopologyByExample.Homeomorph.countableDenseHomogeneousSpace_iff h.some).2 v_circle__countable_dense_homogeneous
private theorem clause2714 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2714 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2714 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2714 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2715 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X ℝ) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.CountableDimensionalSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold (X := X) h4 h5 with h | h
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff h.some).2 v_real_line__countable_dimensional
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff h.some).2 v_circle__countable_dimensional
private theorem clause2715 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2715 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2715 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2715 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2716 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X ℝ) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.CWComplexSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold (X := X) h4 h5 with h | h
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 v_real_line__cw_complex
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 v_circle__cw_complex
private theorem clause2716 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.CWComplexSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2716 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2716 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨77, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2716 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2717 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X ℝ) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.DimAtMostOneSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold (X := X) h4 h5 with h | h
  · exact (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff h.some).2 v_real_line__dim_at_most_one
  · exact (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff h.some).2 v_circle__dim_at_most_one
private theorem clause2717 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.DimAtMostOneSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2717 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2717 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨82, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2717 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2718 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X ℝ) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.EuclideanEmbeddable X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold (X := X) h4 h5 with h | h
  · exact (TopologyByExample.Homeomorph.euclideanEmbeddable_iff h.some).2 v_real_line__embeddable_in_euclidean_space
  · exact (TopologyByExample.Homeomorph.euclideanEmbeddable_iff h.some).2 v_circle__embeddable_in_euclidean_space
private theorem clause2718 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.EuclideanEmbeddable X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2718 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2718 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨89, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2718 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2719 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X ℝ) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold (X := X) h4 h5 with h | h
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff h.some).2 v_real_line__finitely_generated_fundamental_group
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff h.some).2 v_circle__finitely_generated_fundamental_group
private theorem clause2719 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2719 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2719 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨102, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2719 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2720 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X ℝ) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.FinitelyGeneratedHomologySpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold (X := X) h4 h5 with h | h
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedHomologySpace_iff h.some).2 v_real_line__finitely_generated_homology
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedHomologySpace_iff h.some).2 v_circle__finitely_generated_homology
private theorem clause2720 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.FinitelyGeneratedHomologySpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2720 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2720 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨103, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2720 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2721 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X ℝ) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.HasCountableDispersionSet X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold (X := X) h4 h5 with h | h
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 v_real_line__has_countable_dispersion_set
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 v_circle__has_countable_dispersion_set
private theorem clause2721 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2721 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2721 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2721 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2722 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X ℝ) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.StronglyTwoHomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold (X := X) h4 h5 with h | h
  · exact (TopologyByExample.Homeomorph.stronglyTwoHomogeneousSpace_iff h.some).2 v_real_line__strongly_2_homogeneous
  · exact (TopologyByExample.Homeomorph.stronglyTwoHomogeneousSpace_iff h.some).2 v_circle__strongly_2_homogeneous
private theorem clause2722 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.StronglyTwoHomogeneousSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2722 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2722 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨254, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2722 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2723 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X ℝ) (h5 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.TorontoSpace X) := by
  rcases TopologyByExample.Characterisations.connected_oneManifold (X := X) h4 h5 with h | h
  · exact fun hx ↦ v_real_line__toronto ((TopologyByExample.TorontoSpace.invariant h.some).1 hx)
  · exact fun hx ↦ v_circle__toronto ((TopologyByExample.TorontoSpace.invariant h.some).1 hx)
private theorem clause2723 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ ¬(TopologyByExample.TorontoSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2723 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2723 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨273, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause2723 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2724 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X ℝ) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold (X := X) h4 h5 with h | h
  · exact (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff h.some).2 v_real_line__torsion_free_fundamental_group
  · exact (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff h.some).2 v_circle__torsion_free_fundamental_group
private theorem clause2724 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2724 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2724 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2724 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2725 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X ℝ) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.TorsionFreeHomologySpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold (X := X) h4 h5 with h | h
  · exact (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff h.some).2 v_real_line__torsion_free_homology
  · exact (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff h.some).2 v_circle__torsion_free_homology
private theorem clause2725 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (IsEmpty X) ∨ (TopologyByExample.TorsionFreeHomologySpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2725 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2725 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2725 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2726 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.AbelianFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff h.some).2 v_unit_interval__abelian_fundamental_group
  · exact (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff h.some).2 v_half_open_interval__abelian_fundamental_group
  · exact (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff h.some).2 v_real_line__abelian_fundamental_group
  · exact (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff h.some).2 v_circle__abelian_fundamental_group
private theorem clause2726 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ (TopologyByExample.AbelianFundamentalGroupSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2726 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2726 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨1, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2726 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2727 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.AbelianHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact fun hx ↦ v_unit_interval__abelian_homeomorphism_group ((TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).1 hx)
  · exact fun hx ↦ v_half_open_interval__abelian_homeomorphism_group ((TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).1 hx)
  · exact fun hx ↦ v_real_line__abelian_homeomorphism_group ((TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).1 hx)
  · exact fun hx ↦ v_circle__abelian_homeomorphism_group ((TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).1 hx)
private theorem clause2727 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2727 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2727 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨2, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause2727 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2728 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.AsphericalSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact (TopologyByExample.Homeomorph.asphericalSpace_iff h.some).2 v_unit_interval__aspherical
  · exact (TopologyByExample.Homeomorph.asphericalSpace_iff h.some).2 v_half_open_interval__aspherical
  · exact (TopologyByExample.Homeomorph.asphericalSpace_iff h.some).2 v_real_line__aspherical
  · exact (TopologyByExample.Homeomorph.asphericalSpace_iff h.some).2 v_circle__aspherical
private theorem clause2728 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ (TopologyByExample.AsphericalSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2728 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2728 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨17, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2728 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2729 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.CountableDimensionalSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff h.some).2 v_unit_interval__countable_dimensional
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff h.some).2 v_half_open_interval__countable_dimensional
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff h.some).2 v_real_line__countable_dimensional
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff h.some).2 v_circle__countable_dimensional
private theorem clause2729 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2729 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2729 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2729 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2730 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.CountableHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact fun hx ↦ v_unit_interval__countable_homeomorphism_group ((TopologyByExample.Homeomorph.countableHomeomorphismGroup_iff h.some).1 hx)
  · exact fun hx ↦ v_half_open_interval__countable_homeomorphism_group ((TopologyByExample.Homeomorph.countableHomeomorphismGroup_iff h.some).1 hx)
  · exact fun hx ↦ v_real_line__countable_homeomorphism_group ((TopologyByExample.Homeomorph.countableHomeomorphismGroup_iff h.some).1 hx)
  · exact fun hx ↦ v_circle__countable_homeomorphism_group ((TopologyByExample.Homeomorph.countableHomeomorphismGroup_iff h.some).1 hx)
private theorem clause2730 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2730 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2730 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause2730 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2731 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.CWComplexSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 v_unit_interval__cw_complex
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 v_half_open_interval__cw_complex
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 v_real_line__cw_complex
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 v_circle__cw_complex
private theorem clause2731 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ (TopologyByExample.CWComplexSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2731 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2731 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨77, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2731 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2732 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.DimAtMostOneSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff h.some).2 v_unit_interval__dim_at_most_one
  · exact (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff h.some).2 v_half_open_interval__dim_at_most_one
  · exact (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff h.some).2 v_real_line__dim_at_most_one
  · exact (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff h.some).2 v_circle__dim_at_most_one
private theorem clause2732 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ (TopologyByExample.DimAtMostOneSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2732 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2732 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨82, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2732 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2733 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.EuclideanEmbeddable X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact (TopologyByExample.Homeomorph.euclideanEmbeddable_iff h.some).2 v_unit_interval__embeddable_in_euclidean_space
  · exact (TopologyByExample.Homeomorph.euclideanEmbeddable_iff h.some).2 v_half_open_interval__embeddable_in_euclidean_space
  · exact (TopologyByExample.Homeomorph.euclideanEmbeddable_iff h.some).2 v_real_line__embeddable_in_euclidean_space
  · exact (TopologyByExample.Homeomorph.euclideanEmbeddable_iff h.some).2 v_circle__embeddable_in_euclidean_space
private theorem clause2733 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ (TopologyByExample.EuclideanEmbeddable X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2733 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2733 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨89, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2733 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2734 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff h.some).2 v_unit_interval__finitely_generated_fundamental_group
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff h.some).2 v_half_open_interval__finitely_generated_fundamental_group
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff h.some).2 v_real_line__finitely_generated_fundamental_group
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff h.some).2 v_circle__finitely_generated_fundamental_group
private theorem clause2734 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2734 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2734 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨102, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2734 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2735 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.FinitelyGeneratedHomologySpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedHomologySpace_iff h.some).2 v_unit_interval__finitely_generated_homology
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedHomologySpace_iff h.some).2 v_half_open_interval__finitely_generated_homology
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedHomologySpace_iff h.some).2 v_real_line__finitely_generated_homology
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedHomologySpace_iff h.some).2 v_circle__finitely_generated_homology
private theorem clause2735 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ (TopologyByExample.FinitelyGeneratedHomologySpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2735 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2735 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨103, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2735 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2736 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.FinitelyManyOrbitsSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 v_unit_interval__finitely_many_orbits
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 v_half_open_interval__finitely_many_orbits
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 v_real_line__finitely_many_orbits
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 v_circle__finitely_many_orbits
private theorem clause2736 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2736 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2736 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨105, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2736 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2737 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.AdmitsHSpaceStructure X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff h.some).2 v_unit_interval__h_space
  · exact (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff h.some).2 v_half_open_interval__h_space
  · exact (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff h.some).2 v_real_line__h_space
  · exact (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff h.some).2 v_circle__h_space
private theorem clause2737 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ (TopologyByExample.AdmitsHSpaceStructure X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2737 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2737 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2737 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2738 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.HasCountableDispersionSet X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 v_unit_interval__has_countable_dispersion_set
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 v_half_open_interval__has_countable_dispersion_set
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 v_real_line__has_countable_dispersion_set
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 v_circle__has_countable_dispersion_set
private theorem clause2738 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2738 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2738 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2738 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2739 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.LocallyOrderableSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact (TopologyByExample.Homeomorph.locallyOrderableSpace_iff h.some).2 v_unit_interval__locally_orderable
  · exact (TopologyByExample.Homeomorph.locallyOrderableSpace_iff h.some).2 v_half_open_interval__locally_orderable
  · exact (TopologyByExample.Homeomorph.locallyOrderableSpace_iff h.some).2 v_real_line__locally_orderable
  · exact (TopologyByExample.Homeomorph.locallyOrderableSpace_iff h.some).2 v_circle__locally_orderable
private theorem clause2739 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ (TopologyByExample.LocallyOrderableSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2739 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2739 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨169, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2739 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2740 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.TorontoSpace X) := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact fun hx ↦ v_unit_interval__toronto ((TopologyByExample.TorontoSpace.invariant h.some).1 hx)
  · exact fun hx ↦ v_half_open_interval__toronto ((TopologyByExample.TorontoSpace.invariant h.some).1 hx)
  · exact fun hx ↦ v_real_line__toronto ((TopologyByExample.TorontoSpace.invariant h.some).1 hx)
  · exact fun hx ↦ v_circle__toronto ((TopologyByExample.TorontoSpace.invariant h.some).1 hx)
private theorem clause2740 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ ¬(TopologyByExample.TorontoSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2740 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2740 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨273, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause2740 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2741 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff h.some).2 v_unit_interval__torsion_free_fundamental_group
  · exact (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff h.some).2 v_half_open_interval__torsion_free_fundamental_group
  · exact (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff h.some).2 v_real_line__torsion_free_fundamental_group
  · exact (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff h.some).2 v_circle__torsion_free_fundamental_group
private theorem clause2741 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2741 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2741 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2741 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2742 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    TopologyByExample.TorsionFreeHomologySpace X := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff h.some).2 v_unit_interval__torsion_free_homology
  · exact (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff h.some).2 v_half_open_interval__torsion_free_homology
  · exact (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff h.some).2 v_real_line__torsion_free_homology
  · exact (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff h.some).2 v_circle__torsion_free_homology
private theorem clause2742 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ (TopologyByExample.TorsionFreeHomologySpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2742 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2742 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2742 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2743 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h5 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.TorsionHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.connected_oneManifold_with_boundary (X := X) h4 h5 with h | h | h | h
  · exact fun hx ↦ v_unit_interval__torsion_homeomorphism_group ((TopologyByExample.Homeomorph.torsionHomeomorphismGroup_iff h.some).1 hx)
  · exact fun hx ↦ v_half_open_interval__torsion_homeomorphism_group ((TopologyByExample.Homeomorph.torsionHomeomorphismGroup_iff h.some).1 hx)
  · exact fun hx ↦ v_real_line__torsion_homeomorphism_group ((TopologyByExample.Homeomorph.torsionHomeomorphismGroup_iff h.some).1 hx)
  · exact fun hx ↦ v_circle__torsion_homeomorphism_group ((TopologyByExample.Homeomorph.torsionHomeomorphismGroup_iff h.some).1 hx)
private theorem clause2743 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (IsEmpty X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h3 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2743 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2743 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨276, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause2743 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2744 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.CWComplexSpace X := by
  rcases TopologyByExample.Characterisations.connected_separable_lots (X := X) h3 with h | h | h | h | h
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 v_empty_space__cw_complex
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 v_one_point_space__cw_complex
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 v_unit_interval__cw_complex
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 v_half_open_interval__cw_complex
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 v_real_line__cw_complex
private theorem clause2744 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.CWComplexSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h2 ↦ Or.inr (@rule2744 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2744 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2744 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2745 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.FinitelyManyOrbitsSpace X := by
  rcases TopologyByExample.Characterisations.connected_separable_lots (X := X) h3 with h | h | h | h | h
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 v_empty_space__finitely_many_orbits
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 v_one_point_space__finitely_many_orbits
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 v_unit_interval__finitely_many_orbits
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 v_half_open_interval__finitely_many_orbits
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 v_real_line__finitely_many_orbits
private theorem clause2745 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h2 ↦ Or.inr (@rule2745 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2745 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2745 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2746 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.LocalModels.Variable true X := by
  rcases TopologyByExample.Characterisations.connected_separable_lots (X := X) h3 with h | h | h | h | h
  · exact (TopologyByExample.LocalModels.variable_iff h.some).2 v_empty_space__locally_euclidean_half_space
  · exact (TopologyByExample.LocalModels.variable_iff h.some).2 v_one_point_space__locally_euclidean_half_space
  · exact (TopologyByExample.LocalModels.variable_iff h.some).2 v_unit_interval__locally_euclidean_half_space
  · exact (TopologyByExample.LocalModels.variable_iff h.some).2 v_half_open_interval__locally_euclidean_half_space
  · exact (TopologyByExample.LocalModels.variable_iff h.some).2 v_real_line__locally_euclidean_half_space
private theorem clause2746 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.LocalModels.Variable true X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h2 ↦ Or.inr (@rule2746 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2746 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2746 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2747 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.LocalModels.Fixed true X := by
  rcases TopologyByExample.Characterisations.connected_separable_lots (X := X) h3 with h | h | h | h | h
  · exact (TopologyByExample.LocalModels.fixed_iff h.some).2 v_empty_space__locally_n_euclidean_half_space
  · exact (TopologyByExample.LocalModels.fixed_iff h.some).2 v_one_point_space__locally_n_euclidean_half_space
  · exact (TopologyByExample.LocalModels.fixed_iff h.some).2 v_unit_interval__locally_n_euclidean_half_space
  · exact (TopologyByExample.LocalModels.fixed_iff h.some).2 v_half_open_interval__locally_n_euclidean_half_space
  · exact (TopologyByExample.LocalModels.fixed_iff h.some).2 v_real_line__locally_n_euclidean_half_space
private theorem clause2747 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.LocalModels.Fixed true X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h2 ↦ Or.inr (@rule2747 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2747 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2747 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2748 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h4 : ¬(CompactSpace X)) (h5 : ¬(TopologyByExample.HomogeneousSpace X)) :
    ¬(TopologyByExample.AbelianHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.connected_separable_lots_noncompact_nonhomogeneous (X := X) h3 h4 h5 with h
  · exact fun hx ↦ v_half_open_interval__abelian_homeomorphism_group ((TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).1 hx)
private theorem clause2748 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (CompactSpace X) ∨ (TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h2 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2748 X t h0 h1 h2 h3 h4)))))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2748 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true), (⟨2, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause2748 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2749 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h4 : ¬(CompactSpace X)) (h5 : ¬(TopologyByExample.HomogeneousSpace X)) :
    ¬(TopologyByExample.CutPointSpace X) := by
  rcases TopologyByExample.Characterisations.connected_separable_lots_noncompact_nonhomogeneous (X := X) h3 h4 h5 with h
  · exact fun hx ↦ v_half_open_interval__cut_point_space ((TopologyByExample.Homeomorph.cutPointSpace_iff h.some).1 hx)
private theorem clause2749 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (CompactSpace X) ∨ (TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.CutPointSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h2 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2749 X t h0 h1 h2 h3 h4)))))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2749 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true), (⟨76, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause2749 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2750 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h4 : ¬(CompactSpace X)) (h5 : ¬(TopologyByExample.HomogeneousSpace X)) :
    TopologyByExample.AdmitsHSpaceStructure X := by
  rcases TopologyByExample.Characterisations.connected_separable_lots_noncompact_nonhomogeneous (X := X) h3 h4 h5 with h
  · exact (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff h.some).2 v_half_open_interval__h_space
private theorem clause2750 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (CompactSpace X) ∨ (TopologyByExample.HomogeneousSpace X) ∨ (TopologyByExample.AdmitsHSpaceStructure X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h2 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2750 X t h0 h1 h2 h3 h4)))))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2750 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2750 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2751 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h4 : ¬(CompactSpace X)) (h5 : ¬(TopologyByExample.HomogeneousSpace X)) :
    TopologyByExample.HomeomorphismFixedPointProperty X := by
  rcases TopologyByExample.Characterisations.connected_separable_lots_noncompact_nonhomogeneous (X := X) h3 h4 h5 with h
  · exact (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff h.some).2 v_half_open_interval__homeomorphism_fixed_point_property
private theorem clause2751 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (CompactSpace X) ∨ (TopologyByExample.HomogeneousSpace X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h2 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2751 X t h0 h1 h2 h3 h4)))))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2751 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2751 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2752 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h4 : ¬(CompactSpace X)) (h5 : ¬(TopologyByExample.HomogeneousSpace X)) :
    ¬(TopologyByExample.LocalModels.Variable false X) := by
  rcases TopologyByExample.Characterisations.connected_separable_lots_noncompact_nonhomogeneous (X := X) h3 h4 h5 with h
  · exact fun hx ↦ v_half_open_interval__locally_euclidean ((TopologyByExample.LocalModels.variable_iff h.some).1 hx)
private theorem clause2752 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (CompactSpace X) ∨ (TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.LocalModels.Variable false X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h2 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2752 X t h0 h1 h2 h3 h4)))))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2752 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true), (⟨161, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause2752 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2753 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h4 : ¬(CompactSpace X)) (h5 : ¬(TopologyByExample.HomogeneousSpace X)) :
    TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) := by
  rcases TopologyByExample.Characterisations.connected_separable_lots_noncompact_nonhomogeneous (X := X) h3 h4 h5 with h
  · exact (TopologyByExample.LocalModels.charts_iff h.some).2 v_half_open_interval__locally_half_line
private theorem clause2753 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (CompactSpace X) ∨ (TopologyByExample.HomogeneousSpace X) ∨ (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h2 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim Or.inl (fun h4 ↦ Or.inr (@rule2753 X t h0 h1 h2 h3 h4)))))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2753 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true), (⟨163, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2753 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2754 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] (h2 : ¬(CompactSpace X)) [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h6 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.CompactOpenHomeoGroup X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_noncompact_crowded_zeroDim (X := X) h2 h6 with h
  · exact fun hx ↦ v_cantor_set_times_naturals__compact_open_homeo_group ((TopologyByExample.Homeomorph.compactOpenHomeoGroup_iff h.some).1 hx)
private theorem clause2754 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyCompactSpace X) ∨ (CompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ ¬(TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (LocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h3 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2754 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)))) Or.inl
private theorem satisfies2754 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨42, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2754 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2755 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] (h2 : ¬(CompactSpace X)) [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h6 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_noncompact_crowded_zeroDim (X := X) h2 h6 with h
  · exact fun hx ↦ v_cantor_set_times_naturals__omega_rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
private theorem clause2755 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyCompactSpace X) ∨ (CompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) :=
  (Classical.em (LocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h3 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2755 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)))) Or.inl
private theorem satisfies2755 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨192, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2755 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2756 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] (h2 : ¬(CompactSpace X)) [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h6 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_noncompact_crowded_zeroDim (X := X) h2 h6 with h
  · exact fun hx ↦ v_cantor_set_times_naturals__rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
private theorem clause2756 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyCompactSpace X) ∨ (CompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) :=
  (Classical.em (LocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h3 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2756 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)))) Or.inl
private theorem satisfies2756 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨221, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2756 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2757 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] (h2 : ¬(CompactSpace X)) [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h6 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.TorontoSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_noncompact_crowded_zeroDim (X := X) h2 h6 with h
  · exact fun hx ↦ v_cantor_set_times_naturals__toronto ((TopologyByExample.TorontoSpace.invariant h.some).1 hx)
private theorem clause2757 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyCompactSpace X) ∨ (CompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ ¬(TopologyByExample.TorontoSpace X) :=
  (Classical.em (LocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h3 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h5 ↦ Or.inr (@rule2757 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)))) Or.inl
private theorem satisfies2757 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨273, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2757 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2758 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : ¬(CompactSpace X)) (h5 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.AcyclicSpace X := by
  rcases TopologyByExample.Characterisations.noncompact_connected_oneManifold (X := X) h4 h5 with h
  · exact (TopologyByExample.Homeomorph.acyclicSpace_iff h.some).2 v_real_line__acyclic
private theorem clause2758 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ (CompactSpace X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (TopologyByExample.AcyclicSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h4 ↦ Or.inr (@rule2758 X t h0 h1 h2 h3 h4)) Or.inl)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2758 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨168, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2758 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2759 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : ¬(CompactSpace X)) (h5 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.CutPointSpace X := by
  rcases TopologyByExample.Characterisations.noncompact_connected_oneManifold (X := X) h4 h5 with h
  · exact (TopologyByExample.Homeomorph.cutPointSpace_iff h.some).2 v_real_line__cut_point_space
private theorem clause2759 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ (CompactSpace X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (TopologyByExample.CutPointSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h4 ↦ Or.inr (@rule2759 X t h0 h1 h2 h3 h4)) Or.inl)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2759 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨168, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2759 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2760 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : ¬(CompactSpace X)) (h5 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h6 : ¬(TopologyByExample.LocalModels.Charts X ℝ)) :
    TopologyByExample.AcyclicSpace X := by
  rcases TopologyByExample.Characterisations.noncompact_connected_oneManifold_with_boundary_not_manifold (X := X) h4 h5 h6 with h
  · exact (TopologyByExample.Homeomorph.acyclicSpace_iff h.some).2 v_half_open_interval__acyclic
private theorem clause2760 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ (CompactSpace X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Charts X ℝ) ∨ (TopologyByExample.AcyclicSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim Or.inl (fun h5 ↦ Or.inr (@rule2760 X t h0 h1 h2 h3 h4 h5)))) Or.inl)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2760 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨163, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2760 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2761 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : ¬(CompactSpace X)) (h5 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h6 : ¬(TopologyByExample.LocalModels.Charts X ℝ)) :
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := by
  rcases TopologyByExample.Characterisations.noncompact_connected_oneManifold_with_boundary_not_manifold (X := X) h4 h5 h6 with h
  · exact fun hx ↦ v_half_open_interval__admits_topological_group_structure ((TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff h.some).1 hx)
private theorem clause2761 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ (CompactSpace X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Charts X ℝ) ∨ ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim Or.inl (fun h5 ↦ Or.inr (@rule2761 X t h0 h1 h2 h3 h4 h5)))) Or.inl)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2761 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨163, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2761 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2762 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : ¬(CompactSpace X)) (h5 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h6 : ¬(TopologyByExample.LocalModels.Charts X ℝ)) :
    ¬(TopologyByExample.BihomogeneousSpace X) := by
  rcases TopologyByExample.Characterisations.noncompact_connected_oneManifold_with_boundary_not_manifold (X := X) h4 h5 h6 with h
  · exact fun hx ↦ v_half_open_interval__bihomogeneous ((TopologyByExample.Homeomorph.bihomogeneousSpace_iff h.some).1 hx)
private theorem clause2762 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ (CompactSpace X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Charts X ℝ) ∨ ¬(TopologyByExample.BihomogeneousSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim Or.inl (fun h5 ↦ Or.inr (@rule2762 X t h0 h1 h2 h3 h4 h5)))) Or.inl)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2762 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨163, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2762 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2763 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : ¬(CompactSpace X)) (h5 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h6 : ¬(TopologyByExample.LocalModels.Charts X ℝ)) :
    ¬(TopologyByExample.CutPointSpace X) := by
  rcases TopologyByExample.Characterisations.noncompact_connected_oneManifold_with_boundary_not_manifold (X := X) h4 h5 h6 with h
  · exact fun hx ↦ v_half_open_interval__cut_point_space ((TopologyByExample.Homeomorph.cutPointSpace_iff h.some).1 hx)
private theorem clause2763 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ (CompactSpace X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Charts X ℝ) ∨ ¬(TopologyByExample.CutPointSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim Or.inl (fun h5 ↦ Or.inr (@rule2763 X t h0 h1 h2 h3 h4 h5)))) Or.inl)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2763 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨163, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨76, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2763 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2764 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X] (h4 : ¬(CompactSpace X)) (h5 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h6 : ¬(TopologyByExample.LocalModels.Charts X ℝ)) :
    TopologyByExample.EmbeddableInRealLine X := by
  rcases TopologyByExample.Characterisations.noncompact_connected_oneManifold_with_boundary_not_manifold (X := X) h4 h5 h6 with h
  · exact (TopologyByExample.Homeomorph.embeddableInRealLine_iff h.some).2 v_half_open_interval__embeddable_in_real_line
private theorem clause2764 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ (CompactSpace X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Charts X ℝ) ∨ (TopologyByExample.EmbeddableInRealLine X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim Or.inl (fun h5 ↦ Or.inr (@rule2764 X t h0 h1 h2 h3 h4 h5)))) Or.inl)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2764 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨163, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨90, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2764 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2765 (X : Type u) [TopologicalSpace X] [Countable X] [TopologicalSpace.MetrizableSpace X] (h3 : ¬(TopologyByExample.HasIsolatedPoint X)) (h4 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.AbelianHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.sierpinski_rationals (X := X) h3 h4 with h
  · exact fun hx ↦ v_rationals__abelian_homeomorphism_group ((TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).1 hx)
private theorem clause2765 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ (IsEmpty X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h2 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h3 ↦ Or.inr (@rule2765 X t h0 h1 h2 h3)))))) Or.inl)) Or.inl
private theorem satisfies2765 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true), (⟨2, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause2765 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2766 (X : Type u) [TopologicalSpace X] [Countable X] [TopologicalSpace.MetrizableSpace X] (h3 : ¬(TopologyByExample.HasIsolatedPoint X)) (h4 : ¬(IsEmpty X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X := by
  rcases TopologyByExample.Characterisations.sierpinski_rationals (X := X) h3 h4 with h
  · exact (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff h.some).2 v_rationals__admits_topological_group_structure
private theorem clause2766 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ (IsEmpty X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h2 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h3 ↦ Or.inr (@rule2766 X t h0 h1 h2 h3)))))) Or.inl)) Or.inl
private theorem satisfies2766 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2766 X))
private theorem chunk0 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 2422 ≤ i.val) (hhi : i.val < 2550) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 2486 then if h1 : i.val < 2454 then if h2 : i.val < 2438 then if h3 : i.val < 2430 then if h4 : i.val < 2426 then if h5 : i.val < 2424 then if h6 : i.val < 2423 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨2422, of_decide_eq_true rfl⟩).symm (satisfies2422 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2423, of_decide_eq_true rfl⟩).symm (satisfies2423 X) else if h6 : i.val < 2425 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2424, of_decide_eq_true rfl⟩).symm (satisfies2424 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2425, of_decide_eq_true rfl⟩).symm (satisfies2425 X) else if h5 : i.val < 2428 then if h6 : i.val < 2427 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2426, of_decide_eq_true rfl⟩).symm (satisfies2426 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2427, of_decide_eq_true rfl⟩).symm (satisfies2427 X) else if h6 : i.val < 2429 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2428, of_decide_eq_true rfl⟩).symm (satisfies2428 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2429, of_decide_eq_true rfl⟩).symm (satisfies2429 X) else if h4 : i.val < 2434 then if h5 : i.val < 2432 then if h6 : i.val < 2431 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2430, of_decide_eq_true rfl⟩).symm (satisfies2430 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2431, of_decide_eq_true rfl⟩).symm (satisfies2431 X) else if h6 : i.val < 2433 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2432, of_decide_eq_true rfl⟩).symm (satisfies2432 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2433, of_decide_eq_true rfl⟩).symm (satisfies2433 X) else if h5 : i.val < 2436 then if h6 : i.val < 2435 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2434, of_decide_eq_true rfl⟩).symm (satisfies2434 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2435, of_decide_eq_true rfl⟩).symm (satisfies2435 X) else if h6 : i.val < 2437 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2436, of_decide_eq_true rfl⟩).symm (satisfies2436 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2437, of_decide_eq_true rfl⟩).symm (satisfies2437 X) else if h3 : i.val < 2446 then if h4 : i.val < 2442 then if h5 : i.val < 2440 then if h6 : i.val < 2439 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨2438, of_decide_eq_true rfl⟩).symm (satisfies2438 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2439, of_decide_eq_true rfl⟩).symm (satisfies2439 X) else if h6 : i.val < 2441 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2440, of_decide_eq_true rfl⟩).symm (satisfies2440 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2441, of_decide_eq_true rfl⟩).symm (satisfies2441 X) else if h5 : i.val < 2444 then if h6 : i.val < 2443 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2442, of_decide_eq_true rfl⟩).symm (satisfies2442 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2443, of_decide_eq_true rfl⟩).symm (satisfies2443 X) else if h6 : i.val < 2445 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2444, of_decide_eq_true rfl⟩).symm (satisfies2444 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2445, of_decide_eq_true rfl⟩).symm (satisfies2445 X) else if h4 : i.val < 2450 then if h5 : i.val < 2448 then if h6 : i.val < 2447 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2446, of_decide_eq_true rfl⟩).symm (satisfies2446 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2447, of_decide_eq_true rfl⟩).symm (satisfies2447 X) else if h6 : i.val < 2449 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2448, of_decide_eq_true rfl⟩).symm (satisfies2448 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2449, of_decide_eq_true rfl⟩).symm (satisfies2449 X) else if h5 : i.val < 2452 then if h6 : i.val < 2451 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2450, of_decide_eq_true rfl⟩).symm (satisfies2450 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2451, of_decide_eq_true rfl⟩).symm (satisfies2451 X) else if h6 : i.val < 2453 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2452, of_decide_eq_true rfl⟩).symm (satisfies2452 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨2453, of_decide_eq_true rfl⟩).symm (satisfies2453 X) else if h2 : i.val < 2470 then if h3 : i.val < 2462 then if h4 : i.val < 2458 then if h5 : i.val < 2456 then if h6 : i.val < 2455 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨2454, of_decide_eq_true rfl⟩).symm (satisfies2454 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2455, of_decide_eq_true rfl⟩).symm (satisfies2455 X) else if h6 : i.val < 2457 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2456, of_decide_eq_true rfl⟩).symm (satisfies2456 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2457, of_decide_eq_true rfl⟩).symm (satisfies2457 X) else if h5 : i.val < 2460 then if h6 : i.val < 2459 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2458, of_decide_eq_true rfl⟩).symm (satisfies2458 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2459, of_decide_eq_true rfl⟩).symm (satisfies2459 X) else if h6 : i.val < 2461 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2460, of_decide_eq_true rfl⟩).symm (satisfies2460 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2461, of_decide_eq_true rfl⟩).symm (satisfies2461 X) else if h4 : i.val < 2466 then if h5 : i.val < 2464 then if h6 : i.val < 2463 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2462, of_decide_eq_true rfl⟩).symm (satisfies2462 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2463, of_decide_eq_true rfl⟩).symm (satisfies2463 X) else if h6 : i.val < 2465 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2464, of_decide_eq_true rfl⟩).symm (satisfies2464 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2465, of_decide_eq_true rfl⟩).symm (satisfies2465 X) else if h5 : i.val < 2468 then if h6 : i.val < 2467 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2466, of_decide_eq_true rfl⟩).symm (satisfies2466 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2467, of_decide_eq_true rfl⟩).symm (satisfies2467 X) else if h6 : i.val < 2469 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2468, of_decide_eq_true rfl⟩).symm (satisfies2468 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2469, of_decide_eq_true rfl⟩).symm (satisfies2469 X) else if h3 : i.val < 2478 then if h4 : i.val < 2474 then if h5 : i.val < 2472 then if h6 : i.val < 2471 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨2470, of_decide_eq_true rfl⟩).symm (satisfies2470 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2471, of_decide_eq_true rfl⟩).symm (satisfies2471 X) else if h6 : i.val < 2473 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2472, of_decide_eq_true rfl⟩).symm (satisfies2472 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2473, of_decide_eq_true rfl⟩).symm (satisfies2473 X) else if h5 : i.val < 2476 then if h6 : i.val < 2475 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2474, of_decide_eq_true rfl⟩).symm (satisfies2474 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2475, of_decide_eq_true rfl⟩).symm (satisfies2475 X) else if h6 : i.val < 2477 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2476, of_decide_eq_true rfl⟩).symm (satisfies2476 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2477, of_decide_eq_true rfl⟩).symm (satisfies2477 X) else if h4 : i.val < 2482 then if h5 : i.val < 2480 then if h6 : i.val < 2479 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2478, of_decide_eq_true rfl⟩).symm (satisfies2478 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2479, of_decide_eq_true rfl⟩).symm (satisfies2479 X) else if h6 : i.val < 2481 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2480, of_decide_eq_true rfl⟩).symm (satisfies2480 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2481, of_decide_eq_true rfl⟩).symm (satisfies2481 X) else if h5 : i.val < 2484 then if h6 : i.val < 2483 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2482, of_decide_eq_true rfl⟩).symm (satisfies2482 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2483, of_decide_eq_true rfl⟩).symm (satisfies2483 X) else if h6 : i.val < 2485 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2484, of_decide_eq_true rfl⟩).symm (satisfies2484 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨2485, of_decide_eq_true rfl⟩).symm (satisfies2485 X) else if h1 : i.val < 2518 then if h2 : i.val < 2502 then if h3 : i.val < 2494 then if h4 : i.val < 2490 then if h5 : i.val < 2488 then if h6 : i.val < 2487 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨2486, of_decide_eq_true rfl⟩).symm (satisfies2486 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2487, of_decide_eq_true rfl⟩).symm (satisfies2487 X) else if h6 : i.val < 2489 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2488, of_decide_eq_true rfl⟩).symm (satisfies2488 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2489, of_decide_eq_true rfl⟩).symm (satisfies2489 X) else if h5 : i.val < 2492 then if h6 : i.val < 2491 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2490, of_decide_eq_true rfl⟩).symm (satisfies2490 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2491, of_decide_eq_true rfl⟩).symm (satisfies2491 X) else if h6 : i.val < 2493 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2492, of_decide_eq_true rfl⟩).symm (satisfies2492 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2493, of_decide_eq_true rfl⟩).symm (satisfies2493 X) else if h4 : i.val < 2498 then if h5 : i.val < 2496 then if h6 : i.val < 2495 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2494, of_decide_eq_true rfl⟩).symm (satisfies2494 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2495, of_decide_eq_true rfl⟩).symm (satisfies2495 X) else if h6 : i.val < 2497 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2496, of_decide_eq_true rfl⟩).symm (satisfies2496 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2497, of_decide_eq_true rfl⟩).symm (satisfies2497 X) else if h5 : i.val < 2500 then if h6 : i.val < 2499 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2498, of_decide_eq_true rfl⟩).symm (satisfies2498 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2499, of_decide_eq_true rfl⟩).symm (satisfies2499 X) else if h6 : i.val < 2501 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2500, of_decide_eq_true rfl⟩).symm (satisfies2500 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2501, of_decide_eq_true rfl⟩).symm (satisfies2501 X) else if h3 : i.val < 2510 then if h4 : i.val < 2506 then if h5 : i.val < 2504 then if h6 : i.val < 2503 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨2502, of_decide_eq_true rfl⟩).symm (satisfies2502 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2503, of_decide_eq_true rfl⟩).symm (satisfies2503 X) else if h6 : i.val < 2505 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2504, of_decide_eq_true rfl⟩).symm (satisfies2504 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2505, of_decide_eq_true rfl⟩).symm (satisfies2505 X) else if h5 : i.val < 2508 then if h6 : i.val < 2507 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2506, of_decide_eq_true rfl⟩).symm (satisfies2506 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2507, of_decide_eq_true rfl⟩).symm (satisfies2507 X) else if h6 : i.val < 2509 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2508, of_decide_eq_true rfl⟩).symm (satisfies2508 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2509, of_decide_eq_true rfl⟩).symm (satisfies2509 X) else if h4 : i.val < 2514 then if h5 : i.val < 2512 then if h6 : i.val < 2511 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2510, of_decide_eq_true rfl⟩).symm (satisfies2510 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2511, of_decide_eq_true rfl⟩).symm (satisfies2511 X) else if h6 : i.val < 2513 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2512, of_decide_eq_true rfl⟩).symm (satisfies2512 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2513, of_decide_eq_true rfl⟩).symm (satisfies2513 X) else if h5 : i.val < 2516 then if h6 : i.val < 2515 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2514, of_decide_eq_true rfl⟩).symm (satisfies2514 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2515, of_decide_eq_true rfl⟩).symm (satisfies2515 X) else if h6 : i.val < 2517 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2516, of_decide_eq_true rfl⟩).symm (satisfies2516 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨2517, of_decide_eq_true rfl⟩).symm (satisfies2517 X) else if h2 : i.val < 2534 then if h3 : i.val < 2526 then if h4 : i.val < 2522 then if h5 : i.val < 2520 then if h6 : i.val < 2519 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨2518, of_decide_eq_true rfl⟩).symm (satisfies2518 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2519, of_decide_eq_true rfl⟩).symm (satisfies2519 X) else if h6 : i.val < 2521 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2520, of_decide_eq_true rfl⟩).symm (satisfies2520 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2521, of_decide_eq_true rfl⟩).symm (satisfies2521 X) else if h5 : i.val < 2524 then if h6 : i.val < 2523 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2522, of_decide_eq_true rfl⟩).symm (satisfies2522 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2523, of_decide_eq_true rfl⟩).symm (satisfies2523 X) else if h6 : i.val < 2525 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2524, of_decide_eq_true rfl⟩).symm (satisfies2524 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2525, of_decide_eq_true rfl⟩).symm (satisfies2525 X) else if h4 : i.val < 2530 then if h5 : i.val < 2528 then if h6 : i.val < 2527 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2526, of_decide_eq_true rfl⟩).symm (satisfies2526 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2527, of_decide_eq_true rfl⟩).symm (satisfies2527 X) else if h6 : i.val < 2529 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2528, of_decide_eq_true rfl⟩).symm (satisfies2528 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2529, of_decide_eq_true rfl⟩).symm (satisfies2529 X) else if h5 : i.val < 2532 then if h6 : i.val < 2531 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2530, of_decide_eq_true rfl⟩).symm (satisfies2530 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2531, of_decide_eq_true rfl⟩).symm (satisfies2531 X) else if h6 : i.val < 2533 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2532, of_decide_eq_true rfl⟩).symm (satisfies2532 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2533, of_decide_eq_true rfl⟩).symm (satisfies2533 X) else if h3 : i.val < 2542 then if h4 : i.val < 2538 then if h5 : i.val < 2536 then if h6 : i.val < 2535 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨2534, of_decide_eq_true rfl⟩).symm (satisfies2534 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2535, of_decide_eq_true rfl⟩).symm (satisfies2535 X) else if h6 : i.val < 2537 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2536, of_decide_eq_true rfl⟩).symm (satisfies2536 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2537, of_decide_eq_true rfl⟩).symm (satisfies2537 X) else if h5 : i.val < 2540 then if h6 : i.val < 2539 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2538, of_decide_eq_true rfl⟩).symm (satisfies2538 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2539, of_decide_eq_true rfl⟩).symm (satisfies2539 X) else if h6 : i.val < 2541 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2540, of_decide_eq_true rfl⟩).symm (satisfies2540 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2541, of_decide_eq_true rfl⟩).symm (satisfies2541 X) else if h4 : i.val < 2546 then if h5 : i.val < 2544 then if h6 : i.val < 2543 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2542, of_decide_eq_true rfl⟩).symm (satisfies2542 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2543, of_decide_eq_true rfl⟩).symm (satisfies2543 X) else if h6 : i.val < 2545 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2544, of_decide_eq_true rfl⟩).symm (satisfies2544 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2545, of_decide_eq_true rfl⟩).symm (satisfies2545 X) else if h5 : i.val < 2548 then if h6 : i.val < 2547 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2546, of_decide_eq_true rfl⟩).symm (satisfies2546 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2547, of_decide_eq_true rfl⟩).symm (satisfies2547 X) else if h6 : i.val < 2549 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2548, of_decide_eq_true rfl⟩).symm (satisfies2548 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨2549, of_decide_eq_true rfl⟩).symm (satisfies2549 X)
private theorem chunk1 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 2550 ≤ i.val) (hhi : i.val < 2678) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 2614 then if h1 : i.val < 2582 then if h2 : i.val < 2566 then if h3 : i.val < 2558 then if h4 : i.val < 2554 then if h5 : i.val < 2552 then if h6 : i.val < 2551 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨2550, of_decide_eq_true rfl⟩).symm (satisfies2550 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2551, of_decide_eq_true rfl⟩).symm (satisfies2551 X) else if h6 : i.val < 2553 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2552, of_decide_eq_true rfl⟩).symm (satisfies2552 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2553, of_decide_eq_true rfl⟩).symm (satisfies2553 X) else if h5 : i.val < 2556 then if h6 : i.val < 2555 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2554, of_decide_eq_true rfl⟩).symm (satisfies2554 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2555, of_decide_eq_true rfl⟩).symm (satisfies2555 X) else if h6 : i.val < 2557 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2556, of_decide_eq_true rfl⟩).symm (satisfies2556 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2557, of_decide_eq_true rfl⟩).symm (satisfies2557 X) else if h4 : i.val < 2562 then if h5 : i.val < 2560 then if h6 : i.val < 2559 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2558, of_decide_eq_true rfl⟩).symm (satisfies2558 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2559, of_decide_eq_true rfl⟩).symm (satisfies2559 X) else if h6 : i.val < 2561 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2560, of_decide_eq_true rfl⟩).symm (satisfies2560 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2561, of_decide_eq_true rfl⟩).symm (satisfies2561 X) else if h5 : i.val < 2564 then if h6 : i.val < 2563 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2562, of_decide_eq_true rfl⟩).symm (satisfies2562 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2563, of_decide_eq_true rfl⟩).symm (satisfies2563 X) else if h6 : i.val < 2565 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2564, of_decide_eq_true rfl⟩).symm (satisfies2564 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2565, of_decide_eq_true rfl⟩).symm (satisfies2565 X) else if h3 : i.val < 2574 then if h4 : i.val < 2570 then if h5 : i.val < 2568 then if h6 : i.val < 2567 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨2566, of_decide_eq_true rfl⟩).symm (satisfies2566 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2567, of_decide_eq_true rfl⟩).symm (satisfies2567 X) else if h6 : i.val < 2569 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2568, of_decide_eq_true rfl⟩).symm (satisfies2568 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2569, of_decide_eq_true rfl⟩).symm (satisfies2569 X) else if h5 : i.val < 2572 then if h6 : i.val < 2571 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2570, of_decide_eq_true rfl⟩).symm (satisfies2570 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2571, of_decide_eq_true rfl⟩).symm (satisfies2571 X) else if h6 : i.val < 2573 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2572, of_decide_eq_true rfl⟩).symm (satisfies2572 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2573, of_decide_eq_true rfl⟩).symm (satisfies2573 X) else if h4 : i.val < 2578 then if h5 : i.val < 2576 then if h6 : i.val < 2575 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2574, of_decide_eq_true rfl⟩).symm (satisfies2574 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2575, of_decide_eq_true rfl⟩).symm (satisfies2575 X) else if h6 : i.val < 2577 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2576, of_decide_eq_true rfl⟩).symm (satisfies2576 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2577, of_decide_eq_true rfl⟩).symm (satisfies2577 X) else if h5 : i.val < 2580 then if h6 : i.val < 2579 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2578, of_decide_eq_true rfl⟩).symm (satisfies2578 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2579, of_decide_eq_true rfl⟩).symm (satisfies2579 X) else if h6 : i.val < 2581 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2580, of_decide_eq_true rfl⟩).symm (satisfies2580 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨2581, of_decide_eq_true rfl⟩).symm (satisfies2581 X) else if h2 : i.val < 2598 then if h3 : i.val < 2590 then if h4 : i.val < 2586 then if h5 : i.val < 2584 then if h6 : i.val < 2583 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨2582, of_decide_eq_true rfl⟩).symm (satisfies2582 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2583, of_decide_eq_true rfl⟩).symm (satisfies2583 X) else if h6 : i.val < 2585 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2584, of_decide_eq_true rfl⟩).symm (satisfies2584 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2585, of_decide_eq_true rfl⟩).symm (satisfies2585 X) else if h5 : i.val < 2588 then if h6 : i.val < 2587 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2586, of_decide_eq_true rfl⟩).symm (satisfies2586 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2587, of_decide_eq_true rfl⟩).symm (satisfies2587 X) else if h6 : i.val < 2589 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2588, of_decide_eq_true rfl⟩).symm (satisfies2588 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2589, of_decide_eq_true rfl⟩).symm (satisfies2589 X) else if h4 : i.val < 2594 then if h5 : i.val < 2592 then if h6 : i.val < 2591 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2590, of_decide_eq_true rfl⟩).symm (satisfies2590 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2591, of_decide_eq_true rfl⟩).symm (satisfies2591 X) else if h6 : i.val < 2593 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2592, of_decide_eq_true rfl⟩).symm (satisfies2592 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2593, of_decide_eq_true rfl⟩).symm (satisfies2593 X) else if h5 : i.val < 2596 then if h6 : i.val < 2595 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2594, of_decide_eq_true rfl⟩).symm (satisfies2594 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2595, of_decide_eq_true rfl⟩).symm (satisfies2595 X) else if h6 : i.val < 2597 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2596, of_decide_eq_true rfl⟩).symm (satisfies2596 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2597, of_decide_eq_true rfl⟩).symm (satisfies2597 X) else if h3 : i.val < 2606 then if h4 : i.val < 2602 then if h5 : i.val < 2600 then if h6 : i.val < 2599 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨2598, of_decide_eq_true rfl⟩).symm (satisfies2598 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2599, of_decide_eq_true rfl⟩).symm (satisfies2599 X) else if h6 : i.val < 2601 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2600, of_decide_eq_true rfl⟩).symm (satisfies2600 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2601, of_decide_eq_true rfl⟩).symm (satisfies2601 X) else if h5 : i.val < 2604 then if h6 : i.val < 2603 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2602, of_decide_eq_true rfl⟩).symm (satisfies2602 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2603, of_decide_eq_true rfl⟩).symm (satisfies2603 X) else if h6 : i.val < 2605 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2604, of_decide_eq_true rfl⟩).symm (satisfies2604 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2605, of_decide_eq_true rfl⟩).symm (satisfies2605 X) else if h4 : i.val < 2610 then if h5 : i.val < 2608 then if h6 : i.val < 2607 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2606, of_decide_eq_true rfl⟩).symm (satisfies2606 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2607, of_decide_eq_true rfl⟩).symm (satisfies2607 X) else if h6 : i.val < 2609 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2608, of_decide_eq_true rfl⟩).symm (satisfies2608 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2609, of_decide_eq_true rfl⟩).symm (satisfies2609 X) else if h5 : i.val < 2612 then if h6 : i.val < 2611 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2610, of_decide_eq_true rfl⟩).symm (satisfies2610 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2611, of_decide_eq_true rfl⟩).symm (satisfies2611 X) else if h6 : i.val < 2613 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2612, of_decide_eq_true rfl⟩).symm (satisfies2612 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨2613, of_decide_eq_true rfl⟩).symm (satisfies2613 X) else if h1 : i.val < 2646 then if h2 : i.val < 2630 then if h3 : i.val < 2622 then if h4 : i.val < 2618 then if h5 : i.val < 2616 then if h6 : i.val < 2615 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨2614, of_decide_eq_true rfl⟩).symm (satisfies2614 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2615, of_decide_eq_true rfl⟩).symm (satisfies2615 X) else if h6 : i.val < 2617 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2616, of_decide_eq_true rfl⟩).symm (satisfies2616 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2617, of_decide_eq_true rfl⟩).symm (satisfies2617 X) else if h5 : i.val < 2620 then if h6 : i.val < 2619 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2618, of_decide_eq_true rfl⟩).symm (satisfies2618 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2619, of_decide_eq_true rfl⟩).symm (satisfies2619 X) else if h6 : i.val < 2621 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2620, of_decide_eq_true rfl⟩).symm (satisfies2620 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2621, of_decide_eq_true rfl⟩).symm (satisfies2621 X) else if h4 : i.val < 2626 then if h5 : i.val < 2624 then if h6 : i.val < 2623 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2622, of_decide_eq_true rfl⟩).symm (satisfies2622 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2623, of_decide_eq_true rfl⟩).symm (satisfies2623 X) else if h6 : i.val < 2625 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2624, of_decide_eq_true rfl⟩).symm (satisfies2624 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2625, of_decide_eq_true rfl⟩).symm (satisfies2625 X) else if h5 : i.val < 2628 then if h6 : i.val < 2627 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2626, of_decide_eq_true rfl⟩).symm (satisfies2626 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2627, of_decide_eq_true rfl⟩).symm (satisfies2627 X) else if h6 : i.val < 2629 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2628, of_decide_eq_true rfl⟩).symm (satisfies2628 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2629, of_decide_eq_true rfl⟩).symm (satisfies2629 X) else if h3 : i.val < 2638 then if h4 : i.val < 2634 then if h5 : i.val < 2632 then if h6 : i.val < 2631 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨2630, of_decide_eq_true rfl⟩).symm (satisfies2630 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2631, of_decide_eq_true rfl⟩).symm (satisfies2631 X) else if h6 : i.val < 2633 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2632, of_decide_eq_true rfl⟩).symm (satisfies2632 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2633, of_decide_eq_true rfl⟩).symm (satisfies2633 X) else if h5 : i.val < 2636 then if h6 : i.val < 2635 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2634, of_decide_eq_true rfl⟩).symm (satisfies2634 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2635, of_decide_eq_true rfl⟩).symm (satisfies2635 X) else if h6 : i.val < 2637 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2636, of_decide_eq_true rfl⟩).symm (satisfies2636 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2637, of_decide_eq_true rfl⟩).symm (satisfies2637 X) else if h4 : i.val < 2642 then if h5 : i.val < 2640 then if h6 : i.val < 2639 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2638, of_decide_eq_true rfl⟩).symm (satisfies2638 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2639, of_decide_eq_true rfl⟩).symm (satisfies2639 X) else if h6 : i.val < 2641 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2640, of_decide_eq_true rfl⟩).symm (satisfies2640 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2641, of_decide_eq_true rfl⟩).symm (satisfies2641 X) else if h5 : i.val < 2644 then if h6 : i.val < 2643 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2642, of_decide_eq_true rfl⟩).symm (satisfies2642 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2643, of_decide_eq_true rfl⟩).symm (satisfies2643 X) else if h6 : i.val < 2645 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2644, of_decide_eq_true rfl⟩).symm (satisfies2644 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨2645, of_decide_eq_true rfl⟩).symm (satisfies2645 X) else if h2 : i.val < 2662 then if h3 : i.val < 2654 then if h4 : i.val < 2650 then if h5 : i.val < 2648 then if h6 : i.val < 2647 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨2646, of_decide_eq_true rfl⟩).symm (satisfies2646 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2647, of_decide_eq_true rfl⟩).symm (satisfies2647 X) else if h6 : i.val < 2649 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2648, of_decide_eq_true rfl⟩).symm (satisfies2648 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2649, of_decide_eq_true rfl⟩).symm (satisfies2649 X) else if h5 : i.val < 2652 then if h6 : i.val < 2651 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2650, of_decide_eq_true rfl⟩).symm (satisfies2650 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2651, of_decide_eq_true rfl⟩).symm (satisfies2651 X) else if h6 : i.val < 2653 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2652, of_decide_eq_true rfl⟩).symm (satisfies2652 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2653, of_decide_eq_true rfl⟩).symm (satisfies2653 X) else if h4 : i.val < 2658 then if h5 : i.val < 2656 then if h6 : i.val < 2655 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2654, of_decide_eq_true rfl⟩).symm (satisfies2654 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2655, of_decide_eq_true rfl⟩).symm (satisfies2655 X) else if h6 : i.val < 2657 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2656, of_decide_eq_true rfl⟩).symm (satisfies2656 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2657, of_decide_eq_true rfl⟩).symm (satisfies2657 X) else if h5 : i.val < 2660 then if h6 : i.val < 2659 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2658, of_decide_eq_true rfl⟩).symm (satisfies2658 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2659, of_decide_eq_true rfl⟩).symm (satisfies2659 X) else if h6 : i.val < 2661 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2660, of_decide_eq_true rfl⟩).symm (satisfies2660 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2661, of_decide_eq_true rfl⟩).symm (satisfies2661 X) else if h3 : i.val < 2670 then if h4 : i.val < 2666 then if h5 : i.val < 2664 then if h6 : i.val < 2663 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨2662, of_decide_eq_true rfl⟩).symm (satisfies2662 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2663, of_decide_eq_true rfl⟩).symm (satisfies2663 X) else if h6 : i.val < 2665 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2664, of_decide_eq_true rfl⟩).symm (satisfies2664 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2665, of_decide_eq_true rfl⟩).symm (satisfies2665 X) else if h5 : i.val < 2668 then if h6 : i.val < 2667 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2666, of_decide_eq_true rfl⟩).symm (satisfies2666 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2667, of_decide_eq_true rfl⟩).symm (satisfies2667 X) else if h6 : i.val < 2669 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2668, of_decide_eq_true rfl⟩).symm (satisfies2668 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2669, of_decide_eq_true rfl⟩).symm (satisfies2669 X) else if h4 : i.val < 2674 then if h5 : i.val < 2672 then if h6 : i.val < 2671 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2670, of_decide_eq_true rfl⟩).symm (satisfies2670 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2671, of_decide_eq_true rfl⟩).symm (satisfies2671 X) else if h6 : i.val < 2673 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2672, of_decide_eq_true rfl⟩).symm (satisfies2672 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2673, of_decide_eq_true rfl⟩).symm (satisfies2673 X) else if h5 : i.val < 2676 then if h6 : i.val < 2675 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2674, of_decide_eq_true rfl⟩).symm (satisfies2674 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2675, of_decide_eq_true rfl⟩).symm (satisfies2675 X) else if h6 : i.val < 2677 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2676, of_decide_eq_true rfl⟩).symm (satisfies2676 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨2677, of_decide_eq_true rfl⟩).symm (satisfies2677 X)
private theorem chunk2 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 2678 ≤ i.val) (hhi : i.val < 2767) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 2722 then if h1 : i.val < 2700 then if h2 : i.val < 2689 then if h3 : i.val < 2683 then if h4 : i.val < 2680 then if h5 : i.val < 2679 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) hlo) : i = ⟨2678, of_decide_eq_true rfl⟩).symm (satisfies2678 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2679, of_decide_eq_true rfl⟩).symm (satisfies2679 X) else if h5 : i.val < 2681 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2680, of_decide_eq_true rfl⟩).symm (satisfies2680 X) else if h6 : i.val < 2682 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2681, of_decide_eq_true rfl⟩).symm (satisfies2681 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2682, of_decide_eq_true rfl⟩).symm (satisfies2682 X) else if h4 : i.val < 2686 then if h5 : i.val < 2684 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2683, of_decide_eq_true rfl⟩).symm (satisfies2683 X) else if h6 : i.val < 2685 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2684, of_decide_eq_true rfl⟩).symm (satisfies2684 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2685, of_decide_eq_true rfl⟩).symm (satisfies2685 X) else if h5 : i.val < 2687 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2686, of_decide_eq_true rfl⟩).symm (satisfies2686 X) else if h6 : i.val < 2688 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2687, of_decide_eq_true rfl⟩).symm (satisfies2687 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2688, of_decide_eq_true rfl⟩).symm (satisfies2688 X) else if h3 : i.val < 2694 then if h4 : i.val < 2691 then if h5 : i.val < 2690 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨2689, of_decide_eq_true rfl⟩).symm (satisfies2689 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2690, of_decide_eq_true rfl⟩).symm (satisfies2690 X) else if h5 : i.val < 2692 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2691, of_decide_eq_true rfl⟩).symm (satisfies2691 X) else if h6 : i.val < 2693 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2692, of_decide_eq_true rfl⟩).symm (satisfies2692 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2693, of_decide_eq_true rfl⟩).symm (satisfies2693 X) else if h4 : i.val < 2697 then if h5 : i.val < 2695 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2694, of_decide_eq_true rfl⟩).symm (satisfies2694 X) else if h6 : i.val < 2696 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2695, of_decide_eq_true rfl⟩).symm (satisfies2695 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2696, of_decide_eq_true rfl⟩).symm (satisfies2696 X) else if h5 : i.val < 2698 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2697, of_decide_eq_true rfl⟩).symm (satisfies2697 X) else if h6 : i.val < 2699 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2698, of_decide_eq_true rfl⟩).symm (satisfies2698 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨2699, of_decide_eq_true rfl⟩).symm (satisfies2699 X) else if h2 : i.val < 2711 then if h3 : i.val < 2705 then if h4 : i.val < 2702 then if h5 : i.val < 2701 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨2700, of_decide_eq_true rfl⟩).symm (satisfies2700 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2701, of_decide_eq_true rfl⟩).symm (satisfies2701 X) else if h5 : i.val < 2703 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2702, of_decide_eq_true rfl⟩).symm (satisfies2702 X) else if h6 : i.val < 2704 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2703, of_decide_eq_true rfl⟩).symm (satisfies2703 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2704, of_decide_eq_true rfl⟩).symm (satisfies2704 X) else if h4 : i.val < 2708 then if h5 : i.val < 2706 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2705, of_decide_eq_true rfl⟩).symm (satisfies2705 X) else if h6 : i.val < 2707 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2706, of_decide_eq_true rfl⟩).symm (satisfies2706 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2707, of_decide_eq_true rfl⟩).symm (satisfies2707 X) else if h5 : i.val < 2709 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2708, of_decide_eq_true rfl⟩).symm (satisfies2708 X) else if h6 : i.val < 2710 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2709, of_decide_eq_true rfl⟩).symm (satisfies2709 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2710, of_decide_eq_true rfl⟩).symm (satisfies2710 X) else if h3 : i.val < 2716 then if h4 : i.val < 2713 then if h5 : i.val < 2712 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨2711, of_decide_eq_true rfl⟩).symm (satisfies2711 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2712, of_decide_eq_true rfl⟩).symm (satisfies2712 X) else if h5 : i.val < 2714 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2713, of_decide_eq_true rfl⟩).symm (satisfies2713 X) else if h6 : i.val < 2715 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2714, of_decide_eq_true rfl⟩).symm (satisfies2714 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2715, of_decide_eq_true rfl⟩).symm (satisfies2715 X) else if h4 : i.val < 2719 then if h5 : i.val < 2717 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2716, of_decide_eq_true rfl⟩).symm (satisfies2716 X) else if h6 : i.val < 2718 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2717, of_decide_eq_true rfl⟩).symm (satisfies2717 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2718, of_decide_eq_true rfl⟩).symm (satisfies2718 X) else if h5 : i.val < 2720 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2719, of_decide_eq_true rfl⟩).symm (satisfies2719 X) else if h6 : i.val < 2721 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2720, of_decide_eq_true rfl⟩).symm (satisfies2720 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨2721, of_decide_eq_true rfl⟩).symm (satisfies2721 X) else if h1 : i.val < 2744 then if h2 : i.val < 2733 then if h3 : i.val < 2727 then if h4 : i.val < 2724 then if h5 : i.val < 2723 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h0)) : i = ⟨2722, of_decide_eq_true rfl⟩).symm (satisfies2722 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2723, of_decide_eq_true rfl⟩).symm (satisfies2723 X) else if h5 : i.val < 2725 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2724, of_decide_eq_true rfl⟩).symm (satisfies2724 X) else if h6 : i.val < 2726 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2725, of_decide_eq_true rfl⟩).symm (satisfies2725 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2726, of_decide_eq_true rfl⟩).symm (satisfies2726 X) else if h4 : i.val < 2730 then if h5 : i.val < 2728 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2727, of_decide_eq_true rfl⟩).symm (satisfies2727 X) else if h6 : i.val < 2729 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2728, of_decide_eq_true rfl⟩).symm (satisfies2728 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2729, of_decide_eq_true rfl⟩).symm (satisfies2729 X) else if h5 : i.val < 2731 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2730, of_decide_eq_true rfl⟩).symm (satisfies2730 X) else if h6 : i.val < 2732 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2731, of_decide_eq_true rfl⟩).symm (satisfies2731 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2732, of_decide_eq_true rfl⟩).symm (satisfies2732 X) else if h3 : i.val < 2738 then if h4 : i.val < 2735 then if h5 : i.val < 2734 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨2733, of_decide_eq_true rfl⟩).symm (satisfies2733 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2734, of_decide_eq_true rfl⟩).symm (satisfies2734 X) else if h5 : i.val < 2736 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2735, of_decide_eq_true rfl⟩).symm (satisfies2735 X) else if h6 : i.val < 2737 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2736, of_decide_eq_true rfl⟩).symm (satisfies2736 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2737, of_decide_eq_true rfl⟩).symm (satisfies2737 X) else if h4 : i.val < 2741 then if h5 : i.val < 2739 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2738, of_decide_eq_true rfl⟩).symm (satisfies2738 X) else if h6 : i.val < 2740 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2739, of_decide_eq_true rfl⟩).symm (satisfies2739 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2740, of_decide_eq_true rfl⟩).symm (satisfies2740 X) else if h5 : i.val < 2742 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2741, of_decide_eq_true rfl⟩).symm (satisfies2741 X) else if h6 : i.val < 2743 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2742, of_decide_eq_true rfl⟩).symm (satisfies2742 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨2743, of_decide_eq_true rfl⟩).symm (satisfies2743 X) else if h2 : i.val < 2755 then if h3 : i.val < 2749 then if h4 : i.val < 2746 then if h5 : i.val < 2745 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨2744, of_decide_eq_true rfl⟩).symm (satisfies2744 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2745, of_decide_eq_true rfl⟩).symm (satisfies2745 X) else if h5 : i.val < 2747 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2746, of_decide_eq_true rfl⟩).symm (satisfies2746 X) else if h6 : i.val < 2748 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2747, of_decide_eq_true rfl⟩).symm (satisfies2747 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2748, of_decide_eq_true rfl⟩).symm (satisfies2748 X) else if h4 : i.val < 2752 then if h5 : i.val < 2750 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2749, of_decide_eq_true rfl⟩).symm (satisfies2749 X) else if h6 : i.val < 2751 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2750, of_decide_eq_true rfl⟩).symm (satisfies2750 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2751, of_decide_eq_true rfl⟩).symm (satisfies2751 X) else if h5 : i.val < 2753 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2752, of_decide_eq_true rfl⟩).symm (satisfies2752 X) else if h6 : i.val < 2754 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2753, of_decide_eq_true rfl⟩).symm (satisfies2753 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2754, of_decide_eq_true rfl⟩).symm (satisfies2754 X) else if h3 : i.val < 2761 then if h4 : i.val < 2758 then if h5 : i.val < 2756 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨2755, of_decide_eq_true rfl⟩).symm (satisfies2755 X) else if h6 : i.val < 2757 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2756, of_decide_eq_true rfl⟩).symm (satisfies2756 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2757, of_decide_eq_true rfl⟩).symm (satisfies2757 X) else if h5 : i.val < 2759 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2758, of_decide_eq_true rfl⟩).symm (satisfies2758 X) else if h6 : i.val < 2760 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2759, of_decide_eq_true rfl⟩).symm (satisfies2759 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2760, of_decide_eq_true rfl⟩).symm (satisfies2760 X) else if h4 : i.val < 2764 then if h5 : i.val < 2762 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2761, of_decide_eq_true rfl⟩).symm (satisfies2761 X) else if h6 : i.val < 2763 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2762, of_decide_eq_true rfl⟩).symm (satisfies2762 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2763, of_decide_eq_true rfl⟩).symm (satisfies2763 X) else if h5 : i.val < 2765 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2764, of_decide_eq_true rfl⟩).symm (satisfies2764 X) else if h6 : i.val < 2766 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2765, of_decide_eq_true rfl⟩).symm (satisfies2765 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨2766, of_decide_eq_true rfl⟩).symm (satisfies2766 X)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Clause satisfaction for canonical clauses in `[2422, 2767)`. -/
theorem satisfies_shard (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 2422 ≤ i.val) (hhi : i.val < 2767) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 2550 then chunk0 X i hlo h0 else if h1 : i.val < 2678 then chunk1 X i (Nat.not_lt.mp h0) h1 else chunk2 X i (Nat.not_lt.mp h1) hhi
end TopologyByExample.Generated.StudyTheory.Shard07
