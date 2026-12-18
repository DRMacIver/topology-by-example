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
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
public import TopologyByExample.ForbiddenTriples.LocalCharts
public import TopologyByExample.ForbiddenTriples.LocalPaths
public import TopologyByExample.ForbiddenTriples.LocalSpheres
public import TopologyByExample.ForbiddenTriples.Separation
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CoreCardinalityTransfers
public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Operators.CoreProductTransfers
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
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BinaryCW
public import TopologyByExample.Theorems.BinaryHomology
public import TopologyByExample.Theorems.BinaryHomotopy
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexOperators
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
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.CompactInterior
public import TopologyByExample.Theorems.CompactParacompactTransfers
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
public import TopologyByExample.Theorems.CountableDimension
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountablyInfinite
public import TopologyByExample.Theorems.CountablyMetacompactProducts
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CuratedHundredResolutions
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CutPointProduct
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
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExactCardinalityTransfers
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
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HemicompactKOmega
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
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
public import TopologyByExample.Theorems.NoetherianSemiregular
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderedOrbitCounts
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
public import TopologyByExample.Theorems.PolishSpacesOperators2
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerContinuum
public import TopologyByExample.Theorems.PrespectralPower
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.ProductWeakSeparationTransfers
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
public import TopologyByExample.Theorems.ScatteredGaps
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Theorems.SeparatedActions
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SharpOrbits
public import TopologyByExample.Theorems.SigmaBasisProduct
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
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Machine check of characterisation-induced clauses (shard 05)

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

namespace TopologyByExample.Generated.ContentCheck.Induced05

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
private theorem c_cantor_set__nonempty : Nonempty (ℕ → Bool) := inferInstance
private theorem c_discrete_naturals__nonempty : Nonempty ℕ := by
  have fv_8 (X : Type) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] : Nonempty X := by
    exact inferInstance
  have hc_1 : Countable ℕ := inferInstance
  have hc_2 : Infinite ℕ := inferInstance
  exact fv_8 (X := ℕ)
private theorem v_discrete_naturals__countable : Countable ℕ := by
  have fv_9 (X : Type) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] : Countable X := by
    exact inferInstance
  have hc_1 : Countable ℕ := inferInstance
  have hc_2 : Infinite ℕ := inferInstance
  exact fv_9 (X := ℕ)
private theorem v_discrete_naturals__sigma_compact : SigmaCompactSpace ℕ := by
  have i_10 (X : Type) [TopologicalSpace X] : (Countable X) → SigmaCompactSpace X := by
    intro h1
    exact (TopologyByExample.sigmaCompactSpace_of_countable : SigmaCompactSpace X)
  exact (i_10 ℕ v_discrete_naturals__countable)
private theorem v_cantor_set_times_naturals__sigma_compact : SigmaCompactSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_7 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (SigmaCompactSpace (X × Y)) ↔ (SigmaCompactSpace X) ∧ (SigmaCompactSpace Y) := TopologyByExample.sigmaCompactSpace_prod_iff
  exact (tr_7 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__sigma_compact, v_discrete_naturals__sigma_compact⟩
private theorem v_cantor_set_times_naturals__sigma_relatively_compact : TopologyByExample.CoverGames.SigmaRelative ((ℕ → Bool) × ℕ) := by
  have i_11 (X : Type) [TopologicalSpace X] : (SigmaCompactSpace X) → TopologyByExample.CoverGames.SigmaRelative X := by
    intro h1
    exact (TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact : TopologyByExample.CoverGames.SigmaRelative X)
  exact (i_11 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__sigma_compact)
private theorem v_cantor_set_times_naturals__markov_menger : TopologyByExample.CoverGames.Wins .point .fin .current ((ℕ → Bool) × ℕ) := by
  have i_12 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.SigmaRelative X) → TopologyByExample.CoverGames.Wins .point .fin .current X := by
    intro h1
    exact (TopologyByExample.CoverGames.markov_of_sigmaRelative : TopologyByExample.CoverGames.Wins .point .fin .current X)
  exact (i_12 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__sigma_relatively_compact)
private theorem v_cantor_set_times_naturals__2_markov_menger : TopologyByExample.CoverGames.Wins .point .fin .two ((ℕ → Bool) × ℕ) := by
  have i_13 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .point .fin .current X) → TopologyByExample.CoverGames.Wins .point .fin .two X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.two h1 : TopologyByExample.CoverGames.Wins .point .fin .two X)
  exact (i_13 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__markov_menger)
private theorem v_cantor_set__admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem v_cantor_set__abelian_fundamental_group : TopologyByExample.AbelianFundamentalGroupSpace (ℕ → Bool) := by
  have i_14 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.AbelianFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.admitsTopologicalGroupStructure_abelianFundamentalGroup : TopologyByExample.AbelianFundamentalGroupSpace X)
  exact (i_14 (ℕ → Bool) v_cantor_set__admits_topological_group_structure)
private theorem v_discrete_naturals__admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
private theorem v_discrete_naturals__abelian_fundamental_group : TopologyByExample.AbelianFundamentalGroupSpace ℕ := by
  have i_16 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.AbelianFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.admitsTopologicalGroupStructure_abelianFundamentalGroup : TopologyByExample.AbelianFundamentalGroupSpace X)
  exact (i_16 ℕ v_discrete_naturals__admits_topological_group_structure)
private theorem v_cantor_set_times_naturals__abelian_fundamental_group : TopologyByExample.AbelianFundamentalGroupSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_15 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.AbelianFundamentalGroupSpace (X × Y)) ↔ (TopologyByExample.AbelianFundamentalGroupSpace X) ∧ (TopologyByExample.AbelianFundamentalGroupSpace Y) := TopologyByExample.CWComplexes.prod_abelianFundamentalGroup_iff
  exact (tr_15 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__abelian_fundamental_group, v_discrete_naturals__abelian_fundamental_group⟩
private theorem v_cantor_set__strongly_locally_homogeneous : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
private theorem v_finite_discrete__discrete : DiscreteTopology Bool := by
  have fv_18 (X : Type) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] : DiscreteTopology X := by
    exact inferInstance
  have hc_1 : Finite Bool := inferInstance
  have hc_2 : Nontrivial Bool := inferInstance
  exact fv_18 (X := Bool)
private theorem v_finite_discrete__scattered : TopologyByExample.ScatteredSpace Bool := by
  have i_19 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.ScatteredSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.ScatteredSpace X)
  exact (i_19 Bool v_finite_discrete__discrete)
private theorem v_finite_discrete__t0 : T0Space Bool := by
  have i_20 (X : Type) [TopologicalSpace X] : (TopologyByExample.ScatteredSpace X) → T0Space X := by
    intro h1
    exact (inferInstance : T0Space X)
  exact (i_20 Bool v_finite_discrete__scattered)
private theorem v_cantor_set__t0 : T0Space (ℕ → Bool) := by
  have tr_17 (X : Type) [TopologicalSpace X] : (T0Space (ℕ → X)) ↔ (T0Space X) := TopologyByExample.t0Space_pi_nat_iff
  exact (tr_17 Bool).mpr v_finite_discrete__t0
private theorem v_finite_discrete__subsingleton : ¬(Subsingleton Bool) := by
  have fv_22 (X : Type) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] : ¬(Subsingleton X) := by
    exact not_subsingleton X
  have hc_1 : Finite Bool := inferInstance
  have hc_2 : Nontrivial Bool := inferInstance
  exact fv_22 (X := Bool)
private theorem v_cantor_set__discrete : ¬(DiscreteTopology (ℕ → Bool)) := by
  have tr_21 (X : Type) [TopologicalSpace X] : ((DiscreteTopology (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (DiscreteTopology (ℕ → X))) := ⟨TopologyByExample.discreteTopology_pi_nat_iff.1, TopologyByExample.discreteTopology_pi_nat_iff.2⟩
  exact fun htarget ↦ v_finite_discrete__subsingleton (((tr_21 Bool)).1 htarget)
private theorem v_cantor_set__abelian_homeomorphism_group : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool)) := by
  have i_23 (X : Type) [TopologicalSpace X] : (TopologyByExample.StronglyLocallyHomogeneousSpace X) → (TopologyByExample.AbelianHomeomorphismGroup X) → (T0Space X) → DiscreteTopology X := by
    intro h1 h2 h3
    exact (TopologyByExample.HomeoGroups.slh_abelian_t0_discrete : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set__discrete (i_23 (ℕ → Bool) v_cantor_set__strongly_locally_homogeneous hj v_cantor_set__t0)
private theorem v_cantor_set_times_naturals__abelian_homeomorphism_group : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_24 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((TopologyByExample.AbelianHomeomorphismGroup (X × Y)) → (TopologyByExample.AbelianHomeomorphismGroup X)) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (X × Y)) → (TopologyByExample.AbelianHomeomorphismGroup Y)) := ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_abelian_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_abelian_reflects (X := X) (Y := Y)).2)⟩
  exact fun htarget ↦ v_cantor_set__abelian_homeomorphism_group (((tr_24 (ℕ → Bool) ℕ)).1 htarget)
private theorem v_finite_discrete__connected : ¬(PreconnectedSpace Bool) := by
  have i_26 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → (PreconnectedSpace X) → Subsingleton X := by
    intro h1 h2
    exact (TopologyByExample.subsingleton_of_discreteTopology_of_preconnectedSpace : Subsingleton X)
  exact fun hj ↦ v_finite_discrete__subsingleton (i_26 Bool v_finite_discrete__discrete hj)
private theorem v_finite_discrete__acyclic : ¬(TopologyByExample.AcyclicSpace Bool) := by
  have i_27 (X : Type) [TopologicalSpace X] : (TopologyByExample.AcyclicSpace X) → PreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.acyclic_connected : PreconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__connected (i_27 Bool hj)
private theorem v_cantor_set__acyclic : ¬(TopologyByExample.AcyclicSpace (ℕ → Bool)) := by
  have tr_25 (X : Type) [TopologicalSpace X] : ((TopologyByExample.AcyclicSpace (ℕ → X)) → (TopologyByExample.AcyclicSpace X)) := TopologyByExample.CWComplexes.piNat_acyclic_reflect
  exact fun htarget ↦ v_finite_discrete__acyclic ((tr_25 Bool) htarget)
private theorem v_cantor_set_times_naturals__acyclic : ¬(TopologyByExample.AcyclicSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_28 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((TopologyByExample.AcyclicSpace (X × Y)) → (TopologyByExample.AcyclicSpace X)) ∧ ((TopologyByExample.AcyclicSpace (X × Y)) → (TopologyByExample.AcyclicSpace Y)) := TopologyByExample.CWComplexes.prod_acyclic_reflect
  exact fun htarget ↦ v_cantor_set__acyclic (((tr_28 (ℕ → Bool) ℕ)).1 htarget)
private theorem v_cantor_set_times_naturals__admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × ℕ) := by
  have _ : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := v_cantor_set__admits_topological_group_structure
  have _ : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := v_discrete_naturals__admits_topological_group_structure
  have tr_29 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.AdmitsTopologicalGroupStructure Y] : TopologyByExample.AdmitsTopologicalGroupStructure (X × Y) := TopologyByExample.PolishSpaces.prod_admitsTopologicalGroupStructure
  exact tr_29 (ℕ → Bool) ℕ
private theorem v_finite_discrete__admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
private theorem v_finite_discrete__completely_regular : CompletelyRegularSpace Bool := by
  have i_31 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → CompletelyRegularSpace X := by
    intro h1
    exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace X)
  exact (i_31 Bool v_finite_discrete__admits_topological_group_structure)
private theorem v_finite_discrete__regular : RegularSpace Bool := by
  have i_32 (X : Type) [TopologicalSpace X] : (CompletelyRegularSpace X) → RegularSpace X := by
    intro h1
    exact (inferInstance : RegularSpace X)
  exact (i_32 Bool v_finite_discrete__completely_regular)
private theorem v_cantor_set__regular : RegularSpace (ℕ → Bool) := by
  have tr_30 (X : Type) [TopologicalSpace X] : (RegularSpace (ℕ → X)) ↔ (RegularSpace X) := TopologyByExample.regularSpace_pi_nat_iff
  exact (tr_30 Bool).mpr v_finite_discrete__regular
private theorem v_finite_discrete__metrizable : TopologicalSpace.MetrizableSpace Bool := by
  have i_34 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologicalSpace.MetrizableSpace X := by
    intro h1
    exact (inferInstance : TopologicalSpace.MetrizableSpace X)
  exact (i_34 Bool v_finite_discrete__discrete)
private theorem v_finite_discrete__t2 : T2Space Bool := by
  have i_35 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → T2Space X := by
    intro h1
    exact (inferInstance : T2Space X)
  exact (i_35 Bool v_finite_discrete__metrizable)
private theorem v_cantor_set__t2 : T2Space (ℕ → Bool) := by
  have tr_33 (X : Type) [TopologicalSpace X] : (T2Space (ℕ → X)) ↔ (T2Space X) := TopologyByExample.t2Space_pi_nat_iff
  exact (tr_33 Bool).mpr v_finite_discrete__t2
private theorem v_cantor_set__regular_hausdorff : RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) := by
  have i_36 (X : Type) [TopologicalSpace X] : (RegularSpace X) → (T2Space X) → RegularSpace X ∧ T2Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace X ∧ T2Space X)
  exact (i_36 (ℕ → Bool) v_cantor_set__regular v_cantor_set__t2)
private theorem v_finite_discrete__sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase Bool := by
  have i_38 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.SigmaLocallyFiniteBase X := by
    intro h1
    exact (inferInstance : TopologyByExample.SigmaLocallyFiniteBase X)
  exact (i_38 Bool v_finite_discrete__discrete)
private theorem v_cantor_set__sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool) := by
  have tr_37 (X : Type) [TopologicalSpace X] : (TopologyByExample.SigmaLocallyFiniteBase (ℕ → X)) ↔ (TopologyByExample.SigmaLocallyFiniteBase X) := TopologyByExample.CorePowerTransfers.sigmaLocallyFiniteBase_pi_nat_iff
  exact (tr_37 Bool).mpr v_finite_discrete__sigma_locally_finite_base
private theorem v_cantor_set__sigma_locally_finite_k_network : TopologyByExample.SigmaLocallyFiniteKNetwork (ℕ → Bool) := by
  have i_39 (X : Type) [TopologicalSpace X] : (TopologyByExample.SigmaLocallyFiniteBase X) → TopologyByExample.SigmaLocallyFiniteKNetwork X := by
    intro h1
    exact (TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis : TopologyByExample.SigmaLocallyFiniteKNetwork X)
  exact (i_39 (ℕ → Bool) v_cantor_set__sigma_locally_finite_base)
private theorem v_cantor_set__aleph_space : (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork (ℕ → Bool) := by
  have i_40 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.SigmaLocallyFiniteKNetwork X) → (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X := by
    intro h1 h2
    exact (TopologyByExample.Networks.Aleph.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X)
  exact (i_40 (ℕ → Bool) v_cantor_set__regular_hausdorff v_cantor_set__sigma_locally_finite_k_network)
private theorem v_discrete_naturals__completely_regular : CompletelyRegularSpace ℕ := by
  have i_42 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → CompletelyRegularSpace X := by
    intro h1
    exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace X)
  exact (i_42 ℕ v_discrete_naturals__admits_topological_group_structure)
private theorem v_discrete_naturals__regular : RegularSpace ℕ := by
  have i_43 (X : Type) [TopologicalSpace X] : (CompletelyRegularSpace X) → RegularSpace X := by
    intro h1
    exact (inferInstance : RegularSpace X)
  exact (i_43 ℕ v_discrete_naturals__completely_regular)
private theorem v_cantor_set_times_naturals__regular : RegularSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_41 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (RegularSpace (X × Y)) ↔ (RegularSpace X) ∧ (RegularSpace Y) := TopologyByExample.regularSpace_prod_iff
  exact (tr_41 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__regular, v_discrete_naturals__regular⟩
private theorem v_discrete_naturals__discrete : DiscreteTopology ℕ := by
  have fv_45 (X : Type) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] : DiscreteTopology X := by
    exact inferInstance
  have hc_1 : Countable ℕ := inferInstance
  have hc_2 : Infinite ℕ := inferInstance
  exact fv_45 (X := ℕ)
private theorem v_discrete_naturals__metrizable : TopologicalSpace.MetrizableSpace ℕ := by
  have i_46 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologicalSpace.MetrizableSpace X := by
    intro h1
    exact (inferInstance : TopologicalSpace.MetrizableSpace X)
  exact (i_46 ℕ v_discrete_naturals__discrete)
private theorem v_discrete_naturals__t2 : T2Space ℕ := by
  have i_47 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → T2Space X := by
    intro h1
    exact (inferInstance : T2Space X)
  exact (i_47 ℕ v_discrete_naturals__metrizable)
private theorem v_cantor_set_times_naturals__t2 : T2Space ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_44 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (T2Space (X × Y)) ↔ (T2Space X) ∧ (T2Space Y) := TopologyByExample.t2Space_prod_iff
  exact (tr_44 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__t2, v_discrete_naturals__t2⟩
private theorem v_cantor_set_times_naturals__regular_hausdorff : RegularSpace ((ℕ → Bool) × ℕ) ∧ T2Space ((ℕ → Bool) × ℕ) := by
  have i_48 (X : Type) [TopologicalSpace X] : (RegularSpace X) → (T2Space X) → RegularSpace X ∧ T2Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace X ∧ T2Space X)
  exact (i_48 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__regular v_cantor_set_times_naturals__t2)
private theorem v_discrete_naturals__sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase ℕ := by
  have i_50 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.SigmaLocallyFiniteBase X := by
    intro h1
    exact (inferInstance : TopologyByExample.SigmaLocallyFiniteBase X)
  exact (i_50 ℕ v_discrete_naturals__discrete)
private theorem v_cantor_set_times_naturals__sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_49 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.SigmaLocallyFiniteBase (X × Y)) ↔ (TopologyByExample.SigmaLocallyFiniteBase X) ∧ (TopologyByExample.SigmaLocallyFiniteBase Y) := TopologyByExample.sigmaLocallyFiniteBase_prod_iff
  exact (tr_49 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__sigma_locally_finite_base, v_discrete_naturals__sigma_locally_finite_base⟩
private theorem v_cantor_set_times_naturals__sigma_locally_finite_k_network : TopologyByExample.SigmaLocallyFiniteKNetwork ((ℕ → Bool) × ℕ) := by
  have i_51 (X : Type) [TopologicalSpace X] : (TopologyByExample.SigmaLocallyFiniteBase X) → TopologyByExample.SigmaLocallyFiniteKNetwork X := by
    intro h1
    exact (TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis : TopologyByExample.SigmaLocallyFiniteKNetwork X)
  exact (i_51 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__sigma_locally_finite_base)
private theorem v_cantor_set_times_naturals__aleph_space : (RegularSpace ((ℕ → Bool) × ℕ) ∧ T2Space ((ℕ → Bool) × ℕ)) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork ((ℕ → Bool) × ℕ) := by
  have i_52 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.SigmaLocallyFiniteKNetwork X) → (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X := by
    intro h1 h2
    exact (TopologyByExample.Networks.Aleph.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X)
  exact (i_52 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__regular_hausdorff v_cantor_set_times_naturals__sigma_locally_finite_k_network)
private theorem v_finite_discrete__embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
private theorem v_finite_discrete__second_countable : SecondCountableTopology Bool := by
  have i_54 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → SecondCountableTopology X := by
    intro h1
    exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology X)
  exact (i_54 Bool v_finite_discrete__embeddable_in_real_line)
private theorem v_cantor_set__second_countable : SecondCountableTopology (ℕ → Bool) := by
  have tr_53 (X : Type) [TopologicalSpace X] : (SecondCountableTopology (ℕ → X)) ↔ (SecondCountableTopology X) := TopologyByExample.secondCountableTopology_pi_nat_iff
  exact (tr_53 Bool).mpr v_finite_discrete__second_countable
private theorem v_cantor_set__countable_k_network : TopologyByExample.CountableKNetwork (ℕ → Bool) := by
  have i_55 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.CountableKNetwork X := by
    intro h1
    exact (TopologyByExample.CountableKNetwork.of_secondCountable : TopologyByExample.CountableKNetwork X)
  exact (i_55 (ℕ → Bool) v_cantor_set__second_countable)
private theorem v_cantor_set__aleph_zero_space : (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.CountableKNetwork (ℕ → Bool) := by
  have i_56 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.CountableKNetwork X) → (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X := by
    intro h1 h2
    exact (TopologyByExample.Networks.AlephZero.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X)
  exact (i_56 (ℕ → Bool) v_cantor_set__regular_hausdorff v_cantor_set__countable_k_network)
private theorem v_discrete_naturals__embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
private theorem v_discrete_naturals__second_countable : SecondCountableTopology ℕ := by
  have i_58 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → SecondCountableTopology X := by
    intro h1
    exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology X)
  exact (i_58 ℕ v_discrete_naturals__embeddable_in_real_line)
private theorem v_cantor_set_times_naturals__second_countable : SecondCountableTopology ((ℕ → Bool) × ℕ) := by
  have _ : SecondCountableTopology (ℕ → Bool) := v_cantor_set__second_countable
  have _ : SecondCountableTopology ℕ := v_discrete_naturals__second_countable
  have tr_57 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [SecondCountableTopology X] [SecondCountableTopology Y] : SecondCountableTopology (X × Y) := inferInstance
  exact tr_57 (ℕ → Bool) ℕ
private theorem v_cantor_set_times_naturals__countable_k_network : TopologyByExample.CountableKNetwork ((ℕ → Bool) × ℕ) := by
  have i_59 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.CountableKNetwork X := by
    intro h1
    exact (TopologyByExample.CountableKNetwork.of_secondCountable : TopologyByExample.CountableKNetwork X)
  exact (i_59 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__second_countable)
private theorem v_cantor_set_times_naturals__aleph_zero_space : (RegularSpace ((ℕ → Bool) × ℕ) ∧ T2Space ((ℕ → Bool) × ℕ)) ∧ TopologyByExample.CountableKNetwork ((ℕ → Bool) × ℕ) := by
  have i_60 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.CountableKNetwork X) → (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X := by
    intro h1 h2
    exact (TopologyByExample.Networks.AlephZero.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X)
  exact (i_60 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__regular_hausdorff v_cantor_set_times_naturals__countable_k_network)
private theorem v_finite_discrete__path_connected : ¬(TopologyByExample.PathPreconnectedSpace Bool) := by
  have i_62 (X : Type) [TopologicalSpace X] : (TopologyByExample.PathPreconnectedSpace X) → PreconnectedSpace X := by
    intro h1
    exact (inferInstance : PreconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__connected (i_62 Bool hj)
private theorem v_cantor_set__locally_path_connected : ¬(LocallyPathConnectedSpace (ℕ → Bool)) := by
  have tr_61 (X : Type) [TopologicalSpace X] : ((LocallyPathConnectedSpace (ℕ → X)) → (LocallyPathConnectedSpace X)) ∧ ((LocallyPathConnectedSpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((LocallyPathConnectedSpace X) → (TopologyByExample.PathPreconnectedSpace X) → (LocallyPathConnectedSpace (ℕ → X))) := ⟨fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
  exact fun htarget ↦ v_finite_discrete__path_connected ((((tr_61 Bool)).2).1 htarget)
private theorem v_cantor_set__alexandrov : ¬(AlexandrovDiscrete (ℕ → Bool)) := by
  have i_63 (X : Type) [TopologicalSpace X] : (AlexandrovDiscrete X) → LocallyPathConnectedSpace X := by
    intro h1
    exact (inferInstance : LocallyPathConnectedSpace X)
  exact fun hj ↦ v_cantor_set__locally_path_connected (i_63 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__alexandrov : ¬(AlexandrovDiscrete ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_64 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (AlexandrovDiscrete (X × Y)) ↔ (AlexandrovDiscrete X) ∧ (AlexandrovDiscrete Y) := TopologyByExample.alexandrovDiscrete_prod_iff
  exact fun hr ↦ v_cantor_set__alexandrov (((tr_64 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set__scattered : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) := by
  have tr_65 (X : Type) [TopologicalSpace X] : ((TopologyByExample.ScatteredSpace (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (TopologyByExample.ScatteredSpace (ℕ → X))) := ⟨TopologyByExample.scatteredSpace_pi_nat_iff.1, TopologyByExample.scatteredSpace_pi_nat_iff.2⟩
  exact fun htarget ↦ v_finite_discrete__subsingleton (((tr_65 Bool)).1 htarget)
private theorem v_cantor_set__almost_discrete : ¬(TopologyByExample.AlmostDiscreteSpace (ℕ → Bool)) := by
  have i_66 (X : Type) [TopologicalSpace X] : (TopologyByExample.AlmostDiscreteSpace X) → TopologyByExample.ScatteredSpace X := by
    intro h1
    exact (TopologyByExample.SampleTrivialResolutions.scattered_of_almostDiscrete : TopologyByExample.ScatteredSpace X)
  exact fun hj ↦ v_cantor_set__scattered (i_66 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__scattered : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_67 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.ScatteredSpace (X × Y)) ↔ (TopologyByExample.ScatteredSpace X) ∧ (TopologyByExample.ScatteredSpace Y) := TopologyByExample.scatteredSpace_prod_iff
  exact fun hr ↦ v_cantor_set__scattered (((tr_67 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set_times_naturals__almost_discrete : ¬(TopologyByExample.AlmostDiscreteSpace ((ℕ → Bool) × ℕ)) := by
  have i_68 (X : Type) [TopologicalSpace X] : (TopologyByExample.AlmostDiscreteSpace X) → TopologyByExample.ScatteredSpace X := by
    intro h1
    exact (TopologyByExample.SampleTrivialResolutions.scattered_of_almostDiscrete : TopologyByExample.ScatteredSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__scattered (i_68 ((ℕ → Bool) × ℕ) hj)
private theorem v_finite_discrete__first_countable : FirstCountableTopology Bool := by
  have i_70 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → FirstCountableTopology X := by
    intro h1
    exact (inferInstance : FirstCountableTopology X)
  exact (i_70 Bool v_finite_discrete__second_countable)
private theorem v_cantor_set__first_countable : FirstCountableTopology (ℕ → Bool) := by
  have tr_69 (X : Type) [TopologicalSpace X] : (FirstCountableTopology (ℕ → X)) ↔ (FirstCountableTopology X) := TopologyByExample.firstCountableTopology_pi_nat_iff
  exact (tr_69 Bool).mpr v_finite_discrete__first_countable
private theorem v_cantor_set__alpha_1 : TopologyByExample.Alpha.Space .one (ℕ → Bool) := by
  have i_71 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.Alpha.Space .one X := by
    intro h1
    exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one X)
  exact (i_71 (ℕ → Bool) v_cantor_set__first_countable)
private theorem v_cantor_set__alpha_1_5 : TopologyByExample.Alpha.Space .half (ℕ → Bool) := by
  have i_72 (X : Type) [TopologicalSpace X] : (TopologyByExample.Alpha.Space .one X) → TopologyByExample.Alpha.Space .half X := by
    intro h1
    exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half X)
  exact (i_72 (ℕ → Bool) v_cantor_set__alpha_1)
private theorem v_discrete_naturals__first_countable : FirstCountableTopology ℕ := by
  have i_74 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → FirstCountableTopology X := by
    intro h1
    exact (inferInstance : FirstCountableTopology X)
  exact (i_74 ℕ v_discrete_naturals__second_countable)
private theorem v_cantor_set_times_naturals__first_countable : FirstCountableTopology ((ℕ → Bool) × ℕ) := by
  have _ : FirstCountableTopology (ℕ → Bool) := v_cantor_set__first_countable
  have _ : FirstCountableTopology ℕ := v_discrete_naturals__first_countable
  have tr_73 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [FirstCountableTopology X] [FirstCountableTopology Y] : FirstCountableTopology (X × Y) := inferInstance
  exact tr_73 (ℕ → Bool) ℕ
private theorem v_cantor_set_times_naturals__alpha_1 : TopologyByExample.Alpha.Space .one ((ℕ → Bool) × ℕ) := by
  have i_75 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.Alpha.Space .one X := by
    intro h1
    exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one X)
  exact (i_75 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__first_countable)
private theorem v_cantor_set_times_naturals__alpha_1_5 : TopologyByExample.Alpha.Space .half ((ℕ → Bool) × ℕ) := by
  have i_76 (X : Type) [TopologicalSpace X] : (TopologyByExample.Alpha.Space .one X) → TopologyByExample.Alpha.Space .half X := by
    intro h1
    exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half X)
  exact (i_76 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__alpha_1)
private theorem v_cantor_set__alpha_2 : TopologyByExample.Alpha.Space .two (ℕ → Bool) := by
  have i_77 (X : Type) [TopologicalSpace X] : (TopologyByExample.Alpha.Space .half X) → TopologyByExample.Alpha.Space .two X := by
    intro h1
    exact (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two X)
  exact (i_77 (ℕ → Bool) v_cantor_set__alpha_1_5)
private theorem v_cantor_set_times_naturals__alpha_2 : TopologyByExample.Alpha.Space .two ((ℕ → Bool) × ℕ) := by
  have i_78 (X : Type) [TopologicalSpace X] : (TopologyByExample.Alpha.Space .half X) → TopologyByExample.Alpha.Space .two X := by
    intro h1
    exact (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two X)
  exact (i_78 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__alpha_1_5)
private theorem v_cantor_set__alpha_3 : TopologyByExample.Alpha.Space .three (ℕ → Bool) := by
  have i_79 (X : Type) [TopologicalSpace X] : (TopologyByExample.Alpha.Space .two X) → TopologyByExample.Alpha.Space .three X := by
    intro h1
    exact (TopologyByExample.Alpha.two_three h1 : TopologyByExample.Alpha.Space .three X)
  exact (i_79 (ℕ → Bool) v_cantor_set__alpha_2)
private theorem v_cantor_set_times_naturals__alpha_3 : TopologyByExample.Alpha.Space .three ((ℕ → Bool) × ℕ) := by
  have i_80 (X : Type) [TopologicalSpace X] : (TopologyByExample.Alpha.Space .two X) → TopologyByExample.Alpha.Space .three X := by
    intro h1
    exact (TopologyByExample.Alpha.two_three h1 : TopologyByExample.Alpha.Space .three X)
  exact (i_80 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__alpha_2)
private theorem v_cantor_set__alpha_4 : TopologyByExample.Alpha.Space .four (ℕ → Bool) := by
  have i_81 (X : Type) [TopologicalSpace X] : (TopologyByExample.Alpha.Space .three X) → TopologyByExample.Alpha.Space .four X := by
    intro h1
    exact (TopologyByExample.Alpha.three_four h1 : TopologyByExample.Alpha.Space .four X)
  exact (i_81 (ℕ → Bool) v_cantor_set__alpha_3)
private theorem v_cantor_set_times_naturals__alpha_4 : TopologyByExample.Alpha.Space .four ((ℕ → Bool) × ℕ) := by
  have i_82 (X : Type) [TopologicalSpace X] : (TopologyByExample.Alpha.Space .three X) → TopologyByExample.Alpha.Space .four X := by
    intro h1
    exact (TopologyByExample.Alpha.three_four h1 : TopologyByExample.Alpha.Space .four X)
  exact (i_82 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__alpha_3)
private theorem v_cantor_set__countable : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem v_cantor_set__anticompact : ¬(TopologyByExample.AnticompactSpace (ℕ → Bool)) := by
  have i_83 (X : Type) [TopologicalSpace X] : (TopologyByExample.AnticompactSpace X) → (SigmaCompactSpace X) → Countable X := by
    intro h1 h2
    exact (TopologyByExample.AnticompactSpace.countable : Countable X)
  exact fun hj ↦ v_cantor_set__countable (i_83 (ℕ → Bool) hj v_cantor_set__sigma_compact)
private theorem v_cantor_set_times_naturals__anticompact : ¬(TopologyByExample.AnticompactSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_84 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.AnticompactSpace (X × Y)) ↔ (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.AnticompactSpace Y) := TopologyByExample.Factors.Product.anti_iff
  exact fun hr ↦ v_cantor_set__anticompact (((tr_84 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set__path_connected : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) := by
  have tr_85 (X : Type) [TopologicalSpace X] : (TopologyByExample.PathPreconnectedSpace (ℕ → X)) ↔ (TopologyByExample.PathPreconnectedSpace X) := TopologyByExample.pathPreconnectedSpace_pi_nat_iff
  exact fun hr ↦ v_finite_discrete__path_connected ((tr_85 Bool).mp hr)
private theorem v_cantor_set__arc_connected : ¬(TopologyByExample.ArcConnectedSpace (ℕ → Bool)) := by
  have i_86 (X : Type) [TopologicalSpace X] : (TopologyByExample.ArcConnectedSpace X) → TopologyByExample.PathPreconnectedSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.PathPreconnectedSpace X)
  exact fun hj ↦ v_cantor_set__path_connected (i_86 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__path_connected : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_87 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.PathPreconnectedSpace (X × Y)) ↔ (TopologyByExample.PathPreconnectedSpace X) ∧ (TopologyByExample.PathPreconnectedSpace Y) := TopologyByExample.pathPreconnectedSpace_prod_iff
  exact fun hr ↦ v_cantor_set__path_connected (((tr_87 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set_times_naturals__arc_connected : ¬(TopologyByExample.ArcConnectedSpace ((ℕ → Bool) × ℕ)) := by
  have i_88 (X : Type) [TopologicalSpace X] : (TopologyByExample.ArcConnectedSpace X) → TopologyByExample.PathPreconnectedSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.PathPreconnectedSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__path_connected (i_88 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__artinian : ¬(TopologyByExample.ArtinianSpace (ℕ → Bool)) := by
  have i_89 (X : Type) [TopologicalSpace X] : (TopologyByExample.ArtinianSpace X) → (T0Space X) → TopologyByExample.ScatteredSpace X := by
    intro h1 h2
    exact (TopologyByExample.ArtinianSpace.scattered : TopologyByExample.ScatteredSpace X)
  exact fun hj ↦ v_cantor_set__scattered (i_89 (ℕ → Bool) hj v_cantor_set__t0)
private theorem v_discrete_naturals__scattered : TopologyByExample.ScatteredSpace ℕ := by
  have i_91 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.ScatteredSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.ScatteredSpace X)
  exact (i_91 ℕ v_discrete_naturals__discrete)
private theorem v_discrete_naturals__t0 : T0Space ℕ := by
  have i_92 (X : Type) [TopologicalSpace X] : (TopologyByExample.ScatteredSpace X) → T0Space X := by
    intro h1
    exact (inferInstance : T0Space X)
  exact (i_92 ℕ v_discrete_naturals__scattered)
private theorem v_cantor_set_times_naturals__t0 : T0Space ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_90 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (T0Space (X × Y)) ↔ (T0Space X) ∧ (T0Space Y) := TopologyByExample.t0Space_prod_iff
  exact (tr_90 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__t0, v_discrete_naturals__t0⟩
private theorem v_cantor_set_times_naturals__artinian : ¬(TopologyByExample.ArtinianSpace ((ℕ → Bool) × ℕ)) := by
  have i_93 (X : Type) [TopologicalSpace X] : (TopologyByExample.ArtinianSpace X) → (T0Space X) → TopologyByExample.ScatteredSpace X := by
    intro h1 h2
    exact (TopologyByExample.ArtinianSpace.scattered : TopologyByExample.ScatteredSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__scattered (i_93 ((ℕ → Bool) × ℕ) hj v_cantor_set_times_naturals__t0)
private theorem v_finite_discrete__linearly_orderable : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  have i_95 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
    intro h1
    exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
  exact (i_95 Bool v_finite_discrete__discrete)
private theorem v_finite_discrete__aspherical : TopologyByExample.AsphericalSpace Bool := by
  have i_96 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.AsphericalSpace X := by
    intro h1
    exact (TopologyByExample.linearlyOrderable_aspherical h1 : TopologyByExample.AsphericalSpace X)
  exact (i_96 Bool v_finite_discrete__linearly_orderable)
private theorem v_cantor_set__aspherical : TopologyByExample.AsphericalSpace (ℕ → Bool) := by
  have tr_94 (X : Type) [TopologicalSpace X] : (TopologyByExample.AsphericalSpace (ℕ → X)) ↔ (TopologyByExample.AsphericalSpace X) := TopologyByExample.CWComplexes.piNat_aspherical_iff
  exact (tr_94 Bool).mpr v_finite_discrete__aspherical
private theorem v_discrete_naturals__linearly_orderable : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  have i_98 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
    intro h1
    exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
  exact (i_98 ℕ v_discrete_naturals__discrete)
private theorem v_discrete_naturals__aspherical : TopologyByExample.AsphericalSpace ℕ := by
  have i_99 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.AsphericalSpace X := by
    intro h1
    exact (TopologyByExample.linearlyOrderable_aspherical h1 : TopologyByExample.AsphericalSpace X)
  exact (i_99 ℕ v_discrete_naturals__linearly_orderable)
private theorem v_cantor_set_times_naturals__aspherical : TopologyByExample.AsphericalSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_97 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.AsphericalSpace (X × Y)) ↔ (TopologyByExample.AsphericalSpace X) ∧ (TopologyByExample.AsphericalSpace Y) := TopologyByExample.CWComplexes.prod_aspherical_iff
  exact (tr_97 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__aspherical, v_discrete_naturals__aspherical⟩
private theorem v_cantor_set__finite : ¬(Finite (ℕ → Bool)) := by
  have i_100 (X : Type) [TopologicalSpace X] : (Finite X) → Countable X := by
    intro h1
    exact (inferInstance : Countable X)
  exact fun hj ↦ v_cantor_set__countable (i_100 (ℕ → Bool) hj)
private theorem v_cantor_set__at_least_four_points : 4 ≤ Cardinal.mk (ℕ → Bool) := by
  have i_101 (X : Type) [TopologicalSpace X] : (¬(Finite X)) → 4 ≤ Cardinal.mk X := by
    intro h1
    exact (TopologyByExample.SmallCardinalities.four_of_not_finite h1 : 4 ≤ Cardinal.mk X)
  exact (i_101 (ℕ → Bool) v_cantor_set__finite)
private theorem v_cantor_set__torsion_homeomorphism_group : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
private theorem v_cantor_set__subsingleton : ¬(Subsingleton (ℕ → Bool)) := by
  have i_103 (X : Type) [TopologicalSpace X] : (Subsingleton X) → TopologyByExample.TorsionHomeomorphismGroup X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.subsingleton_torsionHomeomorphismGroup : TopologyByExample.TorsionHomeomorphismGroup X)
  exact fun hj ↦ v_cantor_set__torsion_homeomorphism_group (i_103 (ℕ → Bool) hj)
private theorem v_discrete_naturals__finite : ¬(Finite ℕ) := by
  have fv_104 (X : Type) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] : ¬(Finite X) := by
    exact Infinite.not_finite
  have hc_1 : Countable ℕ := inferInstance
  have hc_2 : Infinite ℕ := inferInstance
  exact fv_104 (X := ℕ)
private theorem v_discrete_naturals__subsingleton : ¬(Subsingleton ℕ) := by
  have i_105 (X : Type) [TopologicalSpace X] : (Subsingleton X) → Finite X := by
    intro h1
    exact (inferInstance : Finite X)
  exact fun hj ↦ v_discrete_naturals__finite (i_105 ℕ hj)
private theorem v_cantor_set_times_naturals__at_least_four_points : 4 ≤ Cardinal.mk ((ℕ → Bool) × ℕ) := by
  have tr_102 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((Subsingleton X) ∨ (Subsingleton Y) ∨ (4 ≤ Cardinal.mk (X × Y))) := TopologyByExample.SmallCardinalities.four_prod
  exact Or.elim (tr_102 (ℕ → Bool) ℕ) (fun h ↦ False.elim (v_cantor_set__subsingleton h)) (fun h ↦ Or.elim h (fun h ↦ False.elim (v_discrete_naturals__subsingleton h)) (fun h ↦ h))
private theorem v_cantor_set__at_least_three_points : 3 ≤ Cardinal.mk (ℕ → Bool) := by
  have i_106 (X : Type) [TopologicalSpace X] : (4 ≤ Cardinal.mk X) → 3 ≤ Cardinal.mk X := by
    intro h1
    exact (TopologyByExample.SmallCardinalities.three_of_four h1 : 3 ≤ Cardinal.mk X)
  exact (i_106 (ℕ → Bool) v_cantor_set__at_least_four_points)
private theorem v_cantor_set_times_naturals__at_least_three_points : 3 ≤ Cardinal.mk ((ℕ → Bool) × ℕ) := by
  have i_107 (X : Type) [TopologicalSpace X] : (4 ≤ Cardinal.mk X) → 3 ≤ Cardinal.mk X := by
    intro h1
    exact (TopologyByExample.SmallCardinalities.three_of_four h1 : 3 ≤ Cardinal.mk X)
  exact (i_107 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__at_least_four_points)
private theorem v_finite_discrete__ultraconnected : ¬(TopologyByExample.UltraconnectedSpace Bool) := by
  have i_109 (X : Type) [TopologicalSpace X] : (TopologyByExample.UltraconnectedSpace X) → TopologyByExample.PathPreconnectedSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.PathPreconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__path_connected (i_109 Bool hj)
private theorem v_cantor_set__b_space : ¬(TopologyByExample.BSpace (ℕ → Bool)) := by
  have tr_108 (X : Type) [TopologicalSpace X] : ((TopologyByExample.BSpace (ℕ → X)) → (TopologyByExample.BSpace X)) ∧ ((TopologyByExample.BSpace (ℕ → X)) → (CompactSpace X)) ∧ ((TopologyByExample.BSpace (ℕ → X)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.BSpace X) → (CompactSpace X) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.BSpace (ℕ → X))) := ⟨fun h ↦ (TopologyByExample.bSpace_countablePower_iff.mp h).1, fun h ↦ (TopologyByExample.bSpace_countablePower_iff.mp h).2.1, fun h ↦ (TopologyByExample.bSpace_countablePower_iff.mp h).2.2, fun h k l ↦ TopologyByExample.bSpace_countablePower_iff.mpr ⟨h, k, l⟩⟩
  exact fun htarget ↦ v_finite_discrete__ultraconnected (((((tr_108 Bool)).2).2).1 htarget)
private theorem v_cantor_set_times_naturals__b_space : ¬(TopologyByExample.BSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_110 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.BSpace (X × Y)) ↔ (TopologyByExample.BSpace X) ∧ (TopologyByExample.BSpace Y) := TopologyByExample.bSpace_prod_iff
  exact fun hr ↦ v_cantor_set__b_space (((tr_110 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_finite_discrete__completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Bool := by
  have i_112 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologicalSpace.IsCompletelyMetrizableSpace X := by
    intro h1
    exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace X)
  exact (i_112 Bool v_finite_discrete__discrete)
private theorem v_cantor_set__completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) := by
  have tr_111 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace X) := TopologyByExample.isCompletelyMetrizableSpace_pi_nat_iff
  exact (tr_111 Bool).mpr v_finite_discrete__completely_metrizable
private theorem v_cantor_set__baire : BaireSpace (ℕ → Bool) := by
  have i_113 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) → BaireSpace X := by
    intro h1
    exact (TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace : BaireSpace X)
  exact (i_113 (ℕ → Bool) v_cantor_set__completely_metrizable)
private theorem v_discrete_naturals__locally_connected : LocallyConnectedSpace ℕ := by
  have i_115 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → LocallyConnectedSpace X := by
    intro h1
    exact (inferInstance : LocallyConnectedSpace X)
  exact (i_115 ℕ v_discrete_naturals__discrete)
private theorem v_discrete_naturals__locally_compact : LocallyCompactSpace ℕ := by
  have i_116 (X : Type) [TopologicalSpace X] : (LocallyConnectedSpace X) → (TopologyByExample.EmbeddableInRealLine X) → LocallyCompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.PolishSpaces.locallyConnected_embeddableInRealLine_locallyCompact : LocallyCompactSpace X)
  exact (i_116 ℕ v_discrete_naturals__locally_connected v_discrete_naturals__embeddable_in_real_line)
private theorem v_discrete_naturals__well_filtered : TopologyByExample.WellFilteredSpace ℕ := by
  have i_117 (X : Type) [TopologicalSpace X] : (RegularSpace X) → TopologyByExample.WellFilteredSpace X := by
    intro h1
    exact (TopologyByExample.regular_wellFilteredSpace : TopologyByExample.WellFilteredSpace X)
  exact (i_117 ℕ v_discrete_naturals__regular)
private theorem v_cantor_set_times_naturals__baire : BaireSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_114 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((BaireSpace (X × Y)) → (BaireSpace X)) ∧ ((BaireSpace (X × Y)) → (BaireSpace Y)) ∧ ((BaireSpace X) → (Finite Y) → (BaireSpace (X × Y))) ∧ ((Finite X) → (BaireSpace Y) → (BaireSpace (X × Y))) ∧ ((BaireSpace X) → (LocallyCompactSpace Y) → (TopologyByExample.WellFilteredSpace Y) → (BaireSpace (X × Y))) := ⟨fun h ↦ @TopologyByExample.baireSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.baireSpace_of_prod_right X Y _ _ _ h, fun h₁ h₂ ↦ @TopologyByExample.baireSpace_prod_of_finite_right X Y _ _ h₁ h₂, fun h₁ h₂ ↦ @TopologyByExample.baireSpace_prod_of_finite_left X Y _ _ h₁ h₂, fun h₁ h₂ h₃ ↦ @TopologyByExample.baireSpace_prod_of_locallyCompact_wellFiltered X Y _ _ h₁ h₂ h₃⟩
  exact ((((((tr_114 (ℕ → Bool) ℕ)).2).2).2).2 v_cantor_set__baire v_discrete_naturals__locally_compact v_discrete_naturals__well_filtered)
private theorem v_finite_discrete__strongly_connected : ¬(TopologyByExample.StronglyConnectedSpace Bool) := by
  have i_119 (X : Type) [TopologicalSpace X] : (TopologyByExample.StronglyConnectedSpace X) → PreconnectedSpace X := by
    intro h1
    exact (inferInstance : PreconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__connected (i_119 Bool hj)
private theorem v_cantor_set__f_space : ¬(TopologyByExample.FSpace (ℕ → Bool)) := by
  have tr_118 (X : Type) [TopologicalSpace X] : ((TopologyByExample.FSpace (ℕ → X)) → (TopologyByExample.StronglyConnectedSpace X)) := TopologyByExample.stronglyConnected_of_fSpace_countablePower
  exact fun htarget ↦ v_finite_discrete__strongly_connected ((tr_118 Bool) htarget)
private theorem v_cantor_set__zero_set_f_space : ¬(TopologyByExample.ZeroSetFSpace (ℕ → Bool)) := by
  have i_120 (X : Type) [TopologicalSpace X] : (TopologyByExample.ZeroSetFSpace X) → TopologyByExample.FSpace X := by
    intro h1
    exact (TopologyByExample.zeroSetF_fSpace : TopologyByExample.FSpace X)
  exact fun hj ↦ v_cantor_set__f_space (i_120 (ℕ → Bool) hj)
private theorem v_cantor_set__basically_disconnected : ¬(TopologyByExample.BasicallyDisconnectedSpace (ℕ → Bool)) := by
  have i_121 (X : Type) [TopologicalSpace X] : (TopologyByExample.BasicallyDisconnectedSpace X) → TopologyByExample.ZeroSetFSpace X := by
    intro h1
    exact (TopologyByExample.basicallyDisconnected_zeroSetF : TopologyByExample.ZeroSetFSpace X)
  exact fun hj ↦ v_cantor_set__zero_set_f_space (i_121 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__f_space : ¬(TopologyByExample.FSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_122 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((TopologyByExample.FSpace (X × Y)) → (TopologyByExample.FSpace X)) ∧ ((TopologyByExample.FSpace (X × Y)) → (TopologyByExample.FSpace Y)) := ⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_fSpace_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_fSpace_right (X := X)⟩
  exact fun htarget ↦ v_cantor_set__f_space (((tr_122 (ℕ → Bool) ℕ)).1 htarget)
private theorem v_cantor_set_times_naturals__zero_set_f_space : ¬(TopologyByExample.ZeroSetFSpace ((ℕ → Bool) × ℕ)) := by
  have i_123 (X : Type) [TopologicalSpace X] : (TopologyByExample.ZeroSetFSpace X) → TopologyByExample.FSpace X := by
    intro h1
    exact (TopologyByExample.zeroSetF_fSpace : TopologyByExample.FSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__f_space (i_123 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set_times_naturals__basically_disconnected : ¬(TopologyByExample.BasicallyDisconnectedSpace ((ℕ → Bool) × ℕ)) := by
  have i_124 (X : Type) [TopologicalSpace X] : (TopologyByExample.BasicallyDisconnectedSpace X) → TopologyByExample.ZeroSetFSpace X := by
    intro h1
    exact (TopologyByExample.basicallyDisconnected_zeroSetF : TopologyByExample.ZeroSetFSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__zero_set_f_space (i_124 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__cardinality_c : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem v_cantor_set__cardinality_at_most_2_to_c : Cardinal.mk (ℕ → Bool) ≤ 2 ^ Cardinal.continuum := by
  have i_125 (X : Type) [TopologicalSpace X] : (Cardinal.mk X = Cardinal.continuum) → Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
    intro h1
    exact (TopologyByExample.cardinalityContinuum_atMost h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum)
  exact (i_125 (ℕ → Bool) v_cantor_set__cardinality_c)
private theorem v_cantor_set__below_measurable : TopologyByExample.BelowMeasurable (ℕ → Bool) := by
  have i_126 (X : Type) [TopologicalSpace X] : (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) → TopologyByExample.BelowMeasurable X := by
    intro h1
    exact (TopologyByExample.BelowMeasurable.two_continuum h1 : TopologyByExample.BelowMeasurable X)
  exact (i_126 (ℕ → Bool) v_cantor_set__cardinality_at_most_2_to_c)
private theorem v_discrete_naturals__cardinality_less_than_c : Cardinal.mk ℕ < Cardinal.continuum := by
  have i_128 (X : Type) [TopologicalSpace X] : (Countable X) → Cardinal.mk X < Cardinal.continuum := by
    intro h1
    exact (TopologyByExample.countable_cardinalityLessThanContinuum : Cardinal.mk X < Cardinal.continuum)
  exact (i_128 ℕ v_discrete_naturals__countable)
private theorem v_discrete_naturals__cardinality_at_most_2_to_c : Cardinal.mk ℕ ≤ 2 ^ Cardinal.continuum := by
  have i_129 (X : Type) [TopologicalSpace X] : (Cardinal.mk X < Cardinal.continuum) → Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
    intro h1
    exact (TopologyByExample.cardinalityLessThanContinuum_atMost h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum)
  exact (i_129 ℕ v_discrete_naturals__cardinality_less_than_c)
private theorem v_cantor_set_times_naturals__cardinality_at_most_2_to_c : Cardinal.mk ((ℕ → Bool) × ℕ) ≤ 2 ^ Cardinal.continuum := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_127 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (Cardinal.mk (X × Y) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧ (Cardinal.mk Y ≤ 2 ^ Cardinal.continuum) := TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_prod_iff
  exact (tr_127 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__cardinality_at_most_2_to_c, v_discrete_naturals__cardinality_at_most_2_to_c⟩
private theorem v_cantor_set_times_naturals__below_measurable : TopologyByExample.BelowMeasurable ((ℕ → Bool) × ℕ) := by
  have i_130 (X : Type) [TopologicalSpace X] : (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) → TopologyByExample.BelowMeasurable X := by
    intro h1
    exact (TopologyByExample.BelowMeasurable.two_continuum h1 : TopologyByExample.BelowMeasurable X)
  exact (i_130 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__cardinality_at_most_2_to_c)
private theorem v_cantor_set__biconnected : ¬(TopologyByExample.BiconnectedSpace (ℕ → Bool)) := by
  have tr_131 (X : Type) [TopologicalSpace X] : ((TopologyByExample.BiconnectedSpace (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (TopologyByExample.BiconnectedSpace (ℕ → X))) := ⟨TopologyByExample.CorePowerTransfers.biconnectedSpace_pi_nat_iff.1, TopologyByExample.CorePowerTransfers.biconnectedSpace_pi_nat_iff.2⟩
  exact fun htarget ↦ v_finite_discrete__subsingleton (((tr_131 Bool)).1 htarget)
private theorem v_cantor_set_times_naturals__biconnected : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_132 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((TopologyByExample.BiconnectedSpace (X × Y)) → (TopologyByExample.BiconnectedSpace X)) ∧ ((TopologyByExample.BiconnectedSpace (X × Y)) → (TopologyByExample.BiconnectedSpace Y)) := ⟨fun h ↦ @TopologyByExample.CoreProductTransfers.biconnectedSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.CoreProductTransfers.biconnectedSpace_of_prod_right X Y _ _ _ h⟩
  exact fun htarget ↦ v_cantor_set__biconnected (((tr_132 (ℕ → Bool) ℕ)).1 htarget)
private theorem v_cantor_set__bihomogeneous : TopologyByExample.BihomogeneousSpace (ℕ → Bool) := by
  have i_133 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.BihomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous : TopologyByExample.BihomogeneousSpace X)
  exact (i_133 (ℕ → Bool) v_cantor_set__admits_topological_group_structure)
private theorem v_discrete_naturals__bihomogeneous : TopologyByExample.BihomogeneousSpace ℕ := by
  have i_135 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.BihomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous : TopologyByExample.BihomogeneousSpace X)
  exact (i_135 ℕ v_discrete_naturals__admits_topological_group_structure)
private theorem v_cantor_set_times_naturals__bihomogeneous : TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × ℕ) := by
  have _ : TopologyByExample.BihomogeneousSpace (ℕ → Bool) := v_cantor_set__bihomogeneous
  have _ : TopologyByExample.BihomogeneousSpace ℕ := v_discrete_naturals__bihomogeneous
  have tr_134 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.BihomogeneousSpace X] [TopologyByExample.BihomogeneousSpace Y] : TopologyByExample.BihomogeneousSpace (X × Y) := TopologyByExample.PolishSpaces.prod_bihomogeneous
  exact tr_134 (ℕ → Bool) ℕ
private theorem v_cantor_set__c_space : ¬(TopologyByExample.CSpace (ℕ → Bool)) := by
  have tr_136 (X : Type) [TopologicalSpace X] : ((TopologyByExample.CSpace (ℕ → X)) → (TopologyByExample.CSpace X)) ∧ ((TopologyByExample.CSpace (ℕ → X)) → (CompactSpace X)) ∧ ((TopologyByExample.CSpace (ℕ → X)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.CSpace X) → (CompactSpace X) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.CSpace (ℕ → X))) := ⟨fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).1, fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).2.1, fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).2.2, fun h k l ↦ TopologyByExample.cSpace_countablePower_iff.mpr ⟨h, k, l⟩⟩
  exact fun htarget ↦ v_finite_discrete__ultraconnected (((((tr_136 Bool)).2).2).1 htarget)
private theorem v_cantor_set_times_naturals__c_space : ¬(TopologyByExample.CSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_137 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.CSpace (X × Y)) ↔ (TopologyByExample.CSpace X) ∧ (TopologyByExample.CSpace Y) := TopologyByExample.cSpace_prod_iff
  exact fun hr ↦ v_cantor_set__c_space (((tr_137 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set__cardinality_at_most_c : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum := by
  have i_138 (X : Type) [TopologicalSpace X] : (Cardinal.mk X = Cardinal.continuum) → Cardinal.mk X ≤ Cardinal.continuum := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.cardinalityContinuum_le h1 : Cardinal.mk X ≤ Cardinal.continuum)
  exact (i_138 (ℕ → Bool) v_cantor_set__cardinality_c)
private theorem v_cantor_set__cardinality_less_than_2_to_c : Cardinal.mk (ℕ → Bool) < 2 ^ Cardinal.continuum := by
  have i_139 (X : Type) [TopologicalSpace X] : (Cardinal.mk X ≤ Cardinal.continuum) → Cardinal.mk X < 2 ^ Cardinal.continuum := by
    intro h1
    exact (TopologyByExample.ltPowerContinuum_of_le_continuum h1 : Cardinal.mk X < 2 ^ Cardinal.continuum)
  exact (i_139 (ℕ → Bool) v_cantor_set__cardinality_at_most_c)
private theorem v_cantor_set__cardinality_2_to_c : ¬(Cardinal.mk (ℕ → Bool) = 2 ^ Cardinal.continuum) := by
  have i_140 (X : Type) [TopologicalSpace X] : (Cardinal.mk X = 2 ^ Cardinal.continuum) → ¬(Cardinal.mk X < 2 ^ Cardinal.continuum) := by
    intro h1
    exact ((fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_3 _ h1 hn) : ¬(Cardinal.mk X < 2 ^ Cardinal.continuum))
  exact fun hj ↦ (i_140 (ℕ → Bool) hj) v_cantor_set__cardinality_less_than_2_to_c
private theorem v_discrete_naturals__completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace ℕ := by
  have i_142 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologicalSpace.IsCompletelyMetrizableSpace X := by
    intro h1
    exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace X)
  exact (i_142 ℕ v_discrete_naturals__discrete)
private theorem v_cantor_set_times_naturals__completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_141 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologicalSpace.IsCompletelyMetrizableSpace (X × Y)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace Y) := TopologyByExample.isCompletelyMetrizableSpace_prod_iff
  exact (tr_141 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__completely_metrizable, v_discrete_naturals__completely_metrizable⟩
private theorem v_finite_discrete__separable : TopologicalSpace.SeparableSpace Bool := by
  have i_145 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologicalSpace.SeparableSpace X := by
    intro h1
    exact (inferInstance : TopologicalSpace.SeparableSpace X)
  exact (i_145 Bool v_finite_discrete__second_countable)
private theorem v_cantor_set__separable : TopologicalSpace.SeparableSpace (ℕ → Bool) := by
  have tr_144 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace (ℕ → X)) ↔ (TopologicalSpace.SeparableSpace X) := TopologyByExample.separableSpace_pi_nat_iff
  exact (tr_144 Bool).mpr v_finite_discrete__separable
private theorem v_cantor_set__density_at_most_c : TopologyByExample.Cardinals.density (ℕ → Bool) ≤ Cardinal.continuum := by
  have i_146 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → TopologyByExample.Cardinals.density X ≤ Cardinal.continuum := by
    intro h1
    exact (TopologyByExample.SmallDensity.of_separable : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum)
  exact (i_146 (ℕ → Bool) v_cantor_set__separable)
private theorem v_discrete_naturals__separable : TopologicalSpace.SeparableSpace ℕ := by
  have i_147 (X : Type) [TopologicalSpace X] : (Countable X) → TopologicalSpace.SeparableSpace X := by
    intro h1
    exact (inferInstance : TopologicalSpace.SeparableSpace X)
  exact (i_147 ℕ v_discrete_naturals__countable)
private theorem v_discrete_naturals__density_at_most_c : TopologyByExample.Cardinals.density ℕ ≤ Cardinal.continuum := by
  have i_148 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → TopologyByExample.Cardinals.density X ≤ Cardinal.continuum := by
    intro h1
    exact (TopologyByExample.SmallDensity.of_separable : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum)
  exact (i_148 ℕ v_discrete_naturals__separable)
private theorem v_cantor_set_times_naturals__density_at_most_c : TopologyByExample.Cardinals.density ((ℕ → Bool) × ℕ) ≤ Cardinal.continuum := by
  have tr_143 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) → (TopologyByExample.Cardinals.density Y ≤ Cardinal.continuum) → (TopologyByExample.Cardinals.density (X × Y) ≤ Cardinal.continuum)) := TopologyByExample.SmallDensity.prod
  exact ((tr_143 (ℕ → Bool) ℕ) v_cantor_set__density_at_most_c v_discrete_naturals__density_at_most_c)
private theorem v_cantor_set_times_naturals__cardinality_2_to_c : ¬(Cardinal.mk ((ℕ → Bool) × ℕ) = 2 ^ Cardinal.continuum) := by
  have i_149 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) → ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) := by
    intro h1 h2
    exact ((fun hn ↦ @TopologyByExample.ForbiddenTriples.T051 _ _ hn inferInstance h2) : ¬(Cardinal.mk X = 2 ^ Cardinal.continuum))
  exact (i_149 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__completely_metrizable v_cantor_set_times_naturals__density_at_most_c)
private theorem v_discrete_naturals__cardinality_at_most_c : Cardinal.mk ℕ ≤ Cardinal.continuum := by
  have i_151 (X : Type) [TopologicalSpace X] : (Cardinal.mk X < Cardinal.continuum) → Cardinal.mk X ≤ Cardinal.continuum := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.cardinalityLessThanContinuum_le h1 : Cardinal.mk X ≤ Cardinal.continuum)
  exact (i_151 ℕ v_discrete_naturals__cardinality_less_than_c)
private theorem v_cantor_set_times_naturals__cardinality_at_most_c : Cardinal.mk ((ℕ → Bool) × ℕ) ≤ Cardinal.continuum := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_150 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (Cardinal.mk (X × Y) ≤ Cardinal.continuum) ↔ (Cardinal.mk X ≤ Cardinal.continuum) ∧ (Cardinal.mk Y ≤ Cardinal.continuum) := TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_prod_iff
  exact (tr_150 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__cardinality_at_most_c, v_discrete_naturals__cardinality_at_most_c⟩
private theorem v_cantor_set_times_naturals__cardinality_c : Cardinal.mk ((ℕ → Bool) × ℕ) = Cardinal.continuum := by
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_152 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] : ((Cardinal.mk X = Cardinal.continuum) → (Cardinal.mk Y < Cardinal.continuum) → (Cardinal.mk (X × Y) = Cardinal.continuum)) := TopologyByExample.ExactCardinalityTransfers.prod_left_less
  exact ((tr_152 (ℕ → Bool) ℕ) v_cantor_set__cardinality_c v_discrete_naturals__cardinality_less_than_c)
private theorem v_cantor_set_times_naturals__cardinality_less_than_2_to_c : Cardinal.mk ((ℕ → Bool) × ℕ) < 2 ^ Cardinal.continuum := by
  have i_153 (X : Type) [TopologicalSpace X] : (Cardinal.mk X ≤ Cardinal.continuum) → Cardinal.mk X < 2 ^ Cardinal.continuum := by
    intro h1
    exact (TopologyByExample.ltPowerContinuum_of_le_continuum h1 : Cardinal.mk X < 2 ^ Cardinal.continuum)
  exact (i_153 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__cardinality_at_most_c)
private theorem v_cantor_set__cardinality_less_than_c : ¬(Cardinal.mk (ℕ → Bool) < Cardinal.continuum) := by
  have i_154 (X : Type) [TopologicalSpace X] : (Cardinal.mk X = Cardinal.continuum) → ¬(Cardinal.mk X < Cardinal.continuum) := by
    intro h1
    exact (TopologyByExample.cardinalityContinuum_not_less h1 : ¬(Cardinal.mk X < Cardinal.continuum))
  exact (i_154 (ℕ → Bool) v_cantor_set__cardinality_c)
private theorem v_cantor_set_times_naturals__cardinality_less_than_c : ¬(Cardinal.mk ((ℕ → Bool) × ℕ) < Cardinal.continuum) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_155 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (Cardinal.mk (X × Y) < Cardinal.continuum) ↔ (Cardinal.mk X < Cardinal.continuum) ∧ (Cardinal.mk Y < Cardinal.continuum) := TopologyByExample.GapTransfers.cardinalityLessThanContinuum_prod_iff
  exact fun hr ↦ v_cantor_set__cardinality_less_than_c (((tr_155 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set__cech_complete : TopologyByExample.CechCompleteSpace (ℕ → Bool) := by
  have i_156 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) → TopologyByExample.CechCompleteSpace X := by
    intro h1
    exact (TopologyByExample.CechCompleteSpace.of_completelyMetrizable : TopologyByExample.CechCompleteSpace X)
  exact (i_156 (ℕ → Bool) v_cantor_set__completely_metrizable)
private theorem v_discrete_naturals__cech_complete : TopologyByExample.CechCompleteSpace ℕ := by
  have i_158 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) → TopologyByExample.CechCompleteSpace X := by
    intro h1
    exact (TopologyByExample.CechCompleteSpace.of_completelyMetrizable : TopologyByExample.CechCompleteSpace X)
  exact (i_158 ℕ v_discrete_naturals__completely_metrizable)
private theorem v_cantor_set_times_naturals__cech_complete : TopologyByExample.CechCompleteSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_157 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.CechCompleteSpace (X × Y)) ↔ (TopologyByExample.CechCompleteSpace X) ∧ (TopologyByExample.CechCompleteSpace Y) := TopologyByExample.CechCompleteSpace.prod_iff
  exact (tr_157 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__cech_complete, v_discrete_naturals__cech_complete⟩
private theorem v_cantor_set__compact : CompactSpace (ℕ → Bool) := by
  have tr_159 (X : Type) [TopologicalSpace X] : (CompactSpace (ℕ → X)) ↔ (CompactSpace X) := TopologyByExample.compactSpace_pi_nat_iff
  exact (tr_159 Bool).mpr v_finite_discrete__compact
private theorem v_cantor_set__k_omega_1_space : TopologyByExample.CompactTests.KOmega false (ℕ → Bool) := by
  have i_160 (X : Type) [TopologicalSpace X] : (CompactSpace X) → TopologyByExample.CompactTests.KOmega false X := by
    intro h1
    exact (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false X)
  exact (i_160 (ℕ → Bool) v_cantor_set__compact)
private theorem v_finite_discrete__kc_square : TopologyByExample.KCSquare Bool := by
  have i_162 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.KCSquare X := by
    intro h1
    exact (TopologyByExample.kcSquare_of_t2Space : TopologyByExample.KCSquare X)
  exact (i_162 Bool v_finite_discrete__t2)
private theorem v_cantor_set__kc_square : TopologyByExample.KCSquare (ℕ → Bool) := by
  have tr_161 (X : Type) [TopologicalSpace X] : (TopologyByExample.KCSquare (ℕ → X)) ↔ (TopologyByExample.KCSquare X) := TopologyByExample.CorePowerTransfers.kcSquare_pi_nat_iff
  exact (tr_161 Bool).mpr v_finite_discrete__kc_square
private theorem v_cantor_set__cgwh : CompactlyGeneratedSpace (ℕ → Bool) ∧ TopologyByExample.WeakHausdorffSpace (ℕ → Bool) := by
  have i_163 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOmega false X) → (TopologyByExample.KCSquare X) → CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T801 _ _ hn h1 inferInstance) : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)
  exact (i_163 (ℕ → Bool) v_cantor_set__k_omega_1_space v_cantor_set__kc_square)
private theorem v_discrete_naturals__cw_complex : TopologyByExample.CWComplexSpace ℕ := by
  have i_165 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.CWComplexSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.discrete_cwComplexSpace : TopologyByExample.CWComplexSpace X)
  exact (i_165 ℕ v_discrete_naturals__discrete)
private theorem v_discrete_naturals__sequential : SequentialSpace ℕ := by
  have i_166 (X : Type) [TopologicalSpace X] : (TopologyByExample.CWComplexSpace X) → SequentialSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace X)
  exact (i_166 ℕ v_discrete_naturals__cw_complex)
private theorem v_cantor_set_times_naturals__sequential : SequentialSpace ((ℕ → Bool) × ℕ) := by
  have tr_164 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((SequentialSpace X) → (CompactSpace Y) → (T2Space Y) → (FirstCountableTopology Y) → (SequentialSpace (X × Y))) ∧ ((CompactSpace X) → (T2Space X) → (FirstCountableTopology X) → (SequentialSpace Y) → (SequentialSpace (X × Y))) := ⟨fun _ _ _ _ ↦ TopologyByExample.CompactHausdorff.product_sequential_of_compact_t2_firstCountable_right, fun _ _ _ _ ↦ TopologyByExample.CompactHausdorff.product_sequential_of_compact_t2_firstCountable_left⟩
  exact (((tr_164 (ℕ → Bool) ℕ)).2 v_cantor_set__compact v_cantor_set__t2 v_cantor_set__first_countable v_discrete_naturals__sequential)
private theorem v_cantor_set_times_naturals__k2_space : CompactlyGeneratedSpace ((ℕ → Bool) × ℕ) := by
  have i_167 (X : Type) [TopologicalSpace X] : (SequentialSpace X) → CompactlyGeneratedSpace X := by
    intro h1
    exact (TopologyByExample.compactlyGenerated_of_sequential : CompactlyGeneratedSpace X)
  exact (i_167 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__sequential)
private theorem v_cantor_set__kc_space : TopologyByExample.KCSpace (ℕ → Bool) := by
  have tr_169 (X : Type) [TopologicalSpace X] : ((TopologyByExample.KCSpace (ℕ → X)) → (TopologyByExample.KCSquare X)) ∧ ((TopologyByExample.KCSquare X) → (TopologyByExample.KCSpace (ℕ → X))) := ⟨TopologyByExample.CorePowerTransfers.kcSpace_pi_nat_iff_kcSquare.1, TopologyByExample.CorePowerTransfers.kcSpace_pi_nat_iff_kcSquare.2⟩
  exact (((tr_169 Bool)).2 v_finite_discrete__kc_square)
private theorem v_cantor_set__weak_hausdorff : TopologyByExample.WeakHausdorffSpace (ℕ → Bool) := by
  have i_170 (X : Type) [TopologicalSpace X] : (TopologyByExample.KCSpace X) → TopologyByExample.WeakHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.weakHausdorff_of_kc : TopologyByExample.WeakHausdorffSpace X)
  exact (i_170 (ℕ → Bool) v_cantor_set__kc_space)
private theorem v_discrete_naturals__locally_n_euclidean : TopologyByExample.LocalModels.Fixed false ℕ := by
  have i_171 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.LocalModels.Fixed false X := by
    intro h1
    exact (TopologyByExample.LocalModels.fixed_of_discrete : TopologyByExample.LocalModels.Fixed false X)
  exact (i_171 ℕ v_discrete_naturals__discrete)
private theorem v_discrete_naturals__ultraparacompact : TopologyByExample.UltraparacompactSpace ℕ := by
  have i_172 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.UltraparacompactSpace X := by
    intro h1
    exact (TopologyByExample.SmallPropertySets.ultraparacompactSpace_of_discreteTopology : TopologyByExample.UltraparacompactSpace X)
  exact (i_172 ℕ v_discrete_naturals__discrete)
private theorem v_discrete_naturals__kc_space : TopologyByExample.KCSpace ℕ := by
  have i_173 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed false X) → (TopologyByExample.UltraparacompactSpace X) → TopologyByExample.KCSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T808 _ _ hn h1 inferInstance) : TopologyByExample.KCSpace X)
  exact (i_173 ℕ v_discrete_naturals__locally_n_euclidean v_discrete_naturals__ultraparacompact)
private theorem v_discrete_naturals__weak_hausdorff : TopologyByExample.WeakHausdorffSpace ℕ := by
  have i_174 (X : Type) [TopologicalSpace X] : (TopologyByExample.KCSpace X) → TopologyByExample.WeakHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.weakHausdorff_of_kc : TopologyByExample.WeakHausdorffSpace X)
  exact (i_174 ℕ v_discrete_naturals__kc_space)
private theorem v_cantor_set_times_naturals__weak_hausdorff : TopologyByExample.WeakHausdorffSpace ((ℕ → Bool) × ℕ) := by
  have _ : TopologyByExample.WeakHausdorffSpace (ℕ → Bool) := v_cantor_set__weak_hausdorff
  have _ : TopologyByExample.WeakHausdorffSpace ℕ := v_discrete_naturals__weak_hausdorff
  have tr_168 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.WeakHausdorffSpace X] [TopologyByExample.WeakHausdorffSpace Y] : TopologyByExample.WeakHausdorffSpace (X × Y) := TopologyByExample.weakHausdorff_prod
  exact tr_168 (ℕ → Bool) ℕ
private theorem v_cantor_set_times_naturals__cgwh : CompactlyGeneratedSpace ((ℕ → Bool) × ℕ) ∧ TopologyByExample.WeakHausdorffSpace ((ℕ → Bool) × ℕ) := by
  have i_175 (X : Type) [TopologicalSpace X] : (CompactlyGeneratedSpace X) → (TopologyByExample.WeakHausdorffSpace X) → CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X := by
    intro h1 h2
    exact (TopologyByExample.cgwh_of_compactlyGenerated_weakHausdorff : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)
  exact (i_175 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__k2_space v_cantor_set_times_naturals__weak_hausdorff)
private theorem v_cantor_set__linearly_orderable : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
private theorem v_cantor_set__countably_paracompact : TopologyByExample.CountablyParacompactSpace (ℕ → Bool) := by
  have i_176 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.CountablyParacompactSpace X := by
    intro h1
    exact (by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.OrderTopology.countablyParacompactSpace : TopologyByExample.CountablyParacompactSpace X)
  exact (i_176 (ℕ → Bool) v_cantor_set__linearly_orderable)
private theorem v_cantor_set__closed_discrete_continuum : ¬(∃ s : Set (ℕ → Bool), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := by
  have i_177 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → ¬(TopologyByExample.CountablyParacompactSpace X) := by
    intro h1 h2
    exact (TopologyByExample.not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le h2 : ¬(TopologyByExample.CountablyParacompactSpace X))
  exact fun hj ↦ (i_177 (ℕ → Bool) v_cantor_set__separable hj) v_cantor_set__countably_paracompact
private theorem v_cantor_set_times_naturals__separable : TopologicalSpace.SeparableSpace ((ℕ → Bool) × ℕ) := by
  have _ : TopologicalSpace.SeparableSpace (ℕ → Bool) := v_cantor_set__separable
  have _ : TopologicalSpace.SeparableSpace ℕ := v_discrete_naturals__separable
  have tr_178 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.SeparableSpace X] [TopologicalSpace.SeparableSpace Y] : TopologicalSpace.SeparableSpace (X × Y) := inferInstance
  exact tr_178 (ℕ → Bool) ℕ
private theorem v_cantor_set__completely_normal : CompletelyNormalSpace (ℕ → Bool) := by
  have i_180 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → CompletelyNormalSpace X := by
    intro h1
    exact (by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact OrderTopology.completelyNormalSpace : CompletelyNormalSpace X)
  exact (i_180 (ℕ → Bool) v_cantor_set__linearly_orderable)
private theorem v_cantor_set__normal : NormalSpace (ℕ → Bool) := by
  have i_181 (X : Type) [TopologicalSpace X] : (CompletelyNormalSpace X) → NormalSpace X := by
    intro h1
    exact (inferInstance : NormalSpace X)
  exact (i_181 (ℕ → Bool) v_cantor_set__completely_normal)
private theorem v_cantor_set_times_naturals__normal : NormalSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_179 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] : ((DiscreteTopology Y) → (NormalSpace X) → (NormalSpace (X × Y))) ∧ ((DiscreteTopology Y) → (NormalSpace (X × Y)) → (NormalSpace X)) := ⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_right.1⟩
  exact (((tr_179 (ℕ → Bool) ℕ)).1 v_discrete_naturals__discrete v_cantor_set__normal)
private theorem v_cantor_set_times_naturals__closed_discrete_continuum : ¬(∃ s : Set ((ℕ → Bool) × ℕ), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := by
  have i_182 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → ¬(NormalSpace X) := by
    intro h1 h2
    exact (TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le h2 : ¬(NormalSpace X))
  exact fun hj ↦ (i_182 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__separable hj) v_cantor_set_times_naturals__normal
private theorem v_cantor_set__closed_retracts : TopologyByExample.ClosedRetracts (ℕ → Bool) := by
  have i_183 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.ClosedRetracts X := by
    intro h1
    exact (TopologyByExample.closedRetracts_of_t2 : TopologyByExample.ClosedRetracts X)
  exact (i_183 (ℕ → Bool) v_cantor_set__t2)
private theorem v_cantor_set_times_naturals__closed_retracts : TopologyByExample.ClosedRetracts ((ℕ → Bool) × ℕ) := by
  have i_184 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.ClosedRetracts X := by
    intro h1
    exact (TopologyByExample.closedRetracts_of_t2 : TopologyByExample.ClosedRetracts X)
  exact (i_184 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__t2)
private theorem v_cantor_set__coherent : TopologyByExample.CoherentSpace (ℕ → Bool) := by
  have i_185 (X : Type) [TopologicalSpace X] : (RegularSpace X) → TopologyByExample.CoherentSpace X := by
    intro h1
    exact (TopologyByExample.SizeTwoGapResolutions.coherentSpace_of_regular : TopologyByExample.CoherentSpace X)
  exact (i_185 (ℕ → Bool) v_cantor_set__regular)
private theorem v_cantor_set_times_naturals__coherent : TopologyByExample.CoherentSpace ((ℕ → Bool) × ℕ) := by
  have i_186 (X : Type) [TopologicalSpace X] : (RegularSpace X) → TopologyByExample.CoherentSpace X := by
    intro h1
    exact (TopologyByExample.SizeTwoGapResolutions.coherentSpace_of_regular : TopologyByExample.CoherentSpace X)
  exact (i_186 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__regular)
private theorem v_cantor_set__metrizable : TopologicalSpace.MetrizableSpace (ℕ → Bool) := by
  have tr_187 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.MetrizableSpace X) := TopologyByExample.metrizableSpace_pi_nat_iff
  exact (tr_187 Bool).mpr v_finite_discrete__metrizable
private theorem v_cantor_set__monotonically_normal : TopologyByExample.MonotonicallyNormalSpace (ℕ → Bool) := by
  have i_188 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.MonotonicallyNormalSpace X := by
    intro h1
    exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace X)
  exact (i_188 (ℕ → Bool) v_cantor_set__metrizable)
private theorem v_cantor_set__hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace (ℕ → Bool) := by
  have i_189 (X : Type) [TopologicalSpace X] : (TopologyByExample.MonotonicallyNormalSpace X) → TopologyByExample.HereditarilyCollectionwiseNormalSpace X := by
    intro h1
    exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace X)
  exact (i_189 (ℕ → Bool) v_cantor_set__monotonically_normal)
private theorem v_cantor_set__collectionwise_normal : TopologyByExample.CollectionwiseNormalSpace (ℕ → Bool) := by
  have i_190 (X : Type) [TopologicalSpace X] : (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) → TopologyByExample.CollectionwiseNormalSpace X := by
    intro h1
    exact (TopologyByExample.collectionwise_of_hereditary : TopologyByExample.CollectionwiseNormalSpace X)
  exact (i_190 (ℕ → Bool) v_cantor_set__hereditarily_collectionwise_normal)
private theorem v_cantor_set__collectionwise_hausdorff : TopologyByExample.CollectionwiseHausdorffSpace (ℕ → Bool) := by
  have i_191 (X : Type) [TopologicalSpace X] : (TopologyByExample.CollectionwiseNormalSpace X) → TopologyByExample.CollectionwiseHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.collectionwiseHausdorff_of_collectionwise : TopologyByExample.CollectionwiseHausdorffSpace X)
  exact (i_191 (ℕ → Bool) v_cantor_set__collectionwise_normal)
private theorem v_cantor_set_times_naturals__metrizable : TopologicalSpace.MetrizableSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_192 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologicalSpace.MetrizableSpace (X × Y)) ↔ (TopologicalSpace.MetrizableSpace X) ∧ (TopologicalSpace.MetrizableSpace Y) := TopologyByExample.metrizableSpace_prod_iff
  exact (tr_192 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__metrizable, v_discrete_naturals__metrizable⟩
private theorem v_cantor_set_times_naturals__monotonically_normal : TopologyByExample.MonotonicallyNormalSpace ((ℕ → Bool) × ℕ) := by
  have i_193 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.MonotonicallyNormalSpace X := by
    intro h1
    exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace X)
  exact (i_193 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__metrizable)
private theorem v_cantor_set_times_naturals__hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace ((ℕ → Bool) × ℕ) := by
  have i_194 (X : Type) [TopologicalSpace X] : (TopologyByExample.MonotonicallyNormalSpace X) → TopologyByExample.HereditarilyCollectionwiseNormalSpace X := by
    intro h1
    exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace X)
  exact (i_194 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__monotonically_normal)
private theorem v_cantor_set_times_naturals__collectionwise_normal : TopologyByExample.CollectionwiseNormalSpace ((ℕ → Bool) × ℕ) := by
  have i_195 (X : Type) [TopologicalSpace X] : (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) → TopologyByExample.CollectionwiseNormalSpace X := by
    intro h1
    exact (TopologyByExample.collectionwise_of_hereditary : TopologyByExample.CollectionwiseNormalSpace X)
  exact (i_195 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__hereditarily_collectionwise_normal)
private theorem v_cantor_set_times_naturals__collectionwise_hausdorff : TopologyByExample.CollectionwiseHausdorffSpace ((ℕ → Bool) × ℕ) := by
  have i_196 (X : Type) [TopologicalSpace X] : (TopologyByExample.CollectionwiseNormalSpace X) → TopologyByExample.CollectionwiseHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.collectionwiseHausdorff_of_collectionwise : TopologyByExample.CollectionwiseHausdorffSpace X)
  exact (i_196 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__collectionwise_normal)
private theorem v_finite_discrete__noetherian : TopologicalSpace.NoetherianSpace Bool := by
  have i_198 (X : Type) [TopologicalSpace X] : (Finite X) → TopologicalSpace.NoetherianSpace X := by
    intro h1
    exact (inferInstance : TopologicalSpace.NoetherianSpace X)
  exact (i_198 Bool v_finite_discrete__finite)
private theorem v_finite_discrete__compact_open_basis : PrespectralSpace Bool := by
  have i_199 (X : Type) [TopologicalSpace X] : (TopologicalSpace.NoetherianSpace X) → PrespectralSpace X := by
    intro h1
    exact (inferInstance : PrespectralSpace X)
  exact (i_199 Bool v_finite_discrete__noetherian)
private theorem v_cantor_set__compact_open_basis : PrespectralSpace (ℕ → Bool) := by
  have tr_197 (X : Type) [TopologicalSpace X] : ((PrespectralSpace (ℕ → X)) → (PrespectralSpace X)) ∧ ((PrespectralSpace (ℕ → X)) → (CompactSpace X)) ∧ ((PrespectralSpace X) → (CompactSpace X) → (PrespectralSpace (ℕ → X))) := ⟨fun h ↦ (TopologyByExample.prespectralSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.prespectralSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.prespectralSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
  exact ((((tr_197 Bool)).2).2 v_finite_discrete__compact_open_basis v_finite_discrete__compact)
private theorem v_discrete_naturals__zero_dimensional : ZeroDimensionalSpace ℕ := by
  have i_201 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → ZeroDimensionalSpace X := by
    intro h1
    exact (inferInstance : ZeroDimensionalSpace X)
  exact (i_201 ℕ v_discrete_naturals__discrete)
private theorem v_discrete_naturals__compact_open_basis : PrespectralSpace ℕ := by
  have i_202 (X : Type) [TopologicalSpace X] : (ZeroDimensionalSpace X) → (LocallyCompactSpace X) → PrespectralSpace X := by
    intro h1 h2
    exact (TopologyByExample.prespectralSpace_of_zeroDimensional_of_locallyCompact : PrespectralSpace X)
  exact (i_202 ℕ v_discrete_naturals__zero_dimensional v_discrete_naturals__locally_compact)
private theorem v_cantor_set_times_naturals__compact_open_basis : PrespectralSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_200 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (PrespectralSpace (X × Y)) ↔ (PrespectralSpace X) ∧ (PrespectralSpace Y) := TopologyByExample.prespectralSpace_prod_iff
  exact (tr_200 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__compact_open_basis, v_discrete_naturals__compact_open_basis⟩
private theorem v_cantor_set__completely_normal_hausdorff : CompletelyNormalSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) := by
  have i_203 (X : Type) [TopologicalSpace X] : (CompletelyNormalSpace X) → (T2Space X) → CompletelyNormalSpace X ∧ T2Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.intro : CompletelyNormalSpace X ∧ T2Space X)
  exact (i_203 (ℕ → Bool) v_cantor_set__completely_normal v_cantor_set__t2)
private theorem v_cantor_set_times_naturals__completely_normal : CompletelyNormalSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_204 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] : ((DiscreteTopology Y) → (CompletelyNormalSpace X) → (CompletelyNormalSpace (X × Y))) ∧ ((DiscreteTopology Y) → (CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace X)) := ⟨fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_right.1⟩
  exact (((tr_204 (ℕ → Bool) ℕ)).1 v_discrete_naturals__discrete v_cantor_set__completely_normal)
private theorem v_cantor_set_times_naturals__completely_normal_hausdorff : CompletelyNormalSpace ((ℕ → Bool) × ℕ) ∧ T2Space ((ℕ → Bool) × ℕ) := by
  have i_205 (X : Type) [TopologicalSpace X] : (CompletelyNormalSpace X) → (T2Space X) → CompletelyNormalSpace X ∧ T2Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.intro : CompletelyNormalSpace X ∧ T2Space X)
  exact (i_205 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__completely_normal v_cantor_set_times_naturals__t2)
private theorem v_cantor_set__completely_regular : CompletelyRegularSpace (ℕ → Bool) := by
  have tr_206 (X : Type) [TopologicalSpace X] : (CompletelyRegularSpace (ℕ → X)) ↔ (CompletelyRegularSpace X) := TopologyByExample.completelyRegularSpace_pi_nat_iff
  exact (tr_206 Bool).mpr v_finite_discrete__completely_regular
private theorem v_cantor_set_times_naturals__completely_regular : CompletelyRegularSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_207 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (CompletelyRegularSpace (X × Y)) ↔ (CompletelyRegularSpace X) ∧ (CompletelyRegularSpace Y) := TopologyByExample.completelyRegularSpace_prod_iff
  exact (tr_207 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__completely_regular, v_discrete_naturals__completely_regular⟩
private theorem v_finite_discrete__strongly_2_homogeneous : TopologyByExample.StronglyTwoHomogeneousSpace Bool := by
  have i_209 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.StronglyTwoHomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.discrete_stronglyTwoHomogeneous : TopologyByExample.StronglyTwoHomogeneousSpace X)
  exact (i_209 Bool v_finite_discrete__discrete)
private theorem v_finite_discrete__totally_separated : TotallySeparatedSpace Bool := by
  have i_210 (X : Type) [TopologicalSpace X] : (TopologyByExample.StronglyTwoHomogeneousSpace X) → (¬(PreconnectedSpace X)) → TotallySeparatedSpace X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_not_connected_totallySeparated h2 : TotallySeparatedSpace X)
  exact (i_210 Bool v_finite_discrete__strongly_2_homogeneous v_finite_discrete__connected)
private theorem v_cantor_set__totally_separated : TotallySeparatedSpace (ℕ → Bool) := by
  have tr_208 (X : Type) [TopologicalSpace X] : (TotallySeparatedSpace (ℕ → X)) ↔ (TotallySeparatedSpace X) := TopologyByExample.totallySeparatedSpace_pi_nat_iff
  exact (tr_208 Bool).mpr v_finite_discrete__totally_separated
private theorem v_cantor_set__connected_quasicomponents : TopologyByExample.ConnectedQuasicomponents (ℕ → Bool) := by
  have i_211 (X : Type) [TopologicalSpace X] : (TotallySeparatedSpace X) → TopologyByExample.ConnectedQuasicomponents X := by
    intro h1
    exact (TopologyByExample.ConnectedQuasicomponents.of_totallySeparated : TopologyByExample.ConnectedQuasicomponents X)
  exact (i_211 (ℕ → Bool) v_cantor_set__totally_separated)
private theorem v_discrete_naturals__connected_quasicomponents : TopologyByExample.ConnectedQuasicomponents ℕ := by
  have i_213 (X : Type) [TopologicalSpace X] : (ZeroDimensionalSpace X) → TopologyByExample.ConnectedQuasicomponents X := by
    intro h1
    exact (TopologyByExample.ConnectedQuasicomponents.of_zeroDimensional : TopologyByExample.ConnectedQuasicomponents X)
  exact (i_213 ℕ v_discrete_naturals__zero_dimensional)
private theorem v_cantor_set_times_naturals__connected_quasicomponents : TopologyByExample.ConnectedQuasicomponents ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_212 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.ConnectedQuasicomponents (X × Y)) ↔ (TopologyByExample.ConnectedQuasicomponents X) ∧ (TopologyByExample.ConnectedQuasicomponents Y) := TopologyByExample.ConnectedQuasicomponents.prod_iff
  exact (tr_212 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__connected_quasicomponents, v_discrete_naturals__connected_quasicomponents⟩
private theorem v_cantor_set__connected : ¬(PreconnectedSpace (ℕ → Bool)) := by
  have tr_214 (X : Type) [TopologicalSpace X] : (PreconnectedSpace (ℕ → X)) ↔ (PreconnectedSpace X) := TopologyByExample.preconnectedSpace_pi_nat_iff
  exact fun hr ↦ v_finite_discrete__connected ((tr_214 Bool).mp hr)
private theorem v_cantor_set_times_naturals__connected : ¬(PreconnectedSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_215 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (PreconnectedSpace (X × Y)) ↔ (PreconnectedSpace X) ∧ (PreconnectedSpace Y) := TopologyByExample.preconnectedSpace_prod_iff
  exact fun hr ↦ v_cantor_set__connected (((tr_215 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set__contains_beta_nat : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) := by
  have i_216 (X : Type) [TopologicalSpace X] : (TopologyByExample.ContainsBetaNat X) → ¬(CompletelyNormalSpace X) := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal : ¬(CompletelyNormalSpace X))
  exact fun hj ↦ (i_216 (ℕ → Bool) hj) v_cantor_set__completely_normal
private theorem v_cantor_set_times_naturals__contains_beta_nat : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × ℕ)) := by
  have i_217 (X : Type) [TopologicalSpace X] : (TopologyByExample.ContainsBetaNat X) → ¬(CompletelyNormalSpace X) := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal : ¬(CompletelyNormalSpace X))
  exact fun hj ↦ (i_217 ((ℕ → Bool) × ℕ) hj) v_cantor_set_times_naturals__completely_normal
private theorem v_cantor_set__continuum_space : ¬(CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧ PreconnectedSpace (ℕ → Bool)) := by
  have i_218 (X : Type) [TopologicalSpace X] : (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) → PreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.PropertyCombinations.ContinuumSpace.toConnected h1 : PreconnectedSpace X)
  exact fun hj ↦ v_cantor_set__connected (i_218 (ℕ → Bool) hj)
private theorem v_discrete_naturals__compact : ¬(CompactSpace ℕ) := by
  have i_220 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → (CompactSpace X) → Finite X := by
    intro h1 h2
    exact (finite_of_compact_of_discrete : Finite X)
  exact fun hj ↦ v_discrete_naturals__finite (i_220 ℕ v_discrete_naturals__discrete hj)
private theorem v_cantor_set_times_naturals__compact : ¬(CompactSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_219 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (CompactSpace (X × Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y) := TopologyByExample.compactSpace_prod_iff
  exact fun hr ↦ v_discrete_naturals__compact (((tr_219 (ℕ → Bool) ℕ).mp hr).2)
private theorem v_cantor_set_times_naturals__continuum_space : ¬(CompactSpace ((ℕ → Bool) × ℕ) ∧ T2Space ((ℕ → Bool) × ℕ) ∧ PreconnectedSpace ((ℕ → Bool) × ℕ)) := by
  have i_221 (X : Type) [TopologicalSpace X] : (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) → CompactSpace X := by
    intro h1
    exact (TopologyByExample.PropertyCombinations.ContinuumSpace.toCompact h1 : CompactSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__compact (i_221 ((ℕ → Bool) × ℕ) hj)
private theorem v_finite_discrete__contractible : ¬(ContractibleSpace Bool) := by
  have i_223 (X : Type) [TopologicalSpace X] : (ContractibleSpace X) → TopologyByExample.PathPreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.contractible_pathPreconnected : TopologyByExample.PathPreconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__path_connected (i_223 Bool hj)
private theorem v_cantor_set__contractible : ¬(ContractibleSpace (ℕ → Bool)) := by
  have tr_222 (X : Type) [TopologicalSpace X] : (ContractibleSpace (ℕ → X)) ↔ (ContractibleSpace X) := TopologyByExample.GapTransfers.contractibleSpace_power_iff
  exact fun hr ↦ v_finite_discrete__contractible ((tr_222 Bool).mp hr)
private theorem v_cantor_set_times_naturals__contractible : ¬(ContractibleSpace ((ℕ → Bool) × ℕ)) := by
  have tr_224 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : (ContractibleSpace (X × Y)) ↔ (ContractibleSpace X) ∧ (ContractibleSpace Y) := TopologyByExample.PolishSpaces.prod_contractible_iff
  exact fun hr ↦ v_cantor_set__contractible (((tr_224 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_finite_discrete__alexandrov : AlexandrovDiscrete Bool := by
  have i_226 (X : Type) [TopologicalSpace X] : (Finite X) → AlexandrovDiscrete X := by
    intro h1
    exact (Finite.toAlexandrovDiscrete : AlexandrovDiscrete X)
  exact (i_226 Bool v_finite_discrete__finite)
private theorem v_finite_discrete__locally_compact : LocallyCompactSpace Bool := by
  have i_227 (X : Type) [TopologicalSpace X] : (AlexandrovDiscrete X) → LocallyCompactSpace X := by
    intro h1
    exact (inferInstance : LocallyCompactSpace X)
  exact (i_227 Bool v_finite_discrete__alexandrov)
private theorem v_finite_discrete__core_compact : TopologyByExample.CoreCompactSpace Bool := by
  have i_228 (X : Type) [TopologicalSpace X] : (LocallyCompactSpace X) → TopologyByExample.CoreCompactSpace X := by
    intro h1
    exact (TopologyByExample.coreCompactSpace_of_locallyCompactSpace : TopologyByExample.CoreCompactSpace X)
  exact (i_228 Bool v_finite_discrete__locally_compact)
private theorem v_cantor_set__core_compact : TopologyByExample.CoreCompactSpace (ℕ → Bool) := by
  have tr_225 (X : Type) [TopologicalSpace X] : ((TopologyByExample.CoreCompactSpace (ℕ → X)) → (TopologyByExample.CoreCompactSpace X)) ∧ ((TopologyByExample.CoreCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((TopologyByExample.CoreCompactSpace X) → (CompactSpace X) → (TopologyByExample.CoreCompactSpace (ℕ → X))) := ⟨fun h ↦ (TopologyByExample.coreCompactSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.coreCompactSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.coreCompactSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
  exact ((((tr_225 Bool)).2).2 v_finite_discrete__core_compact v_finite_discrete__compact)
private theorem v_discrete_naturals__core_compact : TopologyByExample.CoreCompactSpace ℕ := by
  have i_230 (X : Type) [TopologicalSpace X] : (LocallyCompactSpace X) → TopologyByExample.CoreCompactSpace X := by
    intro h1
    exact (TopologyByExample.coreCompactSpace_of_locallyCompactSpace : TopologyByExample.CoreCompactSpace X)
  exact (i_230 ℕ v_discrete_naturals__locally_compact)
private theorem v_cantor_set_times_naturals__core_compact : TopologyByExample.CoreCompactSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_229 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.CoreCompactSpace (X × Y)) ↔ (TopologyByExample.CoreCompactSpace X) ∧ (TopologyByExample.CoreCompactSpace Y) := TopologyByExample.coreCompactSpace_prod_iff
  exact (tr_229 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__core_compact, v_discrete_naturals__core_compact⟩
private theorem v_cantor_set__countable_network : TopologyByExample.CountableNetwork (ℕ → Bool) := by
  have i_231 (X : Type) [TopologicalSpace X] : (TopologyByExample.CountableKNetwork X) → TopologyByExample.CountableNetwork X := by
    intro h1
    exact (TopologyByExample.CountableKNetwork.network : TopologyByExample.CountableNetwork X)
  exact (i_231 (ℕ → Bool) v_cantor_set__countable_k_network)
private theorem v_cantor_set__cosmic : (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.CountableNetwork (ℕ → Bool) := by
  have i_232 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.CountableNetwork X) → (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X := by
    intro h1 h2
    exact (TopologyByExample.Networks.Cosmic.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)
  exact (i_232 (ℕ → Bool) v_cantor_set__regular_hausdorff v_cantor_set__countable_network)
private theorem v_cantor_set_times_naturals__countable_network : TopologyByExample.CountableNetwork ((ℕ → Bool) × ℕ) := by
  have i_233 (X : Type) [TopologicalSpace X] : (TopologyByExample.CountableKNetwork X) → TopologyByExample.CountableNetwork X := by
    intro h1
    exact (TopologyByExample.CountableKNetwork.network : TopologyByExample.CountableNetwork X)
  exact (i_233 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__countable_k_network)
private theorem v_cantor_set_times_naturals__cosmic : (RegularSpace ((ℕ → Bool) × ℕ) ∧ T2Space ((ℕ → Bool) × ℕ)) ∧ TopologyByExample.CountableNetwork ((ℕ → Bool) × ℕ) := by
  have i_234 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.CountableNetwork X) → (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X := by
    intro h1 h2
    exact (TopologyByExample.Networks.Cosmic.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)
  exact (i_234 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__regular_hausdorff v_cantor_set_times_naturals__countable_network)
private theorem v_cantor_set__countable_chain_condition : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have i_235 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
    intro h1
    exact (TopologyByExample.countableChainCondition_of_separableSpace : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  exact (i_235 (ℕ → Bool) v_cantor_set__separable)
private theorem v_cantor_set_times_naturals__countable_chain_condition : ∀ S : Set (Set ((ℕ → Bool) × ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have i_236 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
    intro h1
    exact (TopologyByExample.countableChainCondition_of_separableSpace : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  exact (i_236 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__separable)
private theorem v_cantor_set__countable_dense_homogeneous : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) := by
  have i_237 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologyByExample.StronglyLocallyHomogeneousSpace X) → TopologyByExample.CountableDenseHomogeneousSpace X := by
    intro h1 h2
    exact (TopologyByExample.HarvestedImplications.cdh_of_completelyMetrizable_stronglyLocallyHomogeneous : TopologyByExample.CountableDenseHomogeneousSpace X)
  exact (i_237 (ℕ → Bool) v_cantor_set__completely_metrizable v_cantor_set__strongly_locally_homogeneous)
private theorem v_cantor_set_times_naturals__countable_dense_homogeneous : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × ℕ) := by
  have tr_238 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((DiscreteTopology X) → (TopologyByExample.CountableDenseHomogeneousSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X × Y))) ∧ ((TopologyByExample.CountableDenseHomogeneousSpace X) → (DiscreteTopology Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X × Y))) := ⟨fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.prod_cdh_of_discrete_cdh, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.prod_cdh_of_cdh_discrete⟩
  exact (((tr_238 (ℕ → Bool) ℕ)).2 v_cantor_set__countable_dense_homogeneous v_discrete_naturals__discrete)
private theorem v_cantor_set__embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem v_cantor_set__countable_dimensional : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) := by
  have i_239 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.CountableDimensionalSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.embeddableInRealLine_countableDimensional : TopologyByExample.CountableDimensionalSpace X)
  exact (i_239 (ℕ → Bool) v_cantor_set__embeddable_in_real_line)
private theorem v_discrete_naturals__countable_dimensional : TopologyByExample.CountableDimensionalSpace ℕ := by
  have i_241 (X : Type) [TopologicalSpace X] : (Countable X) → TopologyByExample.CountableDimensionalSpace X := by
    intro h1
    exact (TopologyByExample.countableDimensionalSpace_of_countable : TopologyByExample.CountableDimensionalSpace X)
  exact (i_241 ℕ v_discrete_naturals__countable)
private theorem v_cantor_set_times_naturals__countable_dimensional : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × ℕ) := by
  have _ : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) := v_cantor_set__countable_dimensional
  have _ : TopologyByExample.CountableDimensionalSpace ℕ := v_discrete_naturals__countable_dimensional
  have tr_240 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.CountableDimensionalSpace X] [TopologyByExample.CountableDimensionalSpace Y] : TopologyByExample.CountableDimensionalSpace (X × Y) := TopologyByExample.PolishSpaces.prod_countableDimensional
  exact tr_240 (ℕ → Bool) ℕ
private theorem v_cantor_set__countable_endomorphisms : ¬(TopologyByExample.CountableEndomorphisms (ℕ → Bool)) := by
  have i_242 (X : Type) [TopologicalSpace X] : (TopologyByExample.CountableEndomorphisms X) → Countable X := by
    intro h1
    exact (TopologyByExample.countable_of_countableEndomorphisms : Countable X)
  exact fun hj ↦ v_cantor_set__countable (i_242 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__countable : ¬(Countable ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_243 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (Countable (X × Y)) ↔ (Countable X) ∧ (Countable Y) := TopologyByExample.countable_prod_iff
  exact fun hr ↦ v_cantor_set__countable (((tr_243 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set_times_naturals__countable_endomorphisms : ¬(TopologyByExample.CountableEndomorphisms ((ℕ → Bool) × ℕ)) := by
  have i_244 (X : Type) [TopologicalSpace X] : (TopologyByExample.CountableEndomorphisms X) → Countable X := by
    intro h1
    exact (TopologyByExample.countable_of_countableEndomorphisms : Countable X)
  exact fun hj ↦ v_cantor_set_times_naturals__countable (i_244 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__lindelof : LindelofSpace (ℕ → Bool) := by
  have i_245 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → LindelofSpace X := by
    intro h1
    exact (inferInstance : LindelofSpace X)
  exact (i_245 (ℕ → Bool) v_cantor_set__second_countable)
private theorem v_cantor_set__countable_extent : ∀ s : Set (ℕ → Bool), ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  have i_246 (X : Type) [TopologicalSpace X] : (LindelofSpace X) → ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
    intro h1
    exact (TopologyByExample.countableExtent_of_lindelofSpace : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  exact (i_246 (ℕ → Bool) v_cantor_set__lindelof)
private theorem v_discrete_naturals__lindelof : LindelofSpace ℕ := by
  have i_248 (X : Type) [TopologicalSpace X] : (Countable X) → LindelofSpace X := by
    intro h1
    exact (inferInstance : LindelofSpace X)
  exact (i_248 ℕ v_discrete_naturals__countable)
private theorem v_cantor_set_times_naturals__lindelof : LindelofSpace ((ℕ → Bool) × ℕ) := by
  have tr_247 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((LindelofSpace X) → (CompactSpace Y) → (LindelofSpace (X × Y))) ∧ ((CompactSpace X) → (LindelofSpace Y) → (LindelofSpace (X × Y))) := ⟨fun _ _ ↦ TopologyByExample.lindelofSpace_prod_of_compactSpace, fun _ _ ↦ TopologyByExample.lindelofSpace_prod_of_compactSpace_left⟩
  exact (((tr_247 (ℕ → Bool) ℕ)).2 v_cantor_set__compact v_discrete_naturals__lindelof)
private theorem v_cantor_set_times_naturals__countable_extent : ∀ s : Set ((ℕ → Bool) × ℕ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  have i_249 (X : Type) [TopologicalSpace X] : (LindelofSpace X) → ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
    intro h1
    exact (TopologyByExample.countableExtent_of_lindelofSpace : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  exact (i_249 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__lindelof)
private theorem v_finite_discrete__bihomogeneous : TopologyByExample.BihomogeneousSpace Bool := by
  have i_251 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.BihomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous : TopologyByExample.BihomogeneousSpace X)
  exact (i_251 Bool v_finite_discrete__admits_topological_group_structure)
private theorem v_finite_discrete__homogeneous : TopologyByExample.HomogeneousSpace Bool := by
  have i_252 (X : Type) [TopologicalSpace X] : (TopologyByExample.BihomogeneousSpace X) → TopologyByExample.HomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.bihomogeneous_homogeneous : TopologyByExample.HomogeneousSpace X)
  exact (i_252 Bool v_finite_discrete__bihomogeneous)
private theorem v_cantor_set__homogeneous : TopologyByExample.HomogeneousSpace (ℕ → Bool) := by
  have _ : TopologyByExample.HomogeneousSpace Bool := v_finite_discrete__homogeneous
  have tr_250 (X : Type) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] : TopologyByExample.HomogeneousSpace (ℕ → X) := TopologyByExample.PolishSpaces.piNat_homogeneous
  exact tr_250 Bool
private theorem v_cantor_set__countable_homeomorphism_group : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool)) := by
  have i_253 (X : Type) [TopologicalSpace X] : (TopologyByExample.HomogeneousSpace X) → (TopologyByExample.CountableHomeomorphismGroup X) → Countable X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.homogeneous_countableHomeo_countable : Countable X)
  exact fun hj ↦ v_cantor_set__countable (i_253 (ℕ → Bool) v_cantor_set__homogeneous hj)
private theorem v_cantor_set_times_naturals__countable_homeomorphism_group : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_254 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((TopologyByExample.CountableHomeomorphismGroup (X × Y)) → (TopologyByExample.CountableHomeomorphismGroup X)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (X × Y)) → (TopologyByExample.CountableHomeomorphismGroup Y)) := ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_countableHomeo_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_countableHomeo_reflects (X := X) (Y := Y)).2)⟩
  exact fun htarget ↦ v_cantor_set__countable_homeomorphism_group (((tr_254 (ℕ → Bool) ℕ)).1 htarget)
private theorem v_cantor_set__countable_pi_character : TopologyByExample.CountablePiCharacter (ℕ → Bool) := by
  have i_255 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.CountablePiCharacter X := by
    intro h1
    exact (TopologyByExample.CountablePiCharacter.of_first : TopologyByExample.CountablePiCharacter X)
  exact (i_255 (ℕ → Bool) v_cantor_set__first_countable)
private theorem v_cantor_set_times_naturals__countable_pi_character : TopologyByExample.CountablePiCharacter ((ℕ → Bool) × ℕ) := by
  have i_256 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.CountablePiCharacter X := by
    intro h1
    exact (TopologyByExample.CountablePiCharacter.of_first : TopologyByExample.CountablePiCharacter X)
  exact (i_256 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__first_countable)
private theorem v_cantor_set__countable_pi_weight : TopologyByExample.CountablePiWeight (ℕ → Bool) := by
  have i_257 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.CountablePiWeight X := by
    intro h1
    exact (TopologyByExample.CountablePiWeight.of_second : TopologyByExample.CountablePiWeight X)
  exact (i_257 (ℕ → Bool) v_cantor_set__second_countable)
private theorem v_discrete_naturals__countable_pi_weight : TopologyByExample.CountablePiWeight ℕ := by
  have i_259 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.CountablePiWeight X := by
    intro h1
    exact (TopologyByExample.CountablePiWeight.of_second : TopologyByExample.CountablePiWeight X)
  exact (i_259 ℕ v_discrete_naturals__second_countable)
private theorem v_cantor_set_times_naturals__countable_pi_weight : TopologyByExample.CountablePiWeight ((ℕ → Bool) × ℕ) := by
  have tr_258 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.CountablePiWeight X) → (TopologyByExample.CountablePiWeight Y) → (TopologyByExample.CountablePiWeight (X × Y))) := TopologyByExample.CountablePiWeight.prod
  exact ((tr_258 (ℕ → Bool) ℕ) v_cantor_set__countable_pi_weight v_discrete_naturals__countable_pi_weight)
private theorem v_finite_discrete__sequentially_compact : SeqCompactSpace Bool := by
  have i_261 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (TopologyByExample.ScatteredSpace X) → SeqCompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.OpenProblemTheorems.seqCompactSpace_of_compact_scattered : SeqCompactSpace X)
  exact (i_261 Bool v_finite_discrete__compact v_finite_discrete__scattered)
private theorem v_cantor_set__sequentially_compact : SeqCompactSpace (ℕ → Bool) := by
  have tr_260 (X : Type) [TopologicalSpace X] : (SeqCompactSpace (ℕ → X)) ↔ (SeqCompactSpace X) := TopologyByExample.seqCompactSpace_pi_nat_iff
  exact (tr_260 Bool).mpr v_finite_discrete__sequentially_compact
private theorem v_cantor_set__finite_homeomorphism_group : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool)) := by
  have i_262 (X : Type) [TopologicalSpace X] : (TopologyByExample.FiniteHomeomorphismGroup X) → TopologyByExample.TorsionHomeomorphismGroup X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.finiteHomeomorphismGroup_torsionHomeomorphismGroup : TopologyByExample.TorsionHomeomorphismGroup X)
  exact fun hj ↦ v_cantor_set__torsion_homeomorphism_group (i_262 (ℕ → Bool) hj)
private theorem v_cantor_set__countable_sets_closed : ¬(TopologyByExample.CountableSetsClosed (ℕ → Bool)) := by
  have i_263 (X : Type) [TopologicalSpace X] : (TopologyByExample.CountableSetsClosed X) → (SeqCompactSpace X) → TopologyByExample.FiniteHomeomorphismGroup X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T562 _ _ inferInstance hn inferInstance) : TopologyByExample.FiniteHomeomorphismGroup X)
  exact fun hj ↦ v_cantor_set__finite_homeomorphism_group (i_263 (ℕ → Bool) hj v_cantor_set__sequentially_compact)
private theorem v_finite_discrete__has_cofinite_topology : TopologyByExample.HasCofiniteTopology Bool := by
  have i_266 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → (Finite X) → TopologyByExample.HasCofiniteTopology X := by
    intro h1 h2
    exact (TopologyByExample.HasCofiniteTopology.of_finite_discrete : TopologyByExample.HasCofiniteTopology X)
  exact (i_266 Bool v_finite_discrete__discrete v_finite_discrete__finite)
private theorem v_finite_discrete__t1 : T1Space Bool := by
  have i_267 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasCofiniteTopology X) → T1Space X := by
    intro h1
    exact (TopologyByExample.HasCofiniteTopology.t1 : T1Space X)
  exact (i_267 Bool v_finite_discrete__has_cofinite_topology)
private theorem v_cantor_set__t1 : T1Space (ℕ → Bool) := by
  have tr_265 (X : Type) [TopologicalSpace X] : (T1Space (ℕ → X)) ↔ (T1Space X) := TopologyByExample.t1Space_pi_nat_iff
  exact (tr_265 Bool).mpr v_finite_discrete__t1
private theorem v_discrete_naturals__strongly_2_homogeneous : TopologyByExample.StronglyTwoHomogeneousSpace ℕ := by
  have i_268 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.StronglyTwoHomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.discrete_stronglyTwoHomogeneous : TopologyByExample.StronglyTwoHomogeneousSpace X)
  exact (i_268 ℕ v_discrete_naturals__discrete)
private theorem v_discrete_naturals__van_douwen_d_space : TopologyByExample.VanDouwenDSpace (ℕ) := by
  have i_269 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.VanDouwenDSpace (X) := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_4 _ _ inferInstance hn) : TopologyByExample.VanDouwenDSpace (X))
  exact (i_269 ℕ v_discrete_naturals__discrete)
private theorem v_discrete_naturals__t1 : T1Space ℕ := by
  have i_270 (X : Type) [TopologicalSpace X] : (TopologyByExample.StronglyTwoHomogeneousSpace X) → (TopologyByExample.VanDouwenDSpace (X)) → T1Space X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T724 _ _ inferInstance hn h2) : T1Space X)
  exact (i_270 ℕ v_discrete_naturals__strongly_2_homogeneous v_discrete_naturals__van_douwen_d_space)
private theorem v_cantor_set_times_naturals__t1 : T1Space ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_264 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (T1Space (X × Y)) ↔ (T1Space X) ∧ (T1Space Y) := TopologyByExample.t1Space_prod_iff
  exact (tr_264 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__t1, v_discrete_naturals__t1⟩
private theorem v_cantor_set__hereditarily_separable : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) := by
  have i_272 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.HereditarilySeparableSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace X)
  exact (i_272 (ℕ → Bool) v_cantor_set__second_countable)
private theorem v_cantor_set__countable_tightness : TopologyByExample.CountablyTightSpace (ℕ → Bool) := by
  have i_273 (X : Type) [TopologicalSpace X] : (TopologyByExample.HereditarilySeparableSpace X) → TopologyByExample.CountablyTightSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight : TopologyByExample.CountablyTightSpace X)
  exact (i_273 (ℕ → Bool) v_cantor_set__hereditarily_separable)
private theorem v_discrete_naturals__hereditarily_separable : TopologyByExample.HereditarilySeparableSpace ℕ := by
  have i_274 (X : Type) [TopologicalSpace X] : (Countable X) → TopologyByExample.HereditarilySeparableSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.countable_hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace X)
  exact (i_274 ℕ v_discrete_naturals__countable)
private theorem v_discrete_naturals__countable_tightness : TopologyByExample.CountablyTightSpace ℕ := by
  have i_275 (X : Type) [TopologicalSpace X] : (TopologyByExample.HereditarilySeparableSpace X) → TopologyByExample.CountablyTightSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight : TopologyByExample.CountablyTightSpace X)
  exact (i_275 ℕ v_discrete_naturals__hereditarily_separable)
private theorem v_cantor_set_times_naturals__countable_tightness : TopologyByExample.CountablyTightSpace ((ℕ → Bool) × ℕ) := by
  have tr_271 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((CompactSpace X) → (T2Space X) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablyTightSpace Y) → (TopologyByExample.CountablyTightSpace (X × Y))) ∧ ((CompactSpace Y) → (T2Space Y) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablyTightSpace Y) → (TopologyByExample.CountablyTightSpace (X × Y))) := ⟨fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact TopologyByExample.CompactHausdorff.product_countablyTight_of_compact_t2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.Homeomorph.countablyTightSpace_iff (Homeomorph.prodComm X Y)).mpr TopologyByExample.CompactHausdorff.product_countablyTight_of_compact_t2⟩
  exact (((tr_271 (ℕ → Bool) ℕ)).1 v_cantor_set__compact v_cantor_set__t2 v_cantor_set__countable_tightness v_discrete_naturals__countable_tightness)
private theorem v_cantor_set_times_naturals__discrete : ¬(DiscreteTopology ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_276 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] : ((DiscreteTopology (X × Y)) → (DiscreteTopology X)) := fun _ ↦ TopologyByExample.discreteTopology_of_prod_left (Y := Y)
  exact fun htarget ↦ v_cantor_set__discrete ((tr_276 (ℕ → Bool) ℕ) htarget)
private theorem v_cantor_set_times_naturals__countable_sets_closed : ¬(TopologyByExample.CountableSetsClosed ((ℕ → Bool) × ℕ)) := by
  have i_277 (X : Type) [TopologicalSpace X] : (T1Space X) → (TopologyByExample.CountableSetsClosed X) → (TopologyByExample.CountablyTightSpace X) → DiscreteTopology X := by
    intro h1 h2 h3
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f14_1 _ _ inferInstance inferInstance inferInstance hn) : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set_times_naturals__discrete (i_277 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__t1 hj v_cantor_set_times_naturals__countable_tightness)
private theorem v_cantor_set__hereditarily_lindelof : HereditarilyLindelofSpace (ℕ → Bool) := by
  have i_278 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → HereditarilyLindelofSpace X := by
    intro h1
    exact (inferInstance : HereditarilyLindelofSpace X)
  exact (i_278 (ℕ → Bool) v_cantor_set__second_countable)
private theorem v_cantor_set__countable_spread : TopologyByExample.CountableSpread (ℕ → Bool) := by
  have i_279 (X : Type) [TopologicalSpace X] : (HereditarilyLindelofSpace X) → TopologyByExample.CountableSpread X := by
    intro h1
    exact (TopologyByExample.countableSpread_of_hereditarilyLindelof : TopologyByExample.CountableSpread X)
  exact (i_279 (ℕ → Bool) v_cantor_set__hereditarily_lindelof)
private theorem v_cantor_set_times_naturals__hereditarily_separable : TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × ℕ) := by
  have tr_280 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.HereditarilySeparableSpace X) → (SecondCountableTopology Y) → (TopologyByExample.HereditarilySeparableSpace (X × Y))) ∧ ((SecondCountableTopology X) → (TopologyByExample.HereditarilySeparableSpace Y) → (TopologyByExample.HereditarilySeparableSpace (X × Y))) := ⟨fun _ _ ↦ TopologyByExample.CompactHausdorff.product_hereditarilySeparable_of_secondCountable_right, fun _ _ ↦ TopologyByExample.CompactHausdorff.product_hereditarilySeparable_of_secondCountable_left⟩
  exact (((tr_280 (ℕ → Bool) ℕ)).1 v_cantor_set__hereditarily_separable v_discrete_naturals__second_countable)
private theorem v_cantor_set_times_naturals__countable_spread : TopologyByExample.CountableSpread ((ℕ → Bool) × ℕ) := by
  have i_281 (X : Type) [TopologicalSpace X] : (TopologyByExample.HereditarilySeparableSpace X) → TopologyByExample.CountableSpread X := by
    intro h1
    exact (TopologyByExample.countableSpread_of_hereditarilySeparable : TopologyByExample.CountableSpread X)
  exact (i_281 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__hereditarily_separable)
private theorem v_cantor_set__countably_infinite : ¬(Cardinal.mk (ℕ → Bool) = Cardinal.aleph0) := by
  have i_282 (X : Type) [TopologicalSpace X] : (Cardinal.mk X = Cardinal.aleph0) → Countable X := by
    intro h1
    exact (TopologyByExample.countable_of_cardinalityAleph0 h1 : Countable X)
  exact fun hj ↦ v_cantor_set__countable (i_282 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__countably_infinite : ¬(Cardinal.mk ((ℕ → Bool) × ℕ) = Cardinal.aleph0) := by
  have i_283 (X : Type) [TopologicalSpace X] : (Cardinal.mk X = Cardinal.aleph0) → Countable X := by
    intro h1
    exact (TopologyByExample.countable_of_cardinalityAleph0 h1 : Countable X)
  exact fun hj ↦ v_cantor_set_times_naturals__countable (i_283 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__countably_metacompact : TopologyByExample.CountablyMetacompactSpace (ℕ → Bool) := by
  have i_284 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.CountablyMetacompactSpace X := by
    intro h1
    exact (by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.OrderTopology.countablyMetacompactSpace : TopologyByExample.CountablyMetacompactSpace X)
  exact (i_284 (ℕ → Bool) v_cantor_set__linearly_orderable)
private theorem v_discrete_naturals__countably_metacompact : TopologyByExample.CountablyMetacompactSpace ℕ := by
  have i_286 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.CountablyMetacompactSpace X := by
    intro h1
    exact (by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.OrderTopology.countablyMetacompactSpace : TopologyByExample.CountablyMetacompactSpace X)
  exact (i_286 ℕ v_discrete_naturals__linearly_orderable)
private theorem v_cantor_set_times_naturals__countably_metacompact : TopologyByExample.CountablyMetacompactSpace ((ℕ → Bool) × ℕ) := by
  have tr_285 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.CountablyMetacompactSpace X) → (CompactSpace Y) → (TopologyByExample.CountablyMetacompactSpace (X × Y))) ∧ ((CompactSpace X) → (TopologyByExample.CountablyMetacompactSpace Y) → (TopologyByExample.CountablyMetacompactSpace (X × Y))) := ⟨fun _ _ ↦ TopologyByExample.countablyMetacompactSpace_prod_compact, fun _ _ ↦ TopologyByExample.countablyMetacompactSpace_compact_prod⟩
  exact (((tr_285 (ℕ → Bool) ℕ)).2 v_cantor_set__compact v_discrete_naturals__countably_metacompact)
private theorem v_cantor_set_times_naturals__countably_paracompact : TopologyByExample.CountablyParacompactSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_287 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] : ((DiscreteTopology Y) → (TopologyByExample.CountablyParacompactSpace X) → (TopologyByExample.CountablyParacompactSpace (X × Y))) ∧ ((DiscreteTopology Y) → (TopologyByExample.CountablyParacompactSpace (X × Y)) → (TopologyByExample.CountablyParacompactSpace X)) := ⟨fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_right.1⟩
  exact (((tr_287 (ℕ → Bool) ℕ)).1 v_discrete_naturals__discrete v_cantor_set__countably_paracompact)
private theorem v_cantor_set__perfectly_normal : PerfectlyNormalSpace (ℕ → Bool) := by
  have i_288 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → PerfectlyNormalSpace X := by
    intro h1
    exact (inferInstance : PerfectlyNormalSpace X)
  exact (i_288 (ℕ → Bool) v_cantor_set__metrizable)
private theorem v_cantor_set__cozero_complemented : TopologyByExample.CozeroComplementedSpace (ℕ → Bool) := by
  have i_289 (X : Type) [TopologicalSpace X] : (PerfectlyNormalSpace X) → TopologyByExample.CozeroComplementedSpace X := by
    intro h1
    exact (TopologyByExample.perfectlyNormal_cozeroComplemented : TopologyByExample.CozeroComplementedSpace X)
  exact (i_289 (ℕ → Bool) v_cantor_set__perfectly_normal)
private theorem v_cantor_set_times_naturals__perfectly_normal : PerfectlyNormalSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_290 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] : ((DiscreteTopology Y) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace (X × Y))) ∧ ((DiscreteTopology Y) → (PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace X)) := ⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_right.1⟩
  exact (((tr_290 (ℕ → Bool) ℕ)).1 v_discrete_naturals__discrete v_cantor_set__perfectly_normal)
private theorem v_cantor_set_times_naturals__cozero_complemented : TopologyByExample.CozeroComplementedSpace ((ℕ → Bool) × ℕ) := by
  have i_291 (X : Type) [TopologicalSpace X] : (PerfectlyNormalSpace X) → TopologyByExample.CozeroComplementedSpace X := by
    intro h1
    exact (TopologyByExample.perfectlyNormal_cozeroComplemented : TopologyByExample.CozeroComplementedSpace X)
  exact (i_291 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__perfectly_normal)
private theorem v_cantor_set__cut_point_space : ¬(TopologyByExample.CutPointSpace (ℕ → Bool)) := by
  have i_292 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T1Space X) → ¬(TopologyByExample.CutPointSpace X) := by
    intro h1 h2
    exact (TopologyByExample.ForbiddenTriples.not_cutPointSpace_of_compact_t1 : ¬(TopologyByExample.CutPointSpace X))
  exact (i_292 (ℕ → Bool) v_cantor_set__compact v_cantor_set__t1)
private theorem v_cantor_set_times_naturals__has_cut_point : ¬(TopologyByExample.HasCutPoint ((ℕ → Bool) × ℕ)) := by
  have tr_293 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.HasCutPoint (X × Y)) → (Subsingleton X) ∨ (Subsingleton Y)) := TopologyByExample.subsingleton_factor_of_hasCutPoint
  exact fun htarget ↦ Or.elim ((tr_293 (ℕ → Bool) ℕ) htarget) (fun h ↦ v_cantor_set__subsingleton h) (fun h ↦ v_discrete_naturals__subsingleton h)
private theorem v_cantor_set_times_naturals__cut_point_space : ¬(TopologyByExample.CutPointSpace ((ℕ → Bool) × ℕ)) := by
  have i_294 (X : Type) [TopologicalSpace X] : (TopologyByExample.CutPointSpace X) → TopologyByExample.HasCutPoint X := by
    intro h1
    exact (TopologyByExample.CutPointSpace.hasCutPoint : TopologyByExample.HasCutPoint X)
  exact fun hj ↦ v_cantor_set_times_naturals__has_cut_point (i_294 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__locally_connected : ¬(LocallyConnectedSpace (ℕ → Bool)) := by
  have tr_295 (X : Type) [TopologicalSpace X] : ((LocallyConnectedSpace (ℕ → X)) → (LocallyConnectedSpace X)) ∧ ((LocallyConnectedSpace (ℕ → X)) → (PreconnectedSpace X)) ∧ ((LocallyConnectedSpace X) → (PreconnectedSpace X) → (LocallyConnectedSpace (ℕ → X))) := ⟨fun h ↦ (TopologyByExample.locallyConnectedSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyConnectedSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyConnectedSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
  exact fun htarget ↦ v_finite_discrete__connected ((((tr_295 Bool)).2).1 htarget)
private theorem v_cantor_set__cw_complex : ¬(TopologyByExample.CWComplexSpace (ℕ → Bool)) := by
  have i_296 (X : Type) [TopologicalSpace X] : (TopologyByExample.CWComplexSpace X) → LocallyConnectedSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace X)
  exact fun hj ↦ v_cantor_set__locally_connected (i_296 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__locally_connected : ¬(LocallyConnectedSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_297 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (LocallyConnectedSpace (X × Y)) ↔ (LocallyConnectedSpace X) ∧ (LocallyConnectedSpace Y) := TopologyByExample.locallyConnectedSpace_prod_iff
  exact fun hr ↦ v_cantor_set__locally_connected (((tr_297 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set_times_naturals__cw_complex : ¬(TopologyByExample.CWComplexSpace ((ℕ → Bool) × ℕ)) := by
  have i_298 (X : Type) [TopologicalSpace X] : (TopologyByExample.CWComplexSpace X) → LocallyConnectedSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__locally_connected (i_298 ((ℕ → Bool) × ℕ) hj)
private theorem v_finite_discrete__d_space : TopologyByExample.DSpace Bool := by
  have i_300 (X : Type) [TopologicalSpace X] : (T1Space X) → TopologyByExample.DSpace X := by
    intro h1
    exact (TopologyByExample.dSpace_of_t1Space : TopologyByExample.DSpace X)
  exact (i_300 Bool v_finite_discrete__t1)
private theorem v_cantor_set__d_space : TopologyByExample.DSpace (ℕ → Bool) := by
  have tr_299 (X : Type) [TopologicalSpace X] : (TopologyByExample.DSpace (ℕ → X)) ↔ (TopologyByExample.DSpace X) := TopologyByExample.dSpace_countablePower_iff
  exact (tr_299 Bool).mpr v_finite_discrete__d_space
private theorem v_discrete_naturals__d_space : TopologyByExample.DSpace ℕ := by
  have i_302 (X : Type) [TopologicalSpace X] : (T1Space X) → TopologyByExample.DSpace X := by
    intro h1
    exact (TopologyByExample.dSpace_of_t1Space : TopologyByExample.DSpace X)
  exact (i_302 ℕ v_discrete_naturals__t1)
private theorem v_cantor_set_times_naturals__d_space : TopologyByExample.DSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_301 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.DSpace (X × Y)) ↔ (TopologyByExample.DSpace X) ∧ (TopologyByExample.DSpace Y) := TopologyByExample.dSpace_prod_iff
  exact (tr_301 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__d_space, v_discrete_naturals__d_space⟩
private theorem v_cantor_set__developable : TopologyByExample.Develop.Developable (ℕ → Bool) := by
  have i_303 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.Develop.Developable X := by
    intro h1
    exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable X)
  exact (i_303 (ℕ → Bool) v_cantor_set__metrizable)
private theorem v_cantor_set_times_naturals__developable : TopologyByExample.Develop.Developable ((ℕ → Bool) × ℕ) := by
  have i_304 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.Develop.Developable X := by
    intro h1
    exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable X)
  exact (i_304 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__metrizable)
private theorem v_cantor_set__dieudonne_complete : TopologyByExample.DieudonneCompleteSpace (ℕ → Bool) := by
  have i_305 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) → TopologyByExample.DieudonneCompleteSpace X := by
    intro h1
    exact (TopologyByExample.dieudonneComplete_of_completelyMetrizable : TopologyByExample.DieudonneCompleteSpace X)
  exact (i_305 (ℕ → Bool) v_cantor_set__completely_metrizable)
private theorem v_cantor_set_times_naturals__dieudonne_complete : TopologyByExample.DieudonneCompleteSpace ((ℕ → Bool) × ℕ) := by
  have i_306 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) → TopologyByExample.DieudonneCompleteSpace X := by
    intro h1
    exact (TopologyByExample.dieudonneComplete_of_completelyMetrizable : TopologyByExample.DieudonneCompleteSpace X)
  exact (i_306 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__completely_metrizable)
private theorem v_cantor_set__dim_at_most_one : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) := by
  have i_307 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.DimAtMostOneSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne : TopologyByExample.DimAtMostOneSpace X)
  exact (i_307 (ℕ → Bool) v_cantor_set__embeddable_in_real_line)
private theorem v_finite_discrete__zero_dimensional : ZeroDimensionalSpace Bool := by
  have i_310 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → ZeroDimensionalSpace X := by
    intro h1
    exact (inferInstance : ZeroDimensionalSpace X)
  exact (i_310 Bool v_finite_discrete__discrete)
private theorem v_cantor_set__zero_dimensional : ZeroDimensionalSpace (ℕ → Bool) := by
  have tr_309 (X : Type) [TopologicalSpace X] : (ZeroDimensionalSpace (ℕ → X)) ↔ (ZeroDimensionalSpace X) := TopologyByExample.zeroDimensionalSpace_pi_nat_iff
  exact (tr_309 Bool).mpr v_finite_discrete__zero_dimensional
private theorem v_cantor_set_times_naturals__zero_dimensional : ZeroDimensionalSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_308 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (ZeroDimensionalSpace (X × Y)) ↔ (ZeroDimensionalSpace X) ∧ (ZeroDimensionalSpace Y) := TopologyByExample.zeroDimensionalSpace_prod_iff
  exact (tr_308 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__zero_dimensional, v_discrete_naturals__zero_dimensional⟩
private theorem v_cantor_set_times_naturals__dim_at_most_one : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × ℕ) := by
  have i_311 (X : Type) [TopologicalSpace X] : (LindelofSpace X) → (ZeroDimensionalSpace X) → TopologyByExample.DimAtMostOneSpace X := by
    intro h1 h2
    exact (TopologyByExample.PolishSpaces.zeroDimensional_lindelof_dimAtMostOne : TopologyByExample.DimAtMostOneSpace X)
  exact (i_311 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__lindelof v_cantor_set_times_naturals__zero_dimensional)
private theorem v_finite_discrete__biconnected : ¬(TopologyByExample.BiconnectedSpace Bool) := by
  have i_313 (X : Type) [TopologicalSpace X] : (TopologyByExample.BiconnectedSpace X) → PreconnectedSpace X := by
    intro h1
    exact (inferInstance : PreconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__connected (i_313 Bool hj)
private theorem v_finite_discrete__has_dispersion_point : ¬(TopologyByExample.HasDispersionPoint Bool) := by
  have i_314 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasDispersionPoint X) → TopologyByExample.BiconnectedSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.BiconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__biconnected (i_314 Bool hj)
private theorem v_cantor_set__has_dispersion_point : ¬(TopologyByExample.HasDispersionPoint (ℕ → Bool)) := by
  have tr_312 (X : Type) [TopologicalSpace X] : ((TopologyByExample.HasDispersionPoint (ℕ → X)) → (TopologyByExample.HasDispersionPoint X)) ∧ ((TopologyByExample.HasDispersionPoint (ℕ → X)) → (Subsingleton X)) ∧ ((TopologyByExample.HasDispersionPoint X) → (Subsingleton X) → (TopologyByExample.HasDispersionPoint (ℕ → X))) := ⟨fun h ↦ by obtain ⟨h1, h2⟩ := TopologyByExample.CorePowerTransfers.hasDispersionPoint_pi_nat_iff.1 h; exact TopologyByExample.HasDispersionPoint.of_subsingleton, fun h ↦ (TopologyByExample.CorePowerTransfers.hasDispersionPoint_pi_nat_iff.1 h).2, fun h1 h2 ↦ TopologyByExample.CorePowerTransfers.hasDispersionPoint_pi_nat_iff.2 ⟨let ⟨p, _⟩ := h1.exists_point; ⟨p⟩, h2⟩⟩
  exact fun htarget ↦ v_finite_discrete__has_dispersion_point (((tr_312 Bool)).1 htarget)
private theorem v_cantor_set__dispersion_free : ¬ TopologyByExample.HasDispersionPoint (ℕ → Bool) := by
  have i_315 (X : Type) [TopologicalSpace X] : (¬(TopologyByExample.HasDispersionPoint X)) → ¬ TopologyByExample.HasDispersionPoint X := by
    intro h1
    exact (‹¬ TopologyByExample.HasDispersionPoint X› : ¬ TopologyByExample.HasDispersionPoint X)
  exact (i_315 (ℕ → Bool) v_cantor_set__has_dispersion_point)
private theorem v_cantor_set_times_naturals__has_dispersion_point : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × ℕ)) := by
  have tr_316 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.HasDispersionPoint (X × Y)) → (TopologyByExample.HasDispersionPoint X)) ∧ ((TopologyByExample.HasDispersionPoint (X × Y)) → (TopologyByExample.HasDispersionPoint Y)) := ⟨fun h ↦ @TopologyByExample.CoreProductTransfers.hasDispersionPoint_of_prod_left X Y _ _ h, fun h ↦ @TopologyByExample.CoreProductTransfers.hasDispersionPoint_of_prod_right X Y _ _ h⟩
  exact fun htarget ↦ v_cantor_set__has_dispersion_point (((tr_316 (ℕ → Bool) ℕ)).1 htarget)
private theorem v_cantor_set_times_naturals__dispersion_free : ¬ TopologyByExample.HasDispersionPoint ((ℕ → Bool) × ℕ) := by
  have i_317 (X : Type) [TopologicalSpace X] : (¬(TopologyByExample.HasDispersionPoint X)) → ¬ TopologyByExample.HasDispersionPoint X := by
    intro h1
    exact (‹¬ TopologyByExample.HasDispersionPoint X› : ¬ TopologyByExample.HasDispersionPoint X)
  exact (i_317 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__has_dispersion_point)
private theorem v_cantor_set__door : ¬(TopologyByExample.DoorSpace (ℕ → Bool)) := by
  have i_318 (X : Type) [TopologicalSpace X] : (TopologyByExample.DoorSpace X) → (T2Space X) → (¬(DiscreteTopology X)) → TopologyByExample.AlmostDiscreteSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.DoorSpace.almostDiscrete h3 : TopologyByExample.AlmostDiscreteSpace X)
  exact fun hj ↦ v_cantor_set__almost_discrete (i_318 (ℕ → Bool) hj v_cantor_set__t2 v_cantor_set__discrete)
private theorem v_cantor_set_times_naturals__door : ¬(TopologyByExample.DoorSpace ((ℕ → Bool) × ℕ)) := by
  have i_319 (X : Type) [TopologicalSpace X] : (TopologyByExample.DoorSpace X) → (T2Space X) → (¬(DiscreteTopology X)) → TopologyByExample.AlmostDiscreteSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.DoorSpace.almostDiscrete h3 : TopologyByExample.AlmostDiscreteSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__almost_discrete (i_319 ((ℕ → Bool) × ℕ) hj v_cantor_set_times_naturals__t2 v_cantor_set_times_naturals__discrete)
private theorem v_cantor_set__dowker : ¬(TopologyByExample.DowkerSpace ((ℕ → Bool))) := by
  have i_320 (X : Type) [TopologicalSpace X] : (TopologyByExample.DowkerSpace (X)) → ¬(TopologyByExample.CountablyParacompactSpace X) := by
    intro h1
    exact (TopologyByExample.DowkerSpace.not_countablyParacompact h1 : ¬(TopologyByExample.CountablyParacompactSpace X))
  exact fun hj ↦ (i_320 (ℕ → Bool) hj) v_cantor_set__countably_paracompact
private theorem v_cantor_set_times_naturals__dowker : ¬(TopologyByExample.DowkerSpace (((ℕ → Bool) × ℕ))) := by
  have i_321 (X : Type) [TopologicalSpace X] : (TopologyByExample.DowkerSpace (X)) → ¬(TopologyByExample.CountablyParacompactSpace X) := by
    intro h1
    exact (TopologyByExample.DowkerSpace.not_countablyParacompact h1 : ¬(TopologyByExample.CountablyParacompactSpace X))
  exact fun hj ↦ (i_321 ((ℕ → Bool) × ℕ) hj) v_cantor_set_times_naturals__countably_paracompact
private theorem v_cantor_set__embeddable_in_euclidean_space : TopologyByExample.EuclideanEmbeddable (ℕ → Bool) := by
  have i_322 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.EuclideanEmbeddable X := by
    intro h1
    exact (TopologyByExample.EuclideanEmbeddable.of_real_line : TopologyByExample.EuclideanEmbeddable X)
  exact (i_322 (ℕ → Bool) v_cantor_set__embeddable_in_real_line)
private theorem v_discrete_naturals__embeddable_in_euclidean_space : TopologyByExample.EuclideanEmbeddable ℕ := by
  have i_324 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.EuclideanEmbeddable X := by
    intro h1
    exact (TopologyByExample.EuclideanEmbeddable.of_real_line : TopologyByExample.EuclideanEmbeddable X)
  exact (i_324 ℕ v_discrete_naturals__embeddable_in_real_line)
private theorem v_cantor_set_times_naturals__embeddable_in_euclidean_space : TopologyByExample.EuclideanEmbeddable ((ℕ → Bool) × ℕ) := by
  have tr_323 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.EuclideanEmbeddable X) → (TopologyByExample.EuclideanEmbeddable Y) → (TopologyByExample.EuclideanEmbeddable (X × Y))) := TopologyByExample.EuclideanEmbeddable.prod
  exact ((tr_323 (ℕ → Bool) ℕ) v_cantor_set__embeddable_in_euclidean_space v_discrete_naturals__embeddable_in_euclidean_space)
private theorem v_cantor_set_times_naturals__embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × ℕ) := by
  have i_325 (X : Type) [TopologicalSpace X] : (ZeroDimensionalSpace X) → (SecondCountableTopology X) → (T1Space X) → TopologyByExample.EmbeddableInRealLine X := by
    intro h1 h2 h3
    exact (TopologyByExample.PolishSpaces.zeroDimensional_secondCountable_t1_embeddableInRealLine : TopologyByExample.EmbeddableInRealLine X)
  exact (i_325 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__zero_dimensional v_cantor_set_times_naturals__second_countable v_cantor_set_times_naturals__t1)
private theorem v_cantor_set__embedded_arc_connected : ¬(TopologyByExample.EmbeddedArcs.Connected (ℕ → Bool)) := by
  have i_326 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddedArcs.Connected X) → TopologyByExample.ArcConnectedSpace X := by
    intro h1
    exact (TopologyByExample.EmbeddedArcs.arc : TopologyByExample.ArcConnectedSpace X)
  exact fun hj ↦ v_cantor_set__arc_connected (i_326 (ℕ → Bool) hj)
private theorem v_cantor_set__ultraparacompact : TopologyByExample.UltraparacompactSpace (ℕ → Bool) := by
  have i_328 (X : Type) [TopologicalSpace X] : (ZeroDimensionalSpace X) → (LindelofSpace X) → TopologyByExample.UltraparacompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.ultra_of_zero_lindelof : TopologyByExample.UltraparacompactSpace X)
  exact (i_328 (ℕ → Bool) v_cantor_set__zero_dimensional v_cantor_set__lindelof)
private theorem v_cantor_set_times_naturals__ultraparacompact : TopologyByExample.UltraparacompactSpace ((ℕ → Bool) × ℕ) := by
  have tr_327 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.UltraparacompactSpace X) → (DiscreteTopology Y) → (TopologyByExample.UltraparacompactSpace (X × Y))) := fun h h' ↦ by let := h; let := h'; exact TopologyByExample.ultra_prod
  exact ((tr_327 (ℕ → Bool) ℕ) v_cantor_set__ultraparacompact v_discrete_naturals__discrete)
private theorem v_cantor_set_times_naturals__embedded_arc_connected : ¬(TopologyByExample.EmbeddedArcs.Connected ((ℕ → Bool) × ℕ)) := by
  have i_329 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddedArcs.Connected X) → (TopologyByExample.UltraparacompactSpace X) → LocallyConnectedSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T556 _ _ inferInstance hn inferInstance) : LocallyConnectedSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__locally_connected (i_329 ((ℕ → Bool) × ℕ) hj v_cantor_set_times_naturals__ultraparacompact)
private theorem v_finite_discrete__eberlein_compact : TopologyByExample.EberleinCompactSpace Bool := by
  have i_331 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (TopologicalSpace.MetrizableSpace X) → TopologyByExample.EberleinCompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.CompactHausdorff.compact_metrizable_eberleinCompact : TopologyByExample.EberleinCompactSpace X)
  exact (i_331 Bool v_finite_discrete__compact v_finite_discrete__metrizable)
private theorem v_finite_discrete__corson_compact : TopologyByExample.CorsonCompactSpace Bool := by
  have i_332 (X : Type) [TopologicalSpace X] : (TopologyByExample.EberleinCompactSpace X) → TopologyByExample.CorsonCompactSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact : TopologyByExample.CorsonCompactSpace X)
  exact (i_332 Bool v_finite_discrete__eberlein_compact)
private theorem v_cantor_set__corson_compact : TopologyByExample.CorsonCompactSpace (ℕ → Bool) := by
  have _ : TopologyByExample.CorsonCompactSpace Bool := v_finite_discrete__corson_compact
  have tr_330 (X : Type) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] : TopologyByExample.CorsonCompactSpace (ℕ → X) := TopologyByExample.CompactHausdorff.countablePower_corsonCompact
  exact tr_330 Bool
private theorem v_cantor_set__embeds_in_w_group : TopologyByExample.EmbedsInWGroup (ℕ → Bool) := by
  have i_333 (X : Type) [TopologicalSpace X] : (TopologyByExample.CorsonCompactSpace X) → TopologyByExample.EmbedsInWGroup X := by
    intro h1
    exact (TopologyByExample.PointGames.corson_group : TopologyByExample.EmbedsInWGroup X)
  exact (i_333 (ℕ → Bool) v_cantor_set__corson_compact)
private theorem v_discrete_naturals__pseudometrizable : TopologicalSpace.PseudoMetrizableSpace ℕ := by
  have i_335 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologicalSpace.PseudoMetrizableSpace X := by
    intro h1
    exact (inferInstance : TopologicalSpace.PseudoMetrizableSpace X)
  exact (i_335 ℕ v_discrete_naturals__metrizable)
private theorem v_discrete_naturals__embeds_in_w_group : TopologyByExample.EmbedsInWGroup ℕ := by
  have i_336 (X : Type) [TopologicalSpace X] : (TopologicalSpace.PseudoMetrizableSpace X) → TopologyByExample.EmbedsInWGroup X := by
    intro h1
    exact (TopologyByExample.PointGames.pseudometrizable_group : TopologyByExample.EmbedsInWGroup X)
  exact (i_336 ℕ v_discrete_naturals__pseudometrizable)
private theorem v_cantor_set_times_naturals__embeds_in_w_group : TopologyByExample.EmbedsInWGroup ((ℕ → Bool) × ℕ) := by
  have tr_334 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.EmbedsInWGroup X) → (TopologyByExample.EmbedsInWGroup Y) → (TopologyByExample.EmbedsInWGroup (X × Y))) := TopologyByExample.EmbedsInWGroup.prod
  exact ((tr_334 (ℕ → Bool) ℕ) v_cantor_set__embeds_in_w_group v_discrete_naturals__embeds_in_w_group)
private theorem v_cantor_set__empty_space_property : ¬(IsEmpty (ℕ → Bool)) := by
  have i_337 (X : Type) [TopologicalSpace X] : (IsEmpty X) → Subsingleton X := by
    intro h1
    exact (inferInstance : Subsingleton X)
  exact fun hj ↦ v_cantor_set__subsingleton (i_337 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__compact_open_homeo_group : ¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) × ℕ)) := TopologyByExample.TargetSpaceClosures.not_compactOpenHomeoGroup_cantorSet_prod_nat
private theorem v_cantor_set_times_naturals__subsingleton : ¬(Subsingleton ((ℕ → Bool) × ℕ)) := by
  have i_338 (X : Type) [TopologicalSpace X] : (Subsingleton X) → TopologyByExample.CompactOpenHomeoGroup X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.subsingleton_compactOpenHomeoGroup : TopologyByExample.CompactOpenHomeoGroup X)
  exact fun hj ↦ v_cantor_set_times_naturals__compact_open_homeo_group (i_338 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set_times_naturals__empty_space_property : ¬(IsEmpty ((ℕ → Bool) × ℕ)) := by
  have i_339 (X : Type) [TopologicalSpace X] : (IsEmpty X) → Subsingleton X := by
    intro h1
    exact (inferInstance : Subsingleton X)
  exact fun hj ↦ v_cantor_set_times_naturals__subsingleton (i_339 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__euler_characteristic_zero : ¬(TopologyByExample.EulerCharacteristicZeroSpace (ℕ → Bool)) := by
  have tr_340 (X : Type) [TopologicalSpace X] : ((TopologyByExample.FinitelyGeneratedHomologySpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((TopologyByExample.EulerCharacteristicZeroSpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) := ⟨TopologyByExample.CWComplexes.piNat_fgHomology_path, TopologyByExample.CWComplexes.piNat_euler_path⟩
  exact fun htarget ↦ v_finite_discrete__path_connected (((tr_340 Bool)).2 htarget)
private theorem v_finite_discrete__ultraparacompact : TopologyByExample.UltraparacompactSpace Bool := by
  have i_343 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.UltraparacompactSpace X := by
    intro h1
    exact (TopologyByExample.SmallPropertySets.ultraparacompactSpace_of_discreteTopology : TopologyByExample.UltraparacompactSpace X)
  exact (i_343 Bool v_finite_discrete__discrete)
private theorem v_finite_discrete__totally_disconnected : TotallyDisconnectedSpace Bool := by
  have i_344 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologyByExample.UltraparacompactSpace X) → TotallyDisconnectedSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T503 _ _ inferInstance hn inferInstance) : TotallyDisconnectedSpace X)
  exact (i_344 Bool v_finite_discrete__completely_metrizable v_finite_discrete__ultraparacompact)
private theorem v_finite_discrete__totally_path_disconnected : TopologyByExample.TotallyPathDisconnectedSpace Bool := by
  have i_345 (X : Type) [TopologicalSpace X] : (TotallyDisconnectedSpace X) → TopologyByExample.TotallyPathDisconnectedSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.TotallyPathDisconnectedSpace X)
  exact (i_345 Bool v_finite_discrete__totally_disconnected)
private theorem v_cantor_set__totally_path_disconnected : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) := by
  have tr_342 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → X)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) := TopologyByExample.totallyPathDisconnectedSpace_pi_nat_iff
  exact (tr_342 Bool).mpr v_finite_discrete__totally_path_disconnected
private theorem v_discrete_naturals__totally_disconnected : TotallyDisconnectedSpace ℕ := by
  have i_346 (X : Type) [TopologicalSpace X] : (TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologyByExample.UltraparacompactSpace X) → TotallyDisconnectedSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T503 _ _ inferInstance hn inferInstance) : TotallyDisconnectedSpace X)
  exact (i_346 ℕ v_discrete_naturals__completely_metrizable v_discrete_naturals__ultraparacompact)
private theorem v_discrete_naturals__totally_path_disconnected : TopologyByExample.TotallyPathDisconnectedSpace ℕ := by
  have i_347 (X : Type) [TopologicalSpace X] : (TotallyDisconnectedSpace X) → TopologyByExample.TotallyPathDisconnectedSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.TotallyPathDisconnectedSpace X)
  exact (i_347 ℕ v_discrete_naturals__totally_disconnected)
private theorem v_cantor_set_times_naturals__totally_path_disconnected : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_341 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.TotallyPathDisconnectedSpace (X × Y)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Y) := TopologyByExample.totallyPathDisconnectedSpace_prod_iff
  exact (tr_341 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__totally_path_disconnected, v_discrete_naturals__totally_path_disconnected⟩
private theorem c_cantor_set_times_naturals__nonempty : Nonempty ((ℕ → Bool) × ℕ) := by
  have ic_348 (X : Type) [TopologicalSpace X] : (¬(CompactSpace X)) → (Nonempty X) := fun h ↦ by nonempty_of_literal h
  exact ic_348 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__compact
private theorem v_cantor_set_times_naturals__euler_characteristic_zero : ¬(TopologyByExample.EulerCharacteristicZeroSpace ((ℕ → Bool) × ℕ)) := by
  have i_349 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → (Nonempty X) → ¬(TopologyByExample.EulerCharacteristicZeroSpace X) := by
    intro h1 c1
    exact (TopologyByExample.TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace : ¬(TopologyByExample.EulerCharacteristicZeroSpace X))
  exact (i_349 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__totally_path_disconnected c_cantor_set_times_naturals__nonempty)
private theorem v_finite_discrete__hyperconnected : ¬(PreirreducibleSpace Bool) := by
  have i_351 (X : Type) [TopologicalSpace X] : (PreirreducibleSpace X) → TopologyByExample.StronglyConnectedSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.StronglyConnectedSpace X)
  exact fun hj ↦ v_finite_discrete__strongly_connected (i_351 Bool hj)
private theorem v_cantor_set__extremally_disconnected : ¬(ExtremallyDisconnected (ℕ → Bool)) := by
  have tr_350 (X : Type) [TopologicalSpace X] : ((ExtremallyDisconnected (ℕ → X)) → (PreirreducibleSpace X)) ∧ ((PreirreducibleSpace X) → (ExtremallyDisconnected (ℕ → X))) := ⟨TopologyByExample.extremallyDisconnected_countablePower_iff.mp, TopologyByExample.extremallyDisconnected_countablePower_iff.mpr⟩
  exact fun htarget ↦ v_finite_discrete__hyperconnected (((tr_350 Bool)).1 htarget)
private theorem v_cantor_set_times_naturals__extremally_disconnected : ¬(ExtremallyDisconnected ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_352 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] : ((ExtremallyDisconnected (X × Y)) → (ExtremallyDisconnected X)) := fun _ ↦ TopologyByExample.extremallyDisconnected_of_prod_left (Y := Y)
  exact fun htarget ↦ v_cantor_set__extremally_disconnected ((tr_352 (ℕ → Bool) ℕ) htarget)
private theorem v_cantor_set__finite_cantor_bendixson_rank : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace (ℕ → Bool)) := by
  have i_353 (X : Type) [TopologicalSpace X] : (TopologyByExample.FiniteCantorBendixsonRankSpace X) → TopologyByExample.ScatteredSpace X := by
    intro h1
    exact (TopologyByExample.scatteredSpace_of_finiteCantorBendixsonRankSpace : TopologyByExample.ScatteredSpace X)
  exact fun hj ↦ v_cantor_set__scattered (i_353 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__finite_cantor_bendixson_rank : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_354 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.FiniteCantorBendixsonRankSpace (X × Y)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) ∧ (TopologyByExample.FiniteCantorBendixsonRankSpace Y) := TopologyByExample.product_finiteRank_iff
  exact fun hr ↦ v_cantor_set__finite_cantor_bendixson_rank (((tr_354 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set__finite_dimensional : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) := by
  have i_355 (X : Type) [TopologicalSpace X] : (TopologyByExample.DimAtMostOneSpace X) → TopologyByExample.FiniteDimensionalSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional : TopologyByExample.FiniteDimensionalSpace X)
  exact (i_355 (ℕ → Bool) v_cantor_set__dim_at_most_one)
private theorem v_cantor_set_times_naturals__finite_dimensional : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × ℕ) := by
  have i_356 (X : Type) [TopologicalSpace X] : (TopologyByExample.DimAtMostOneSpace X) → TopologyByExample.FiniteDimensionalSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional : TopologyByExample.FiniteDimensionalSpace X)
  exact (i_356 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__dim_at_most_one)
private theorem v_cantor_set__finite_fundamental_group : TopologyByExample.FiniteFundamentalGroupSpace (ℕ → Bool) := by
  have i_357 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → TopologyByExample.FiniteFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace : TopologyByExample.FiniteFundamentalGroupSpace X)
  exact (i_357 (ℕ → Bool) v_cantor_set__totally_path_disconnected)
private theorem v_discrete_naturals__finite_fundamental_group : TopologyByExample.FiniteFundamentalGroupSpace ℕ := by
  have i_359 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → TopologyByExample.FiniteFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace : TopologyByExample.FiniteFundamentalGroupSpace X)
  exact (i_359 ℕ v_discrete_naturals__totally_path_disconnected)
private theorem v_cantor_set_times_naturals__finite_fundamental_group : TopologyByExample.FiniteFundamentalGroupSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_358 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.FiniteFundamentalGroupSpace (X × Y)) ↔ (TopologyByExample.FiniteFundamentalGroupSpace X) ∧ (TopologyByExample.FiniteFundamentalGroupSpace Y) := TopologyByExample.CWComplexes.prod_finiteFundamentalGroup_iff
  exact (tr_358 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__finite_fundamental_group, v_discrete_naturals__finite_fundamental_group⟩
private theorem v_cantor_set_times_naturals__finite_homeomorphism_group : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) × ℕ)) := by
  have i_360 (X : Type) [TopologicalSpace X] : (TopologyByExample.FiniteHomeomorphismGroup X) → TopologyByExample.CompactOpenHomeoGroup X := by
    intro h1
    exact (TopologyByExample.finiteHomeomorphismGroup_compactOpenHomeoGroup : TopologyByExample.CompactOpenHomeoGroup X)
  exact fun hj ↦ v_cantor_set_times_naturals__compact_open_homeo_group (i_360 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set_times_naturals__finite : ¬(Finite ((ℕ → Bool) × ℕ)) := by
  have i_361 (X : Type) [TopologicalSpace X] : (Finite X) → TopologyByExample.CompactOpenHomeoGroup X := by
    intro h1
    exact (TopologyByExample.finite_compactOpenHomeoGroup : TopologyByExample.CompactOpenHomeoGroup X)
  exact fun hj ↦ v_cantor_set_times_naturals__compact_open_homeo_group (i_361 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__finitely_generated_fundamental_group : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (ℕ → Bool) := by
  have i_362 (X : Type) [TopologicalSpace X] : (TopologyByExample.FiniteFundamentalGroupSpace X) → TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.finiteFundamentalGroup_finitelyGeneratedFundamentalGroup : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X)
  exact (i_362 (ℕ → Bool) v_cantor_set__finite_fundamental_group)
private theorem v_discrete_naturals__finitely_generated_fundamental_group : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace ℕ := by
  have i_364 (X : Type) [TopologicalSpace X] : (TopologyByExample.FiniteFundamentalGroupSpace X) → TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.finiteFundamentalGroup_finitelyGeneratedFundamentalGroup : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X)
  exact (i_364 ℕ v_discrete_naturals__finite_fundamental_group)
private theorem v_cantor_set_times_naturals__finitely_generated_fundamental_group : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_363 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (X × Y)) ↔ (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X) ∧ (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace Y) := TopologyByExample.CWComplexes.prod_finitelyGeneratedFundamentalGroup_iff
  exact (tr_363 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__finitely_generated_fundamental_group, v_discrete_naturals__finitely_generated_fundamental_group⟩
private theorem v_cantor_set__finitely_generated_homology : ¬(TopologyByExample.FinitelyGeneratedHomologySpace (ℕ → Bool)) := by
  have tr_365 (X : Type) [TopologicalSpace X] : ((TopologyByExample.FinitelyGeneratedHomologySpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((TopologyByExample.EulerCharacteristicZeroSpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) := ⟨TopologyByExample.CWComplexes.piNat_fgHomology_path, TopologyByExample.CWComplexes.piNat_euler_path⟩
  exact fun htarget ↦ v_finite_discrete__path_connected (((tr_365 Bool)).1 htarget)
private theorem v_cantor_set_times_naturals__finitely_generated_homology : ¬(TopologyByExample.FinitelyGeneratedHomologySpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_366 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((TopologyByExample.FinitelyGeneratedHomologySpace (X × Y)) → (TopologyByExample.FinitelyGeneratedHomologySpace X)) ∧ ((TopologyByExample.FinitelyGeneratedHomologySpace (X × Y)) → (TopologyByExample.FinitelyGeneratedHomologySpace Y)) := TopologyByExample.CWComplexes.prod_finitelyGeneratedHomology_reflect
  exact fun htarget ↦ v_cantor_set__finitely_generated_homology (((tr_366 (ℕ → Bool) ℕ)).1 htarget)
private theorem v_finite_discrete__indiscrete : ¬(IndiscreteTopology Bool) := by
  have i_368 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → (IndiscreteTopology X) → Subsingleton X := by
    intro h1 h2
    exact (subsingleton_iff_discrete_and_indiscrete.2 ⟨inferInstance, inferInstance⟩ : Subsingleton X)
  exact fun hj ↦ v_finite_discrete__subsingleton (i_368 Bool v_finite_discrete__discrete hj)
private theorem v_cantor_set__noetherian : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) := by
  have tr_367 (X : Type) [TopologicalSpace X] : ((IndiscreteTopology X) → (IndiscreteTopology (ℕ → X))) ∧ ((TopologyByExample.PSpace (ℕ → X)) → (IndiscreteTopology X)) ∧ ((TopologicalSpace.NoetherianSpace (ℕ → X)) → (IndiscreteTopology X)) := ⟨TopologyByExample.indiscrete_countablePower, TopologyByExample.indiscrete_of_pSpace_countablePower, TopologyByExample.indiscrete_of_noetherian_countablePower⟩
  exact fun htarget ↦ v_finite_discrete__indiscrete ((((tr_367 Bool)).2).2 htarget)
private theorem v_cantor_set__finitely_many_open_sets : ¬(Finite (TopologicalSpace.Opens (ℕ → Bool))) := by
  have i_369 (X : Type) [TopologicalSpace X] : (Finite (TopologicalSpace.Opens X)) → TopologicalSpace.NoetherianSpace X := by
    intro h1
    exact (TopologyByExample.FiniteOpens.noetherian h1 : TopologicalSpace.NoetherianSpace X)
  exact fun hj ↦ v_cantor_set__noetherian (i_369 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__finitely_many_open_sets : ¬(Finite (TopologicalSpace.Opens ((ℕ → Bool) × ℕ))) := by
  have i_370 (X : Type) [TopologicalSpace X] : (Finite (TopologicalSpace.Opens X)) → AlexandrovDiscrete X := by
    intro h1
    exact (TopologyByExample.FiniteOpens.alexandrovDiscrete h1 : AlexandrovDiscrete X)
  exact fun hj ↦ v_cantor_set_times_naturals__alexandrov (i_370 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__finitely_many_orbits : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool) := by
  have i_371 (X : Type) [TopologicalSpace X] : (TopologyByExample.HomogeneousSpace X) → TopologyByExample.FinitelyManyOrbitsSpace X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.homogeneous_finitelyManyOrbits : TopologyByExample.FinitelyManyOrbitsSpace X)
  exact (i_371 (ℕ → Bool) v_cantor_set__homogeneous)
private theorem v_discrete_naturals__homogeneous : TopologyByExample.HomogeneousSpace ℕ := by
  have i_373 (X : Type) [TopologicalSpace X] : (TopologyByExample.BihomogeneousSpace X) → TopologyByExample.HomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.bihomogeneous_homogeneous : TopologyByExample.HomogeneousSpace X)
  exact (i_373 ℕ v_discrete_naturals__bihomogeneous)
private theorem v_discrete_naturals__finitely_many_orbits : TopologyByExample.FinitelyManyOrbitsSpace ℕ := by
  have i_374 (X : Type) [TopologicalSpace X] : (TopologyByExample.HomogeneousSpace X) → TopologyByExample.FinitelyManyOrbitsSpace X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.homogeneous_finitelyManyOrbits : TopologyByExample.FinitelyManyOrbitsSpace X)
  exact (i_374 ℕ v_discrete_naturals__homogeneous)
private theorem v_cantor_set_times_naturals__finitely_many_orbits : TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) × ℕ) := by
  have _ : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool) := v_cantor_set__finitely_many_orbits
  have _ : TopologyByExample.FinitelyManyOrbitsSpace ℕ := v_discrete_naturals__finitely_many_orbits
  have tr_372 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.FinitelyManyOrbitsSpace Y] : TopologyByExample.FinitelyManyOrbitsSpace (X × Y) := TopologyByExample.HomeoGroups.prod_finitelyManyOrbits
  exact tr_372 (ℕ → Bool) ℕ
private theorem v_finite_discrete__fixed_point_property : ¬(TopologyByExample.FixedPointProperty Bool) := by
  have i_376 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → (TopologyByExample.FixedPointProperty X) → Subsingleton X := by
    intro h1 h2
    exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_fixedPointProperty_subsingleton : Subsingleton X)
  exact fun hj ↦ v_finite_discrete__subsingleton (i_376 Bool v_finite_discrete__admits_topological_group_structure hj)
private theorem v_cantor_set__fixed_point_property : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) := by
  have tr_375 (X : Type) [TopologicalSpace X] : ((CompactSpace X) ∨ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → X))) ∧ ((TopologyByExample.FixedPointProperty (ℕ → X)) → (TopologyByExample.FixedPointProperty X)) := ⟨(Classical.em (CompactSpace X)).imp id fun h ↦ TopologyByExample.PolishSpaces.piNat_nowhereLocallyCompact h, fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.piNat_not_fixedPointProperty hX h⟩
  exact fun htarget ↦ v_finite_discrete__fixed_point_property (((tr_375 Bool)).2 htarget)
private theorem v_cantor_set_times_naturals__fixed_point_property : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × ℕ)) := by
  have tr_377 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.FixedPointProperty (X × Y)) → (TopologyByExample.FixedPointProperty X)) ∧ ((TopologyByExample.FixedPointProperty (X × Y)) → (TopologyByExample.FixedPointProperty Y)) := ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_fixedPointProperty_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_fixedPointProperty_of_right hY h⟩
  exact fun htarget ↦ v_cantor_set__fixed_point_property (((tr_377 (ℕ → Bool) ℕ)).1 htarget)
private theorem v_cantor_set__frechet_urysohn : FrechetUrysohnSpace (ℕ → Bool) := by
  have i_378 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → FrechetUrysohnSpace X := by
    intro h1
    exact (inferInstance : FrechetUrysohnSpace X)
  exact (i_378 (ℕ → Bool) v_cantor_set__first_countable)
private theorem v_cantor_set_times_naturals__frechet_urysohn : FrechetUrysohnSpace ((ℕ → Bool) × ℕ) := by
  have i_379 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → FrechetUrysohnSpace X := by
    intro h1
    exact (inferInstance : FrechetUrysohnSpace X)
  exact (i_379 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__first_countable)
private theorem v_cantor_set__paracompact : ParacompactSpace (ℕ → Bool) := by
  have i_380 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → ParacompactSpace X := by
    intro h1
    exact (TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace : ParacompactSpace X)
  exact (i_380 (ℕ → Bool) v_cantor_set__metrizable)
private theorem v_cantor_set__fully_t4 : TopologyByExample.FullyT4Space (ℕ → Bool) := by
  have i_381 (X : Type) [TopologicalSpace X] : (NormalSpace X) → (ParacompactSpace X) → TopologyByExample.FullyT4Space X := by
    intro h1 h2
    exact (TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace : TopologyByExample.FullyT4Space X)
  exact (i_381 (ℕ → Bool) v_cantor_set__normal v_cantor_set__paracompact)
private theorem v_cantor_set__fully_normal : TopologyByExample.FullyT4Space (ℕ → Bool) ∧ T1Space (ℕ → Bool) := by
  have i_382 (X : Type) [TopologicalSpace X] : (TopologyByExample.FullyT4Space X) → (T1Space X) → TopologyByExample.FullyT4Space X ∧ T1Space X := by
    intro h1 h2
    exact (TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space : TopologyByExample.FullyT4Space X ∧ T1Space X)
  exact (i_382 (ℕ → Bool) v_cantor_set__fully_t4 v_cantor_set__t1)
private theorem v_discrete_naturals__paracompact : ParacompactSpace ℕ := by
  have i_384 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → ParacompactSpace X := by
    intro h1
    exact (TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace : ParacompactSpace X)
  exact (i_384 ℕ v_discrete_naturals__metrizable)
private theorem v_cantor_set_times_naturals__paracompact : ParacompactSpace ((ℕ → Bool) × ℕ) := by
  have tr_383 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((CompactSpace X) → (ParacompactSpace Y) → (ParacompactSpace (X × Y))) := fun _ _ ↦ TopologyByExample.paracompactSpace_prod_of_compactSpace_left
  exact ((tr_383 (ℕ → Bool) ℕ) v_cantor_set__compact v_discrete_naturals__paracompact)
private theorem v_cantor_set_times_naturals__fully_t4 : TopologyByExample.FullyT4Space ((ℕ → Bool) × ℕ) := by
  have i_385 (X : Type) [TopologicalSpace X] : (NormalSpace X) → (ParacompactSpace X) → TopologyByExample.FullyT4Space X := by
    intro h1 h2
    exact (TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace : TopologyByExample.FullyT4Space X)
  exact (i_385 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__normal v_cantor_set_times_naturals__paracompact)
private theorem v_cantor_set_times_naturals__fully_normal : TopologyByExample.FullyT4Space ((ℕ → Bool) × ℕ) ∧ T1Space ((ℕ → Bool) × ℕ) := by
  have i_386 (X : Type) [TopologicalSpace X] : (TopologyByExample.FullyT4Space X) → (T1Space X) → TopologyByExample.FullyT4Space X ∧ T1Space X := by
    intro h1 h2
    exact (TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space : TopologyByExample.FullyT4Space X ∧ T1Space X)
  exact (i_386 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__fully_t4 v_cantor_set_times_naturals__t1)
private theorem v_finite_discrete__functionally_hausdorff : TopologyByExample.FunctionallyHausdorffSpace Bool := by
  have i_388 (X : Type) [TopologicalSpace X] : (TotallySeparatedSpace X) → TopologyByExample.FunctionallyHausdorffSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.FunctionallyHausdorffSpace X)
  exact (i_388 Bool v_finite_discrete__totally_separated)
private theorem v_cantor_set__functionally_hausdorff : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) := by
  have tr_387 (X : Type) [TopologicalSpace X] : (TopologyByExample.FunctionallyHausdorffSpace (ℕ → X)) ↔ (TopologyByExample.FunctionallyHausdorffSpace X) := TopologyByExample.functionallyHausdorffSpace_pi_nat_iff
  exact (tr_387 Bool).mpr v_finite_discrete__functionally_hausdorff
private theorem v_discrete_naturals__totally_separated : TotallySeparatedSpace ℕ := by
  have i_390 (X : Type) [TopologicalSpace X] : (TopologyByExample.EuclideanEmbeddable X) → (TopologyByExample.UltraparacompactSpace X) → TotallySeparatedSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T338 _ _ inferInstance hn inferInstance) : TotallySeparatedSpace X)
  exact (i_390 ℕ v_discrete_naturals__embeddable_in_euclidean_space v_discrete_naturals__ultraparacompact)
private theorem v_discrete_naturals__functionally_hausdorff : TopologyByExample.FunctionallyHausdorffSpace ℕ := by
  have i_391 (X : Type) [TopologicalSpace X] : (TotallySeparatedSpace X) → TopologyByExample.FunctionallyHausdorffSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.FunctionallyHausdorffSpace X)
  exact (i_391 ℕ v_discrete_naturals__totally_separated)
private theorem v_cantor_set_times_naturals__functionally_hausdorff : TopologyByExample.FunctionallyHausdorffSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_389 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.FunctionallyHausdorffSpace (X × Y)) ↔ (TopologyByExample.FunctionallyHausdorffSpace X) ∧ (TopologyByExample.FunctionallyHausdorffSpace Y) := TopologyByExample.functionallyHausdorffSpace_prod_iff
  exact (tr_389 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__functionally_hausdorff, v_discrete_naturals__functionally_hausdorff⟩
private theorem v_finite_discrete__submetrizable : TopologyByExample.SubmetrizableSpace Bool := by
  have i_393 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.SubmetrizableSpace X := by
    intro h1
    exact (TopologyByExample.SubmetrizableSpace.of_metrizableSpace : TopologyByExample.SubmetrizableSpace X)
  exact (i_393 Bool v_finite_discrete__metrizable)
private theorem v_cantor_set__submetrizable : TopologyByExample.SubmetrizableSpace (ℕ → Bool) := by
  have tr_392 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace (ℕ → X)) ↔ (TopologyByExample.SubmetrizableSpace X) := TopologyByExample.Factors.Power.submetrizable_iff
  exact (tr_392 Bool).mpr v_finite_discrete__submetrizable
private theorem v_cantor_set__gdelta_diagonal : IsGδ (Set.diagonal (ℕ → Bool)) := by
  have i_394 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace X) → IsGδ (Set.diagonal X) := by
    intro h1
    exact (TopologyByExample.gdeltaDiagonal_of_submetrizable : IsGδ (Set.diagonal X))
  exact (i_394 (ℕ → Bool) v_cantor_set__submetrizable)
private theorem v_discrete_naturals__submetrizable : TopologyByExample.SubmetrizableSpace ℕ := by
  have i_396 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.SubmetrizableSpace X := by
    intro h1
    exact (TopologyByExample.SubmetrizableSpace.of_metrizableSpace : TopologyByExample.SubmetrizableSpace X)
  exact (i_396 ℕ v_discrete_naturals__metrizable)
private theorem v_cantor_set_times_naturals__submetrizable : TopologyByExample.SubmetrizableSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_395 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.SubmetrizableSpace (X × Y)) ↔ (TopologyByExample.SubmetrizableSpace X) ∧ (TopologyByExample.SubmetrizableSpace Y) := TopologyByExample.Factors.Product.submetric_iff
  exact (tr_395 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__submetrizable, v_discrete_naturals__submetrizable⟩
private theorem v_cantor_set_times_naturals__gdelta_diagonal : IsGδ (Set.diagonal ((ℕ → Bool) × ℕ)) := by
  have i_397 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace X) → IsGδ (Set.diagonal X) := by
    intro h1
    exact (TopologyByExample.gdeltaDiagonal_of_submetrizable : IsGδ (Set.diagonal X))
  exact (i_397 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__submetrizable)
private theorem v_cantor_set__gdelta_points : ∀ x : (ℕ → Bool), IsGδ ({x} : Set (ℕ → Bool)) := by
  have i_398 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → (T1Space X) → ∀ x : X, IsGδ ({x} : Set X) := by
    intro h1 h2
    exact (TopologyByExample.gdeltaPoints_of_firstCountable : ∀ x : X, IsGδ ({x} : Set X))
  exact (i_398 (ℕ → Bool) v_cantor_set__first_countable v_cantor_set__t1)
private theorem v_cantor_set_times_naturals__gdelta_points : ∀ x : ((ℕ → Bool) × ℕ), IsGδ ({x} : Set ((ℕ → Bool) × ℕ)) := by
  have i_399 (X : Type) [TopologicalSpace X] : (PerfectlyNormalSpace X) → (T1Space X) → ∀ x : X, IsGδ ({x} : Set X) := by
    intro h1 h2
    exact (TopologyByExample.gdeltaPoints_of_perfectlyNormal : ∀ x : X, IsGδ ({x} : Set X))
  exact (i_399 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__perfectly_normal v_cantor_set_times_naturals__t1)
private theorem v_cantor_set__gdelta_space : TopologyByExample.GDeltaSpace (ℕ → Bool) := by
  have i_400 (X : Type) [TopologicalSpace X] : (PerfectlyNormalSpace X) → TopologyByExample.GDeltaSpace X := by
    intro h1
    exact (TopologyByExample.GDeltaSpace.of_perfectlyNormal : TopologyByExample.GDeltaSpace X)
  exact (i_400 (ℕ → Bool) v_cantor_set__perfectly_normal)
private theorem v_discrete_naturals__perfectly_normal : PerfectlyNormalSpace ℕ := by
  have i_402 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → PerfectlyNormalSpace X := by
    intro h1
    exact (inferInstance : PerfectlyNormalSpace X)
  exact (i_402 ℕ v_discrete_naturals__metrizable)
private theorem v_discrete_naturals__gdelta_space : TopologyByExample.GDeltaSpace ℕ := by
  have i_403 (X : Type) [TopologicalSpace X] : (PerfectlyNormalSpace X) → TopologyByExample.GDeltaSpace X := by
    intro h1
    exact (TopologyByExample.GDeltaSpace.of_perfectlyNormal : TopologyByExample.GDeltaSpace X)
  exact (i_403 ℕ v_discrete_naturals__perfectly_normal)
private theorem v_cantor_set_times_naturals__gdelta_space : TopologyByExample.GDeltaSpace ((ℕ → Bool) × ℕ) := by
  have tr_401 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.GDeltaSpace X) → (TopologyByExample.GDeltaSpace Y) → (SecondCountableTopology Y) → (TopologyByExample.GDeltaSpace (X × Y))) ∧ ((TopologyByExample.GDeltaSpace X) → (TopologyByExample.GDeltaSpace Y) → (SecondCountableTopology X) → (TopologyByExample.GDeltaSpace (X × Y))) := TopologyByExample.GDeltaSpace.product_second
  exact (((tr_401 (ℕ → Bool) ℕ)).2 v_cantor_set__gdelta_space v_discrete_naturals__gdelta_space v_cantor_set__second_countable)
private theorem v_cantor_set__go_space : TopologyByExample.GeneralizedOrderedSpace (ℕ → Bool) := by
  have i_404 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.GeneralizedOrderedSpace X := by
    intro h1
    exact (TopologyByExample.generalizedOrdered_of_orderable h1 : TopologyByExample.GeneralizedOrderedSpace X)
  exact (i_404 (ℕ → Bool) v_cantor_set__linearly_orderable)
private theorem v_cantor_set_times_naturals__linearly_orderable : ∃ o : LinearOrder ((ℕ → Bool) × ℕ), @OrderTopology ((ℕ → Bool) × ℕ) _ o.toPreorder := by
  have i_405 (X : Type) [TopologicalSpace X] : (ZeroDimensionalSpace X) → (SecondCountableTopology X) → (T1Space X) → ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
    intro h1 h2 h3
    exact (TopologyByExample.PolishSpaces.zeroDimensional_secondCountable_t1_linearlyOrderable : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
  exact (i_405 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__zero_dimensional v_cantor_set_times_naturals__second_countable v_cantor_set_times_naturals__t1)
private theorem v_cantor_set_times_naturals__go_space : TopologyByExample.GeneralizedOrderedSpace ((ℕ → Bool) × ℕ) := by
  have i_406 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.GeneralizedOrderedSpace X := by
    intro h1
    exact (TopologyByExample.generalizedOrdered_of_orderable h1 : TopologyByExample.GeneralizedOrderedSpace X)
  exact (i_406 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__linearly_orderable)
private theorem v_cantor_set__h_space : TopologyByExample.AdmitsHSpaceStructure (ℕ → Bool) := by
  have i_407 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.AdmitsHSpaceStructure X := by
    intro h1
    exact (TopologyByExample.CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure : TopologyByExample.AdmitsHSpaceStructure X)
  exact (i_407 (ℕ → Bool) v_cantor_set__admits_topological_group_structure)
private theorem v_discrete_naturals__h_space : TopologyByExample.AdmitsHSpaceStructure ℕ := by
  have i_409 (X : Type) [TopologicalSpace X] : (TopologyByExample.AdmitsTopologicalGroupStructure X) → TopologyByExample.AdmitsHSpaceStructure X := by
    intro h1
    exact (TopologyByExample.CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure : TopologyByExample.AdmitsHSpaceStructure X)
  exact (i_409 ℕ v_discrete_naturals__admits_topological_group_structure)
private theorem v_cantor_set_times_naturals__h_space : TopologyByExample.AdmitsHSpaceStructure ((ℕ → Bool) × ℕ) := by
  have tr_408 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : (TopologyByExample.AdmitsHSpaceStructure (X × Y)) ↔ (TopologyByExample.AdmitsHSpaceStructure X) ∧ (TopologyByExample.AdmitsHSpaceStructure Y) := TopologyByExample.CWComplexes.prod_admitsHSpaceStructure_iff
  exact (tr_408 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__h_space, v_discrete_naturals__h_space⟩
private theorem v_finite_discrete__door : TopologyByExample.DoorSpace Bool := by
  have i_411 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.DoorSpace X := by
    intro h1
    exact (TopologyByExample.DoorSpace.of_discrete : TopologyByExample.DoorSpace X)
  exact (i_411 Bool v_finite_discrete__discrete)
private theorem c_finite_discrete__nonempty : Nonempty Bool := by
  have fv_412 (X : Type) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] : Nonempty X := by
    exact inferInstance
  have hc_1 : Finite Bool := inferInstance
  have hc_2 : Nontrivial Bool := inferInstance
  exact fv_412 (X := Bool)
private theorem v_finite_discrete__has_closed_point : TopologyByExample.HasClosedPoint Bool := by
  have i_413 (X : Type) [TopologicalSpace X] : (TopologyByExample.DoorSpace X) → (Nonempty X) → TopologyByExample.HasClosedPoint X := by
    intro h1 c1
    exact (TopologyByExample.DoorSpace.hasClosedPoint : TopologyByExample.HasClosedPoint X)
  exact (i_413 Bool v_finite_discrete__door c_finite_discrete__nonempty)
private theorem v_cantor_set__has_closed_point : TopologyByExample.HasClosedPoint (ℕ → Bool) := by
  have tr_410 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasClosedPoint (ℕ → X)) ↔ (TopologyByExample.HasClosedPoint X) := TopologyByExample.GapTransfers.hasClosedPoint_power_iff
  exact (tr_410 Bool).mpr v_finite_discrete__has_closed_point
private theorem v_discrete_naturals__door : TopologyByExample.DoorSpace ℕ := by
  have i_415 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.DoorSpace X := by
    intro h1
    exact (TopologyByExample.DoorSpace.of_discrete : TopologyByExample.DoorSpace X)
  exact (i_415 ℕ v_discrete_naturals__discrete)
private theorem v_discrete_naturals__has_closed_point : TopologyByExample.HasClosedPoint ℕ := by
  have i_416 (X : Type) [TopologicalSpace X] : (TopologyByExample.DoorSpace X) → (Nonempty X) → TopologyByExample.HasClosedPoint X := by
    intro h1 c1
    exact (TopologyByExample.DoorSpace.hasClosedPoint : TopologyByExample.HasClosedPoint X)
  exact (i_416 ℕ v_discrete_naturals__door c_discrete_naturals__nonempty)
private theorem v_cantor_set_times_naturals__has_closed_point : TopologyByExample.HasClosedPoint ((ℕ → Bool) × ℕ) := by
  have _ : TopologyByExample.HasClosedPoint (ℕ → Bool) := v_cantor_set__has_closed_point
  have _ : TopologyByExample.HasClosedPoint ℕ := v_discrete_naturals__has_closed_point
  have tr_414 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.HasClosedPoint X] [TopologyByExample.HasClosedPoint Y] : TopologyByExample.HasClosedPoint (X × Y) := TopologyByExample.hasClosedPoint_prod
  exact tr_414 (ℕ → Bool) ℕ
private theorem v_cantor_set__has_cofinite_topology : ¬(TopologyByExample.HasCofiniteTopology (ℕ → Bool)) := by
  have i_417 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasCofiniteTopology X) → TopologicalSpace.NoetherianSpace X := by
    intro h1
    exact (TopologyByExample.HasCofiniteTopology.noetherian : TopologicalSpace.NoetherianSpace X)
  exact fun hj ↦ v_cantor_set__noetherian (i_417 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__toronto : ¬(TopologyByExample.TorontoSpace ((ℕ → Bool) × ℕ)) := TopologyByExample.TargetSpaceClosures.not_toronto_cantorSet_prod_nat
private theorem v_cantor_set_times_naturals__has_cofinite_topology : ¬(TopologyByExample.HasCofiniteTopology ((ℕ → Bool) × ℕ)) := by
  have i_418 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasCofiniteTopology X) → TopologyByExample.TorontoSpace X := by
    intro h1
    exact (TopologyByExample.HasCofiniteTopology.toronto : TopologyByExample.TorontoSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__toronto (i_418 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__has_countable_dispersion_set : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) := by
  have i_419 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddableInRealLine X) → TopologyByExample.HasCountableDispersionSet X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet : TopologyByExample.HasCountableDispersionSet X)
  exact (i_419 (ℕ → Bool) v_cantor_set__embeddable_in_real_line)
private theorem v_cantor_set_times_naturals__has_countable_dispersion_set : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_420 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((BaireSpace X) → (T1Space X) → (TopologyByExample.HasCountableDispersionSet (X × Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TotallyDisconnectedSpace Y)) ∧ ((BaireSpace Y) → (T1Space Y) → (TopologyByExample.HasCountableDispersionSet (X × Y)) → (TotallyDisconnectedSpace X) ∨ (TopologyByExample.HasIsolatedPoint Y)) ∧ ((Countable X) → (TotallyDisconnectedSpace X) → (TopologyByExample.HasCountableDispersionSet Y) → (TopologyByExample.HasCountableDispersionSet (X × Y))) ∧ ((TopologyByExample.HasCountableDispersionSet X) → (Countable Y) → (TotallyDisconnectedSpace Y) → (TopologyByExample.HasCountableDispersionSet (X × Y))) := ⟨fun h1 h2 h3 ↦ by let := h1; let := h2; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun hX ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_hasCountableDispersionSet_of_baire_noIsolatedPoint_not_td hX hY h3, fun h1 h2 h3 ↦ by let := h1; let := h2; exact (Classical.em (TotallyDisconnectedSpace X)).imp id fun hX ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_hasCountableDispersionSet_of_not_td_baire_noIsolatedPoint hX hY h3, fun h1 h2 h3 ↦ by let := h1; let := h2; let := h3; exact TopologyByExample.PolishSpaces.prod_hasCountableDispersionSet_of_countable_td_cds, fun h1 h2 h3 ↦ by let := h1; let := h2; let := h3; exact TopologyByExample.PolishSpaces.prod_hasCountableDispersionSet_of_cds_countable_td⟩
  exact (((((tr_420 (ℕ → Bool) ℕ)).2).2).2 v_cantor_set__has_countable_dispersion_set v_discrete_naturals__countable v_discrete_naturals__totally_disconnected)
private theorem v_cantor_set__has_cut_point : ¬(TopologyByExample.HasCutPoint (ℕ → Bool)) := by
  have i_421 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasCutPoint X) → PreconnectedSpace X := by
    intro h1
    exact (inferInstance : PreconnectedSpace X)
  exact fun hj ↦ v_cantor_set__connected (i_421 (ℕ → Bool) hj)
private theorem v_cantor_set__ultraconnected : ¬(TopologyByExample.UltraconnectedSpace (ℕ → Bool)) := by
  have tr_422 (X : Type) [TopologicalSpace X] : (TopologyByExample.UltraconnectedSpace (ℕ → X)) ↔ (TopologyByExample.UltraconnectedSpace X) := TopologyByExample.ultraconnectedSpace_pi_nat_iff
  exact fun hr ↦ v_finite_discrete__ultraconnected ((tr_422 Bool).mp hr)
private theorem v_cantor_set__has_focal_point : ¬(TopologyByExample.HasFocalPoint (ℕ → Bool)) := by
  have i_423 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasFocalPoint X) → TopologyByExample.UltraconnectedSpace X := by
    intro h1
    exact (TopologyByExample.HasFocalPoint.ultraconnected : TopologyByExample.UltraconnectedSpace X)
  exact fun hj ↦ v_cantor_set__ultraconnected (i_423 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__has_focal_point : ¬(TopologyByExample.HasFocalPoint ((ℕ → Bool) × ℕ)) := by
  have tr_424 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : (TopologyByExample.HasFocalPoint (X × Y)) ↔ (TopologyByExample.HasFocalPoint X) ∧ (TopologyByExample.HasFocalPoint Y) := TopologyByExample.HasFocalPoint.prod_iff
  exact fun hr ↦ v_cantor_set__has_focal_point (((tr_424 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set__has_generic_point : ¬(TopologyByExample.HasGenericPoint (ℕ → Bool)) := by
  have i_425 (X : Type) [TopologicalSpace X] : (TopologyByExample.HasGenericPoint X) → LocallyPathConnectedSpace X := by
    intro h1
    exact (TopologyByExample.HasGenericPoint.locally_path_connected : LocallyPathConnectedSpace X)
  exact fun hj ↦ v_cantor_set__locally_path_connected (i_425 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__has_generic_point : ¬(TopologyByExample.HasGenericPoint ((ℕ → Bool) × ℕ)) := by
  have tr_426 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : (TopologyByExample.HasGenericPoint (X × Y)) ↔ (TopologyByExample.HasGenericPoint X) ∧ (TopologyByExample.HasGenericPoint Y) := TopologyByExample.HasGenericPoint.prod_iff
  exact fun hr ↦ v_cantor_set__has_generic_point (((tr_426 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set__has_isolated_point : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) := by
  have i_427 (X : Type) [TopologicalSpace X] : (TopologyByExample.HomogeneousSpace X) → (TopologyByExample.HasIsolatedPoint X) → DiscreteTopology X := by
    intro h1 h2
    exact (TopologyByExample.PolishSpaces.homogeneous_hasIsolatedPoint_discrete : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set__discrete (i_427 (ℕ → Bool) v_cantor_set__homogeneous hj)
private theorem v_cantor_set_times_naturals__has_isolated_point : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × ℕ)) := by
  have tr_428 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : (TopologyByExample.HasIsolatedPoint (X × Y)) ↔ (TopologyByExample.HasIsolatedPoint X) ∧ (TopologyByExample.HasIsolatedPoint Y) := TopologyByExample.PolishSpaces.prod_hasIsolatedPoint_iff
  exact fun hr ↦ v_cantor_set__has_isolated_point (((tr_428 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set__has_nontrivial_convergent_sequence : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) := by
  have i_429 (X : Type) [TopologicalSpace X] : (SeqCompactSpace X) → (¬(Finite X)) → TopologyByExample.HasNontrivialConvergentSequence X := by
    intro h1 h2
    exact (TopologyByExample.CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence h2 : TopologyByExample.HasNontrivialConvergentSequence X)
  exact (i_429 (ℕ → Bool) v_cantor_set__sequentially_compact v_cantor_set__finite)
private theorem v_cantor_set_times_naturals__has_nontrivial_convergent_sequence : TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_430 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((TopologyByExample.HasNontrivialConvergentSequence X) → (TopologyByExample.HasNontrivialConvergentSequence (X × Y))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence Y) → (TopologyByExample.HasNontrivialConvergentSequence (X × Y))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (X × Y)) → (TopologyByExample.HasNontrivialConvergentSequence X) ∨ (TopologyByExample.HasNontrivialConvergentSequence Y)) := ⟨fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_prod_iff.2 (Or.inl h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_prod_iff.2 (Or.inr h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_prod_iff.1 h⟩
  exact (((tr_430 (ℕ → Bool) ℕ)).1 v_cantor_set__has_nontrivial_convergent_sequence)
private theorem v_cantor_set__weakly_locally_compact : WeaklyLocallyCompactSpace (ℕ → Bool) := by
  have tr_431 (X : Type) [TopologicalSpace X] : ((WeaklyLocallyCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (WeaklyLocallyCompactSpace (ℕ → X))) := ⟨TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff.1, TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff.2⟩
  exact (((tr_431 Bool)).2 v_finite_discrete__compact)
private theorem v_cantor_set__hemicompact : TopologyByExample.CompactTests.Hemicompact (ℕ → Bool) := by
  have i_432 (X : Type) [TopologicalSpace X] : (WeaklyLocallyCompactSpace X) → (SigmaCompactSpace X) → TopologyByExample.CompactTests.Hemicompact X := by
    intro h1 h2
    exact (TopologyByExample.CompactTests.weak_sigma_hemi : TopologyByExample.CompactTests.Hemicompact X)
  exact (i_432 (ℕ → Bool) v_cantor_set__weakly_locally_compact v_cantor_set__sigma_compact)
private theorem v_discrete_naturals__weakly_locally_compact : WeaklyLocallyCompactSpace ℕ := by
  have i_434 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → WeaklyLocallyCompactSpace X := by
    intro h1
    exact (inferInstance : WeaklyLocallyCompactSpace X)
  exact (i_434 ℕ v_discrete_naturals__discrete)
private theorem v_cantor_set_times_naturals__weakly_locally_compact : WeaklyLocallyCompactSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_433 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (WeaklyLocallyCompactSpace (X × Y)) ↔ (WeaklyLocallyCompactSpace X) ∧ (WeaklyLocallyCompactSpace Y) := TopologyByExample.weaklyLocallyCompactSpace_prod_iff
  exact (tr_433 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__weakly_locally_compact, v_discrete_naturals__weakly_locally_compact⟩
private theorem v_cantor_set_times_naturals__hemicompact : TopologyByExample.CompactTests.Hemicompact ((ℕ → Bool) × ℕ) := by
  have i_435 (X : Type) [TopologicalSpace X] : (WeaklyLocallyCompactSpace X) → (SigmaCompactSpace X) → TopologyByExample.CompactTests.Hemicompact X := by
    intro h1 h2
    exact (TopologyByExample.CompactTests.weak_sigma_hemi : TopologyByExample.CompactTests.Hemicompact X)
  exact (i_435 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__weakly_locally_compact v_cantor_set_times_naturals__sigma_compact)
private theorem v_finite_discrete__hereditarily_connected : ¬(TopologyByExample.HereditarilyConnectedSpace Bool) := by
  have i_437 (X : Type) [TopologicalSpace X] : (TopologyByExample.HereditarilyConnectedSpace X) → PreirreducibleSpace X := by
    intro h1
    exact (TopologyByExample.HereditarilyConnectedSpace.preirreducibleSpace : PreirreducibleSpace X)
  exact fun hj ↦ v_finite_discrete__hyperconnected (i_437 Bool hj)
private theorem v_cantor_set__hereditarily_connected : ¬(TopologyByExample.HereditarilyConnectedSpace (ℕ → Bool)) := by
  have tr_436 (X : Type) [TopologicalSpace X] : ((TopologyByExample.HereditarilyConnectedSpace (ℕ → X)) → (TopologyByExample.HereditarilyConnectedSpace X)) := fun h ↦ (let _ := h; TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_power)
  exact fun htarget ↦ v_finite_discrete__hereditarily_connected ((tr_436 Bool) htarget)
private theorem v_cantor_set_times_naturals__hereditarily_connected : ¬(TopologyByExample.HereditarilyConnectedSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_438 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((TopologyByExample.HereditarilyConnectedSpace (X × Y)) → (TopologyByExample.HereditarilyConnectedSpace X)) ∧ ((TopologyByExample.HereditarilyConnectedSpace (X × Y)) → (TopologyByExample.HereditarilyConnectedSpace Y)) := ⟨fun h ↦ (let _ := h; (TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_prod (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_prod (X := X) (Y := Y)).2)⟩
  exact fun htarget ↦ v_cantor_set__hereditarily_connected (((tr_438 (ℕ → Bool) ℕ)).1 htarget)
private theorem v_cantor_set_times_naturals__hereditarily_lindelof : HereditarilyLindelofSpace ((ℕ → Bool) × ℕ) := by
  have i_439 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → HereditarilyLindelofSpace X := by
    intro h1
    exact (inferInstance : HereditarilyLindelofSpace X)
  exact (i_439 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__second_countable)
private theorem v_cantor_set__hereditarily_paracompact : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool) := by
  have i_440 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.HereditarilyParacompactSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.metrizable_hereditarilyParacompact : TopologyByExample.HereditarilyParacompactSpace X)
  exact (i_440 (ℕ → Bool) v_cantor_set__metrizable)
private theorem v_cantor_set_times_naturals__hereditarily_paracompact : TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × ℕ) := by
  have i_441 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.HereditarilyParacompactSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.metrizable_hereditarilyParacompact : TopologyByExample.HereditarilyParacompactSpace X)
  exact (i_441 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__metrizable)
private theorem v_cantor_set__hereditarily_realcompact : TopologyByExample.HereditarilyRealcompactSpace (ℕ → Bool) := by
  have i_442 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace X) → (CompletelyRegularSpace X) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) → TopologyByExample.HereditarilyRealcompactSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.SatV3.hereditarilyRealcompactSpace_of_submetrizable h3 : TopologyByExample.HereditarilyRealcompactSpace X)
  exact (i_442 (ℕ → Bool) v_cantor_set__submetrizable v_cantor_set__completely_regular v_cantor_set__cardinality_at_most_2_to_c)
private theorem v_cantor_set_times_naturals__hereditarily_realcompact : TopologyByExample.HereditarilyRealcompactSpace ((ℕ → Bool) × ℕ) := by
  have i_443 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace X) → (CompletelyRegularSpace X) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) → TopologyByExample.HereditarilyRealcompactSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.SatV3.hereditarilyRealcompactSpace_of_submetrizable h3 : TopologyByExample.HereditarilyRealcompactSpace X)
  exact (i_443 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__submetrizable v_cantor_set_times_naturals__completely_regular v_cantor_set_times_naturals__cardinality_at_most_2_to_c)
private theorem v_finite_discrete__homeomorphism_fixed_point_property : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) := by
  have i_445 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → (TopologyByExample.HomeomorphismFixedPointProperty X) → Subsingleton X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.discrete_hfpp_subsingleton : Subsingleton X)
  exact fun hj ↦ v_finite_discrete__subsingleton (i_445 Bool v_finite_discrete__discrete hj)
private theorem v_cantor_set__homeomorphism_fixed_point_property : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) := by
  have tr_444 (X : Type) [TopologicalSpace X] : ((TopologyByExample.HomeomorphismFixedPointProperty (ℕ → X)) → (TopologyByExample.HomeomorphismFixedPointProperty X)) := TopologyByExample.power_hfpp_reflects (ι := ℕ)
  exact fun htarget ↦ v_finite_discrete__homeomorphism_fixed_point_property ((tr_444 Bool) htarget)
private theorem v_cantor_set_times_naturals__homeomorphism_fixed_point_property : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_446 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((TopologyByExample.HomeomorphismFixedPointProperty (X × Y)) → (TopologyByExample.HomeomorphismFixedPointProperty X)) ∧ ((TopologyByExample.HomeomorphismFixedPointProperty (X × Y)) → (TopologyByExample.HomeomorphismFixedPointProperty Y)) := ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_hfpp_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_hfpp_reflects (X := X) (Y := Y)).2)⟩
  exact fun htarget ↦ v_cantor_set__homeomorphism_fixed_point_property (((tr_446 (ℕ → Bool) ℕ)).1 htarget)
private theorem v_cantor_set__hyperconnected : ¬(PreirreducibleSpace (ℕ → Bool)) := by
  have tr_447 (X : Type) [TopologicalSpace X] : (PreirreducibleSpace (ℕ → X)) ↔ (PreirreducibleSpace X) := TopologyByExample.preirreducibleSpace_pi_nat_iff
  exact fun hr ↦ v_finite_discrete__hyperconnected ((tr_447 Bool).mp hr)
private theorem v_cantor_set_times_naturals__hyperconnected : ¬(PreirreducibleSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_448 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (PreirreducibleSpace (X × Y)) ↔ (PreirreducibleSpace X) ∧ (PreirreducibleSpace Y) := TopologyByExample.preirreducibleSpace_prod_iff
  exact fun hr ↦ v_cantor_set__hyperconnected (((tr_448 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set__indiscrete : ¬(IndiscreteTopology (ℕ → Bool)) := by
  have i_449 (X : Type) [TopologicalSpace X] : (IndiscreteTopology X) → PreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.IndiscreteTopology.preconnectedSpace : PreconnectedSpace X)
  exact fun hj ↦ v_cantor_set__connected (i_449 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__indiscrete : ¬(IndiscreteTopology ((ℕ → Bool) × ℕ)) := by
  have i_450 (X : Type) [TopologicalSpace X] : (IndiscreteTopology X) → TopologyByExample.TorontoSpace X := by
    intro h1
    exact (TopologyByExample.TorontoSpace.of_indiscrete : TopologyByExample.TorontoSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__toronto (i_450 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__k_lindelof : TopologyByExample.CoverGames.CountableSubcover .compact (ℕ → Bool) := by
  have i_451 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.CoverGames.CountableSubcover .compact X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k4_1 _ _ inferInstance hn) : TopologyByExample.CoverGames.CountableSubcover .compact X)
  exact (i_451 (ℕ → Bool) v_cantor_set__second_countable)
private theorem v_cantor_set_times_naturals__k_lindelof : TopologyByExample.CoverGames.CountableSubcover .compact ((ℕ → Bool) × ℕ) := by
  have i_452 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.CoverGames.CountableSubcover .compact X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k4_1 _ _ inferInstance hn) : TopologyByExample.CoverGames.CountableSubcover .compact X)
  exact (i_452 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__second_countable)
private theorem v_cantor_set__countably_compact : CountablyCompactSpace (ℕ → Bool) := by
  have i_453 (X : Type) [TopologicalSpace X] : (CompactSpace X) → CountablyCompactSpace X := by
    intro h1
    exact (inferInstance : CountablyCompactSpace X)
  exact (i_453 (ℕ → Bool) v_cantor_set__compact)
private theorem v_cantor_set__k_menger : TopologyByExample.CoverGames.Wins .compact .fin .sequence (ℕ → Bool) := by
  have i_454 (X : Type) [TopologicalSpace X] : (CountablyCompactSpace X) → (TopologyByExample.DieudonneCompleteSpace X) → TopologyByExample.CoverGames.Wins .compact .fin .sequence X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T336 _ _ inferInstance inferInstance hn) : TopologyByExample.CoverGames.Wins .compact .fin .sequence X)
  exact (i_454 (ℕ → Bool) v_cantor_set__countably_compact v_cantor_set__dieudonne_complete)
private theorem v_cantor_set_times_naturals__markov_k_rothberger : TopologyByExample.CoverGames.Wins .compact .one .current ((ℕ → Bool) × ℕ) := by
  have i_455 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.Hemicompact X) → TopologyByExample.CoverGames.Wins .compact .one .current X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k1_1 _ _ inferInstance hn) : TopologyByExample.CoverGames.Wins .compact .one .current X)
  exact (i_455 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__hemicompact)
private theorem v_cantor_set_times_naturals__strategically_k_rothberger : TopologyByExample.CoverGames.Wins .compact .one .history ((ℕ → Bool) × ℕ) := by
  have i_456 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .one .current X) → TopologyByExample.CoverGames.Wins .compact .one .history X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .compact .one .history X)
  exact (i_456 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__markov_k_rothberger)
private theorem v_cantor_set_times_naturals__k_rothberger : TopologyByExample.CoverGames.Wins .compact .one .sequence ((ℕ → Bool) × ℕ) := by
  have i_457 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .one .history X) → TopologyByExample.CoverGames.Wins .compact .one .sequence X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X)
  exact (i_457 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__strategically_k_rothberger)
private theorem v_cantor_set_times_naturals__k_menger : TopologyByExample.CoverGames.Wins .compact .fin .sequence ((ℕ → Bool) × ℕ) := by
  have i_458 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .one .sequence X) → TopologyByExample.CoverGames.Wins .compact .fin .sequence X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X)
  exact (i_458 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__k_rothberger)
private theorem v_cantor_set_times_naturals__k1_space : CompactlyCoherentSpace ((ℕ → Bool) × ℕ) := by
  have i_459 (X : Type) [TopologicalSpace X] : (CompactlyGeneratedSpace X) → CompactlyCoherentSpace X := by
    intro h1
    exact (TopologyByExample.CompactTests.two_one : CompactlyCoherentSpace X)
  exact (i_459 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__k2_space)
private theorem v_cantor_set_times_naturals__k_omega_1_space : TopologyByExample.CompactTests.KOmega false ((ℕ → Bool) × ℕ) := by
  have i_460 (X : Type) [TopologicalSpace X] : (CompactlyCoherentSpace X) → (TopologyByExample.CompactTests.Hemicompact X) → TopologyByExample.CompactTests.KOmega false X := by
    intro h1 h2
    exact (TopologyByExample.CompactTests.one_hemi_omega : TopologyByExample.CompactTests.KOmega false X)
  exact (i_460 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__k1_space v_cantor_set_times_naturals__hemicompact)
private theorem v_cantor_set__k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff (ℕ → Bool) := by
  have i_461 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.CompactTests.KOneHausdorff X := by
    intro h1
    exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff X)
  exact (i_461 (ℕ → Bool) v_cantor_set__t2)
private theorem v_cantor_set__k_omega_3_space : TopologyByExample.CompactTests.KOmega true (ℕ → Bool) := by
  have i_462 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOmega false X) → (TopologyByExample.CompactTests.KOneHausdorff X) → TopologyByExample.CompactTests.KOmega true X := by
    intro h1 h2
    exact (TopologyByExample.CompactTests.omega_strong h1 : TopologyByExample.CompactTests.KOmega true X)
  exact (i_462 (ℕ → Bool) v_cantor_set__k_omega_1_space v_cantor_set__k1_hausdorff)
private theorem v_cantor_set_times_naturals__k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff ((ℕ → Bool) × ℕ) := by
  have i_463 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.CompactTests.KOneHausdorff X := by
    intro h1
    exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff X)
  exact (i_463 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__t2)
private theorem v_cantor_set_times_naturals__k_omega_3_space : TopologyByExample.CompactTests.KOmega true ((ℕ → Bool) × ℕ) := by
  have i_464 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOmega false X) → (TopologyByExample.CompactTests.KOneHausdorff X) → TopologyByExample.CompactTests.KOmega true X := by
    intro h1 h2
    exact (TopologyByExample.CompactTests.omega_strong h1 : TopologyByExample.CompactTests.KOmega true X)
  exact (i_464 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__k_omega_1_space v_cantor_set_times_naturals__k1_hausdorff)
private theorem v_cantor_set__markov_k_rothberger : TopologyByExample.CoverGames.Wins .compact .one .current (ℕ → Bool) := by
  have i_465 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.Hemicompact X) → TopologyByExample.CoverGames.Wins .compact .one .current X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k1_1 _ _ inferInstance hn) : TopologyByExample.CoverGames.Wins .compact .one .current X)
  exact (i_465 (ℕ → Bool) v_cantor_set__hemicompact)
private theorem v_cantor_set__strategically_k_rothberger : TopologyByExample.CoverGames.Wins .compact .one .history (ℕ → Bool) := by
  have i_466 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .one .current X) → TopologyByExample.CoverGames.Wins .compact .one .history X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .compact .one .history X)
  exact (i_466 (ℕ → Bool) v_cantor_set__markov_k_rothberger)
private theorem v_cantor_set__k_rothberger : TopologyByExample.CoverGames.Wins .compact .one .sequence (ℕ → Bool) := by
  have i_467 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .one .history X) → TopologyByExample.CoverGames.Wins .compact .one .sequence X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X)
  exact (i_467 (ℕ → Bool) v_cantor_set__strategically_k_rothberger)
private theorem v_cantor_set__k1_space : CompactlyCoherentSpace (ℕ → Bool) := by
  have i_468 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOmega false X) → CompactlyCoherentSpace X := by
    intro h1
    exact (TopologyByExample.CompactTests.omega_one h1 : CompactlyCoherentSpace X)
  exact (i_468 (ℕ → Bool) v_cantor_set__k_omega_1_space)
private theorem v_cantor_set__k2_hausdorff : TopologyByExample.CompactTests.KTwoHausdorff (ℕ → Bool) := by
  have i_469 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOneHausdorff X) → TopologyByExample.CompactTests.KTwoHausdorff X := by
    intro h1
    exact (TopologyByExample.CompactTests.k1h_k2h : TopologyByExample.CompactTests.KTwoHausdorff X)
  exact (i_469 (ℕ → Bool) v_cantor_set__k1_hausdorff)
private theorem v_discrete_naturals__k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff ℕ := by
  have i_471 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.CompactTests.KOneHausdorff X := by
    intro h1
    exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff X)
  exact (i_471 ℕ v_discrete_naturals__t2)
private theorem v_discrete_naturals__k2_hausdorff : TopologyByExample.CompactTests.KTwoHausdorff ℕ := by
  have i_472 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOneHausdorff X) → TopologyByExample.CompactTests.KTwoHausdorff X := by
    intro h1
    exact (TopologyByExample.CompactTests.k1h_k2h : TopologyByExample.CompactTests.KTwoHausdorff X)
  exact (i_472 ℕ v_discrete_naturals__k1_hausdorff)
private theorem v_cantor_set_times_naturals__k2_hausdorff : TopologyByExample.CompactTests.KTwoHausdorff ((ℕ → Bool) × ℕ) := by
  have _ : TopologyByExample.CompactTests.KTwoHausdorff (ℕ → Bool) := v_cantor_set__k2_hausdorff
  have _ : TopologyByExample.CompactTests.KTwoHausdorff ℕ := v_discrete_naturals__k2_hausdorff
  have tr_470 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.CompactTests.KTwoHausdorff X] [TopologyByExample.CompactTests.KTwoHausdorff Y] : TopologyByExample.CompactTests.KTwoHausdorff (X × Y) := TopologyByExample.SatX1.kTwoHausdorff_prod
  exact tr_470 (ℕ → Bool) ℕ
private theorem v_cantor_set__k2_space : CompactlyGeneratedSpace (ℕ → Bool) := by
  have i_473 (X : Type) [TopologicalSpace X] : (WeaklyLocallyCompactSpace X) → (T2Space X) → CompactlyGeneratedSpace X := by
    intro h1 h2
    exact (TopologyByExample.compactlyGenerated_of_weaklyLocallyCompact_t2 : CompactlyGeneratedSpace X)
  exact (i_473 (ℕ → Bool) v_cantor_set__weakly_locally_compact v_cantor_set__t2)
private theorem v_cantor_set__k3_space : TopologyByExample.CompactTests.KThree (ℕ → Bool) := by
  have i_474 (X : Type) [TopologicalSpace X] : (FrechetUrysohnSpace X) → (TopologyByExample.KCSquare X) → TopologyByExample.CompactTests.KThree X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T368 _ _ inferInstance hn inferInstance) : TopologyByExample.CompactTests.KThree X)
  exact (i_474 (ℕ → Bool) v_cantor_set__frechet_urysohn v_cantor_set__kc_square)
private theorem v_cantor_set_times_naturals__k3_space : TopologyByExample.CompactTests.KThree ((ℕ → Bool) × ℕ) := by
  have i_475 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → (TopologyByExample.WeakHausdorffSpace X) → TopologyByExample.CompactTests.KThree X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T578 _ _ inferInstance hn inferInstance) : TopologyByExample.CompactTests.KThree X)
  exact (i_475 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__first_countable v_cantor_set_times_naturals__weak_hausdorff)
private theorem v_cantor_set_times_naturals__kc_space : TopologyByExample.KCSpace ((ℕ → Bool) × ℕ) := by
  have i_476 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.KCSpace X := by
    intro h1
    exact (TopologyByExample.kcSpace_of_t2Space : TopologyByExample.KCSpace X)
  exact (i_476 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__t2)
private theorem v_discrete_naturals__kc_square : TopologyByExample.KCSquare ℕ := by
  have i_478 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.KCSquare X := by
    intro h1
    exact (TopologyByExample.kcSquare_of_t2Space : TopologyByExample.KCSquare X)
  exact (i_478 ℕ v_discrete_naturals__t2)
private theorem v_cantor_set_times_naturals__kc_square : TopologyByExample.KCSquare ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_477 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.KCSquare (X × Y)) ↔ (TopologyByExample.KCSquare X) ∧ (TopologyByExample.KCSquare Y) := TopologyByExample.CoreProductTransfers.kcSquare_prod_iff
  exact (tr_477 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__kc_square, v_discrete_naturals__kc_square⟩
private theorem v_cantor_set__lc_one : ¬(TopologyByExample.LocalHomotopy.LCOne ((ℕ → Bool))) := by
  have i_479 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.LCOne (X)) → LocallyPathConnectedSpace X := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.local_of_one h1 : LocallyPathConnectedSpace X)
  exact fun hj ↦ v_cantor_set__locally_path_connected (i_479 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__locally_path_connected : ¬(LocallyPathConnectedSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_480 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (LocallyPathConnectedSpace (X × Y)) ↔ (LocallyPathConnectedSpace X) ∧ (LocallyPathConnectedSpace Y) := TopologyByExample.locallyPathConnectedSpace_prod_iff
  exact fun hr ↦ v_cantor_set__locally_path_connected (((tr_480 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set_times_naturals__lc_one : ¬(TopologyByExample.LocalHomotopy.LCOne (((ℕ → Bool) × ℕ))) := by
  have i_481 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.LCOne (X)) → LocallyPathConnectedSpace X := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.local_of_one h1 : LocallyPathConnectedSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__locally_path_connected (i_481 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__lc : ¬(LocallyContractibleSpace ((ℕ → Bool))) := by
  have i_482 (X : Type) [TopologicalSpace X] : (LocallyContractibleSpace (X)) → LocallyPathConnectedSpace X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_2 _ _ h1 hn) : LocallyPathConnectedSpace X)
  exact fun hj ↦ v_cantor_set__locally_path_connected (i_482 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__lc : ¬(LocallyContractibleSpace (((ℕ → Bool) × ℕ))) := by
  have i_483 (X : Type) [TopologicalSpace X] : (LocallyContractibleSpace (X)) → LocallyPathConnectedSpace X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_2 _ _ h1 hn) : LocallyPathConnectedSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__locally_path_connected (i_483 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__locally_arc_connected : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) := by
  have i_484 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyArcConnectedSpace X) → LocallyPathConnectedSpace X := by
    intro h1
    exact (inferInstance : LocallyPathConnectedSpace X)
  exact fun hj ↦ v_cantor_set__locally_path_connected (i_484 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__locally_arc_connected : ¬(TopologyByExample.LocallyArcConnectedSpace ((ℕ → Bool) × ℕ)) := by
  have i_485 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyArcConnectedSpace X) → LocallyPathConnectedSpace X := by
    intro h1
    exact (inferInstance : LocallyPathConnectedSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__locally_path_connected (i_485 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__locally_contractible : ¬(TopologyByExample.LocalHomotopy.LocalContractible ((ℕ → Bool))) := by
  have i_486 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.LocalContractible (X)) → LocallyContractibleSpace (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.lc_of_local h1 : LocallyContractibleSpace (X))
  exact fun hj ↦ v_cantor_set__lc (i_486 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__locally_contractible : ¬(TopologyByExample.LocalHomotopy.LocalContractible (((ℕ → Bool) × ℕ))) := by
  have i_487 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.LocalContractible (X)) → LocallyContractibleSpace (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.lc_of_local h1 : LocallyContractibleSpace (X))
  exact fun hj ↦ v_cantor_set_times_naturals__lc (i_487 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__locally_countable : ¬(TopologyByExample.LocallyCountableSpace (ℕ → Bool)) := by
  have i_488 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyCountableSpace X) → (LindelofSpace X) → Countable X := by
    intro h1 h2
    exact (TopologyByExample.LocallyCountableSpace.countable : Countable X)
  exact fun hj ↦ v_cantor_set__countable (i_488 (ℕ → Bool) hj v_cantor_set__lindelof)
private theorem v_cantor_set_times_naturals__locally_countable : ¬(TopologyByExample.LocallyCountableSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_489 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.LocallyCountableSpace (X × Y)) ↔ (TopologyByExample.LocallyCountableSpace X) ∧ (TopologyByExample.LocallyCountableSpace Y) := TopologyByExample.LocallyCountableSpace.prod_iff
  exact fun hr ↦ v_cantor_set__locally_countable (((tr_489 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set__locally_embedded_arc_connected : ¬(TopologyByExample.EmbeddedArcs.Local (ℕ → Bool)) := by
  have i_490 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddedArcs.Local X) → TopologyByExample.LocallyArcConnectedSpace X := by
    intro h1
    exact (TopologyByExample.EmbeddedArcs.local_arc : TopologyByExample.LocallyArcConnectedSpace X)
  exact fun hj ↦ v_cantor_set__locally_arc_connected (i_490 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__locally_embedded_arc_connected : ¬(TopologyByExample.EmbeddedArcs.Local ((ℕ → Bool) × ℕ)) := by
  have i_491 (X : Type) [TopologicalSpace X] : (TopologyByExample.EmbeddedArcs.Local X) → TopologyByExample.LocallyArcConnectedSpace X := by
    intro h1
    exact (TopologyByExample.EmbeddedArcs.local_arc : TopologyByExample.LocallyArcConnectedSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__locally_arc_connected (i_491 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__locally_euclidean_half_space : ¬(TopologyByExample.LocalModels.Variable true (ℕ → Bool)) := by
  have i_492 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Variable true X) → TopologyByExample.LocalHomotopy.LocalContractible (X) := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_1 _ _ h1 hn) : TopologyByExample.LocalHomotopy.LocalContractible (X))
  exact fun hj ↦ v_cantor_set__locally_contractible (i_492 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__locally_euclidean_half_space : ¬(TopologyByExample.LocalModels.Variable true ((ℕ → Bool) × ℕ)) := by
  have i_493 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Variable true X) → TopologyByExample.LocalHomotopy.LocalContractible (X) := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_1 _ _ h1 hn) : TopologyByExample.LocalHomotopy.LocalContractible (X))
  exact fun hj ↦ v_cantor_set_times_naturals__locally_contractible (i_493 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__locally_euclidean : ¬(TopologyByExample.LocalModels.Variable false (ℕ → Bool)) := by
  have i_494 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Variable false X) → TopologyByExample.LocalHomotopy.LocalContractible (X) := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_3 _ _ h1 hn) : TopologyByExample.LocalHomotopy.LocalContractible (X))
  exact fun hj ↦ v_cantor_set__locally_contractible (i_494 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__locally_euclidean : ¬(TopologyByExample.LocalModels.Variable false ((ℕ → Bool) × ℕ)) := by
  have i_495 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Variable false X) → TopologyByExample.LocalHomotopy.LocalContractible (X) := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_3 _ _ h1 hn) : TopologyByExample.LocalHomotopy.LocalContractible (X))
  exact fun hj ↦ v_cantor_set_times_naturals__locally_contractible (i_495 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__locally_finite : ¬(TopologyByExample.LocallyFiniteSpace (ℕ → Bool)) := by
  have i_496 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyFiniteSpace X) → AlexandrovDiscrete X := by
    intro h1
    exact (TopologyByExample.LocallyFiniteSpace.alexandrov : AlexandrovDiscrete X)
  exact fun hj ↦ v_cantor_set__alexandrov (i_496 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__locally_finite : ¬(TopologyByExample.LocallyFiniteSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_497 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.LocallyFiniteSpace (X × Y)) ↔ (TopologyByExample.LocallyFiniteSpace X) ∧ (TopologyByExample.LocallyFiniteSpace Y) := TopologyByExample.LocallyFiniteSpace.prod_iff
  exact fun hr ↦ v_cantor_set__locally_finite (((tr_497 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set__totally_disconnected : TotallyDisconnectedSpace (ℕ → Bool) := by
  have tr_498 (X : Type) [TopologicalSpace X] : (TotallyDisconnectedSpace (ℕ → X)) ↔ (TotallyDisconnectedSpace X) := TopologyByExample.totallyDisconnectedSpace_pi_nat_iff
  exact (tr_498 Bool).mpr v_finite_discrete__totally_disconnected
private theorem v_cantor_set__topological_manifold_with_boundary : ¬(TopologyByExample.LocalModels.Manifold true (ℕ → Bool)) := by
  have i_499 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Manifold true X) → (TotallyDisconnectedSpace X) → DiscreteTopology X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.m1_2 _ _ h1 inferInstance hn) : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set__discrete (i_499 (ℕ → Bool) hj v_cantor_set__totally_disconnected)
private theorem v_cantor_set__locally_n_euclidean_half_space : ¬(TopologyByExample.LocalModels.Fixed true (ℕ → Bool)) := by
  have i_500 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed true X) → (T2Space X) → (SecondCountableTopology X) → TopologyByExample.LocalModels.Manifold true X := by
    intro h1 h2 h3
    exact (TopologyByExample.LocalModels.manifold h1 : TopologyByExample.LocalModels.Manifold true X)
  exact fun hj ↦ v_cantor_set__topological_manifold_with_boundary (i_500 (ℕ → Bool) hj v_cantor_set__t2 v_cantor_set__second_countable)
private theorem v_cantor_set__locally_half_line : ¬(TopologyByExample.LocalModels.Charts (ℕ → Bool) (Set.Ici (0 : ℝ))) := by
  have i_501 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) → TopologyByExample.LocalModels.Fixed true X := by
    intro h1
    exact (TopologyByExample.LocalModels.half_fixed h1 : TopologyByExample.LocalModels.Fixed true X)
  exact fun hj ↦ v_cantor_set__locally_n_euclidean_half_space (i_501 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__totally_disconnected : TotallyDisconnectedSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_502 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TotallyDisconnectedSpace (X × Y)) ↔ (TotallyDisconnectedSpace X) ∧ (TotallyDisconnectedSpace Y) := TopologyByExample.totallyDisconnectedSpace_prod_iff
  exact (tr_502 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__totally_disconnected, v_discrete_naturals__totally_disconnected⟩
private theorem v_cantor_set_times_naturals__topological_manifold_with_boundary : ¬(TopologyByExample.LocalModels.Manifold true ((ℕ → Bool) × ℕ)) := by
  have i_503 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Manifold true X) → (TotallyDisconnectedSpace X) → DiscreteTopology X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.m1_2 _ _ h1 inferInstance hn) : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set_times_naturals__discrete (i_503 ((ℕ → Bool) × ℕ) hj v_cantor_set_times_naturals__totally_disconnected)
private theorem v_cantor_set_times_naturals__locally_n_euclidean_half_space : ¬(TopologyByExample.LocalModels.Fixed true ((ℕ → Bool) × ℕ)) := by
  have i_504 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed true X) → (T2Space X) → (SecondCountableTopology X) → TopologyByExample.LocalModels.Manifold true X := by
    intro h1 h2 h3
    exact (TopologyByExample.LocalModels.manifold h1 : TopologyByExample.LocalModels.Manifold true X)
  exact fun hj ↦ v_cantor_set_times_naturals__topological_manifold_with_boundary (i_504 ((ℕ → Bool) × ℕ) hj v_cantor_set_times_naturals__t2 v_cantor_set_times_naturals__second_countable)
private theorem v_cantor_set_times_naturals__locally_half_line : ¬(TopologyByExample.LocalModels.Charts ((ℕ → Bool) × ℕ) (Set.Ici (0 : ℝ))) := by
  have i_505 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) → TopologyByExample.LocalModels.Fixed true X := by
    intro h1
    exact (TopologyByExample.LocalModels.half_fixed h1 : TopologyByExample.LocalModels.Fixed true X)
  exact fun hj ↦ v_cantor_set_times_naturals__locally_n_euclidean_half_space (i_505 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__locally_hausdorff : TopologyByExample.LocallyHausdorffSpace (ℕ → Bool) := by
  have i_506 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.LocallyHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.LocallyHausdorffSpace.of_t2 : TopologyByExample.LocallyHausdorffSpace X)
  exact (i_506 (ℕ → Bool) v_cantor_set__t2)
private theorem v_discrete_naturals__locally_hausdorff : TopologyByExample.LocallyHausdorffSpace ℕ := by
  have i_508 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.LocallyHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.LocallyHausdorffSpace.of_t2 : TopologyByExample.LocallyHausdorffSpace X)
  exact (i_508 ℕ v_discrete_naturals__t2)
private theorem v_cantor_set_times_naturals__locally_hausdorff : TopologyByExample.LocallyHausdorffSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_507 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.LocallyHausdorffSpace (X × Y)) ↔ (TopologyByExample.LocallyHausdorffSpace X) ∧ (TopologyByExample.LocallyHausdorffSpace Y) := TopologyByExample.LocallyHausdorffSpace.prod_iff
  exact (tr_507 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__locally_hausdorff, v_discrete_naturals__locally_hausdorff⟩
private theorem v_cantor_set__locally_metrizable : TopologyByExample.LocallyMetrizableSpace (ℕ → Bool) := by
  have i_509 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.LocallyMetrizableSpace X := by
    intro h1
    exact (TopologyByExample.LocallyMetrizableSpace.of_metrizable : TopologyByExample.LocallyMetrizableSpace X)
  exact (i_509 (ℕ → Bool) v_cantor_set__metrizable)
private theorem v_discrete_naturals__locally_metrizable : TopologyByExample.LocallyMetrizableSpace ℕ := by
  have i_511 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.LocallyMetrizableSpace X := by
    intro h1
    exact (TopologyByExample.LocallyMetrizableSpace.of_metrizable : TopologyByExample.LocallyMetrizableSpace X)
  exact (i_511 ℕ v_discrete_naturals__metrizable)
private theorem v_cantor_set_times_naturals__locally_metrizable : TopologyByExample.LocallyMetrizableSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_510 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.LocallyMetrizableSpace (X × Y)) ↔ (TopologyByExample.LocallyMetrizableSpace X) ∧ (TopologyByExample.LocallyMetrizableSpace Y) := TopologyByExample.LocallyMetrizableSpace.prod_iff
  exact (tr_510 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__locally_metrizable, v_discrete_naturals__locally_metrizable⟩
private theorem v_cantor_set__ultrametrizable : TopologyByExample.UltrametrizableSpace (ℕ → Bool) := by
  have tr_512 (X : Type) [TopologicalSpace X] : ((DiscreteTopology X) → (TopologyByExample.UltrametrizableSpace (ℕ → X))) := fun h ↦ let _ := h; TopologyByExample.ultrametrizable_nat_power
  exact ((tr_512 Bool) v_finite_discrete__discrete)
private theorem v_cantor_set__scott : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) := by
  have tr_513 (X : Type) [TopologicalSpace X] : ((TopologyByExample.ScottTopologySpace (ℕ → X)) → (TopologyByExample.ScottTopologySpace X)) ∧ ((TopologyByExample.ScottTopologySpace (ℕ → X)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.ScottTopologySpace X) → (FirstCountableTopology X) → (TopologyByExample.CSpace X) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.ScottTopologySpace (ℕ → X))) := ⟨TopologyByExample.scott_of_countablePower, TopologyByExample.ultraconnected_of_scott_countablePower, TopologyByExample.scott_countablePower_of_firstCountable_cSpace⟩
  exact fun htarget ↦ v_finite_discrete__ultraconnected ((((tr_513 Bool)).2).1 htarget)
private theorem v_cantor_set__topological_manifold : ¬(TopologyByExample.LocalModels.Manifold false (ℕ → Bool)) := by
  have i_514 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Manifold false X) → (TopologyByExample.UltrametrizableSpace X) → TopologyByExample.ScottTopologySpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T452 _ _ hn h1 inferInstance) : TopologyByExample.ScottTopologySpace X)
  exact fun hj ↦ v_cantor_set__scott (i_514 (ℕ → Bool) hj v_cantor_set__ultrametrizable)
private theorem v_cantor_set__locally_n_euclidean : ¬(TopologyByExample.LocalModels.Fixed false (ℕ → Bool)) := by
  have i_515 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed false X) → (T2Space X) → (SecondCountableTopology X) → TopologyByExample.LocalModels.Manifold false X := by
    intro h1 h2 h3
    exact (TopologyByExample.LocalModels.manifold h1 : TopologyByExample.LocalModels.Manifold false X)
  exact fun hj ↦ v_cantor_set__topological_manifold (i_515 (ℕ → Bool) hj v_cantor_set__t2 v_cantor_set__second_countable)
private theorem v_cantor_set_times_naturals__ultrametrizable : TopologyByExample.UltrametrizableSpace ((ℕ → Bool) × ℕ) := by
  have i_516 (X : Type) [TopologicalSpace X] : (ZeroDimensionalSpace X) → (SecondCountableTopology X) → (T2Space X) → TopologyByExample.UltrametrizableSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.SmallPropertySets.ultrametrizableSpace_of_zeroDimensional_secondCountable_t2 : TopologyByExample.UltrametrizableSpace X)
  exact (i_516 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__zero_dimensional v_cantor_set_times_naturals__second_countable v_cantor_set_times_naturals__t2)
private theorem v_cantor_set_times_naturals__scott : ¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_517 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((TopologyByExample.ScottTopologySpace (X × Y)) → (TopologyByExample.ScottTopologySpace X)) ∧ ((TopologyByExample.ScottTopologySpace (X × Y)) → (TopologyByExample.ScottTopologySpace Y)) ∧ ((TopologyByExample.ScottTopologySpace X) → (Finite Y) → (TopologyByExample.ScottTopologySpace (X × Y))) ∧ ((Finite X) → (TopologyByExample.ScottTopologySpace Y) → (TopologyByExample.ScottTopologySpace (X × Y))) := ⟨fun h ↦ @TopologyByExample.scottTopologySpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.scottTopologySpace_of_prod_right X Y _ _ _ h, fun h₁ h₂ ↦ @TopologyByExample.scottTopologySpace_prod_of_finite_right X Y _ _ h₁ h₂, fun h₁ h₂ ↦ @TopologyByExample.scottTopologySpace_prod_of_finite_left X Y _ _ h₁ h₂⟩
  exact fun htarget ↦ v_cantor_set__scott (((tr_517 (ℕ → Bool) ℕ)).1 htarget)
private theorem v_cantor_set_times_naturals__topological_manifold : ¬(TopologyByExample.LocalModels.Manifold false ((ℕ → Bool) × ℕ)) := by
  have i_518 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Manifold false X) → (TopologyByExample.UltrametrizableSpace X) → TopologyByExample.ScottTopologySpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T452 _ _ hn h1 inferInstance) : TopologyByExample.ScottTopologySpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__scott (i_518 ((ℕ → Bool) × ℕ) hj v_cantor_set_times_naturals__ultrametrizable)
private theorem v_cantor_set_times_naturals__locally_n_euclidean : ¬(TopologyByExample.LocalModels.Fixed false ((ℕ → Bool) × ℕ)) := by
  have i_519 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed false X) → (T2Space X) → (SecondCountableTopology X) → TopologyByExample.LocalModels.Manifold false X := by
    intro h1 h2 h3
    exact (TopologyByExample.LocalModels.manifold h1 : TopologyByExample.LocalModels.Manifold false X)
  exact fun hj ↦ v_cantor_set_times_naturals__topological_manifold (i_519 ((ℕ → Bool) × ℕ) hj v_cantor_set_times_naturals__t2 v_cantor_set_times_naturals__second_countable)
private theorem v_cantor_set__locally_one_euclidean : ¬(TopologyByExample.LocalModels.Charts (ℕ → Bool) ℝ) := by
  have i_520 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Charts X ℝ) → LocallyConnectedSpace X := by
    intro h1
    exact (TopologyByExample.locallyConnectedSpace_of_charts h1 : LocallyConnectedSpace X)
  exact fun hj ↦ v_cantor_set__locally_connected (i_520 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__locally_one_euclidean : ¬(TopologyByExample.LocalModels.Charts ((ℕ → Bool) × ℕ) ℝ) := by
  have i_521 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Charts X ℝ) → LocallyConnectedSpace X := by
    intro h1
    exact (TopologyByExample.locallyConnectedSpace_of_charts h1 : LocallyConnectedSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__locally_connected (i_521 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__locally_orderable : TopologyByExample.LocallyOrderableSpace (ℕ → Bool) := by
  have i_522 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.LocallyOrderableSpace X := by
    intro h1
    exact (TopologyByExample.LocallyOrderableSpace.of_orderable h1 : TopologyByExample.LocallyOrderableSpace X)
  exact (i_522 (ℕ → Bool) v_cantor_set__linearly_orderable)
private theorem v_cantor_set_times_naturals__locally_orderable : TopologyByExample.LocallyOrderableSpace ((ℕ → Bool) × ℕ) := by
  have i_523 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.LocallyOrderableSpace X := by
    intro h1
    exact (TopologyByExample.LocallyOrderableSpace.of_orderable h1 : TopologyByExample.LocallyOrderableSpace X)
  exact (i_523 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__linearly_orderable)
private theorem v_cantor_set__locally_pseudometrizable : TopologyByExample.LocallyPseudoMetrizableSpace (ℕ → Bool) := by
  have i_524 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyMetrizableSpace X) → TopologyByExample.LocallyPseudoMetrizableSpace X := by
    intro h1
    exact (TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable : TopologyByExample.LocallyPseudoMetrizableSpace X)
  exact (i_524 (ℕ → Bool) v_cantor_set__locally_metrizable)
private theorem v_discrete_naturals__locally_pseudometrizable : TopologyByExample.LocallyPseudoMetrizableSpace ℕ := by
  have i_526 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyMetrizableSpace X) → TopologyByExample.LocallyPseudoMetrizableSpace X := by
    intro h1
    exact (TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable : TopologyByExample.LocallyPseudoMetrizableSpace X)
  exact (i_526 ℕ v_discrete_naturals__locally_metrizable)
private theorem v_cantor_set_times_naturals__locally_pseudometrizable : TopologyByExample.LocallyPseudoMetrizableSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_525 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.LocallyPseudoMetrizableSpace (X × Y)) ↔ (TopologyByExample.LocallyPseudoMetrizableSpace X) ∧ (TopologyByExample.LocallyPseudoMetrizableSpace Y) := TopologyByExample.LocallyPseudoMetrizableSpace.prod_iff
  exact (tr_525 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__locally_pseudometrizable, v_discrete_naturals__locally_pseudometrizable⟩
private theorem v_cantor_set__locally_relatively_compact : TopologyByExample.LocallyRelativelyCompactSpace (ℕ → Bool) := by
  have i_527 (X : Type) [TopologicalSpace X] : (CompactSpace X) → TopologyByExample.LocallyRelativelyCompactSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.LocallyRelativelyCompactSpace X)
  exact (i_527 (ℕ → Bool) v_cantor_set__compact)
private theorem v_discrete_naturals__locally_relatively_compact : TopologyByExample.LocallyRelativelyCompactSpace ℕ := by
  have i_529 (X : Type) [TopologicalSpace X] : (RegularSpace X) → (WeaklyLocallyCompactSpace X) → TopologyByExample.LocallyRelativelyCompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace : TopologyByExample.LocallyRelativelyCompactSpace X)
  exact (i_529 ℕ v_discrete_naturals__regular v_discrete_naturals__weakly_locally_compact)
private theorem v_cantor_set_times_naturals__locally_relatively_compact : TopologyByExample.LocallyRelativelyCompactSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_528 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.LocallyRelativelyCompactSpace (X × Y)) ↔ (TopologyByExample.LocallyRelativelyCompactSpace X) ∧ (TopologyByExample.LocallyRelativelyCompactSpace Y) := TopologyByExample.locallyRelativelyCompactSpace_prod_iff
  exact (tr_528 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__locally_relatively_compact, v_discrete_naturals__locally_relatively_compact⟩
private theorem v_cantor_set__locally_simply_connected : ¬(TopologyByExample.LocalHomotopy.LocalSimple ((ℕ → Bool))) := by
  have i_530 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.LocalSimple (X)) → TopologyByExample.LocalHomotopy.LCOne (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.one_of_simple h1 : TopologyByExample.LocalHomotopy.LCOne (X))
  exact fun hj ↦ v_cantor_set__lc_one (i_530 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__locally_simply_connected : ¬(TopologyByExample.LocalHomotopy.LocalSimple (((ℕ → Bool) × ℕ))) := by
  have i_531 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.LocalSimple (X)) → TopologyByExample.LocalHomotopy.LCOne (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.one_of_simple h1 : TopologyByExample.LocalHomotopy.LCOne (X))
  exact fun hj ↦ v_cantor_set_times_naturals__lc_one (i_531 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__markov_k_menger : TopologyByExample.CoverGames.Wins .compact .fin .current (ℕ → Bool) := by
  have i_532 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .one .current X) → TopologyByExample.CoverGames.Wins .compact .fin .current X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X)
  exact (i_532 (ℕ → Bool) v_cantor_set__markov_k_rothberger)
private theorem v_cantor_set_times_naturals__markov_k_menger : TopologyByExample.CoverGames.Wins .compact .fin .current ((ℕ → Bool) × ℕ) := by
  have i_533 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .one .current X) → TopologyByExample.CoverGames.Wins .compact .fin .current X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X)
  exact (i_533 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__markov_k_rothberger)
private theorem v_cantor_set__markov_rothberger : ¬(TopologyByExample.CoverGames.Wins .point .one .current (ℕ → Bool)) := by
  have i_534 (X : Type) [TopologicalSpace X] : (T1Space X) → (TopologyByExample.CoverGames.Wins .point .one .current X) → Countable X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k10_1 _ _ inferInstance h2 hn) : Countable X)
  exact fun hj ↦ v_cantor_set__countable (i_534 (ℕ → Bool) v_cantor_set__t1 hj)
private theorem v_cantor_set_times_naturals__markov_rothberger : ¬(TopologyByExample.CoverGames.Wins .point .one .current ((ℕ → Bool) × ℕ)) := by
  have i_535 (X : Type) [TopologicalSpace X] : (T1Space X) → (TopologyByExample.CoverGames.Wins .point .one .current X) → Countable X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k10_1 _ _ inferInstance h2 hn) : Countable X)
  exact fun hj ↦ v_cantor_set_times_naturals__countable (i_535 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__t1 hj)
private theorem v_cantor_set__omega_menger : TopologyByExample.CoverGames.Wins .omega .fin .sequence (ℕ → Bool) := by
  have i_536 (X : Type) [TopologicalSpace X] : (SigmaCompactSpace X) → TopologyByExample.CoverGames.Wins .omega .fin .sequence X := by
    intro h1
    exact (TopologyByExample.TargetSpaceClosures.omegaMenger_of_sigmaCompact : TopologyByExample.CoverGames.Wins .omega .fin .sequence X)
  exact (i_536 (ℕ → Bool) v_cantor_set__sigma_compact)
private theorem v_cantor_set__menger : TopologyByExample.CoverGames.Wins .point .fin .sequence (ℕ → Bool) := by
  have i_537 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) → TopologyByExample.CoverGames.Wins .point .fin .sequence X := by
    intro h1
    exact (TopologyByExample.TargetSpaceClosures.menger_of_omegaMenger h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X)
  exact (i_537 (ℕ → Bool) v_cantor_set__omega_menger)
private theorem v_cantor_set_times_naturals__omega_menger : TopologyByExample.CoverGames.Wins .omega .fin .sequence ((ℕ → Bool) × ℕ) := by
  have i_538 (X : Type) [TopologicalSpace X] : (SigmaCompactSpace X) → TopologyByExample.CoverGames.Wins .omega .fin .sequence X := by
    intro h1
    exact (TopologyByExample.TargetSpaceClosures.omegaMenger_of_sigmaCompact : TopologyByExample.CoverGames.Wins .omega .fin .sequence X)
  exact (i_538 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__sigma_compact)
private theorem v_cantor_set_times_naturals__menger : TopologyByExample.CoverGames.Wins .point .fin .sequence ((ℕ → Bool) × ℕ) := by
  have i_539 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) → TopologyByExample.CoverGames.Wins .point .fin .sequence X := by
    intro h1
    exact (TopologyByExample.TargetSpaceClosures.menger_of_omegaMenger h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X)
  exact (i_539 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__omega_menger)
private theorem v_cantor_set__metacompact : TopologyByExample.MetacompactSpace (ℕ → Bool) := by
  have i_540 (X : Type) [TopologicalSpace X] : (SigmaCompactSpace X) → (T2Space X) → TopologyByExample.MetacompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.metacompactSpace_of_sigmaCompactSpace_of_t2Space : TopologyByExample.MetacompactSpace X)
  exact (i_540 (ℕ → Bool) v_cantor_set__sigma_compact v_cantor_set__t2)
private theorem v_cantor_set__meta_lindelof : TopologyByExample.MetaLindelofSpace (ℕ → Bool) := by
  have i_541 (X : Type) [TopologicalSpace X] : (TopologyByExample.MetacompactSpace X) → TopologyByExample.MetaLindelofSpace X := by
    intro h1
    exact (TopologyByExample.meta_of_metacompact : TopologyByExample.MetaLindelofSpace X)
  exact (i_541 (ℕ → Bool) v_cantor_set__metacompact)
private theorem v_cantor_set__para_lindelof : TopologyByExample.ParaLindelofSpace (ℕ → Bool) := by
  have i_543 (X : Type) [TopologicalSpace X] : (LindelofSpace X) → TopologyByExample.ParaLindelofSpace X := by
    intro h1
    exact (TopologyByExample.para_of_lindelof : TopologyByExample.ParaLindelofSpace X)
  exact (i_543 (ℕ → Bool) v_cantor_set__lindelof)
private theorem v_cantor_set_times_naturals__para_lindelof : TopologyByExample.ParaLindelofSpace ((ℕ → Bool) × ℕ) := by
  have tr_542 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.ParaLindelofSpace X) → (DiscreteTopology Y) → (TopologyByExample.ParaLindelofSpace (X × Y))) := fun h h' ↦ by let := h; let := h'; exact TopologyByExample.para_prod
  exact ((tr_542 (ℕ → Bool) ℕ) v_cantor_set__para_lindelof v_discrete_naturals__discrete)
private theorem v_cantor_set_times_naturals__meta_lindelof : TopologyByExample.MetaLindelofSpace ((ℕ → Bool) × ℕ) := by
  have i_544 (X : Type) [TopologicalSpace X] : (TopologyByExample.ParaLindelofSpace X) → TopologyByExample.MetaLindelofSpace X := by
    intro h1
    exact (TopologyByExample.meta_of_para : TopologyByExample.MetaLindelofSpace X)
  exact (i_544 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__para_lindelof)
private theorem v_cantor_set_times_naturals__metacompact : TopologyByExample.MetacompactSpace ((ℕ → Bool) × ℕ) := by
  have i_545 (X : Type) [TopologicalSpace X] : (ParacompactSpace X) → TopologyByExample.MetacompactSpace X := by
    intro h1
    exact (inferInstance : TopologyByExample.MetacompactSpace X)
  exact (i_545 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__paracompact)
private theorem v_cantor_set__moore_space : TopologyByExample.Develop.Moore (ℕ → Bool) := by
  have i_546 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.Develop.Developable X) → TopologyByExample.Develop.Moore X := by
    intro h1 h2
    exact (TopologyByExample.Develop.moore h1 : TopologyByExample.Develop.Moore X)
  exact (i_546 (ℕ → Bool) v_cantor_set__regular_hausdorff v_cantor_set__developable)
private theorem v_cantor_set_times_naturals__moore_space : TopologyByExample.Develop.Moore ((ℕ → Bool) × ℕ) := by
  have i_547 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.Develop.Developable X) → TopologyByExample.Develop.Moore X := by
    intro h1 h2
    exact (TopologyByExample.Develop.moore h1 : TopologyByExample.Develop.Moore X)
  exact (i_547 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__regular_hausdorff v_cantor_set_times_naturals__developable)
private theorem v_cantor_set_times_naturals__noetherian : ¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_548 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologicalSpace.NoetherianSpace (X × Y)) ↔ (TopologicalSpace.NoetherianSpace X) ∧ (TopologicalSpace.NoetherianSpace Y) := TopologyByExample.noetherianSpace_prod_iff
  exact fun hr ↦ v_cantor_set__noetherian (((tr_548 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set__nondegenerate : Nontrivial (ℕ → Bool) := by
  have i_549 (X : Type) [TopologicalSpace X] : (¬(Subsingleton X)) → Nontrivial X := by
    intro h1
    exact (not_subsingleton_iff_nontrivial.1 ‹¬ Subsingleton X› : Nontrivial X)
  exact (i_549 (ℕ → Bool) v_cantor_set__subsingleton)
private theorem v_cantor_set_times_naturals__nondegenerate : Nontrivial ((ℕ → Bool) × ℕ) := by
  have i_550 (X : Type) [TopologicalSpace X] : (¬(Subsingleton X)) → Nontrivial X := by
    intro h1
    exact (not_subsingleton_iff_nontrivial.1 ‹¬ Subsingleton X› : Nontrivial X)
  exact (i_550 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__subsingleton)
private theorem v_cantor_set__normal_hausdorff : NormalSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) := by
  have i_551 (X : Type) [TopologicalSpace X] : (NormalSpace X) → (T2Space X) → NormalSpace X ∧ T2Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.NormalHausdorff.intro : NormalSpace X ∧ T2Space X)
  exact (i_551 (ℕ → Bool) v_cantor_set__normal v_cantor_set__t2)
private theorem v_cantor_set_times_naturals__normal_hausdorff : NormalSpace ((ℕ → Bool) × ℕ) ∧ T2Space ((ℕ → Bool) × ℕ) := by
  have i_552 (X : Type) [TopologicalSpace X] : (NormalSpace X) → (T2Space X) → NormalSpace X ∧ T2Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.NormalHausdorff.intro : NormalSpace X ∧ T2Space X)
  exact (i_552 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__normal v_cantor_set_times_naturals__t2)
private theorem v_cantor_set__nowhere_locally_compact : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) := by
  have i_553 (X : Type) [TopologicalSpace X] : (WeaklyLocallyCompactSpace X) → (Nonempty X) → ¬(TopologyByExample.NowhereLocallyCompactSpace X) := by
    intro h1 c1
    exact (TopologyByExample.not_nowhere_of_weaklyLocallyCompact : ¬(TopologyByExample.NowhereLocallyCompactSpace X))
  exact (i_553 (ℕ → Bool) v_cantor_set__weakly_locally_compact c_cantor_set__nonempty)
private theorem v_discrete_naturals__nowhere_locally_compact : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) := by
  have i_555 (X : Type) [TopologicalSpace X] : (WeaklyLocallyCompactSpace X) → (Nonempty X) → ¬(TopologyByExample.NowhereLocallyCompactSpace X) := by
    intro h1 c1
    exact (TopologyByExample.not_nowhere_of_weaklyLocallyCompact : ¬(TopologyByExample.NowhereLocallyCompactSpace X))
  exact (i_555 ℕ v_discrete_naturals__weakly_locally_compact c_discrete_naturals__nonempty)
private theorem v_cantor_set_times_naturals__nowhere_locally_compact : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × ℕ)) := by
  have tr_554 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.NowhereLocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace (X × Y))) ∧ ((TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.NowhereLocallyCompactSpace (X × Y))) ∧ ((TopologyByExample.NowhereLocallyCompactSpace (X × Y)) → (TopologyByExample.NowhereLocallyCompactSpace X) ∨ (TopologyByExample.NowhereLocallyCompactSpace Y)) := ⟨fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.prod_nowhereLocallyCompact_of_left, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.prod_nowhereLocallyCompact_of_right, fun h ↦ (Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).imp id fun hX ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_nowhereLocallyCompact_of_not hX hY h⟩
  exact fun htarget ↦ Or.elim ((((tr_554 (ℕ → Bool) ℕ)).2).2 htarget) (fun h ↦ v_cantor_set__nowhere_locally_compact h) (fun h ↦ v_discrete_naturals__nowhere_locally_compact h)
private theorem v_cantor_set__omega_lindelof : TopologyByExample.CoverGames.CountableSubcover .omega (ℕ → Bool) := by
  have i_556 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.CoverGames.CountableSubcover .omega X := by
    intro h1
    exact (TopologyByExample.TargetSpaceClosures.omegaLindelof_of_secondCountable : TopologyByExample.CoverGames.CountableSubcover .omega X)
  exact (i_556 (ℕ → Bool) v_cantor_set__second_countable)
private theorem v_cantor_set_times_naturals__omega_lindelof : TopologyByExample.CoverGames.CountableSubcover .omega ((ℕ → Bool) × ℕ) := by
  have i_557 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.CoverGames.CountableSubcover .omega X := by
    intro h1
    exact (TopologyByExample.TargetSpaceClosures.omegaLindelof_of_secondCountable : TopologyByExample.CoverGames.CountableSubcover .omega X)
  exact (i_557 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__second_countable)
private theorem v_cantor_set__rothberger : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence (ℕ → Bool)) := TopologyByExample.TargetSpaceClosures.not_rothberger_cantorSet
private theorem v_cantor_set__omega_rothberger : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence (ℕ → Bool)) := by
  have i_558 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .omega .one .sequence X) → TopologyByExample.CoverGames.Wins .point .one .sequence X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_4 _ _ h1 hn) : TopologyByExample.CoverGames.Wins .point .one .sequence X)
  exact fun hj ↦ v_cantor_set__rothberger (i_558 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__rothberger : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence ((ℕ → Bool) × ℕ)) := TopologyByExample.TargetSpaceClosures.not_rothberger_cantorSet_prod
private theorem v_cantor_set_times_naturals__omega_rothberger : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence ((ℕ → Bool) × ℕ)) := by
  have i_559 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .omega .one .sequence X) → TopologyByExample.CoverGames.Wins .point .one .sequence X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_4 _ _ h1 hn) : TopologyByExample.CoverGames.Wins .point .one .sequence X)
  exact fun hj ↦ v_cantor_set_times_naturals__rothberger (i_559 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__open_components : ¬(TopologyByExample.LocalHomotopy.OpenComponents ((ℕ → Bool))) := by
  have i_560 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.OpenComponents (X)) → (TotallyDisconnectedSpace X) → DiscreteTopology X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_2 _ _ h1 inferInstance hn) : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set__discrete (i_560 (ℕ → Bool) hj v_cantor_set__totally_disconnected)
private theorem v_cantor_set_times_naturals__open_components : ¬(TopologyByExample.LocalHomotopy.OpenComponents (((ℕ → Bool) × ℕ))) := by
  have i_561 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.OpenComponents (X)) → (TotallyDisconnectedSpace X) → DiscreteTopology X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_2 _ _ h1 inferInstance hn) : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set_times_naturals__discrete (i_561 ((ℕ → Bool) × ℕ) hj v_cantor_set_times_naturals__totally_disconnected)
private theorem v_cantor_set__open_orbits : TopologyByExample.OpenOrbitsSpace (ℕ → Bool) := by
  have i_562 (X : Type) [TopologicalSpace X] : (TopologyByExample.StronglyLocallyHomogeneousSpace X) → TopologyByExample.OpenOrbitsSpace X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.slh_openOrbits : TopologyByExample.OpenOrbitsSpace X)
  exact (i_562 (ℕ → Bool) v_cantor_set__strongly_locally_homogeneous)
private theorem v_discrete_naturals__strongly_locally_homogeneous : TopologyByExample.StronglyLocallyHomogeneousSpace ℕ := by
  have i_564 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.StronglyLocallyHomogeneousSpace X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.discrete_slh : TopologyByExample.StronglyLocallyHomogeneousSpace X)
  exact (i_564 ℕ v_discrete_naturals__discrete)
private theorem v_discrete_naturals__open_orbits : TopologyByExample.OpenOrbitsSpace ℕ := by
  have i_565 (X : Type) [TopologicalSpace X] : (TopologyByExample.StronglyLocallyHomogeneousSpace X) → TopologyByExample.OpenOrbitsSpace X := by
    intro h1
    exact (TopologyByExample.HomeoGroups.slh_openOrbits : TopologyByExample.OpenOrbitsSpace X)
  exact (i_565 ℕ v_discrete_naturals__strongly_locally_homogeneous)
private theorem v_cantor_set_times_naturals__open_orbits : TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) × ℕ) := by
  have _ : TopologyByExample.OpenOrbitsSpace (ℕ → Bool) := v_cantor_set__open_orbits
  have _ : TopologyByExample.OpenOrbitsSpace ℕ := v_discrete_naturals__open_orbits
  have tr_563 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.OpenOrbitsSpace Y] : TopologyByExample.OpenOrbitsSpace (X × Y) := TopologyByExample.HomeoGroups.prod_openOrbits
  exact tr_563 (ℕ → Bool) ℕ
private theorem v_cantor_set__open_path_components : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents ((ℕ → Bool))) := by
  have i_566 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) → DiscreteTopology X := by
    intro h1 h2
    exact (TopologyByExample.SatX2.discreteTopology_of_openPathComponents h2 : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set__discrete (i_566 (ℕ → Bool) v_cantor_set__totally_path_disconnected hj)
private theorem v_cantor_set_times_naturals__open_path_components : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (((ℕ → Bool) × ℕ))) := by
  have i_567 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) → DiscreteTopology X := by
    intro h1 h2
    exact (TopologyByExample.SatX2.discreteTopology_of_openPathComponents h2 : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set_times_naturals__discrete (i_567 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__totally_path_disconnected hj)
private theorem v_cantor_set__ordinal_space : ¬(TopologyByExample.OrdinalTopologySpace (ℕ → Bool)) := by
  have i_568 (X : Type) [TopologicalSpace X] : (TopologyByExample.OrdinalTopologySpace X) → TopologyByExample.ScatteredSpace X := by
    intro h1
    exact (TopologyByExample.scattered_of_ordinal : TopologyByExample.ScatteredSpace X)
  exact fun hj ↦ v_cantor_set__scattered (i_568 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__ordinal_space : ¬(TopologyByExample.OrdinalTopologySpace ((ℕ → Bool) × ℕ)) := by
  have i_569 (X : Type) [TopologicalSpace X] : (TopologyByExample.OrdinalTopologySpace X) → TopologyByExample.ScatteredSpace X := by
    intro h1
    exact (TopologyByExample.scattered_of_ordinal : TopologyByExample.ScatteredSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__scattered (i_569 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__p_space : ¬(TopologyByExample.PSpace (ℕ → Bool)) := by
  have tr_570 (X : Type) [TopologicalSpace X] : ((IndiscreteTopology X) → (IndiscreteTopology (ℕ → X))) ∧ ((TopologyByExample.PSpace (ℕ → X)) → (IndiscreteTopology X)) ∧ ((TopologicalSpace.NoetherianSpace (ℕ → X)) → (IndiscreteTopology X)) := ⟨TopologyByExample.indiscrete_countablePower, TopologyByExample.indiscrete_of_pSpace_countablePower, TopologyByExample.indiscrete_of_noetherian_countablePower⟩
  exact fun htarget ↦ v_finite_discrete__indiscrete ((((tr_570 Bool)).2).1 htarget)
private theorem v_cantor_set_times_naturals__p_space : ¬(TopologyByExample.PSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_571 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((TopologyByExample.PSpace (X × Y)) → (TopologyByExample.PSpace X)) ∧ ((TopologyByExample.PSpace (X × Y)) → (TopologyByExample.PSpace Y)) := ⟨fun _ ↦ (TopologyByExample.Factors.Product.pSpace (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.pSpace (X := X) (Y := Y)).2⟩
  exact fun htarget ↦ v_cantor_set__p_space (((tr_571 (ℕ → Bool) ℕ)).1 htarget)
private theorem v_cantor_set__partition_topology : ¬(TopologyByExample.PartitionTopologySpace (ℕ → Bool)) := by
  have i_572 (X : Type) [TopologicalSpace X] : (TopologyByExample.PartitionTopologySpace X) → AlexandrovDiscrete X := by
    intro h1
    exact (TopologyByExample.PartitionTopologySpace.alexandrov : AlexandrovDiscrete X)
  exact fun hj ↦ v_cantor_set__alexandrov (i_572 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__partition_topology : ¬(TopologyByExample.PartitionTopologySpace ((ℕ → Bool) × ℕ)) := by
  have i_573 (X : Type) [TopologicalSpace X] : (TopologyByExample.PartitionTopologySpace X) → AlexandrovDiscrete X := by
    intro h1
    exact (TopologyByExample.PartitionTopologySpace.alexandrov : AlexandrovDiscrete X)
  exact fun hj ↦ v_cantor_set_times_naturals__alexandrov (i_573 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__perfectly_normal_t1 : PerfectlyNormalSpace (ℕ → Bool) ∧ T1Space (ℕ → Bool) := by
  have i_574 (X : Type) [TopologicalSpace X] : (PerfectlyNormalSpace X) → (T1Space X) → PerfectlyNormalSpace X ∧ T1Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro : PerfectlyNormalSpace X ∧ T1Space X)
  exact (i_574 (ℕ → Bool) v_cantor_set__perfectly_normal v_cantor_set__t1)
private theorem v_cantor_set_times_naturals__perfectly_normal_t1 : PerfectlyNormalSpace ((ℕ → Bool) × ℕ) ∧ T1Space ((ℕ → Bool) × ℕ) := by
  have i_575 (X : Type) [TopologicalSpace X] : (PerfectlyNormalSpace X) → (T1Space X) → PerfectlyNormalSpace X ∧ T1Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro : PerfectlyNormalSpace X ∧ T1Space X)
  exact (i_575 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__perfectly_normal v_cantor_set_times_naturals__t1)
private theorem v_cantor_set__polish : TopologicalSpace.SeparableSpace (ℕ → Bool) ∧ TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) := by
  have i_576 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → (TopologicalSpace.IsCompletelyMetrizableSpace X) → TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.Polish.intro : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)
  exact (i_576 (ℕ → Bool) v_cantor_set__separable v_cantor_set__completely_metrizable)
private theorem v_cantor_set_times_naturals__polish : TopologicalSpace.SeparableSpace ((ℕ → Bool) × ℕ) ∧ TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × ℕ) := by
  have i_577 (X : Type) [TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) → (TopologicalSpace.IsCompletelyMetrizableSpace X) → TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.Polish.intro : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)
  exact (i_577 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__separable v_cantor_set_times_naturals__completely_metrizable)
private theorem v_cantor_set__proximal : TopologyByExample.ProximalSpace (ℕ → Bool) := by
  have i_578 (X : Type) [TopologicalSpace X] : (TopologyByExample.CorsonCompactSpace X) → TopologyByExample.ProximalSpace X := by
    intro h1
    exact (TopologyByExample.PointGames.corson_proximal : TopologyByExample.ProximalSpace X)
  exact (i_578 (ℕ → Bool) v_cantor_set__corson_compact)
private theorem v_discrete_naturals__proximal : TopologyByExample.ProximalSpace ℕ := by
  have i_580 (X : Type) [TopologicalSpace X] : (TopologicalSpace.PseudoMetrizableSpace X) → TopologyByExample.ProximalSpace X := by
    intro h1
    exact (TopologyByExample.ProximalSpace.of_pseudometrizable : TopologyByExample.ProximalSpace X)
  exact (i_580 ℕ v_discrete_naturals__pseudometrizable)
private theorem v_cantor_set_times_naturals__proximal : TopologyByExample.ProximalSpace ((ℕ → Bool) × ℕ) := by
  have tr_579 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.ProximalSpace X) → (TopologyByExample.ProximalSpace Y) → (TopologyByExample.ProximalSpace (X × Y))) := TopologyByExample.ProximalSpace.prod
  exact ((tr_579 (ℕ → Bool) ℕ) v_cantor_set__proximal v_discrete_naturals__proximal)
private theorem v_cantor_set__pseudometrizable : TopologicalSpace.PseudoMetrizableSpace (ℕ → Bool) := by
  have i_581 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologicalSpace.PseudoMetrizableSpace X := by
    intro h1
    exact (inferInstance : TopologicalSpace.PseudoMetrizableSpace X)
  exact (i_581 (ℕ → Bool) v_cantor_set__metrizable)
private theorem v_cantor_set_times_naturals__pseudometrizable : TopologicalSpace.PseudoMetrizableSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_582 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologicalSpace.PseudoMetrizableSpace (X × Y)) ↔ (TopologicalSpace.PseudoMetrizableSpace X) ∧ (TopologicalSpace.PseudoMetrizableSpace Y) := TopologyByExample.pseudoMetrizable_prod_iff
  exact (tr_582 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__pseudometrizable, v_discrete_naturals__pseudometrizable⟩
private theorem v_cantor_set__pseudonormal : TopologyByExample.PseudonormalSpace (ℕ → Bool) := by
  have i_583 (X : Type) [TopologicalSpace X] : (NormalSpace X) → TopologyByExample.PseudonormalSpace X := by
    intro h1
    exact (TopologyByExample.PseudonormalSpace.of_normal : TopologyByExample.PseudonormalSpace X)
  exact (i_583 (ℕ → Bool) v_cantor_set__normal)
private theorem v_cantor_set_times_naturals__pseudonormal : TopologyByExample.PseudonormalSpace ((ℕ → Bool) × ℕ) := by
  have i_584 (X : Type) [TopologicalSpace X] : (NormalSpace X) → TopologyByExample.PseudonormalSpace X := by
    intro h1
    exact (TopologyByExample.PseudonormalSpace.of_normal : TopologyByExample.PseudonormalSpace X)
  exact (i_584 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__normal)
private theorem v_cantor_set__radial : TopologyByExample.RadialSpace (ℕ → Bool) := by
  have i_585 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.RadialSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.linearlyOrderable_radial h1 : TopologyByExample.RadialSpace X)
  exact (i_585 (ℕ → Bool) v_cantor_set__linearly_orderable)
private theorem v_cantor_set__pseudoradial : TopologyByExample.RadialMore.Pseudo (ℕ → Bool) := by
  have i_586 (X : Type) [TopologicalSpace X] : (TopologyByExample.RadialSpace X) → TopologyByExample.RadialMore.Pseudo X := by
    intro h1
    exact (TopologyByExample.RadialMore.pseudo_radial : TopologyByExample.RadialMore.Pseudo X)
  exact (i_586 (ℕ → Bool) v_cantor_set__radial)
private theorem v_cantor_set_times_naturals__pseudoradial : TopologyByExample.RadialMore.Pseudo ((ℕ → Bool) × ℕ) := by
  have i_587 (X : Type) [TopologicalSpace X] : (SequentialSpace X) → TopologyByExample.RadialMore.Pseudo X := by
    intro h1
    exact (TopologyByExample.RadialMore.pseudo_seq : TopologyByExample.RadialMore.Pseudo X)
  exact (i_587 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__sequential)
private theorem v_finite_discrete__punctiform : TopologyByExample.PunctiformSpace Bool := by
  have i_589 (X : Type) [TopologicalSpace X] : (TotallyDisconnectedSpace X) → TopologyByExample.PunctiformSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.totallyDisconnected_punctiform : TopologyByExample.PunctiformSpace X)
  exact (i_589 Bool v_finite_discrete__totally_disconnected)
private theorem v_cantor_set__punctiform : TopologyByExample.PunctiformSpace (ℕ → Bool) := by
  have _ : TopologyByExample.PunctiformSpace Bool := v_finite_discrete__punctiform
  have tr_588 (X : Type) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] : TopologyByExample.PunctiformSpace (ℕ → X) := TopologyByExample.PolishSpaces.piNat_punctiform
  exact tr_588 Bool
private theorem v_discrete_naturals__punctiform : TopologyByExample.PunctiformSpace ℕ := by
  have i_591 (X : Type) [TopologicalSpace X] : (TotallyDisconnectedSpace X) → TopologyByExample.PunctiformSpace X := by
    intro h1
    exact (TopologyByExample.PolishSpaces.totallyDisconnected_punctiform : TopologyByExample.PunctiformSpace X)
  exact (i_591 ℕ v_discrete_naturals__totally_disconnected)
private theorem v_cantor_set_times_naturals__punctiform : TopologyByExample.PunctiformSpace ((ℕ → Bool) × ℕ) := by
  have _ : TopologyByExample.PunctiformSpace (ℕ → Bool) := v_cantor_set__punctiform
  have _ : TopologyByExample.PunctiformSpace ℕ := v_discrete_naturals__punctiform
  have tr_590 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.PunctiformSpace X] [TopologyByExample.PunctiformSpace Y] : TopologyByExample.PunctiformSpace (X × Y) := TopologyByExample.PolishSpaces.prod_punctiform
  exact tr_590 (ℕ → Bool) ℕ
private theorem v_finite_discrete__sober : TopologyByExample.SoberSpace Bool := by
  have i_593 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.SoberSpace X := by
    intro h1
    exact (TopologyByExample.soberSpace_of_t2Space : TopologyByExample.SoberSpace X)
  exact (i_593 Bool v_finite_discrete__t2)
private theorem v_cantor_set__sober : TopologyByExample.SoberSpace (ℕ → Bool) := by
  have tr_592 (X : Type) [TopologicalSpace X] : (TopologyByExample.SoberSpace (ℕ → X)) ↔ (TopologyByExample.SoberSpace X) := TopologyByExample.soberSpace_countablePower_iff
  exact (tr_592 Bool).mpr v_finite_discrete__sober
private theorem v_cantor_set__quasi_sober : QuasiSober (ℕ → Bool) := by
  have i_594 (X : Type) [TopologicalSpace X] : (TopologyByExample.SoberSpace X) → QuasiSober X := by
    intro h1
    exact (inferInstance : QuasiSober X)
  exact (i_594 (ℕ → Bool) v_cantor_set__sober)
private theorem v_cantor_set_times_naturals__quasi_sober : QuasiSober ((ℕ → Bool) × ℕ) := by
  have i_595 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyHausdorffSpace X) → QuasiSober X := by
    intro h1
    exact (TopologyByExample.LocallyHausdorffSpace.quasiSober : QuasiSober X)
  exact (i_595 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__locally_hausdorff)
private theorem v_finite_discrete__r0 : R0Space Bool := by
  have i_597 (X : Type) [TopologicalSpace X] : (T1Space X) → R0Space X := by
    intro h1
    exact (TopologyByExample.r0Space_of_t1Space : R0Space X)
  exact (i_597 Bool v_finite_discrete__t1)
private theorem v_cantor_set__r0 : R0Space (ℕ → Bool) := by
  have tr_596 (X : Type) [TopologicalSpace X] : (R0Space (ℕ → X)) ↔ (R0Space X) := TopologyByExample.r0Space_pi_nat_iff
  exact (tr_596 Bool).mpr v_finite_discrete__r0
private theorem v_discrete_naturals__r0 : R0Space ℕ := by
  have i_599 (X : Type) [TopologicalSpace X] : (T1Space X) → R0Space X := by
    intro h1
    exact (TopologyByExample.r0Space_of_t1Space : R0Space X)
  exact (i_599 ℕ v_discrete_naturals__t1)
private theorem v_cantor_set_times_naturals__r0 : R0Space ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_598 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (R0Space (X × Y)) ↔ (R0Space X) ∧ (R0Space Y) := TopologyByExample.r0Space_prod_iff
  exact (tr_598 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__r0, v_discrete_naturals__r0⟩
private theorem v_cantor_set__r1 : R1Space (ℕ → Bool) := by
  have i_600 (X : Type) [TopologicalSpace X] : (T2Space X) → R1Space X := by
    intro h1
    exact (inferInstance : R1Space X)
  exact (i_600 (ℕ → Bool) v_cantor_set__t2)
private theorem v_discrete_naturals__r1 : R1Space ℕ := by
  have i_602 (X : Type) [TopologicalSpace X] : (T2Space X) → R1Space X := by
    intro h1
    exact (inferInstance : R1Space X)
  exact (i_602 ℕ v_discrete_naturals__t2)
private theorem v_cantor_set_times_naturals__r1 : R1Space ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_601 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (R1Space (X × Y)) ↔ (R1Space X) ∧ (R1Space Y) := TopologyByExample.r1_prod_iff
  exact (tr_601 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__r1, v_discrete_naturals__r1⟩
private theorem v_cantor_set_times_naturals__radial : TopologyByExample.RadialSpace ((ℕ → Bool) × ℕ) := by
  have i_603 (X : Type) [TopologicalSpace X] : (FrechetUrysohnSpace X) → TopologyByExample.RadialSpace X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.frechetUrysohn_radial : TopologyByExample.RadialSpace X)
  exact (i_603 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__frechet_urysohn)
private theorem v_finite_discrete__rationally_acyclic : ¬(TopologyByExample.RationallyAcyclicSpace Bool) := by
  have i_605 (X : Type) [TopologicalSpace X] : (TopologyByExample.RationallyAcyclicSpace X) → PreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.rationallyAcyclic_connected : PreconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__connected (i_605 Bool hj)
private theorem v_cantor_set__rationally_acyclic : ¬(TopologyByExample.RationallyAcyclicSpace (ℕ → Bool)) := by
  have tr_604 (X : Type) [TopologicalSpace X] : ((TopologyByExample.RationallyAcyclicSpace (ℕ → X)) → (TopologyByExample.RationallyAcyclicSpace X)) := TopologyByExample.CWComplexes.piNat_rationallyAcyclic_reflect
  exact fun htarget ↦ v_finite_discrete__rationally_acyclic ((tr_604 Bool) htarget)
private theorem v_cantor_set_times_naturals__rationally_acyclic : ¬(TopologyByExample.RationallyAcyclicSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_606 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((TopologyByExample.RationallyAcyclicSpace (X × Y)) → (TopologyByExample.RationallyAcyclicSpace X)) ∧ ((TopologyByExample.RationallyAcyclicSpace (X × Y)) → (TopologyByExample.RationallyAcyclicSpace Y)) := TopologyByExample.CWComplexes.prod_rationallyAcyclic_reflect
  exact fun htarget ↦ v_cantor_set__rationally_acyclic (((tr_606 (ℕ → Bool) ℕ)).1 htarget)
private theorem v_cantor_set__real_tvs_topology : ¬(TopologyByExample.RealVectorTopologySpace (ℕ → Bool)) := by
  have i_607 (X : Type) [TopologicalSpace X] : (TopologyByExample.RealVectorTopologySpace X) → ContractibleSpace X := by
    intro h1
    exact (TopologyByExample.contractible_of_vector : ContractibleSpace X)
  exact fun hj ↦ v_cantor_set__contractible (i_607 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__real_tvs_topology : ¬(TopologyByExample.RealVectorTopologySpace ((ℕ → Bool) × ℕ)) := by
  have i_608 (X : Type) [TopologicalSpace X] : (TopologyByExample.RealVectorTopologySpace X) → ContractibleSpace X := by
    intro h1
    exact (TopologyByExample.contractible_of_vector : ContractibleSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__contractible (i_608 ((ℕ → Bool) × ℕ) hj)
private theorem v_finite_discrete__realcompact : TopologyByExample.RealcompactSpace Bool := by
  have i_610 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T2Space X) → TopologyByExample.RealcompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.RealcompactSpace.of_compactSpace : TopologyByExample.RealcompactSpace X)
  exact (i_610 Bool v_finite_discrete__compact v_finite_discrete__t2)
private theorem v_cantor_set__realcompact : TopologyByExample.RealcompactSpace (ℕ → Bool) := by
  have _ : TopologyByExample.RealcompactSpace Bool := v_finite_discrete__realcompact
  have tr_609 (X : Type) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] : TopologyByExample.RealcompactSpace (ℕ → X) := inferInstance
  exact tr_609 Bool
private theorem v_discrete_naturals__realcompact : TopologyByExample.RealcompactSpace ℕ := by
  have i_612 (X : Type) [TopologicalSpace X] : (CompletelyRegularSpace X) → (T0Space X) → (LindelofSpace X) → TopologyByExample.RealcompactSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.realcompactSpace_of_lindelofSpace : TopologyByExample.RealcompactSpace X)
  exact (i_612 ℕ v_discrete_naturals__completely_regular v_discrete_naturals__t0 v_discrete_naturals__lindelof)
private theorem v_cantor_set_times_naturals__realcompact : TopologyByExample.RealcompactSpace ((ℕ → Bool) × ℕ) := by
  have _ : TopologyByExample.RealcompactSpace (ℕ → Bool) := v_cantor_set__realcompact
  have _ : TopologyByExample.RealcompactSpace ℕ := v_discrete_naturals__realcompact
  have tr_611 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.RealcompactSpace X] [TopologyByExample.RealcompactSpace Y] : TopologyByExample.RealcompactSpace (X × Y) := inferInstance
  exact tr_611 (ℕ → Bool) ℕ
private theorem v_cantor_set__rigid : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) := by
  have i_613 (X : Type) [TopologicalSpace X] : (ZeroDimensionalSpace X) → (TopologicalSpace.IsCompletelyMetrizableSpace X) → (SecondCountableTopology X) → (TopologyByExample.RigidSpace X) → DiscreteTopology X := by
    intro h1 h2 h3 h4
    exact (TopologyByExample.PolishSpaces.zeroDimensional_polish_rigid_discrete : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set__discrete (i_613 (ℕ → Bool) v_cantor_set__zero_dimensional v_cantor_set__completely_metrizable v_cantor_set__second_countable hj)
private theorem v_cantor_set_times_naturals__rigid : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_614 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((TopologyByExample.RigidSpace (X × Y)) → (TopologyByExample.RigidSpace X)) ∧ ((TopologyByExample.RigidSpace (X × Y)) → (TopologyByExample.RigidSpace Y)) := ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_rigid_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_rigid_of_right hY h⟩
  exact fun htarget ↦ v_cantor_set__rigid (((tr_614 (ℕ → Bool) ℕ)).1 htarget)
private theorem v_cantor_set__second_category : ¬ IsMeagre (Set.univ : Set (ℕ → Bool)) := by
  have i_615 (X : Type) [TopologicalSpace X] : (BaireSpace X) → (Nonempty X) → ¬ IsMeagre (Set.univ : Set X) := by
    intro h1 c1
    exact (TopologyByExample.not_isMeagre_univ_of_baireSpace : ¬ IsMeagre (Set.univ : Set X))
  exact (i_615 (ℕ → Bool) v_cantor_set__baire c_cantor_set__nonempty)
private theorem v_cantor_set_times_naturals__second_category : ¬ IsMeagre (Set.univ : Set ((ℕ → Bool) × ℕ)) := by
  have i_616 (X : Type) [TopologicalSpace X] : (BaireSpace X) → (Nonempty X) → ¬ IsMeagre (Set.univ : Set X) := by
    intro h1 c1
    exact (TopologyByExample.not_isMeagre_univ_of_baireSpace : ¬ IsMeagre (Set.univ : Set X))
  exact (i_616 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__baire c_cantor_set_times_naturals__nonempty)
private theorem v_cantor_set__semi_hausdorff : TopologyByExample.SemiHausdorffSpace (ℕ → Bool) := by
  have i_617 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.SemiHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.SemiHausdorffSpace.of_t2 : TopologyByExample.SemiHausdorffSpace X)
  exact (i_617 (ℕ → Bool) v_cantor_set__t2)
private theorem v_cantor_set_times_naturals__semi_hausdorff : TopologyByExample.SemiHausdorffSpace ((ℕ → Bool) × ℕ) := by
  have i_618 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.SemiHausdorffSpace X := by
    intro h1
    exact (TopologyByExample.SemiHausdorffSpace.of_t2 : TopologyByExample.SemiHausdorffSpace X)
  exact (i_618 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__t2)
private theorem v_cantor_set__semilocally_contractible : ¬(TopologyByExample.LocalHomotopy.SemiContractible ((ℕ → Bool))) := by
  have i_619 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.SemiContractible (X)) → (TopologyByExample.UltrametrizableSpace X) → TopologyByExample.ScottTopologySpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T288 _ _ hn h1 inferInstance) : TopologyByExample.ScottTopologySpace X)
  exact fun hj ↦ v_cantor_set__scott (i_619 (ℕ → Bool) hj v_cantor_set__ultrametrizable)
private theorem v_cantor_set_times_naturals__semilocally_contractible : ¬(TopologyByExample.LocalHomotopy.SemiContractible (((ℕ → Bool) × ℕ))) := by
  have i_620 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.SemiContractible (X)) → (TotallyDisconnectedSpace X) → TopologyByExample.CompactOpenHomeoGroup X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T850 _ _ hn h1 inferInstance) : TopologyByExample.CompactOpenHomeoGroup X)
  exact fun hj ↦ v_cantor_set_times_naturals__compact_open_homeo_group (i_620 ((ℕ → Bool) × ℕ) hj v_cantor_set_times_naturals__totally_disconnected)
private theorem v_cantor_set__semilocally_simply_connected : TopologyByExample.LocalHomotopy.SemiSimple ((ℕ → Bool)) := by
  have i_621 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → TopologyByExample.LocalHomotopy.SemiSimple (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.semiSimple_of_disconnected : TopologyByExample.LocalHomotopy.SemiSimple (X))
  exact (i_621 (ℕ → Bool) v_cantor_set__totally_path_disconnected)
private theorem v_cantor_set_times_naturals__semilocally_simply_connected : TopologyByExample.LocalHomotopy.SemiSimple (((ℕ → Bool) × ℕ)) := by
  have i_622 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → TopologyByExample.LocalHomotopy.SemiSimple (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.semiSimple_of_disconnected : TopologyByExample.LocalHomotopy.SemiSimple (X))
  exact (i_622 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__totally_path_disconnected)
private theorem v_cantor_set__semimetrizable : TopologyByExample.Develop.Semi (ℕ → Bool) := by
  have i_623 (X : Type) [TopologicalSpace X] : (TopologyByExample.Develop.Developable X) → (T1Space X) → TopologyByExample.Develop.Semi X := by
    intro h1 h2
    exact (TopologyByExample.Develop.semi : TopologyByExample.Develop.Semi X)
  exact (i_623 (ℕ → Bool) v_cantor_set__developable v_cantor_set__t1)
private theorem v_discrete_naturals__developable : TopologyByExample.Develop.Developable ℕ := by
  have i_625 (X : Type) [TopologicalSpace X] : (TopologicalSpace.MetrizableSpace X) → TopologyByExample.Develop.Developable X := by
    intro h1
    exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable X)
  exact (i_625 ℕ v_discrete_naturals__metrizable)
private theorem v_discrete_naturals__semimetrizable : TopologyByExample.Develop.Semi ℕ := by
  have i_626 (X : Type) [TopologicalSpace X] : (TopologyByExample.Develop.Developable X) → (T1Space X) → TopologyByExample.Develop.Semi X := by
    intro h1 h2
    exact (TopologyByExample.Develop.semi : TopologyByExample.Develop.Semi X)
  exact (i_626 ℕ v_discrete_naturals__developable v_discrete_naturals__t1)
private theorem v_cantor_set_times_naturals__semimetrizable : TopologyByExample.Develop.Semi ((ℕ → Bool) × ℕ) := by
  have _ : TopologyByExample.Develop.Semi (ℕ → Bool) := v_cantor_set__semimetrizable
  have _ : TopologyByExample.Develop.Semi ℕ := v_discrete_naturals__semimetrizable
  have tr_624 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.Develop.Semi X] [TopologyByExample.Develop.Semi Y] : TopologyByExample.Develop.Semi (X × Y) := TopologyByExample.SatX1.semi_prod
  exact tr_624 (ℕ → Bool) ℕ
private theorem v_finite_discrete__locally_n_euclidean_half_space : TopologyByExample.LocalModels.Fixed true Bool := by
  have i_628 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.LocalModels.Fixed true X := by
    intro h1
    exact (TopologyByExample.LocalModels.fixed_of_discrete : TopologyByExample.LocalModels.Fixed true X)
  exact (i_628 Bool v_finite_discrete__discrete)
private theorem v_finite_discrete__semiregular : TopologyByExample.SemiregularSpace Bool := by
  have i_629 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed true X) → (¬(TopologyByExample.SemiregularSpace X)) → ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) := by
    intro h1 h2
    exact ((fun hn ↦ @TopologyByExample.ForbiddenTriples.T691 _ _ h1 h2 hn) : ¬(TopologyByExample.StronglyTwoHomogeneousSpace X))
  exact Classical.byContradiction fun hj ↦ (i_629 Bool v_finite_discrete__locally_n_euclidean_half_space hj) v_finite_discrete__strongly_2_homogeneous
private theorem v_cantor_set__semiregular : TopologyByExample.SemiregularSpace (ℕ → Bool) := by
  have tr_627 (X : Type) [TopologicalSpace X] : (TopologyByExample.SemiregularSpace (ℕ → X)) ↔ (TopologyByExample.SemiregularSpace X) := TopologyByExample.CorePowerTransfers.semiregularSpace_pi_nat_iff
  exact (tr_627 Bool).mpr v_finite_discrete__semiregular
private theorem v_discrete_naturals__locally_n_euclidean_half_space : TopologyByExample.LocalModels.Fixed true ℕ := by
  have i_631 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.LocalModels.Fixed true X := by
    intro h1
    exact (TopologyByExample.LocalModels.fixed_of_discrete : TopologyByExample.LocalModels.Fixed true X)
  exact (i_631 ℕ v_discrete_naturals__discrete)
private theorem v_discrete_naturals__markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current ℕ := by
  have i_632 (X : Type) [TopologicalSpace X] : (Countable X) → TopologyByExample.CoverGames.Wins .point .one .current X := by
    intro h1
    exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current X)
  exact (i_632 ℕ v_discrete_naturals__countable)
private theorem v_discrete_naturals__semiregular : TopologyByExample.SemiregularSpace ℕ := by
  have i_633 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed true X) → (TopologyByExample.CoverGames.Wins .point .one .current X) → TopologyByExample.SemiregularSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T514 _ _ h1 h2 hn) : TopologyByExample.SemiregularSpace X)
  exact (i_633 ℕ v_discrete_naturals__locally_n_euclidean_half_space v_discrete_naturals__markov_rothberger)
private theorem v_cantor_set_times_naturals__semiregular : TopologyByExample.SemiregularSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_630 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.SemiregularSpace (X × Y)) ↔ (TopologyByExample.SemiregularSpace X) ∧ (TopologyByExample.SemiregularSpace Y) := TopologyByExample.CoreProductTransfers.semiregularSpace_prod_iff
  exact (tr_630 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__semiregular, v_discrete_naturals__semiregular⟩
private theorem v_finite_discrete__separable_compression : TopologyByExample.SeparableCompression Bool := by
  have i_635 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace X) → (TopologicalSpace.SeparableSpace X) → TopologyByExample.SeparableCompression X := by
    intro h1 h2
    exact (TopologyByExample.SeparableCompression.of_separable : TopologyByExample.SeparableCompression X)
  exact (i_635 Bool v_finite_discrete__submetrizable v_finite_discrete__separable)
private theorem v_cantor_set__separable_compression : TopologyByExample.SeparableCompression (ℕ → Bool) := by
  have tr_634 (X : Type) [TopologicalSpace X] : ((TopologyByExample.SeparableCompression X) → (TopologyByExample.SeparableCompression (ℕ → X))) := TopologyByExample.SeparableCompression.power
  exact ((tr_634 Bool) v_finite_discrete__separable_compression)
private theorem v_discrete_naturals__separable_compression : TopologyByExample.SeparableCompression ℕ := by
  have i_637 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace X) → (TopologicalSpace.SeparableSpace X) → TopologyByExample.SeparableCompression X := by
    intro h1 h2
    exact (TopologyByExample.SeparableCompression.of_separable : TopologyByExample.SeparableCompression X)
  exact (i_637 ℕ v_discrete_naturals__submetrizable v_discrete_naturals__separable)
private theorem v_cantor_set_times_naturals__separable_compression : TopologyByExample.SeparableCompression ((ℕ → Bool) × ℕ) := by
  have tr_636 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.SeparableCompression X) → (TopologyByExample.SeparableCompression Y) → (TopologyByExample.SeparableCompression (X × Y))) := TopologyByExample.SeparableCompression.prod
  exact ((tr_636 (ℕ → Bool) ℕ) v_cantor_set__separable_compression v_discrete_naturals__separable_compression)
private theorem v_cantor_set__sequential : SequentialSpace (ℕ → Bool) := by
  have i_638 (X : Type) [TopologicalSpace X] : (FrechetUrysohnSpace X) → SequentialSpace X := by
    intro h1
    exact (inferInstance : SequentialSpace X)
  exact (i_638 (ℕ → Bool) v_cantor_set__frechet_urysohn)
private theorem v_cantor_set__sequentially_discrete : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) := by
  have i_639 (X : Type) [TopologicalSpace X] : (TopologyByExample.SequentiallyDiscreteSpace X) → (SeqCompactSpace X) → Finite X := by
    intro h1 h2
    exact (TopologyByExample.SequentiallyDiscreteSpace.finite : Finite X)
  exact fun hj ↦ v_cantor_set__finite (i_639 (ℕ → Bool) hj v_cantor_set__sequentially_compact)
private theorem v_cantor_set_times_naturals__sequentially_discrete : ¬(TopologyByExample.SequentiallyDiscreteSpace ((ℕ → Bool) × ℕ)) := by
  have i_640 (X : Type) [TopologicalSpace X] : (SequentialSpace X) → (TopologyByExample.SequentiallyDiscreteSpace X) → DiscreteTopology X := by
    intro h1 h2
    exact (TopologyByExample.discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set_times_naturals__discrete (i_640 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__sequential hj)
private theorem v_cantor_set__shrinking : TopologyByExample.ShrinkingSpace (ℕ → Bool) := by
  have i_641 (X : Type) [TopologicalSpace X] : (NormalSpace X) → (ParacompactSpace X) → TopologyByExample.ShrinkingSpace X := by
    intro h1 h2
    exact (TopologyByExample.shrinking_of_normal_paracompact : TopologyByExample.ShrinkingSpace X)
  exact (i_641 (ℕ → Bool) v_cantor_set__normal v_cantor_set__paracompact)
private theorem v_cantor_set_times_naturals__shrinking : TopologyByExample.ShrinkingSpace ((ℕ → Bool) × ℕ) := by
  have i_642 (X : Type) [TopologicalSpace X] : (NormalSpace X) → (ParacompactSpace X) → TopologyByExample.ShrinkingSpace X := by
    intro h1 h2
    exact (TopologyByExample.shrinking_of_normal_paracompact : TopologyByExample.ShrinkingSpace X)
  exact (i_642 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__normal v_cantor_set_times_naturals__paracompact)
private theorem v_cantor_set__sigma_connected : ¬(TopologyByExample.RadialMore.SigmaConnected (ℕ → Bool)) := by
  have i_643 (X : Type) [TopologicalSpace X] : (TopologyByExample.RadialMore.SigmaConnected X) → PreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.RadialMore.connected : PreconnectedSpace X)
  exact fun hj ↦ v_cantor_set__connected (i_643 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__sigma_connected : ¬(TopologyByExample.RadialMore.SigmaConnected ((ℕ → Bool) × ℕ)) := by
  have i_644 (X : Type) [TopologicalSpace X] : (TopologyByExample.RadialMore.SigmaConnected X) → PreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.RadialMore.connected : PreconnectedSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__connected (i_644 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__sigma_locally_compact : SigmaCompactSpace (ℕ → Bool) ∧ WeaklyLocallyCompactSpace (ℕ → Bool) := by
  have i_645 (X : Type) [TopologicalSpace X] : (SigmaCompactSpace X) → (WeaklyLocallyCompactSpace X) → SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)
  exact (i_645 (ℕ → Bool) v_cantor_set__sigma_compact v_cantor_set__weakly_locally_compact)
private theorem v_cantor_set_times_naturals__sigma_locally_compact : SigmaCompactSpace ((ℕ → Bool) × ℕ) ∧ WeaklyLocallyCompactSpace ((ℕ → Bool) × ℕ) := by
  have i_646 (X : Type) [TopologicalSpace X] : (SigmaCompactSpace X) → (WeaklyLocallyCompactSpace X) → SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)
  exact (i_646 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__sigma_compact v_cantor_set_times_naturals__weakly_locally_compact)
private theorem v_cantor_set__sigma_locally_finite_network : TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool) := by
  have i_647 (X : Type) [TopologicalSpace X] : (TopologyByExample.SigmaLocallyFiniteKNetwork X) → TopologyByExample.SigmaLocallyFiniteNetwork X := by
    intro h1
    exact (TopologyByExample.SigmaLocallyFiniteKNetwork.network : TopologyByExample.SigmaLocallyFiniteNetwork X)
  exact (i_647 (ℕ → Bool) v_cantor_set__sigma_locally_finite_k_network)
private theorem v_cantor_set_times_naturals__sigma_locally_finite_network : TopologyByExample.SigmaLocallyFiniteNetwork ((ℕ → Bool) × ℕ) := by
  have i_648 (X : Type) [TopologicalSpace X] : (TopologyByExample.SigmaLocallyFiniteKNetwork X) → TopologyByExample.SigmaLocallyFiniteNetwork X := by
    intro h1
    exact (TopologyByExample.SigmaLocallyFiniteKNetwork.network : TopologyByExample.SigmaLocallyFiniteNetwork X)
  exact (i_648 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__sigma_locally_finite_k_network)
private theorem v_cantor_set__sigma_space : (RegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool)) ∧ TopologyByExample.SigmaLocallyFiniteNetwork (ℕ → Bool) := by
  have i_649 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.SigmaLocallyFiniteNetwork X) → (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X := by
    intro h1 h2
    exact (TopologyByExample.Networks.Sigma.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X)
  exact (i_649 (ℕ → Bool) v_cantor_set__regular_hausdorff v_cantor_set__sigma_locally_finite_network)
private theorem v_cantor_set_times_naturals__sigma_space : (RegularSpace ((ℕ → Bool) × ℕ) ∧ T2Space ((ℕ → Bool) × ℕ)) ∧ TopologyByExample.SigmaLocallyFiniteNetwork ((ℕ → Bool) × ℕ) := by
  have i_650 (X : Type) [TopologicalSpace X] : (RegularSpace X ∧ T2Space X) → (TopologyByExample.SigmaLocallyFiniteNetwork X) → (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X := by
    intro h1 h2
    exact (TopologyByExample.Networks.Sigma.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X)
  exact (i_650 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__regular_hausdorff v_cantor_set_times_naturals__sigma_locally_finite_network)
private theorem v_finite_discrete__simply_connected : ¬(SimplyConnectedSpace Bool) := by
  have i_652 (X : Type) [TopologicalSpace X] : (SimplyConnectedSpace X) → PreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.CWComplexes.simplyConnected_connected : PreconnectedSpace X)
  exact fun hj ↦ v_finite_discrete__connected (i_652 Bool hj)
private theorem v_cantor_set__simply_connected : ¬(SimplyConnectedSpace (ℕ → Bool)) := by
  have tr_651 (X : Type) [TopologicalSpace X] : (SimplyConnectedSpace (ℕ → X)) ↔ (SimplyConnectedSpace X) := TopologyByExample.CWComplexes.piNat_simplyConnected_iff
  exact fun hr ↦ v_finite_discrete__simply_connected ((tr_651 Bool).mp hr)
private theorem v_cantor_set_times_naturals__simply_connected : ¬(SimplyConnectedSpace ((ℕ → Bool) × ℕ)) := by
  have tr_653 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : (SimplyConnectedSpace (X × Y)) ↔ (SimplyConnectedSpace X) ∧ (SimplyConnectedSpace Y) := TopologyByExample.CWComplexes.prod_simplyConnected_iff
  exact fun hr ↦ v_cantor_set__simply_connected (((tr_653 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_discrete_naturals__sober : TopologyByExample.SoberSpace ℕ := by
  have i_655 (X : Type) [TopologicalSpace X] : (T2Space X) → TopologyByExample.SoberSpace X := by
    intro h1
    exact (TopologyByExample.soberSpace_of_t2Space : TopologyByExample.SoberSpace X)
  exact (i_655 ℕ v_discrete_naturals__t2)
private theorem v_cantor_set_times_naturals__sober : TopologyByExample.SoberSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_654 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.SoberSpace (X × Y)) ↔ (TopologyByExample.SoberSpace X) ∧ (TopologyByExample.SoberSpace Y) := TopologyByExample.soberSpace_prod_iff
  exact (tr_654 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__sober, v_discrete_naturals__sober⟩
private theorem v_cantor_set__stonean : ¬(CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧ ExtremallyDisconnected (ℕ → Bool)) := by
  have i_656 (X : Type) [TopologicalSpace X] : (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) → ExtremallyDisconnected X := by
    intro h1
    exact (TopologyByExample.PropertyCombinations.Stonean.toExtremallyDisconnected h1 : ExtremallyDisconnected X)
  exact fun hj ↦ v_cantor_set__extremally_disconnected (i_656 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__stonean : ¬(CompactSpace ((ℕ → Bool) × ℕ) ∧ T2Space ((ℕ → Bool) × ℕ) ∧ ExtremallyDisconnected ((ℕ → Bool) × ℕ)) := by
  have i_657 (X : Type) [TopologicalSpace X] : (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) → CompactSpace X := by
    intro h1
    exact (TopologyByExample.PropertyCombinations.Stonean.toCompact h1 : CompactSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__compact (i_657 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__strategically_k_menger : TopologyByExample.CoverGames.Wins .compact .fin .history (ℕ → Bool) := by
  have i_658 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .fin .current X) → TopologyByExample.CoverGames.Wins .compact .fin .history X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .compact .fin .history X)
  exact (i_658 (ℕ → Bool) v_cantor_set__markov_k_menger)
private theorem v_cantor_set_times_naturals__strategically_k_menger : TopologyByExample.CoverGames.Wins .compact .fin .history ((ℕ → Bool) × ℕ) := by
  have i_659 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .compact .fin .current X) → TopologyByExample.CoverGames.Wins .compact .fin .history X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .compact .fin .history X)
  exact (i_659 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__markov_k_menger)
private theorem v_cantor_set__strategically_menger : TopologyByExample.CoverGames.Wins .point .fin .history (ℕ → Bool) := by
  have i_660 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .point .fin .two X) → TopologyByExample.CoverGames.Wins .point .fin .history X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.history h1 : TopologyByExample.CoverGames.Wins .point .fin .history X)
  exact (i_660 (ℕ → Bool) v_cantor_set__2_markov_menger)
private theorem v_cantor_set_times_naturals__strategically_menger : TopologyByExample.CoverGames.Wins .point .fin .history ((ℕ → Bool) × ℕ) := by
  have i_661 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .point .fin .two X) → TopologyByExample.CoverGames.Wins .point .fin .history X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.history h1 : TopologyByExample.CoverGames.Wins .point .fin .history X)
  exact (i_661 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__2_markov_menger)
private theorem v_cantor_set__strategically_rothberger : ¬(TopologyByExample.CoverGames.Wins .point .one .history (ℕ → Bool)) := by
  have i_662 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .point .one .history X) → TopologyByExample.CoverGames.Wins .point .one .sequence X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X)
  exact fun hj ↦ v_cantor_set__rothberger (i_662 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__strategically_rothberger : ¬(TopologyByExample.CoverGames.Wins .point .one .history ((ℕ → Bool) × ℕ)) := by
  have i_663 (X : Type) [TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .point .one .history X) → TopologyByExample.CoverGames.Wins .point .one .sequence X := by
    intro h1
    exact (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X)
  exact fun hj ↦ v_cantor_set_times_naturals__rothberger (i_663 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__strongly_2_homogeneous : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_stronglyTwoHomogeneous
private theorem v_cantor_set_times_naturals__totally_separated : TotallySeparatedSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_664 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TotallySeparatedSpace (X × Y)) ↔ (TotallySeparatedSpace X) ∧ (TotallySeparatedSpace Y) := TopologyByExample.totallySeparatedSpace_prod_iff
  exact (tr_664 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__totally_separated, v_discrete_naturals__totally_separated⟩
private theorem v_cantor_set_times_naturals__homogeneous : TopologyByExample.HomogeneousSpace ((ℕ → Bool) × ℕ) := by
  have _ : TopologyByExample.HomogeneousSpace (ℕ → Bool) := v_cantor_set__homogeneous
  have _ : TopologyByExample.HomogeneousSpace ℕ := v_discrete_naturals__homogeneous
  have tr_665 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HomogeneousSpace Y] : TopologyByExample.HomogeneousSpace (X × Y) := TopologyByExample.PolishSpaces.prod_homogeneous
  exact tr_665 (ℕ → Bool) ℕ
private theorem v_cantor_set_times_naturals__strongly_2_homogeneous : TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) × ℕ) := by
  have i_666 (X : Type) [TopologicalSpace X] : (TotallySeparatedSpace X) → (TopologyByExample.HomogeneousSpace X) → TopologyByExample.StronglyTwoHomogeneousSpace X := by
    intro h1 h2
    exact (TopologyByExample.stronglyTwoHomogeneous_of_totallySeparated : TopologyByExample.StronglyTwoHomogeneousSpace X)
  exact (i_666 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__totally_separated v_cantor_set_times_naturals__homogeneous)
private theorem v_cantor_set__strongly_choquet : TopologyByExample.StronglyChoquetSpace (ℕ → Bool) := by
  have i_667 (X : Type) [TopologicalSpace X] : (TopologyByExample.CechCompleteSpace X) → TopologyByExample.StronglyChoquetSpace X := by
    intro h1
    exact (TopologyByExample.StronglyChoquetSpace.cech : TopologyByExample.StronglyChoquetSpace X)
  exact (i_667 (ℕ → Bool) v_cantor_set__cech_complete)
private theorem v_discrete_naturals__locally_finite : TopologyByExample.LocallyFiniteSpace ℕ := by
  have i_669 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.LocallyFiniteSpace X := by
    intro h1
    exact (TopologyByExample.LocallyFiniteSpace.of_discrete : TopologyByExample.LocallyFiniteSpace X)
  exact (i_669 ℕ v_discrete_naturals__discrete)
private theorem v_discrete_naturals__strongly_choquet : TopologyByExample.StronglyChoquetSpace ℕ := by
  have i_670 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocallyFiniteSpace X) → TopologyByExample.StronglyChoquetSpace X := by
    intro h1
    exact (TopologyByExample.StronglyChoquetSpace.locally_finite : TopologyByExample.StronglyChoquetSpace X)
  exact (i_670 ℕ v_discrete_naturals__locally_finite)
private theorem v_cantor_set_times_naturals__strongly_choquet : TopologyByExample.StronglyChoquetSpace ((ℕ → Bool) × ℕ) := by
  have tr_668 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.StronglyChoquetSpace X) → (TopologyByExample.StronglyChoquetSpace Y) → (TopologyByExample.StronglyChoquetSpace (X × Y))) := TopologyByExample.StronglyChoquetSpace.prod
  exact ((tr_668 (ℕ → Bool) ℕ) v_cantor_set__strongly_choquet v_discrete_naturals__strongly_choquet)
private theorem v_cantor_set__strongly_collectionwise_normal : TopologyByExample.StronglyCollectionwiseNormalSpace (ℕ → Bool) := by
  have i_671 (X : Type) [TopologicalSpace X] : (TopologyByExample.FullyT4Space X) → TopologyByExample.StronglyCollectionwiseNormalSpace X := by
    intro h1
    exact (TopologyByExample.strongCollectionwise_of_fullyT4 : TopologyByExample.StronglyCollectionwiseNormalSpace X)
  exact (i_671 (ℕ → Bool) v_cantor_set__fully_t4)
private theorem v_cantor_set_times_naturals__strongly_collectionwise_normal : TopologyByExample.StronglyCollectionwiseNormalSpace ((ℕ → Bool) × ℕ) := by
  have i_672 (X : Type) [TopologicalSpace X] : (TopologyByExample.FullyT4Space X) → TopologyByExample.StronglyCollectionwiseNormalSpace X := by
    intro h1
    exact (TopologyByExample.strongCollectionwise_of_fullyT4 : TopologyByExample.StronglyCollectionwiseNormalSpace X)
  exact (i_672 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__fully_t4)
private theorem v_cantor_set__strongly_connected : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) := by
  have tr_673 (X : Type) [TopologicalSpace X] : (TopologyByExample.StronglyConnectedSpace (ℕ → X)) ↔ (TopologyByExample.StronglyConnectedSpace X) := TopologyByExample.stronglyConnectedSpace_pi_nat_iff
  exact fun hr ↦ v_finite_discrete__strongly_connected ((tr_673 Bool).mp hr)
private theorem v_cantor_set_times_naturals__strongly_connected : ¬(TopologyByExample.StronglyConnectedSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_674 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.StronglyConnectedSpace (X × Y)) ↔ (TopologyByExample.StronglyConnectedSpace X) ∧ (TopologyByExample.StronglyConnectedSpace Y) := TopologyByExample.stronglyConnectedSpace_prod_iff
  exact fun hr ↦ v_cantor_set__strongly_connected (((tr_674 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set__strongly_kc : TopologyByExample.StronglyKCSpace (ℕ → Bool) := by
  have i_675 (X : Type) [TopologicalSpace X] : (TopologyByExample.SubmetrizableSpace X) → TopologyByExample.StronglyKCSpace X := by
    intro h1
    exact (TopologyByExample.stronglyKC_of_submetrizable : TopologyByExample.StronglyKCSpace X)
  exact (i_675 (ℕ → Bool) v_cantor_set__submetrizable)
private theorem v_cantor_set_times_naturals__strongly_kc : TopologyByExample.StronglyKCSpace ((ℕ → Bool) × ℕ) := by
  have i_676 (X : Type) [TopologicalSpace X] : (T2Space X) → (SequentialSpace X) → TopologyByExample.StronglyKCSpace X := by
    intro h1 h2
    exact (TopologyByExample.SatA.t2_sequential_stronglyKC : TopologyByExample.StronglyKCSpace X)
  exact (i_676 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__t2 v_cantor_set_times_naturals__sequential)
private theorem v_cantor_set_times_naturals__strongly_locally_homogeneous : TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) × ℕ) := by
  have tr_677 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((DiscreteTopology X) → (TopologyByExample.StronglyLocallyHomogeneousSpace Y) → (TopologyByExample.StronglyLocallyHomogeneousSpace (X × Y))) ∧ ((TopologyByExample.StronglyLocallyHomogeneousSpace X) → (DiscreteTopology Y) → (TopologyByExample.StronglyLocallyHomogeneousSpace (X × Y))) := ⟨fun hd hs ↦ by let _ := hd; let _ := hs; exact TopologyByExample.HomeoGroups.prod_slh_of_discrete_left, fun hs hd ↦ by let _ := hs; let _ := hd; exact TopologyByExample.HomeoGroups.prod_slh_of_discrete_right⟩
  exact (((tr_677 (ℕ → Bool) ℕ)).2 v_cantor_set__strongly_locally_homogeneous v_discrete_naturals__discrete)
private theorem v_cantor_set__strongly_paracompact : TopologyByExample.StronglyParacompactSpace (ℕ → Bool) := by
  have i_678 (X : Type) [TopologicalSpace X] : (RegularSpace X) → (LindelofSpace X) → TopologyByExample.StronglyParacompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.SatV1.stronglyParacompactSpace_of_regular_lindelof : TopologyByExample.StronglyParacompactSpace X)
  exact (i_678 (ℕ → Bool) v_cantor_set__regular v_cantor_set__lindelof)
private theorem v_cantor_set_times_naturals__strongly_paracompact : TopologyByExample.StronglyParacompactSpace ((ℕ → Bool) × ℕ) := by
  have i_679 (X : Type) [TopologicalSpace X] : (RegularSpace X) → (LindelofSpace X) → TopologyByExample.StronglyParacompactSpace X := by
    intro h1 h2
    exact (TopologyByExample.SatV1.stronglyParacompactSpace_of_regular_lindelof : TopologyByExample.StronglyParacompactSpace X)
  exact (i_679 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__regular v_cantor_set_times_naturals__lindelof)
private theorem v_cantor_set__ultranormal : TopologyByExample.UltranormalSpace (ℕ → Bool) := by
  have i_680 (X : Type) [TopologicalSpace X] : (TopologyByExample.UltrametrizableSpace X) → TopologyByExample.UltranormalSpace X := by
    intro h1
    exact (TopologyByExample.ultranormal_of_ultrametrizable : TopologyByExample.UltranormalSpace X)
  exact (i_680 (ℕ → Bool) v_cantor_set__ultrametrizable)
private theorem v_cantor_set__strongly_zero_dimensional : TopologyByExample.StronglyZeroDimensionalSpace (ℕ → Bool) := by
  have i_681 (X : Type) [TopologicalSpace X] : (TopologyByExample.UltranormalSpace X) → TopologyByExample.StronglyZeroDimensionalSpace X := by
    intro h1
    exact (TopologyByExample.strong_of_ultranormal : TopologyByExample.StronglyZeroDimensionalSpace X)
  exact (i_681 (ℕ → Bool) v_cantor_set__ultranormal)
private theorem v_cantor_set_times_naturals__ultranormal : TopologyByExample.UltranormalSpace ((ℕ → Bool) × ℕ) := by
  have i_682 (X : Type) [TopologicalSpace X] : (TopologyByExample.UltraparacompactSpace X) → TopologyByExample.UltranormalSpace X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f7_1 _ _ inferInstance hn) : TopologyByExample.UltranormalSpace X)
  exact (i_682 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__ultraparacompact)
private theorem v_cantor_set_times_naturals__strongly_zero_dimensional : TopologyByExample.StronglyZeroDimensionalSpace ((ℕ → Bool) × ℕ) := by
  have i_683 (X : Type) [TopologicalSpace X] : (TopologyByExample.UltranormalSpace X) → TopologyByExample.StronglyZeroDimensionalSpace X := by
    intro h1
    exact (TopologyByExample.strong_of_ultranormal : TopologyByExample.StronglyZeroDimensionalSpace X)
  exact (i_683 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__ultranormal)
private theorem v_cantor_set__submetacompact : TopologyByExample.SubmetacompactSpace (ℕ → Bool) := by
  have i_684 (X : Type) [TopologicalSpace X] : (TopologyByExample.MetacompactSpace X) → TopologyByExample.SubmetacompactSpace X := by
    intro h1
    exact (TopologyByExample.submeta_of_metacompact : TopologyByExample.SubmetacompactSpace X)
  exact (i_684 (ℕ → Bool) v_cantor_set__metacompact)
private theorem v_cantor_set_times_naturals__submetacompact : TopologyByExample.SubmetacompactSpace ((ℕ → Bool) × ℕ) := by
  have i_685 (X : Type) [TopologicalSpace X] : (TopologyByExample.MetacompactSpace X) → TopologyByExample.SubmetacompactSpace X := by
    intro h1
    exact (TopologyByExample.submeta_of_metacompact : TopologyByExample.SubmetacompactSpace X)
  exact (i_685 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__metacompact)
private theorem v_cantor_set__subparacompact : TopologyByExample.SubparacompactSpace (ℕ → Bool) := by
  have i_686 (X : Type) [TopologicalSpace X] : (TopologyByExample.CompactTests.KOmega false X) → (TotallySeparatedSpace X) → TopologyByExample.SubparacompactSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T527 _ _ h1 hn inferInstance) : TopologyByExample.SubparacompactSpace X)
  exact (i_686 (ℕ → Bool) v_cantor_set__k_omega_1_space v_cantor_set__totally_separated)
private theorem v_cantor_set_times_naturals__subparacompact : TopologyByExample.SubparacompactSpace ((ℕ → Bool) × ℕ) := by
  have i_687 (X : Type) [TopologicalSpace X] : (TopologyByExample.Develop.Semi X) → TopologyByExample.SubparacompactSpace X := by
    intro h1
    exact (TopologyByExample.SatV2.subparacompact_of_semi : TopologyByExample.SubparacompactSpace X)
  exact (i_687 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__semimetrizable)
private theorem v_cantor_set__symmetrizable : TopologyByExample.Develop.Symmetrizable (ℕ → Bool) := by
  have i_688 (X : Type) [TopologicalSpace X] : (TopologyByExample.Develop.Semi X) → TopologyByExample.Develop.Symmetrizable X := by
    intro h1
    exact (TopologyByExample.Develop.symm : TopologyByExample.Develop.Symmetrizable X)
  exact (i_688 (ℕ → Bool) v_cantor_set__semimetrizable)
private theorem v_cantor_set_times_naturals__symmetrizable : TopologyByExample.Develop.Symmetrizable ((ℕ → Bool) × ℕ) := by
  have i_689 (X : Type) [TopologicalSpace X] : (TopologyByExample.Develop.Semi X) → TopologyByExample.Develop.Symmetrizable X := by
    intro h1
    exact (TopologyByExample.Develop.symm : TopologyByExample.Develop.Symmetrizable X)
  exact (i_689 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__semimetrizable)
private theorem v_cantor_set__t_d : TopologyByExample.TDSpace (ℕ → Bool) := by
  have tr_690 (X : Type) [TopologicalSpace X] : ((TopologyByExample.TDSpace (ℕ → X)) → (T1Space X)) ∧ ((T1Space X) → (TopologyByExample.TDSpace (ℕ → X))) := ⟨TopologyByExample.tdSpace_countablePower_iff.mp, TopologyByExample.tdSpace_countablePower_iff.mpr⟩
  exact (((tr_690 Bool)).2 v_finite_discrete__t1)
private theorem v_discrete_naturals__t_d : TopologyByExample.TDSpace ℕ := by
  have i_692 (X : Type) [TopologicalSpace X] : (TopologyByExample.ScatteredSpace X) → TopologyByExample.TDSpace X := by
    intro h1
    exact (TopologyByExample.ScatteredGaps.td : TopologyByExample.TDSpace X)
  exact (i_692 ℕ v_discrete_naturals__scattered)
private theorem v_cantor_set_times_naturals__t_d : TopologyByExample.TDSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_691 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.TDSpace (X × Y)) ↔ (TopologyByExample.TDSpace X) ∧ (TopologyByExample.TDSpace Y) := TopologyByExample.tdSpace_prod_iff
  exact (tr_691 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__t_d, v_discrete_naturals__t_d⟩
private theorem v_cantor_set__toronto : ¬(TopologyByExample.TorontoSpace (ℕ → Bool)) := by
  have i_693 (X : Type) [TopologicalSpace X] : (CompactSpace X) → (T2Space X) → (¬(Finite X)) → ¬(TopologyByExample.TorontoSpace X) := by
    intro h1 h2 h3
    exact (TopologyByExample.TargetSpaceClosures.not_toronto_of_compact_t2_infinite h3 : ¬(TopologyByExample.TorontoSpace X))
  exact (i_693 (ℕ → Bool) v_cantor_set__compact v_cantor_set__t2 v_cantor_set__finite)
private theorem v_finite_discrete__torsion_free_fundamental_group : TopologyByExample.TorsionFreeFundamentalGroupSpace Bool := by
  have i_695 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.TorsionFreeFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.linearlyOrderable_torsionFreeFundamentalGroup h1 : TopologyByExample.TorsionFreeFundamentalGroupSpace X)
  exact (i_695 Bool v_finite_discrete__linearly_orderable)
private theorem v_cantor_set__torsion_free_fundamental_group : TopologyByExample.TorsionFreeFundamentalGroupSpace (ℕ → Bool) := by
  have tr_694 (X : Type) [TopologicalSpace X] : (TopologyByExample.TorsionFreeFundamentalGroupSpace (ℕ → X)) ↔ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) := TopologyByExample.CWComplexes.piNat_torsionFreeFundamentalGroup_iff
  exact (tr_694 Bool).mpr v_finite_discrete__torsion_free_fundamental_group
private theorem v_discrete_naturals__torsion_free_fundamental_group : TopologyByExample.TorsionFreeFundamentalGroupSpace ℕ := by
  have i_697 (X : Type) [TopologicalSpace X] : (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → TopologyByExample.TorsionFreeFundamentalGroupSpace X := by
    intro h1
    exact (TopologyByExample.linearlyOrderable_torsionFreeFundamentalGroup h1 : TopologyByExample.TorsionFreeFundamentalGroupSpace X)
  exact (i_697 ℕ v_discrete_naturals__linearly_orderable)
private theorem v_cantor_set_times_naturals__torsion_free_fundamental_group : TopologyByExample.TorsionFreeFundamentalGroupSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_696 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.TorsionFreeFundamentalGroupSpace (X × Y)) ↔ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace Y) := TopologyByExample.CWComplexes.prod_torsionFreeFundamentalGroup_iff
  exact (tr_696 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__torsion_free_fundamental_group, v_discrete_naturals__torsion_free_fundamental_group⟩
private theorem v_cantor_set__torsion_free_homology : TopologyByExample.TorsionFreeHomologySpace (ℕ → Bool) := by
  have i_698 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → TopologyByExample.TorsionFreeHomologySpace X := by
    intro h1
    exact (TopologyByExample.TotallyPathDisconnectedSpace.torsionFreeHomologySpace : TopologyByExample.TorsionFreeHomologySpace X)
  exact (i_698 (ℕ → Bool) v_cantor_set__totally_path_disconnected)
private theorem v_cantor_set_times_naturals__torsion_free_homology : TopologyByExample.TorsionFreeHomologySpace ((ℕ → Bool) × ℕ) := by
  have i_699 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → TopologyByExample.TorsionFreeHomologySpace X := by
    intro h1
    exact (TopologyByExample.TotallyPathDisconnectedSpace.torsionFreeHomologySpace : TopologyByExample.TorsionFreeHomologySpace X)
  exact (i_699 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__totally_path_disconnected)
private theorem v_cantor_set_times_naturals__torsion_homeomorphism_group : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_700 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((TopologyByExample.TorsionHomeomorphismGroup (X × Y)) → (TopologyByExample.TorsionHomeomorphismGroup X)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (X × Y)) → (TopologyByExample.TorsionHomeomorphismGroup Y)) := ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_torsion_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_torsion_reflects (X := X) (Y := Y)).2)⟩
  exact fun htarget ↦ v_cantor_set__torsion_homeomorphism_group (((tr_700 (ℕ → Bool) ℕ)).1 htarget)
private theorem v_cantor_set__trivial_first_homology : TopologyByExample.TrivialFirstHomologySpace (ℕ → Bool) := by
  have i_701 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → TopologyByExample.TrivialFirstHomologySpace X := by
    intro h1
    exact (TopologyByExample.TotallyPathDisconnectedSpace.trivialFirstHomologySpace : TopologyByExample.TrivialFirstHomologySpace X)
  exact (i_701 (ℕ → Bool) v_cantor_set__totally_path_disconnected)
private theorem v_cantor_set_times_naturals__trivial_first_homology : TopologyByExample.TrivialFirstHomologySpace ((ℕ → Bool) × ℕ) := by
  have i_702 (X : Type) [TopologicalSpace X] : (TopologyByExample.TotallyPathDisconnectedSpace X) → TopologyByExample.TrivialFirstHomologySpace X := by
    intro h1
    exact (TopologyByExample.TotallyPathDisconnectedSpace.trivialFirstHomologySpace : TopologyByExample.TrivialFirstHomologySpace X)
  exact (i_702 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__totally_path_disconnected)
private theorem v_cantor_set__tychonoff_space : CompletelyRegularSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) := by
  have i_703 (X : Type) [TopologicalSpace X] : (CompletelyRegularSpace X) → (T2Space X) → CompletelyRegularSpace X ∧ T2Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.Tychonoff.intro : CompletelyRegularSpace X ∧ T2Space X)
  exact (i_703 (ℕ → Bool) v_cantor_set__completely_regular v_cantor_set__t2)
private theorem v_cantor_set_times_naturals__tychonoff_space : CompletelyRegularSpace ((ℕ → Bool) × ℕ) ∧ T2Space ((ℕ → Bool) × ℕ) := by
  have i_704 (X : Type) [TopologicalSpace X] : (CompletelyRegularSpace X) → (T2Space X) → CompletelyRegularSpace X ∧ T2Space X := by
    intro h1 h2
    exact (TopologyByExample.PropertyCombinations.Tychonoff.intro : CompletelyRegularSpace X ∧ T2Space X)
  exact (i_704 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__completely_regular v_cantor_set_times_naturals__t2)
private theorem v_cantor_set_times_naturals__ultraconnected : ¬(TopologyByExample.UltraconnectedSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_705 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.UltraconnectedSpace (X × Y)) ↔ (TopologyByExample.UltraconnectedSpace X) ∧ (TopologyByExample.UltraconnectedSpace Y) := TopologyByExample.ultraconnectedSpace_prod_iff
  exact fun hr ↦ v_cantor_set__ultraconnected (((tr_705 (ℕ → Bool) ℕ).mp hr).1)
private theorem v_cantor_set__unique_path_class : ¬(IsEmpty (ℕ → Bool) ∨ SimplyConnectedSpace (ℕ → Bool)) := by
  have i_706 (X : Type) [TopologicalSpace X] : (IsEmpty X ∨ SimplyConnectedSpace X) → TopologyByExample.PathPreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.pathPreconnectedSpace_of_uniquePathClass h1 : TopologyByExample.PathPreconnectedSpace X)
  exact fun hj ↦ v_cantor_set__path_connected (i_706 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__unique_path_class : ¬(IsEmpty ((ℕ → Bool) × ℕ) ∨ SimplyConnectedSpace ((ℕ → Bool) × ℕ)) := by
  have i_707 (X : Type) [TopologicalSpace X] : (IsEmpty X ∨ SimplyConnectedSpace X) → TopologyByExample.PathPreconnectedSpace X := by
    intro h1
    exact (TopologyByExample.pathPreconnectedSpace_of_uniquePathClass h1 : TopologyByExample.PathPreconnectedSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__path_connected (i_707 ((ℕ → Bool) × ℕ) hj)
private theorem v_finite_discrete__locally_n_euclidean : TopologyByExample.LocalModels.Fixed false Bool := by
  have i_709 (X : Type) [TopologicalSpace X] : (DiscreteTopology X) → TopologyByExample.LocalModels.Fixed false X := by
    intro h1
    exact (TopologyByExample.LocalModels.fixed_of_discrete : TopologyByExample.LocalModels.Fixed false X)
  exact (i_709 Bool v_finite_discrete__discrete)
private theorem v_finite_discrete__kc_space : TopologyByExample.KCSpace Bool := by
  have i_710 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalModels.Fixed false X) → (TopologyByExample.UltraparacompactSpace X) → TopologyByExample.KCSpace X := by
    intro h1 h2
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T808 _ _ hn h1 inferInstance) : TopologyByExample.KCSpace X)
  exact (i_710 Bool v_finite_discrete__locally_n_euclidean v_finite_discrete__ultraparacompact)
private theorem v_finite_discrete__unique_sequential_limits : TopologyByExample.UniqueSequentialLimitsSpace Bool := by
  have i_711 (X : Type) [TopologicalSpace X] : (TopologyByExample.KCSpace X) → TopologyByExample.UniqueSequentialLimitsSpace X := by
    intro h1
    exact (TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace : TopologyByExample.UniqueSequentialLimitsSpace X)
  exact (i_711 Bool v_finite_discrete__kc_space)
private theorem v_cantor_set__unique_sequential_limits : TopologyByExample.UniqueSequentialLimitsSpace (ℕ → Bool) := by
  have tr_708 (X : Type) [TopologicalSpace X] : (TopologyByExample.UniqueSequentialLimitsSpace (ℕ → X)) ↔ (TopologyByExample.UniqueSequentialLimitsSpace X) := TopologyByExample.uniqueSequentialLimitsSpace_pi_nat_iff
  exact (tr_708 Bool).mpr v_finite_discrete__unique_sequential_limits
private theorem v_discrete_naturals__unique_sequential_limits : TopologyByExample.UniqueSequentialLimitsSpace ℕ := by
  have i_713 (X : Type) [TopologicalSpace X] : (TopologyByExample.KCSpace X) → TopologyByExample.UniqueSequentialLimitsSpace X := by
    intro h1
    exact (TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace : TopologyByExample.UniqueSequentialLimitsSpace X)
  exact (i_713 ℕ v_discrete_naturals__kc_space)
private theorem v_cantor_set_times_naturals__unique_sequential_limits : TopologyByExample.UniqueSequentialLimitsSpace ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_712 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.UniqueSequentialLimitsSpace (X × Y)) ↔ (TopologyByExample.UniqueSequentialLimitsSpace X) ∧ (TopologyByExample.UniqueSequentialLimitsSpace Y) := TopologyByExample.Factors.Product.unique_iff
  exact (tr_712 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__unique_sequential_limits, v_discrete_naturals__unique_sequential_limits⟩
private theorem v_cantor_set__uniquely_homogeneous : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool)) := by
  have i_714 (X : Type) [TopologicalSpace X] : (TopologyByExample.UniquelyHomogeneousSpace X) → (¬(PreconnectedSpace X)) → DiscreteTopology X := by
    intro h1 h2
    exact (TopologyByExample.HomeoGroups.uniquelyHomogeneous_disconnected_discrete h2 : DiscreteTopology X)
  exact fun hj ↦ v_cantor_set__discrete (i_714 (ℕ → Bool) hj v_cantor_set__connected)
private theorem v_cantor_set_times_naturals__uniquely_homogeneous : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) × ℕ)) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_715 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : ((TopologyByExample.HomogeneousSpace X) → (TopologyByExample.UniquelyHomogeneousSpace (X × Y)) → (TopologyByExample.UniquelyHomogeneousSpace X)) ∧ ((TopologyByExample.HomogeneousSpace Y) → (TopologyByExample.UniquelyHomogeneousSpace (X × Y)) → (TopologyByExample.UniquelyHomogeneousSpace Y)) := ⟨fun hh hr ↦ Classical.byContradiction fun hnu ↦ by let _ := hh; exact TopologyByExample.HomeoGroups.prod_not_uniquelyHomogeneous_left (Y := Y) hnu hr, fun hh hr ↦ Classical.byContradiction fun hnu ↦ by let _ := hh; exact TopologyByExample.HomeoGroups.prod_not_uniquelyHomogeneous_right (X := X) hnu hr⟩
  exact fun htarget ↦ v_cantor_set__uniquely_homogeneous (((tr_715 (ℕ → Bool) ℕ)).1 v_cantor_set__homogeneous htarget)
private theorem v_finite_discrete__urysohn : T25Space Bool := by
  have i_717 (X : Type) [TopologicalSpace X] : (TotallySeparatedSpace X) → T25Space X := by
    intro h1
    exact (inferInstance : T25Space X)
  exact (i_717 Bool v_finite_discrete__totally_separated)
private theorem v_cantor_set__urysohn : T25Space (ℕ → Bool) := by
  have tr_716 (X : Type) [TopologicalSpace X] : (T25Space (ℕ → X)) ↔ (T25Space X) := TopologyByExample.t25Space_pi_nat_iff
  exact (tr_716 Bool).mpr v_finite_discrete__urysohn
private theorem v_discrete_naturals__urysohn : T25Space ℕ := by
  have i_719 (X : Type) [TopologicalSpace X] : (TotallySeparatedSpace X) → T25Space X := by
    intro h1
    exact (inferInstance : T25Space X)
  exact (i_719 ℕ v_discrete_naturals__totally_separated)
private theorem v_cantor_set_times_naturals__urysohn : T25Space ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_718 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (T25Space (X × Y)) ↔ (T25Space X) ∧ (T25Space Y) := TopologyByExample.t25Space_prod_iff
  exact (tr_718 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__urysohn, v_discrete_naturals__urysohn⟩
private theorem v_cantor_set__van_douwen_d_space : TopologyByExample.VanDouwenDSpace ((ℕ → Bool)) := by
  have i_720 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → (T1Space X) → TopologyByExample.VanDouwenDSpace (X) := by
    intro h1 h2
    exact (TopologyByExample.TargetSpaceClosures.vanDouwenDSpace_of_secondCountable_t1 : TopologyByExample.VanDouwenDSpace (X))
  exact (i_720 (ℕ → Bool) v_cantor_set__second_countable v_cantor_set__t1)
private theorem v_cantor_set_times_naturals__van_douwen_d_space : TopologyByExample.VanDouwenDSpace (((ℕ → Bool) × ℕ)) := by
  have i_721 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → (T1Space X) → TopologyByExample.VanDouwenDSpace (X) := by
    intro h1 h2
    exact (TopologyByExample.TargetSpaceClosures.vanDouwenDSpace_of_secondCountable_t1 : TopologyByExample.VanDouwenDSpace (X))
  exact (i_721 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__second_countable v_cantor_set_times_naturals__t1)
private theorem v_cantor_set__w_space : TopologyByExample.WSpace (ℕ → Bool) := by
  have i_722 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.WSpace X := by
    intro h1
    exact (TopologyByExample.WSpace.of_first : TopologyByExample.WSpace X)
  exact (i_722 (ℕ → Bool) v_cantor_set__first_countable)
private theorem v_discrete_naturals__w_space : TopologyByExample.WSpace ℕ := by
  have i_724 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.WSpace X := by
    intro h1
    exact (TopologyByExample.WSpace.of_first : TopologyByExample.WSpace X)
  exact (i_724 ℕ v_discrete_naturals__first_countable)
private theorem v_cantor_set_times_naturals__w_space : TopologyByExample.WSpace ((ℕ → Bool) × ℕ) := by
  have tr_723 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : ((TopologyByExample.WSpace X) → (TopologyByExample.WSpace Y) → (TopologyByExample.WSpace (X × Y))) := TopologyByExample.WSpace.prod
  exact ((tr_723 (ℕ → Bool) ℕ) v_cantor_set__w_space v_discrete_naturals__w_space)
private theorem v_cantor_set__weakly_contractible : ¬(TopologyByExample.LocalHomotopy.WeakContractible ((ℕ → Bool))) := by
  have i_725 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.WeakContractible (X)) → TopologyByExample.PathPreconnectedSpace X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a12_1 _ _ h1 hn) : TopologyByExample.PathPreconnectedSpace X)
  exact fun hj ↦ v_cantor_set__path_connected (i_725 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__weakly_contractible : ¬(TopologyByExample.LocalHomotopy.WeakContractible (((ℕ → Bool) × ℕ))) := by
  have i_726 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.WeakContractible (X)) → TopologyByExample.PathPreconnectedSpace X := by
    intro h1
    exact (Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a12_1 _ _ h1 hn) : TopologyByExample.PathPreconnectedSpace X)
  exact fun hj ↦ v_cantor_set_times_naturals__path_connected (i_726 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__weakly_first_countable : TopologyByExample.RadialMore.Weak (ℕ → Bool) := by
  have i_727 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.RadialMore.Weak X := by
    intro h1
    exact (TopologyByExample.RadialMore.weak_first : TopologyByExample.RadialMore.Weak X)
  exact (i_727 (ℕ → Bool) v_cantor_set__first_countable)
private theorem v_cantor_set_times_naturals__weakly_first_countable : TopologyByExample.RadialMore.Weak ((ℕ → Bool) × ℕ) := by
  have i_728 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.RadialMore.Weak X := by
    intro h1
    exact (TopologyByExample.RadialMore.weak_first : TopologyByExample.RadialMore.Weak X)
  exact (i_728 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__first_countable)
private theorem v_cantor_set__weakly_infinite_dimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) := by
  have i_729 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → (CompletelyNormalSpace X) → (TopologyByExample.CountableDimensionalSpace X) → TopologyByExample.WeaklyInfiniteDimensionalSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace X)
  exact (i_729 (ℕ → Bool) v_cantor_set__second_countable v_cantor_set__completely_normal v_cantor_set__countable_dimensional)
private theorem v_cantor_set_times_naturals__weakly_infinite_dimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × ℕ) := by
  have i_730 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → (CompletelyNormalSpace X) → (TopologyByExample.CountableDimensionalSpace X) → TopologyByExample.WeaklyInfiniteDimensionalSpace X := by
    intro h1 h2 h3
    exact (TopologyByExample.PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace X)
  exact (i_730 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__second_countable v_cantor_set_times_naturals__completely_normal v_cantor_set_times_naturals__countable_dimensional)
private theorem v_cantor_set__weakly_lindelof : TopologyByExample.WeaklyLindelofSpace (ℕ → Bool) := by
  have i_731 (X : Type) [TopologicalSpace X] : (LindelofSpace X) → TopologyByExample.WeaklyLindelofSpace X := by
    intro h1
    exact (TopologyByExample.WeaklyLindelofSpace.of_lindelof : TopologyByExample.WeaklyLindelofSpace X)
  exact (i_731 (ℕ → Bool) v_cantor_set__lindelof)
private theorem v_cantor_set_times_naturals__weakly_lindelof : TopologyByExample.WeaklyLindelofSpace ((ℕ → Bool) × ℕ) := by
  have i_732 (X : Type) [TopologicalSpace X] : (LindelofSpace X) → TopologyByExample.WeaklyLindelofSpace X := by
    intro h1
    exact (TopologyByExample.WeaklyLindelofSpace.of_lindelof : TopologyByExample.WeaklyLindelofSpace X)
  exact (i_732 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__lindelof)
private theorem v_cantor_set__weakly_locally_contractible : ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible ((ℕ → Bool))) := by
  have i_733 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) → TopologyByExample.LocalHomotopy.SemiContractible (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.semi_of_weak h1 : TopologyByExample.LocalHomotopy.SemiContractible (X))
  exact fun hj ↦ v_cantor_set__semilocally_contractible (i_733 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__weakly_locally_contractible : ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (((ℕ → Bool) × ℕ))) := by
  have i_734 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) → TopologyByExample.LocalHomotopy.SemiContractible (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.semi_of_weak h1 : TopologyByExample.LocalHomotopy.SemiContractible (X))
  exact fun hj ↦ v_cantor_set_times_naturals__semilocally_contractible (i_734 ((ℕ → Bool) × ℕ) hj)
private theorem v_cantor_set__weakly_locally_simply_connected : ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple ((ℕ → Bool))) := by
  have i_735 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) → TopologyByExample.LocalHomotopy.OpenPathComponents (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.paths_of_weak h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X))
  exact fun hj ↦ v_cantor_set__open_path_components (i_735 (ℕ → Bool) hj)
private theorem v_cantor_set_times_naturals__weakly_locally_simply_connected : ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (((ℕ → Bool) × ℕ))) := by
  have i_736 (X : Type) [TopologicalSpace X] : (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) → TopologyByExample.LocalHomotopy.OpenPathComponents (X) := by
    intro h1
    exact (TopologyByExample.LocalHomotopy.paths_of_weak h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X))
  exact fun hj ↦ v_cantor_set_times_naturals__open_path_components (i_736 ((ℕ → Bool) × ℕ) hj)
private theorem v_finite_discrete__weight_at_most_c : TopologyByExample.WeightAtMostContinuum Bool := by
  have i_738 (X : Type) [TopologicalSpace X] : (SecondCountableTopology X) → TopologyByExample.WeightAtMostContinuum X := by
    intro h1
    exact (TopologyByExample.CompactHausdorff.secondCountable_weightAtMostContinuum : TopologyByExample.WeightAtMostContinuum X)
  exact (i_738 Bool v_finite_discrete__second_countable)
private theorem v_cantor_set__weight_at_most_c : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) := by
  have _ : TopologyByExample.WeightAtMostContinuum Bool := v_finite_discrete__weight_at_most_c
  have tr_737 (X : Type) [TopologicalSpace X] [TopologyByExample.WeightAtMostContinuum X] : TopologyByExample.WeightAtMostContinuum (ℕ → X) := TopologyByExample.CompactHausdorff.countablePower_weightAtMostContinuum
  exact tr_737 Bool
private theorem v_discrete_naturals__weight_at_most_c : TopologyByExample.WeightAtMostContinuum ℕ := by
  have i_740 (X : Type) [TopologicalSpace X] : (Countable X) → TopologyByExample.WeightAtMostContinuum X := by
    intro h1
    exact (TopologyByExample.countable_weightAtMostContinuum : TopologyByExample.WeightAtMostContinuum X)
  exact (i_740 ℕ v_discrete_naturals__countable)
private theorem v_cantor_set_times_naturals__weight_at_most_c : TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × ℕ) := by
  have _ : Nonempty (ℕ → Bool) := c_cantor_set__nonempty
  have _ : Nonempty ℕ := c_discrete_naturals__nonempty
  have tr_739 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] : (TopologyByExample.WeightAtMostContinuum (X × Y)) ↔ (TopologyByExample.WeightAtMostContinuum X) ∧ (TopologyByExample.WeightAtMostContinuum Y) := TopologyByExample.CompactHausdorff.weightAtMostContinuum_prod_iff
  exact (tr_739 (ℕ → Bool) ℕ).mpr ⟨v_cantor_set__weight_at_most_c, v_discrete_naturals__weight_at_most_c⟩
private theorem v_cantor_set__well_based : TopologyByExample.RadialMore.WellBased (ℕ → Bool) := by
  have i_741 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.RadialMore.WellBased X := by
    intro h1
    exact (TopologyByExample.RadialMore.first : TopologyByExample.RadialMore.WellBased X)
  exact (i_741 (ℕ → Bool) v_cantor_set__first_countable)
private theorem v_cantor_set_times_naturals__well_based : TopologyByExample.RadialMore.WellBased ((ℕ → Bool) × ℕ) := by
  have i_742 (X : Type) [TopologicalSpace X] : (FirstCountableTopology X) → TopologyByExample.RadialMore.WellBased X := by
    intro h1
    exact (TopologyByExample.RadialMore.first : TopologyByExample.RadialMore.WellBased X)
  exact (i_742 ((ℕ → Bool) × ℕ) v_cantor_set_times_naturals__first_countable)
private theorem v_finite_discrete__well_filtered : TopologyByExample.WellFilteredSpace Bool := by
  have i_744 (X : Type) [TopologicalSpace X] : (Finite X) → TopologyByExample.WellFilteredSpace X := by
    intro h1
    exact (TopologyByExample.finite_wellFilteredSpace : TopologyByExample.WellFilteredSpace X)
  exact (i_744 Bool v_finite_discrete__finite)
private theorem v_cantor_set__well_filtered : TopologyByExample.WellFilteredSpace (ℕ → Bool) := by
  have tr_743 (X : Type) [TopologicalSpace X] : (TopologyByExample.WellFilteredSpace (ℕ → X)) ↔ (TopologyByExample.WellFilteredSpace X) := TopologyByExample.wellFilteredSpace_countablePower_iff
  exact (tr_743 Bool).mpr v_finite_discrete__well_filtered
private theorem v_cantor_set_times_naturals__well_filtered : TopologyByExample.WellFilteredSpace ((ℕ → Bool) × ℕ) := by
  have _ : TopologyByExample.WellFilteredSpace (ℕ → Bool) := v_cantor_set__well_filtered
  have _ : TopologyByExample.WellFilteredSpace ℕ := v_discrete_naturals__well_filtered
  have tr_745 (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.WellFilteredSpace Y] : TopologyByExample.WellFilteredSpace (X × Y) := TopologyByExample.wellFilteredSpace_prod
  exact tr_745 (ℕ → Bool) ℕ

/-! ## Induced clauses with status `lean` -/

-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ 2-markov-menger
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CoverGames.Wins .point .fin .two X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__2_markov_menger
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set_times_naturals__2_markov_menger
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ abelian-fundamental-group
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.AbelianFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff h.some).2 v_cantor_set__abelian_fundamental_group
  · exact (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff h.some).2 v_cantor_set_times_naturals__abelian_fundamental_group
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~abelian-homeomorphism-group
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.AbelianHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__abelian_homeomorphism_group ((TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__abelian_homeomorphism_group ((TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~acyclic
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.AcyclicSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__acyclic ((TopologyByExample.Homeomorph.acyclicSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__acyclic ((TopologyByExample.Homeomorph.acyclicSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ admits-topological-group-structure
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff h.some).2 v_cantor_set__admits_topological_group_structure
  · exact (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff h.some).2 v_cantor_set_times_naturals__admits_topological_group_structure
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ aleph-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Networks.Aleph.invariant h.some).2 v_cantor_set__aleph_space
  · exact (TopologyByExample.Networks.Aleph.invariant h.some).2 v_cantor_set_times_naturals__aleph_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ aleph-zero-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Networks.AlephZero.invariant h.some).2 v_cantor_set__aleph_zero_space
  · exact (TopologyByExample.Networks.AlephZero.invariant h.some).2 v_cantor_set_times_naturals__aleph_zero_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~alexandrov
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(AlexandrovDiscrete X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__alexandrov ((TopologyByExample.Homeomorph.alexandrovDiscrete_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__alexandrov ((TopologyByExample.Homeomorph.alexandrovDiscrete_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~almost-discrete
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.AlmostDiscreteSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__almost_discrete ((TopologyByExample.Homeomorph.almostDiscreteSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__almost_discrete ((TopologyByExample.Homeomorph.almostDiscreteSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ alpha-1-5
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.Alpha.Space .half X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_cantor_set__alpha_1_5
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_cantor_set_times_naturals__alpha_1_5
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ alpha-1
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.Alpha.Space .one X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_cantor_set__alpha_1
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_cantor_set_times_naturals__alpha_1
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ alpha-2
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.Alpha.Space .two X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_cantor_set__alpha_2
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_cantor_set_times_naturals__alpha_2
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ alpha-3
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.Alpha.Space .three X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_cantor_set__alpha_3
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_cantor_set_times_naturals__alpha_3
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ alpha-4
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.Alpha.Space .four X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_cantor_set__alpha_4
  · exact (TopologyByExample.Alpha.space_iff h.some).2 v_cantor_set_times_naturals__alpha_4
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~anticompact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.AnticompactSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__anticompact ((TopologyByExample.Homeomorph.anticompactSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__anticompact ((TopologyByExample.Homeomorph.anticompactSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~arc-connected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.ArcConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__arc_connected ((TopologyByExample.Homeomorph.arcConnectedSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__arc_connected ((TopologyByExample.Homeomorph.arcConnectedSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~artinian
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.ArtinianSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__artinian ((TopologyByExample.ArtinianSpace.invariant h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__artinian ((TopologyByExample.ArtinianSpace.invariant h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ aspherical
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.AsphericalSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.asphericalSpace_iff h.some).2 v_cantor_set__aspherical
  · exact (TopologyByExample.Homeomorph.asphericalSpace_iff h.some).2 v_cantor_set_times_naturals__aspherical
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ at-least-four-points
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    4 ≤ Cardinal.mk X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.SmallCardinalities.four_iff h.some).2 v_cantor_set__at_least_four_points
  · exact (TopologyByExample.SmallCardinalities.four_iff h.some).2 v_cantor_set_times_naturals__at_least_four_points
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ at-least-three-points
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    3 ≤ Cardinal.mk X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.SmallCardinalities.three_iff h.some).2 v_cantor_set__at_least_three_points
  · exact (TopologyByExample.SmallCardinalities.three_iff h.some).2 v_cantor_set_times_naturals__at_least_three_points
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~b-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.BSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__b_space ((TopologyByExample.Homeomorph.bSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__b_space ((TopologyByExample.Homeomorph.bSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ baire
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    BaireSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.baireSpace_iff h.some).2 v_cantor_set__baire
  · exact (TopologyByExample.Homeomorph.baireSpace_iff h.some).2 v_cantor_set_times_naturals__baire
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~basically-disconnected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.BasicallyDisconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__basically_disconnected ((TopologyByExample.Homeomorph.basicallyDisconnectedSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__basically_disconnected ((TopologyByExample.Homeomorph.basicallyDisconnectedSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ below-measurable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.BelowMeasurable X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.BelowMeasurable.congr h.some).2 v_cantor_set__below_measurable
  · exact (TopologyByExample.BelowMeasurable.congr h.some).2 v_cantor_set_times_naturals__below_measurable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~biconnected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.BiconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__biconnected ((TopologyByExample.Homeomorph.biconnectedSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__biconnected ((TopologyByExample.Homeomorph.biconnectedSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ bihomogeneous
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.BihomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.bihomogeneousSpace_iff h.some).2 v_cantor_set__bihomogeneous
  · exact (TopologyByExample.Homeomorph.bihomogeneousSpace_iff h.some).2 v_cantor_set_times_naturals__bihomogeneous
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~c-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.CSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__c_space ((TopologyByExample.Homeomorph.cSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__c_space ((TopologyByExample.Homeomorph.cSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~cardinality-2-to-c
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__cardinality_2_to_c ((TopologyByExample.Homeomorph.powerContinuum_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__cardinality_2_to_c ((TopologyByExample.Homeomorph.powerContinuum_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ cardinality-at-most-2-to-c
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.cardinalityAtMostTwoToContinuum_iff h.some).2 v_cantor_set__cardinality_at_most_2_to_c
  · exact (TopologyByExample.cardinalityAtMostTwoToContinuum_iff h.some).2 v_cantor_set_times_naturals__cardinality_at_most_2_to_c
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ cardinality-at-most-c
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    Cardinal.mk X ≤ Cardinal.continuum := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.cardinalityAtMostContinuum_iff h.some).2 v_cantor_set__cardinality_at_most_c
  · exact (TopologyByExample.cardinalityAtMostContinuum_iff h.some).2 v_cantor_set_times_naturals__cardinality_at_most_c
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ cardinality-c
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    Cardinal.mk X = Cardinal.continuum := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.cardinalityContinuum_iff h.some).2 v_cantor_set__cardinality_c
  · exact (TopologyByExample.cardinalityContinuum_iff h.some).2 v_cantor_set_times_naturals__cardinality_c
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ cardinality-less-than-2-to-c
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    Cardinal.mk X < 2 ^ Cardinal.continuum := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.ltPowerContinuum_iff h.some).2 v_cantor_set__cardinality_less_than_2_to_c
  · exact (TopologyByExample.Homeomorph.ltPowerContinuum_iff h.some).2 v_cantor_set_times_naturals__cardinality_less_than_2_to_c
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~cardinality-less-than-c
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(Cardinal.mk X < Cardinal.continuum) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__cardinality_less_than_c ((TopologyByExample.cardinalityLessThanContinuum_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__cardinality_less_than_c ((TopologyByExample.cardinalityLessThanContinuum_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ cech-complete
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CechCompleteSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.cechComplete_iff h.some).2 v_cantor_set__cech_complete
  · exact (TopologyByExample.Homeomorph.cechComplete_iff h.some).2 v_cantor_set_times_naturals__cech_complete
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ cgwh
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.cgwh_iff h.some).2 v_cantor_set__cgwh
  · exact (TopologyByExample.Homeomorph.cgwh_iff h.some).2 v_cantor_set_times_naturals__cgwh
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~closed-discrete-continuum
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__closed_discrete_continuum ((TopologyByExample.Homeomorph.exists_closed_discrete_continuum_le_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__closed_discrete_continuum ((TopologyByExample.Homeomorph.exists_closed_discrete_continuum_le_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ closed-retracts
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.ClosedRetracts X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.closedRetracts_iff h.some).2 v_cantor_set__closed_retracts
  · exact (TopologyByExample.Homeomorph.closedRetracts_iff h.some).2 v_cantor_set_times_naturals__closed_retracts
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ coherent
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CoherentSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.coherentSpace_iff h.some).2 v_cantor_set__coherent
  · exact (TopologyByExample.Homeomorph.coherentSpace_iff h.some).2 v_cantor_set_times_naturals__coherent
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ collectionwise-hausdorff
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CollectionwiseHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.collectionwiseHausdorff_iff h.some).2 v_cantor_set__collectionwise_hausdorff
  · exact (TopologyByExample.Homeomorph.collectionwiseHausdorff_iff h.some).2 v_cantor_set_times_naturals__collectionwise_hausdorff
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ collectionwise-normal
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CollectionwiseNormalSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.collectionwiseNormal_iff h.some).2 v_cantor_set__collectionwise_normal
  · exact (TopologyByExample.Homeomorph.collectionwiseNormal_iff h.some).2 v_cantor_set_times_naturals__collectionwise_normal
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ compact-open-basis
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    PrespectralSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.prespectralSpace_iff h.some).2 v_cantor_set__compact_open_basis
  · exact (TopologyByExample.Homeomorph.prespectralSpace_iff h.some).2 v_cantor_set_times_naturals__compact_open_basis
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ completely-metrizable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologicalSpace.IsCompletelyMetrizableSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.isCompletelyMetrizableSpace_iff h.some).2 v_cantor_set__completely_metrizable
  · exact (TopologyByExample.Homeomorph.isCompletelyMetrizableSpace_iff h.some).2 v_cantor_set_times_naturals__completely_metrizable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ completely-normal-hausdorff
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    CompletelyNormalSpace X ∧ T2Space X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.invariant h.some).2 v_cantor_set__completely_normal_hausdorff
  · exact (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.invariant h.some).2 v_cantor_set_times_naturals__completely_normal_hausdorff
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ completely-normal
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    CompletelyNormalSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.completelyNormalSpace_iff h.some).2 v_cantor_set__completely_normal
  · exact (TopologyByExample.Homeomorph.completelyNormalSpace_iff h.some).2 v_cantor_set_times_naturals__completely_normal
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ completely-regular
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    CompletelyRegularSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.completelyRegularSpace_iff h.some).2 v_cantor_set__completely_regular
  · exact (TopologyByExample.Homeomorph.completelyRegularSpace_iff h.some).2 v_cantor_set_times_naturals__completely_regular
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ connected-quasicomponents
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.ConnectedQuasicomponents X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.ConnectedQuasicomponents.invariant h.some).2 v_cantor_set__connected_quasicomponents
  · exact (TopologyByExample.ConnectedQuasicomponents.invariant h.some).2 v_cantor_set_times_naturals__connected_quasicomponents
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~connected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(PreconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__connected ((TopologyByExample.Homeomorph.preconnectedSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__connected ((TopologyByExample.Homeomorph.preconnectedSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~contains-beta-nat
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.ContainsBetaNat X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__contains_beta_nat ((TopologyByExample.Homeomorph.containsBetaNat_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__contains_beta_nat ((TopologyByExample.Homeomorph.containsBetaNat_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~continuum-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__continuum_space ((TopologyByExample.PropertyCombinations.ContinuumSpace.invariant h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__continuum_space ((TopologyByExample.PropertyCombinations.ContinuumSpace.invariant h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~contractible
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(ContractibleSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__contractible ((TopologyByExample.Homeomorph.contractibleSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__contractible ((TopologyByExample.Homeomorph.contractibleSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ core-compact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CoreCompactSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.coreCompactSpace_iff h.some).2 v_cantor_set__core_compact
  · exact (TopologyByExample.Homeomorph.coreCompactSpace_iff h.some).2 v_cantor_set_times_naturals__core_compact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ cosmic
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Networks.Cosmic.invariant h.some).2 v_cantor_set__cosmic
  · exact (TopologyByExample.Networks.Cosmic.invariant h.some).2 v_cantor_set_times_naturals__cosmic
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ countable-chain-condition
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.countableChainCondition_iff h.some).2 v_cantor_set__countable_chain_condition
  · exact (TopologyByExample.Homeomorph.countableChainCondition_iff h.some).2 v_cantor_set_times_naturals__countable_chain_condition
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ countable-dense-homogeneous
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.countableDenseHomogeneousSpace_iff h.some).2 v_cantor_set__countable_dense_homogeneous
  · exact (TopologyByExample.Homeomorph.countableDenseHomogeneousSpace_iff h.some).2 v_cantor_set_times_naturals__countable_dense_homogeneous
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ countable-dimensional
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CountableDimensionalSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff h.some).2 v_cantor_set__countable_dimensional
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff h.some).2 v_cantor_set_times_naturals__countable_dimensional
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~countable-endomorphisms
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.CountableEndomorphisms X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__countable_endomorphisms ((TopologyByExample.Homeomorph.countableEndomorphisms_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__countable_endomorphisms ((TopologyByExample.Homeomorph.countableEndomorphisms_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ countable-extent
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.countableExtent_iff h.some).2 v_cantor_set__countable_extent
  · exact (TopologyByExample.Homeomorph.countableExtent_iff h.some).2 v_cantor_set_times_naturals__countable_extent
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~countable-homeomorphism-group
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.CountableHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__countable_homeomorphism_group ((TopologyByExample.Homeomorph.countableHomeomorphismGroup_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__countable_homeomorphism_group ((TopologyByExample.Homeomorph.countableHomeomorphismGroup_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ countable-k-network
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CountableKNetwork X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CountableKNetwork.invariant h.some).2 v_cantor_set__countable_k_network
  · exact (TopologyByExample.CountableKNetwork.invariant h.some).2 v_cantor_set_times_naturals__countable_k_network
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ countable-network
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CountableNetwork X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CountableNetwork.invariant h.some).2 v_cantor_set__countable_network
  · exact (TopologyByExample.CountableNetwork.invariant h.some).2 v_cantor_set_times_naturals__countable_network
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ countable-pi-character
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CountablePiCharacter X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CountablePiCharacter.congr h.some).2 v_cantor_set__countable_pi_character
  · exact (TopologyByExample.CountablePiCharacter.congr h.some).2 v_cantor_set_times_naturals__countable_pi_character
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ countable-pi-weight
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CountablePiWeight X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CountablePiWeight.congr h.some).2 v_cantor_set__countable_pi_weight
  · exact (TopologyByExample.CountablePiWeight.congr h.some).2 v_cantor_set_times_naturals__countable_pi_weight
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~countable-sets-closed
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.CountableSetsClosed X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__countable_sets_closed ((TopologyByExample.Homeomorph.countableSetsClosed_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__countable_sets_closed ((TopologyByExample.Homeomorph.countableSetsClosed_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ countable-spread
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CountableSpread X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.countableSpread_iff h.some).2 v_cantor_set__countable_spread
  · exact (TopologyByExample.Homeomorph.countableSpread_iff h.some).2 v_cantor_set_times_naturals__countable_spread
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ countable-tightness
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CountablyTightSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.countablyTightSpace_iff h.some).2 v_cantor_set__countable_tightness
  · exact (TopologyByExample.Homeomorph.countablyTightSpace_iff h.some).2 v_cantor_set_times_naturals__countable_tightness
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~countable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(Countable X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__countable ((TopologyByExample.Homeomorph.countable_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__countable ((TopologyByExample.Homeomorph.countable_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~countably-infinite
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(Cardinal.mk X = Cardinal.aleph0) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__countably_infinite ((TopologyByExample.Homeomorph.cardinalityAleph0_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__countably_infinite ((TopologyByExample.Homeomorph.cardinalityAleph0_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ countably-metacompact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CountablyMetacompactSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff h.some).2 v_cantor_set__countably_metacompact
  · exact (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff h.some).2 v_cantor_set_times_naturals__countably_metacompact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ countably-paracompact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CountablyParacompactSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.countablyParacompactSpace_iff h.some).2 v_cantor_set__countably_paracompact
  · exact (TopologyByExample.Homeomorph.countablyParacompactSpace_iff h.some).2 v_cantor_set_times_naturals__countably_paracompact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ cozero-complemented
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CozeroComplementedSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.cozeroComplementedSpace_iff h.some).2 v_cantor_set__cozero_complemented
  · exact (TopologyByExample.Homeomorph.cozeroComplementedSpace_iff h.some).2 v_cantor_set_times_naturals__cozero_complemented
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~cut-point-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.CutPointSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__cut_point_space ((TopologyByExample.Homeomorph.cutPointSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__cut_point_space ((TopologyByExample.Homeomorph.cutPointSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~cw-complex
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.CWComplexSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__cw_complex ((TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__cw_complex ((TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ d-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.DSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.dSpace_iff h.some).2 v_cantor_set__d_space
  · exact (TopologyByExample.Homeomorph.dSpace_iff h.some).2 v_cantor_set_times_naturals__d_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ density-at-most-c
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.SmallDensity.congr h.some).2 v_cantor_set__density_at_most_c
  · exact (TopologyByExample.SmallDensity.congr h.some).2 v_cantor_set_times_naturals__density_at_most_c
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ developable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.Develop.Developable X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Develop.dev_iff h.some).2 v_cantor_set__developable
  · exact (TopologyByExample.Develop.dev_iff h.some).2 v_cantor_set_times_naturals__developable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ dieudonne-complete
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.DieudonneCompleteSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.dieudonneComplete_iff h.some).2 v_cantor_set__dieudonne_complete
  · exact (TopologyByExample.Homeomorph.dieudonneComplete_iff h.some).2 v_cantor_set_times_naturals__dieudonne_complete
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ dim-at-most-one
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.DimAtMostOneSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff h.some).2 v_cantor_set__dim_at_most_one
  · exact (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff h.some).2 v_cantor_set_times_naturals__dim_at_most_one
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ dispersion-free
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬ TopologyByExample.HasDispersionPoint X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.not_hasDispersionPoint_iff h.some).2 v_cantor_set__dispersion_free
  · exact (TopologyByExample.Homeomorph.not_hasDispersionPoint_iff h.some).2 v_cantor_set_times_naturals__dispersion_free
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~door
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.DoorSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__door ((TopologyByExample.DoorSpace.invariant h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__door ((TopologyByExample.DoorSpace.invariant h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~dowker
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.DowkerSpace (X)) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__dowker ((TopologyByExample.DowkerSpace.invariant h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__dowker ((TopologyByExample.DowkerSpace.invariant h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ embeddable-in-euclidean-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.EuclideanEmbeddable X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.euclideanEmbeddable_iff h.some).2 v_cantor_set__embeddable_in_euclidean_space
  · exact (TopologyByExample.Homeomorph.euclideanEmbeddable_iff h.some).2 v_cantor_set_times_naturals__embeddable_in_euclidean_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ embeddable-in-real-line
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.EmbeddableInRealLine X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.embeddableInRealLine_iff h.some).2 v_cantor_set__embeddable_in_real_line
  · exact (TopologyByExample.Homeomorph.embeddableInRealLine_iff h.some).2 v_cantor_set_times_naturals__embeddable_in_real_line
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~embedded-arc-connected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.EmbeddedArcs.Connected X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__embedded_arc_connected ((TopologyByExample.EmbeddedArcs.connected_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__embedded_arc_connected ((TopologyByExample.EmbeddedArcs.connected_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ embeds-in-w-group
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.EmbedsInWGroup X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.EmbedsInWGroup.invariant h.some).2 v_cantor_set__embeds_in_w_group
  · exact (TopologyByExample.EmbedsInWGroup.invariant h.some).2 v_cantor_set_times_naturals__embeds_in_w_group
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~empty-space-property
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(IsEmpty X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__empty_space_property ((TopologyByExample.Homeomorph.isEmpty_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__empty_space_property ((TopologyByExample.Homeomorph.isEmpty_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~euler-characteristic-zero
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__euler_characteristic_zero ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__euler_characteristic_zero ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~extremally-disconnected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(ExtremallyDisconnected X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__extremally_disconnected ((TopologyByExample.Homeomorph.extremallyDisconnected_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__extremally_disconnected ((TopologyByExample.Homeomorph.extremallyDisconnected_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~f-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.FSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__f_space ((TopologyByExample.Homeomorph.fSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__f_space ((TopologyByExample.Homeomorph.fSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~finite-cantor-bendixson-rank
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.FiniteCantorBendixsonRankSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__finite_cantor_bendixson_rank ((TopologyByExample.Homeomorph.finiteCantorBendixsonRankSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__finite_cantor_bendixson_rank ((TopologyByExample.Homeomorph.finiteCantorBendixsonRankSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ finite-dimensional
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.FiniteDimensionalSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.finiteDimensionalSpace_iff h.some).2 v_cantor_set__finite_dimensional
  · exact (TopologyByExample.Homeomorph.finiteDimensionalSpace_iff h.some).2 v_cantor_set_times_naturals__finite_dimensional
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ finite-fundamental-group
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.FiniteFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff h.some).2 v_cantor_set__finite_fundamental_group
  · exact (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff h.some).2 v_cantor_set_times_naturals__finite_fundamental_group
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~finite-homeomorphism-group
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.FiniteHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__finite_homeomorphism_group ((TopologyByExample.Homeomorph.finiteHomeomorphismGroup_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__finite_homeomorphism_group ((TopologyByExample.Homeomorph.finiteHomeomorphismGroup_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~finite
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(Finite X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__finite ((TopologyByExample.Homeomorph.finite_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__finite ((TopologyByExample.Homeomorph.finite_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ finitely-generated-fundamental-group
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff h.some).2 v_cantor_set__finitely_generated_fundamental_group
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff h.some).2 v_cantor_set_times_naturals__finitely_generated_fundamental_group
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~finitely-generated-homology
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.FinitelyGeneratedHomologySpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__finitely_generated_homology ((TopologyByExample.Homeomorph.finitelyGeneratedHomologySpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__finitely_generated_homology ((TopologyByExample.Homeomorph.finitelyGeneratedHomologySpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~finitely-many-open-sets
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(Finite (TopologicalSpace.Opens X)) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__finitely_many_open_sets ((TopologyByExample.FiniteOpens.invariant h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__finitely_many_open_sets ((TopologyByExample.FiniteOpens.invariant h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ finitely-many-orbits
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.FinitelyManyOrbitsSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 v_cantor_set__finitely_many_orbits
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 v_cantor_set_times_naturals__finitely_many_orbits
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ first-countable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    FirstCountableTopology X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.firstCountableTopology_iff h.some).2 v_cantor_set__first_countable
  · exact (TopologyByExample.Homeomorph.firstCountableTopology_iff h.some).2 v_cantor_set_times_naturals__first_countable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~fixed-point-property
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.FixedPointProperty X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__fixed_point_property ((TopologyByExample.Homeomorph.fixedPointProperty_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__fixed_point_property ((TopologyByExample.Homeomorph.fixedPointProperty_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ frechet-urysohn
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    FrechetUrysohnSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff h.some).2 v_cantor_set__frechet_urysohn
  · exact (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff h.some).2 v_cantor_set_times_naturals__frechet_urysohn
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ fully-normal
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.FullyT4Space X ∧ T1Space X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.fullyNormalSpace_iff h.some).2 v_cantor_set__fully_normal
  · exact (TopologyByExample.Homeomorph.fullyNormalSpace_iff h.some).2 v_cantor_set_times_naturals__fully_normal
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ fully-t4
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.FullyT4Space X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.fullyT4Space_iff h.some).2 v_cantor_set__fully_t4
  · exact (TopologyByExample.Homeomorph.fullyT4Space_iff h.some).2 v_cantor_set_times_naturals__fully_t4
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ functionally-hausdorff
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.FunctionallyHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.functionallyHausdorffSpace_iff h.some).2 v_cantor_set__functionally_hausdorff
  · exact (TopologyByExample.Homeomorph.functionallyHausdorffSpace_iff h.some).2 v_cantor_set_times_naturals__functionally_hausdorff
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ gdelta-diagonal
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    IsGδ (Set.diagonal X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.gdeltaDiagonal_iff h.some).2 v_cantor_set__gdelta_diagonal
  · exact (TopologyByExample.Homeomorph.gdeltaDiagonal_iff h.some).2 v_cantor_set_times_naturals__gdelta_diagonal
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ gdelta-points
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ∀ x : X, IsGδ ({x} : Set X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.gdeltaPoints_iff h.some).2 v_cantor_set__gdelta_points
  · exact (TopologyByExample.Homeomorph.gdeltaPoints_iff h.some).2 v_cantor_set_times_naturals__gdelta_points
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ gdelta-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.GDeltaSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.GDeltaSpace.invariant h.some).2 v_cantor_set__gdelta_space
  · exact (TopologyByExample.GDeltaSpace.invariant h.some).2 v_cantor_set_times_naturals__gdelta_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ go-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.GeneralizedOrderedSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.generalizedOrdered_iff h.some).2 v_cantor_set__go_space
  · exact (TopologyByExample.Homeomorph.generalizedOrdered_iff h.some).2 v_cantor_set_times_naturals__go_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ h-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.AdmitsHSpaceStructure X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff h.some).2 v_cantor_set__h_space
  · exact (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff h.some).2 v_cantor_set_times_naturals__h_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ has-closed-point
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.HasClosedPoint X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.hasClosedPoint_iff h.some).2 v_cantor_set__has_closed_point
  · exact (TopologyByExample.Homeomorph.hasClosedPoint_iff h.some).2 v_cantor_set_times_naturals__has_closed_point
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~has-cofinite-topology
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.HasCofiniteTopology X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__has_cofinite_topology ((TopologyByExample.HasCofiniteTopology.invariant h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__has_cofinite_topology ((TopologyByExample.HasCofiniteTopology.invariant h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ has-countable-dispersion-set
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.HasCountableDispersionSet X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 v_cantor_set__has_countable_dispersion_set
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 v_cantor_set_times_naturals__has_countable_dispersion_set
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~has-cut-point
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.HasCutPoint X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__has_cut_point ((TopologyByExample.Homeomorph.hasCutPoint_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__has_cut_point ((TopologyByExample.Homeomorph.hasCutPoint_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~has-dispersion-point
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.HasDispersionPoint X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__has_dispersion_point ((TopologyByExample.Homeomorph.hasDispersionPoint_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__has_dispersion_point ((TopologyByExample.Homeomorph.hasDispersionPoint_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~has-focal-point
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.HasFocalPoint X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__has_focal_point ((TopologyByExample.Homeomorph.hasFocalPoint_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__has_focal_point ((TopologyByExample.Homeomorph.hasFocalPoint_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~has-generic-point
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.HasGenericPoint X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__has_generic_point ((TopologyByExample.Homeomorph.hasGenericPoint_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__has_generic_point ((TopologyByExample.Homeomorph.hasGenericPoint_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~has-isolated-point
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.HasIsolatedPoint X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__has_isolated_point ((TopologyByExample.Homeomorph.hasIsolatedPoint_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__has_isolated_point ((TopologyByExample.Homeomorph.hasIsolatedPoint_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ has-nontrivial-convergent-sequence
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.HasNontrivialConvergentSequence X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.hasNontrivialConvergentSequence_iff h.some).2 v_cantor_set__has_nontrivial_convergent_sequence
  · exact (TopologyByExample.Homeomorph.hasNontrivialConvergentSequence_iff h.some).2 v_cantor_set_times_naturals__has_nontrivial_convergent_sequence
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ hemicompact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CompactTests.Hemicompact X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CompactTests.hemi_iff h.some).2 v_cantor_set__hemicompact
  · exact (TopologyByExample.CompactTests.hemi_iff h.some).2 v_cantor_set_times_naturals__hemicompact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ hereditarily-collectionwise-normal
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.hereditaryCollectionwise_iff h.some).2 v_cantor_set__hereditarily_collectionwise_normal
  · exact (TopologyByExample.Homeomorph.hereditaryCollectionwise_iff h.some).2 v_cantor_set_times_naturals__hereditarily_collectionwise_normal
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~hereditarily-connected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.HereditarilyConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__hereditarily_connected ((TopologyByExample.Homeomorph.hereditarilyConnectedSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__hereditarily_connected ((TopologyByExample.Homeomorph.hereditarilyConnectedSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ hereditarily-lindelof
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    HereditarilyLindelofSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.hereditarilyLindelofSpace_iff h.some).2 v_cantor_set__hereditarily_lindelof
  · exact (TopologyByExample.Homeomorph.hereditarilyLindelofSpace_iff h.some).2 v_cantor_set_times_naturals__hereditarily_lindelof
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ hereditarily-paracompact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.HereditarilyParacompactSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.hereditarilyParacompactSpace_iff h.some).2 v_cantor_set__hereditarily_paracompact
  · exact (TopologyByExample.Homeomorph.hereditarilyParacompactSpace_iff h.some).2 v_cantor_set_times_naturals__hereditarily_paracompact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ hereditarily-realcompact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.HereditarilyRealcompactSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.hereditaryRealcompact_iff h.some).2 v_cantor_set__hereditarily_realcompact
  · exact (TopologyByExample.Homeomorph.hereditaryRealcompact_iff h.some).2 v_cantor_set_times_naturals__hereditarily_realcompact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ hereditarily-separable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.HereditarilySeparableSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.hereditarilySeparableSpace_iff h.some).2 v_cantor_set__hereditarily_separable
  · exact (TopologyByExample.Homeomorph.hereditarilySeparableSpace_iff h.some).2 v_cantor_set_times_naturals__hereditarily_separable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~homeomorphism-fixed-point-property
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.HomeomorphismFixedPointProperty X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__homeomorphism_fixed_point_property ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__homeomorphism_fixed_point_property ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~hyperconnected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(PreirreducibleSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__hyperconnected ((TopologyByExample.Homeomorph.preirreducibleSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__hyperconnected ((TopologyByExample.Homeomorph.preirreducibleSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~indiscrete
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(IndiscreteTopology X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__indiscrete ((TopologyByExample.Homeomorph.indiscreteTopology_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__indiscrete ((TopologyByExample.Homeomorph.indiscreteTopology_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ k-lindelof
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CoverGames.CountableSubcover .compact X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CoverGames.countableSubcover_iff h.some).2 v_cantor_set__k_lindelof
  · exact (TopologyByExample.CoverGames.countableSubcover_iff h.some).2 v_cantor_set_times_naturals__k_lindelof
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ k-menger
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__k_menger
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set_times_naturals__k_menger
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ k-omega-1-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CompactTests.KOmega false X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 v_cantor_set__k_omega_1_space
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 v_cantor_set_times_naturals__k_omega_1_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ k-omega-3-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CompactTests.KOmega true X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 v_cantor_set__k_omega_3_space
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 v_cantor_set_times_naturals__k_omega_3_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ k-rothberger
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__k_rothberger
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set_times_naturals__k_rothberger
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ k1-hausdorff
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CompactTests.KOneHausdorff X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CompactTests.k1h_iff h.some).2 v_cantor_set__k1_hausdorff
  · exact (TopologyByExample.CompactTests.k1h_iff h.some).2 v_cantor_set_times_naturals__k1_hausdorff
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ k1-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    CompactlyCoherentSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CompactTests.coherent_iff h.some).2 v_cantor_set__k1_space
  · exact (TopologyByExample.CompactTests.coherent_iff h.some).2 v_cantor_set_times_naturals__k1_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ k2-hausdorff
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CompactTests.KTwoHausdorff X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CompactTests.k2h_iff h.some).2 v_cantor_set__k2_hausdorff
  · exact (TopologyByExample.CompactTests.k2h_iff h.some).2 v_cantor_set_times_naturals__k2_hausdorff
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ k2-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    CompactlyGeneratedSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.compactlyGenerated_iff h.some).2 v_cantor_set__k2_space
  · exact (TopologyByExample.Homeomorph.compactlyGenerated_iff h.some).2 v_cantor_set_times_naturals__k2_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ k3-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CompactTests.KThree X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CompactTests.three_iff h.some).2 v_cantor_set__k3_space
  · exact (TopologyByExample.CompactTests.three_iff h.some).2 v_cantor_set_times_naturals__k3_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ kc-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.KCSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.kcSpace_iff h.some).2 v_cantor_set__kc_space
  · exact (TopologyByExample.Homeomorph.kcSpace_iff h.some).2 v_cantor_set_times_naturals__kc_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ kc-square
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.KCSquare X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.kcSquare_iff h.some).2 v_cantor_set__kc_square
  · exact (TopologyByExample.Homeomorph.kcSquare_iff h.some).2 v_cantor_set_times_naturals__kc_square
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~lc-one
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalHomotopy.LCOne (X)) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__lc_one ((TopologyByExample.LocalHomotopy.LCOne.congr h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__lc_one ((TopologyByExample.LocalHomotopy.LCOne.congr h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~lc
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(LocallyContractibleSpace (X)) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__lc ((TopologyByExample.LocalHomotopy.lc_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__lc ((TopologyByExample.LocalHomotopy.lc_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ lindelof
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    LindelofSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.lindelofSpace_iff h.some).2 v_cantor_set__lindelof
  · exact (TopologyByExample.Homeomorph.lindelofSpace_iff h.some).2 v_cantor_set_times_naturals__lindelof
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ linearly-orderable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.linearlyOrderable_iff h.some).2 v_cantor_set__linearly_orderable
  · exact (TopologyByExample.Homeomorph.linearlyOrderable_iff h.some).2 v_cantor_set_times_naturals__linearly_orderable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~locally-arc-connected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocallyArcConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__locally_arc_connected ((TopologyByExample.Homeomorph.locallyArcConnectedSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__locally_arc_connected ((TopologyByExample.Homeomorph.locallyArcConnectedSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~locally-connected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(LocallyConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__locally_connected ((TopologyByExample.Homeomorph.locallyConnectedSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__locally_connected ((TopologyByExample.Homeomorph.locallyConnectedSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~locally-contractible
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalHomotopy.LocalContractible (X)) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__locally_contractible ((TopologyByExample.LocalHomotopy.LocalContractible.congr h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__locally_contractible ((TopologyByExample.LocalHomotopy.LocalContractible.congr h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~locally-countable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocallyCountableSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__locally_countable ((TopologyByExample.Homeomorph.locallyCountableSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__locally_countable ((TopologyByExample.Homeomorph.locallyCountableSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~locally-embedded-arc-connected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.EmbeddedArcs.Local X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__locally_embedded_arc_connected ((TopologyByExample.EmbeddedArcs.local_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__locally_embedded_arc_connected ((TopologyByExample.EmbeddedArcs.local_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~locally-euclidean-half-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalModels.Variable true X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__locally_euclidean_half_space ((TopologyByExample.LocalModels.variable_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__locally_euclidean_half_space ((TopologyByExample.LocalModels.variable_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~locally-euclidean
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalModels.Variable false X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__locally_euclidean ((TopologyByExample.LocalModels.variable_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__locally_euclidean ((TopologyByExample.LocalModels.variable_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~locally-finite
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocallyFiniteSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__locally_finite ((TopologyByExample.Homeomorph.locallyFiniteSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__locally_finite ((TopologyByExample.Homeomorph.locallyFiniteSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~locally-half-line
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__locally_half_line ((TopologyByExample.LocalModels.charts_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__locally_half_line ((TopologyByExample.LocalModels.charts_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ locally-hausdorff
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.LocallyHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.locallyHausdorffSpace_iff h.some).2 v_cantor_set__locally_hausdorff
  · exact (TopologyByExample.Homeomorph.locallyHausdorffSpace_iff h.some).2 v_cantor_set_times_naturals__locally_hausdorff
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ locally-metrizable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.LocallyMetrizableSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.locallyMetrizableSpace_iff h.some).2 v_cantor_set__locally_metrizable
  · exact (TopologyByExample.Homeomorph.locallyMetrizableSpace_iff h.some).2 v_cantor_set_times_naturals__locally_metrizable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~locally-n-euclidean-half-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalModels.Fixed true X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__locally_n_euclidean_half_space ((TopologyByExample.LocalModels.fixed_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__locally_n_euclidean_half_space ((TopologyByExample.LocalModels.fixed_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~locally-n-euclidean
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalModels.Fixed false X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__locally_n_euclidean ((TopologyByExample.LocalModels.fixed_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__locally_n_euclidean ((TopologyByExample.LocalModels.fixed_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~locally-one-euclidean
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalModels.Charts X ℝ) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__locally_one_euclidean ((TopologyByExample.LocalModels.charts_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__locally_one_euclidean ((TopologyByExample.LocalModels.charts_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ locally-orderable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.LocallyOrderableSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.locallyOrderableSpace_iff h.some).2 v_cantor_set__locally_orderable
  · exact (TopologyByExample.Homeomorph.locallyOrderableSpace_iff h.some).2 v_cantor_set_times_naturals__locally_orderable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~locally-path-connected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(LocallyPathConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__locally_path_connected ((TopologyByExample.Homeomorph.locallyPathConnectedSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__locally_path_connected ((TopologyByExample.Homeomorph.locallyPathConnectedSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ locally-pseudometrizable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.LocallyPseudoMetrizableSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.locallyPseudoMetrizable_iff h.some).2 v_cantor_set__locally_pseudometrizable
  · exact (TopologyByExample.Homeomorph.locallyPseudoMetrizable_iff h.some).2 v_cantor_set_times_naturals__locally_pseudometrizable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ locally-relatively-compact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.LocallyRelativelyCompactSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.locallyRelativelyCompactSpace_iff h.some).2 v_cantor_set__locally_relatively_compact
  · exact (TopologyByExample.Homeomorph.locallyRelativelyCompactSpace_iff h.some).2 v_cantor_set_times_naturals__locally_relatively_compact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~locally-simply-connected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalHomotopy.LocalSimple (X)) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__locally_simply_connected ((TopologyByExample.LocalHomotopy.LocalSimple.congr h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__locally_simply_connected ((TopologyByExample.LocalHomotopy.LocalSimple.congr h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ markov-k-menger
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CoverGames.Wins .compact .fin .current X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__markov_k_menger
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set_times_naturals__markov_k_menger
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ markov-k-rothberger
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CoverGames.Wins .compact .one .current X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__markov_k_rothberger
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set_times_naturals__markov_k_rothberger
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ markov-menger
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CoverGames.Wins .point .fin .current X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__markov_menger
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set_times_naturals__markov_menger
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~markov-rothberger
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.CoverGames.Wins .point .one .current X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__markov_rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__markov_rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ menger
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__menger
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set_times_naturals__menger
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ meta-lindelof
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.MetaLindelofSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.metaL_iff h.some).2 v_cantor_set__meta_lindelof
  · exact (TopologyByExample.Homeomorph.metaL_iff h.some).2 v_cantor_set_times_naturals__meta_lindelof
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ metacompact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.MetacompactSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.metacompactSpace_iff h.some).2 v_cantor_set__metacompact
  · exact (TopologyByExample.Homeomorph.metacompactSpace_iff h.some).2 v_cantor_set_times_naturals__metacompact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ metrizable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologicalSpace.MetrizableSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.metrizableSpace_iff h.some).2 v_cantor_set__metrizable
  · exact (TopologyByExample.Homeomorph.metrizableSpace_iff h.some).2 v_cantor_set_times_naturals__metrizable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ monotonically-normal
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.MonotonicallyNormalSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.monotoneNormal_iff h.some).2 v_cantor_set__monotonically_normal
  · exact (TopologyByExample.Homeomorph.monotoneNormal_iff h.some).2 v_cantor_set_times_naturals__monotonically_normal
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ moore-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.Develop.Moore X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Develop.moore_iff h.some).2 v_cantor_set__moore_space
  · exact (TopologyByExample.Develop.moore_iff h.some).2 v_cantor_set_times_naturals__moore_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~noetherian
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologicalSpace.NoetherianSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__noetherian ((TopologyByExample.Homeomorph.noetherianSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__noetherian ((TopologyByExample.Homeomorph.noetherianSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ nondegenerate
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    Nontrivial X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.nontrivial_iff h.some).2 v_cantor_set__nondegenerate
  · exact (TopologyByExample.Homeomorph.nontrivial_iff h.some).2 v_cantor_set_times_naturals__nondegenerate
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ normal-hausdorff
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    NormalSpace X ∧ T2Space X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.PropertyCombinations.NormalHausdorff.invariant h.some).2 v_cantor_set__normal_hausdorff
  · exact (TopologyByExample.PropertyCombinations.NormalHausdorff.invariant h.some).2 v_cantor_set_times_naturals__normal_hausdorff
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ normal
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    NormalSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.normalSpace_iff h.some).2 v_cantor_set__normal
  · exact (TopologyByExample.Homeomorph.normalSpace_iff h.some).2 v_cantor_set_times_naturals__normal
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~nowhere-locally-compact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__nowhere_locally_compact ((TopologyByExample.Homeomorph.nowhereLocallyCompactSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__nowhere_locally_compact ((TopologyByExample.Homeomorph.nowhereLocallyCompactSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ omega-lindelof
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CoverGames.CountableSubcover .omega X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CoverGames.countableSubcover_iff h.some).2 v_cantor_set__omega_lindelof
  · exact (TopologyByExample.CoverGames.countableSubcover_iff h.some).2 v_cantor_set_times_naturals__omega_lindelof
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ omega-menger
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__omega_menger
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set_times_naturals__omega_menger
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~omega-rothberger
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__omega_rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__omega_rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~open-components
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__open_components ((TopologyByExample.LocalHomotopy.OpenComponents.congr h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__open_components ((TopologyByExample.LocalHomotopy.OpenComponents.congr h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ open-orbits
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.OpenOrbitsSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.openOrbitsSpace_iff h.some).2 v_cantor_set__open_orbits
  · exact (TopologyByExample.Homeomorph.openOrbitsSpace_iff h.some).2 v_cantor_set_times_naturals__open_orbits
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~open-path-components
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__open_path_components ((TopologyByExample.LocalHomotopy.OpenPathComponents.congr h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__open_path_components ((TopologyByExample.LocalHomotopy.OpenPathComponents.congr h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~ordinal-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.OrdinalTopologySpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__ordinal_space ((TopologyByExample.Homeomorph.ordinalTopology_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__ordinal_space ((TopologyByExample.Homeomorph.ordinalTopology_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~p-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.PSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__p_space ((TopologyByExample.Homeomorph.pSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__p_space ((TopologyByExample.Homeomorph.pSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ para-lindelof
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.ParaLindelofSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.para_iff h.some).2 v_cantor_set__para_lindelof
  · exact (TopologyByExample.Homeomorph.para_iff h.some).2 v_cantor_set_times_naturals__para_lindelof
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ paracompact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ParacompactSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.paracompactSpace_iff h.some).2 v_cantor_set__paracompact
  · exact (TopologyByExample.Homeomorph.paracompactSpace_iff h.some).2 v_cantor_set_times_naturals__paracompact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~partition-topology
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.PartitionTopologySpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__partition_topology ((TopologyByExample.Homeomorph.partitionTopology_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__partition_topology ((TopologyByExample.Homeomorph.partitionTopology_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~path-connected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.PathPreconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__path_connected ((TopologyByExample.Homeomorph.pathPreconnectedSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__path_connected ((TopologyByExample.Homeomorph.pathPreconnectedSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ perfectly-normal-t1
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    PerfectlyNormalSpace X ∧ T1Space X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.invariant h.some).2 v_cantor_set__perfectly_normal_t1
  · exact (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.invariant h.some).2 v_cantor_set_times_naturals__perfectly_normal_t1
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ perfectly-normal
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    PerfectlyNormalSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.perfectlyNormalSpace_iff h.some).2 v_cantor_set__perfectly_normal
  · exact (TopologyByExample.Homeomorph.perfectlyNormalSpace_iff h.some).2 v_cantor_set_times_naturals__perfectly_normal
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ polish
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.PropertyCombinations.Polish.invariant h.some).2 v_cantor_set__polish
  · exact (TopologyByExample.PropertyCombinations.Polish.invariant h.some).2 v_cantor_set_times_naturals__polish
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ proximal
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.ProximalSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.ProximalSpace.invariant h.some).2 v_cantor_set__proximal
  · exact (TopologyByExample.ProximalSpace.invariant h.some).2 v_cantor_set_times_naturals__proximal
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ pseudometrizable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologicalSpace.PseudoMetrizableSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.pseudoMetrizable_iff h.some).2 v_cantor_set__pseudometrizable
  · exact (TopologyByExample.Homeomorph.pseudoMetrizable_iff h.some).2 v_cantor_set_times_naturals__pseudometrizable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ pseudonormal
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.PseudonormalSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.PseudonormalSpace.invariant h.some).2 v_cantor_set__pseudonormal
  · exact (TopologyByExample.PseudonormalSpace.invariant h.some).2 v_cantor_set_times_naturals__pseudonormal
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ pseudoradial
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.RadialMore.Pseudo X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.RadialMore.pseudo_iff h.some).2 v_cantor_set__pseudoradial
  · exact (TopologyByExample.RadialMore.pseudo_iff h.some).2 v_cantor_set_times_naturals__pseudoradial
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ punctiform
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.PunctiformSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.punctiformSpace_iff h.some).2 v_cantor_set__punctiform
  · exact (TopologyByExample.Homeomorph.punctiformSpace_iff h.some).2 v_cantor_set_times_naturals__punctiform
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ quasi-sober
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    QuasiSober X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.quasiSober_iff h.some).2 v_cantor_set__quasi_sober
  · exact (TopologyByExample.Homeomorph.quasiSober_iff h.some).2 v_cantor_set_times_naturals__quasi_sober
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ r0
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    R0Space X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.r0Space_iff h.some).2 v_cantor_set__r0
  · exact (TopologyByExample.Homeomorph.r0Space_iff h.some).2 v_cantor_set_times_naturals__r0
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ r1
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    R1Space X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.r1_iff h.some).2 v_cantor_set__r1
  · exact (TopologyByExample.Homeomorph.r1_iff h.some).2 v_cantor_set_times_naturals__r1
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ radial
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.RadialSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.radialSpace_iff h.some).2 v_cantor_set__radial
  · exact (TopologyByExample.Homeomorph.radialSpace_iff h.some).2 v_cantor_set_times_naturals__radial
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~rationally-acyclic
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.RationallyAcyclicSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__rationally_acyclic ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__rationally_acyclic ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~real-tvs-topology
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.RealVectorTopologySpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__real_tvs_topology ((TopologyByExample.Homeomorph.vectorTopology_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__real_tvs_topology ((TopologyByExample.Homeomorph.vectorTopology_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ realcompact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.RealcompactSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.realcompactSpace_iff h.some).2 v_cantor_set__realcompact
  · exact (TopologyByExample.Homeomorph.realcompactSpace_iff h.some).2 v_cantor_set_times_naturals__realcompact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ regular-hausdorff
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    RegularSpace X ∧ T2Space X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.PropertyCombinations.RegularHausdorff.invariant h.some).2 v_cantor_set__regular_hausdorff
  · exact (TopologyByExample.PropertyCombinations.RegularHausdorff.invariant h.some).2 v_cantor_set_times_naturals__regular_hausdorff
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ regular
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    RegularSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.regularSpace_iff h.some).2 v_cantor_set__regular
  · exact (TopologyByExample.Homeomorph.regularSpace_iff h.some).2 v_cantor_set_times_naturals__regular
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~rigid
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.RigidSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__rigid ((TopologyByExample.Homeomorph.rigidSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__rigid ((TopologyByExample.Homeomorph.rigidSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~rothberger
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~scattered
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.ScatteredSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__scattered ((TopologyByExample.Homeomorph.scatteredSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__scattered ((TopologyByExample.Homeomorph.scatteredSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~scott
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.ScottTopologySpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__scott ((TopologyByExample.Homeomorph.scottTopologySpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__scott ((TopologyByExample.Homeomorph.scottTopologySpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ second-category
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬ IsMeagre (Set.univ : Set X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.secondCategory_iff h.some).2 v_cantor_set__second_category
  · exact (TopologyByExample.Homeomorph.secondCategory_iff h.some).2 v_cantor_set_times_naturals__second_category
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ semi-hausdorff
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.SemiHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.SemiHausdorffSpace.invariant h.some).2 v_cantor_set__semi_hausdorff
  · exact (TopologyByExample.SemiHausdorffSpace.invariant h.some).2 v_cantor_set_times_naturals__semi_hausdorff
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~semilocally-contractible
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__semilocally_contractible ((TopologyByExample.LocalHomotopy.SemiContractible.congr h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__semilocally_contractible ((TopologyByExample.LocalHomotopy.SemiContractible.congr h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ semilocally-simply-connected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.LocalHomotopy.SemiSimple (X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.LocalHomotopy.SemiSimple.congr h.some).2 v_cantor_set__semilocally_simply_connected
  · exact (TopologyByExample.LocalHomotopy.SemiSimple.congr h.some).2 v_cantor_set_times_naturals__semilocally_simply_connected
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ semimetrizable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.Develop.Semi X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Develop.semi_iff h.some).2 v_cantor_set__semimetrizable
  · exact (TopologyByExample.Develop.semi_iff h.some).2 v_cantor_set_times_naturals__semimetrizable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ semiregular
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.SemiregularSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.semiregularSpace_iff h.some).2 v_cantor_set__semiregular
  · exact (TopologyByExample.Homeomorph.semiregularSpace_iff h.some).2 v_cantor_set_times_naturals__semiregular
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ separable-compression
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.SeparableCompression X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.separableCompression_iff h.some).2 v_cantor_set__separable_compression
  · exact (TopologyByExample.Homeomorph.separableCompression_iff h.some).2 v_cantor_set_times_naturals__separable_compression
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ separable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologicalSpace.SeparableSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.separableSpace_iff h.some).2 v_cantor_set__separable
  · exact (TopologyByExample.Homeomorph.separableSpace_iff h.some).2 v_cantor_set_times_naturals__separable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ sequential
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    SequentialSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.sequentialSpace_iff h.some).2 v_cantor_set__sequential
  · exact (TopologyByExample.Homeomorph.sequentialSpace_iff h.some).2 v_cantor_set_times_naturals__sequential
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~sequentially-discrete
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.SequentiallyDiscreteSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__sequentially_discrete ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__sequentially_discrete ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ shrinking
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.ShrinkingSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.shrinking_iff h.some).2 v_cantor_set__shrinking
  · exact (TopologyByExample.Homeomorph.shrinking_iff h.some).2 v_cantor_set_times_naturals__shrinking
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ sigma-compact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    SigmaCompactSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.sigmaCompactSpace_iff h.some).2 v_cantor_set__sigma_compact
  · exact (TopologyByExample.Homeomorph.sigmaCompactSpace_iff h.some).2 v_cantor_set_times_naturals__sigma_compact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~sigma-connected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.RadialMore.SigmaConnected X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__sigma_connected ((TopologyByExample.RadialMore.sigma_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__sigma_connected ((TopologyByExample.RadialMore.sigma_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ sigma-locally-compact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.sigmaLocallyCompact_iff h.some).2 v_cantor_set__sigma_locally_compact
  · exact (TopologyByExample.Homeomorph.sigmaLocallyCompact_iff h.some).2 v_cantor_set_times_naturals__sigma_locally_compact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ sigma-locally-finite-base
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.SigmaLocallyFiniteBase X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.sigmaLocallyFiniteBase_iff h.some).2 v_cantor_set__sigma_locally_finite_base
  · exact (TopologyByExample.Homeomorph.sigmaLocallyFiniteBase_iff h.some).2 v_cantor_set_times_naturals__sigma_locally_finite_base
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ sigma-locally-finite-k-network
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.SigmaLocallyFiniteKNetwork X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.SigmaLocallyFiniteKNetwork.invariant h.some).2 v_cantor_set__sigma_locally_finite_k_network
  · exact (TopologyByExample.SigmaLocallyFiniteKNetwork.invariant h.some).2 v_cantor_set_times_naturals__sigma_locally_finite_k_network
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ sigma-locally-finite-network
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.SigmaLocallyFiniteNetwork X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.SigmaLocallyFiniteNetwork.invariant h.some).2 v_cantor_set__sigma_locally_finite_network
  · exact (TopologyByExample.SigmaLocallyFiniteNetwork.invariant h.some).2 v_cantor_set_times_naturals__sigma_locally_finite_network
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ sigma-relatively-compact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CoverGames.SigmaRelative X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CoverGames.sigmaRelative_iff h.some).2 v_cantor_set__sigma_relatively_compact
  · exact (TopologyByExample.CoverGames.sigmaRelative_iff h.some).2 v_cantor_set_times_naturals__sigma_relatively_compact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ sigma-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Networks.Sigma.invariant h.some).2 v_cantor_set__sigma_space
  · exact (TopologyByExample.Networks.Sigma.invariant h.some).2 v_cantor_set_times_naturals__sigma_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~simply-connected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(SimplyConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__simply_connected ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__simply_connected ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ sober
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.SoberSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.soberSpace_iff h.some).2 v_cantor_set__sober
  · exact (TopologyByExample.Homeomorph.soberSpace_iff h.some).2 v_cantor_set_times_naturals__sober
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~stonean
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__stonean ((TopologyByExample.PropertyCombinations.Stonean.invariant h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__stonean ((TopologyByExample.PropertyCombinations.Stonean.invariant h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ strategically-k-menger
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CoverGames.Wins .compact .fin .history X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__strategically_k_menger
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set_times_naturals__strategically_k_menger
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ strategically-k-rothberger
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CoverGames.Wins .compact .one .history X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__strategically_k_rothberger
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set_times_naturals__strategically_k_rothberger
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ strategically-menger
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.CoverGames.Wins .point .fin .history X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set__strategically_menger
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 v_cantor_set_times_naturals__strategically_menger
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~strategically-rothberger
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.CoverGames.Wins .point .one .history X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__strategically_rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__strategically_rothberger ((TopologyByExample.CoverGames.wins_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ strongly-2-homogeneous
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.StronglyTwoHomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.stronglyTwoHomogeneousSpace_iff h.some).2 v_cantor_set__strongly_2_homogeneous
  · exact (TopologyByExample.Homeomorph.stronglyTwoHomogeneousSpace_iff h.some).2 v_cantor_set_times_naturals__strongly_2_homogeneous
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ strongly-choquet
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.StronglyChoquetSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.StronglyChoquetSpace.invariant h.some).2 v_cantor_set__strongly_choquet
  · exact (TopologyByExample.StronglyChoquetSpace.invariant h.some).2 v_cantor_set_times_naturals__strongly_choquet
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ strongly-collectionwise-normal
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.StronglyCollectionwiseNormalSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.stronglyCollectionwise_iff h.some).2 v_cantor_set__strongly_collectionwise_normal
  · exact (TopologyByExample.Homeomorph.stronglyCollectionwise_iff h.some).2 v_cantor_set_times_naturals__strongly_collectionwise_normal
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~strongly-connected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.StronglyConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__strongly_connected ((TopologyByExample.Homeomorph.stronglyConnectedSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__strongly_connected ((TopologyByExample.Homeomorph.stronglyConnectedSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ strongly-kc
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.StronglyKCSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.stronglyKCSpace_iff h.some).2 v_cantor_set__strongly_kc
  · exact (TopologyByExample.Homeomorph.stronglyKCSpace_iff h.some).2 v_cantor_set_times_naturals__strongly_kc
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ strongly-locally-homogeneous
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.StronglyLocallyHomogeneousSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.stronglyLocallyHomogeneousSpace_iff h.some).2 v_cantor_set__strongly_locally_homogeneous
  · exact (TopologyByExample.Homeomorph.stronglyLocallyHomogeneousSpace_iff h.some).2 v_cantor_set_times_naturals__strongly_locally_homogeneous
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ strongly-paracompact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.StronglyParacompactSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.strong_iff h.some).2 v_cantor_set__strongly_paracompact
  · exact (TopologyByExample.Homeomorph.strong_iff h.some).2 v_cantor_set_times_naturals__strongly_paracompact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ strongly-zero-dimensional
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.StronglyZeroDimensionalSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.stronglyZeroDimensional_iff h.some).2 v_cantor_set__strongly_zero_dimensional
  · exact (TopologyByExample.Homeomorph.stronglyZeroDimensional_iff h.some).2 v_cantor_set_times_naturals__strongly_zero_dimensional
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ submetacompact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.SubmetacompactSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.submeta_iff h.some).2 v_cantor_set__submetacompact
  · exact (TopologyByExample.Homeomorph.submeta_iff h.some).2 v_cantor_set_times_naturals__submetacompact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ submetrizable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.SubmetrizableSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.submetrizableSpace_iff h.some).2 v_cantor_set__submetrizable
  · exact (TopologyByExample.Homeomorph.submetrizableSpace_iff h.some).2 v_cantor_set_times_naturals__submetrizable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ subparacompact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.SubparacompactSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.subpara_iff h.some).2 v_cantor_set__subparacompact
  · exact (TopologyByExample.Homeomorph.subpara_iff h.some).2 v_cantor_set_times_naturals__subparacompact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~subsingleton
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(Subsingleton X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__subsingleton ((TopologyByExample.Homeomorph.subsingleton_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__subsingleton ((TopologyByExample.Homeomorph.subsingleton_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ symmetrizable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.Develop.Symmetrizable X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Develop.symm_iff h.some).2 v_cantor_set__symmetrizable
  · exact (TopologyByExample.Develop.symm_iff h.some).2 v_cantor_set_times_naturals__symmetrizable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ t-d
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.TDSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.tdSpace_iff h.some).2 v_cantor_set__t_d
  · exact (TopologyByExample.Homeomorph.tdSpace_iff h.some).2 v_cantor_set_times_naturals__t_d
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ t0
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    T0Space X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.t0Space_iff h.some).2 v_cantor_set__t0
  · exact (TopologyByExample.Homeomorph.t0Space_iff h.some).2 v_cantor_set_times_naturals__t0
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ t1
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    T1Space X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.t1Space_iff h.some).2 v_cantor_set__t1
  · exact (TopologyByExample.Homeomorph.t1Space_iff h.some).2 v_cantor_set_times_naturals__t1
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~topological-manifold-with-boundary
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalModels.Manifold true X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__topological_manifold_with_boundary ((TopologyByExample.LocalModels.manifold_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__topological_manifold_with_boundary ((TopologyByExample.LocalModels.manifold_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~topological-manifold
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalModels.Manifold false X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__topological_manifold ((TopologyByExample.LocalModels.manifold_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__topological_manifold ((TopologyByExample.LocalModels.manifold_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~toronto
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.TorontoSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__toronto ((TopologyByExample.TorontoSpace.invariant h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__toronto ((TopologyByExample.TorontoSpace.invariant h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ torsion-free-fundamental-group
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff h.some).2 v_cantor_set__torsion_free_fundamental_group
  · exact (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff h.some).2 v_cantor_set_times_naturals__torsion_free_fundamental_group
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ torsion-free-homology
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.TorsionFreeHomologySpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff h.some).2 v_cantor_set__torsion_free_homology
  · exact (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff h.some).2 v_cantor_set_times_naturals__torsion_free_homology
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~torsion-homeomorphism-group
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.TorsionHomeomorphismGroup X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__torsion_homeomorphism_group ((TopologyByExample.Homeomorph.torsionHomeomorphismGroup_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__torsion_homeomorphism_group ((TopologyByExample.Homeomorph.torsionHomeomorphismGroup_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ totally-disconnected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TotallyDisconnectedSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.totallyDisconnectedSpace_iff h.some).2 v_cantor_set__totally_disconnected
  · exact (TopologyByExample.Homeomorph.totallyDisconnectedSpace_iff h.some).2 v_cantor_set_times_naturals__totally_disconnected
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ totally-path-disconnected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.TotallyPathDisconnectedSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.totallyPathDisconnectedSpace_iff h.some).2 v_cantor_set__totally_path_disconnected
  · exact (TopologyByExample.Homeomorph.totallyPathDisconnectedSpace_iff h.some).2 v_cantor_set_times_naturals__totally_path_disconnected
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ totally-separated
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TotallySeparatedSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.totallySeparatedSpace_iff h.some).2 v_cantor_set__totally_separated
  · exact (TopologyByExample.Homeomorph.totallySeparatedSpace_iff h.some).2 v_cantor_set_times_naturals__totally_separated
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ trivial-first-homology
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.TrivialFirstHomologySpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff h.some).2 v_cantor_set__trivial_first_homology
  · exact (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff h.some).2 v_cantor_set_times_naturals__trivial_first_homology
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ tychonoff-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    CompletelyRegularSpace X ∧ T2Space X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.PropertyCombinations.Tychonoff.invariant h.some).2 v_cantor_set__tychonoff_space
  · exact (TopologyByExample.PropertyCombinations.Tychonoff.invariant h.some).2 v_cantor_set_times_naturals__tychonoff_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~ultraconnected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.UltraconnectedSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__ultraconnected ((TopologyByExample.Homeomorph.ultraconnectedSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__ultraconnected ((TopologyByExample.Homeomorph.ultraconnectedSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ultrametrizable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.UltrametrizableSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.ultrametrizable_iff h.some).2 v_cantor_set__ultrametrizable
  · exact (TopologyByExample.Homeomorph.ultrametrizable_iff h.some).2 v_cantor_set_times_naturals__ultrametrizable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ultranormal
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.UltranormalSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.ultranormal_iff h.some).2 v_cantor_set__ultranormal
  · exact (TopologyByExample.Homeomorph.ultranormal_iff h.some).2 v_cantor_set_times_naturals__ultranormal
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ultraparacompact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.UltraparacompactSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.ultra_iff h.some).2 v_cantor_set__ultraparacompact
  · exact (TopologyByExample.Homeomorph.ultra_iff h.some).2 v_cantor_set_times_naturals__ultraparacompact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~unique-path-class
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(IsEmpty X ∨ SimplyConnectedSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__unique_path_class ((TopologyByExample.Homeomorph.uniquePathClass_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__unique_path_class ((TopologyByExample.Homeomorph.uniquePathClass_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ unique-sequential-limits
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.UniqueSequentialLimitsSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff h.some).2 v_cantor_set__unique_sequential_limits
  · exact (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff h.some).2 v_cantor_set_times_naturals__unique_sequential_limits
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~uniquely-homogeneous
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.UniquelyHomogeneousSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__uniquely_homogeneous ((TopologyByExample.Homeomorph.uniquelyHomogeneousSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__uniquely_homogeneous ((TopologyByExample.Homeomorph.uniquelyHomogeneousSpace_iff h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ urysohn
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    T25Space X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.t25Space_iff h.some).2 v_cantor_set__urysohn
  · exact (TopologyByExample.Homeomorph.t25Space_iff h.some).2 v_cantor_set_times_naturals__urysohn
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ van-douwen-d-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.VanDouwenDSpace (X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.TargetSpaceClosures.vanDouwenDSpace_iff h.some).2 v_cantor_set__van_douwen_d_space
  · exact (TopologyByExample.TargetSpaceClosures.vanDouwenDSpace_iff h.some).2 v_cantor_set_times_naturals__van_douwen_d_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ w-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.WSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.WSpace.invariant h.some).2 v_cantor_set__w_space
  · exact (TopologyByExample.WSpace.invariant h.some).2 v_cantor_set_times_naturals__w_space
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ weak-hausdorff
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.WeakHausdorffSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.weakHausdorff_iff h.some).2 v_cantor_set__weak_hausdorff
  · exact (TopologyByExample.Homeomorph.weakHausdorff_iff h.some).2 v_cantor_set_times_naturals__weak_hausdorff
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~weakly-contractible
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__weakly_contractible ((TopologyByExample.LocalHomotopy.WeakContractible.congr h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__weakly_contractible ((TopologyByExample.LocalHomotopy.WeakContractible.congr h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ weakly-first-countable
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.RadialMore.Weak X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.RadialMore.weak_iff h.some).2 v_cantor_set__weakly_first_countable
  · exact (TopologyByExample.RadialMore.weak_iff h.some).2 v_cantor_set_times_naturals__weakly_first_countable
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ weakly-infinite-dimensional
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.weaklyInfiniteDimensionalSpace_iff h.some).2 v_cantor_set__weakly_infinite_dimensional
  · exact (TopologyByExample.Homeomorph.weaklyInfiniteDimensionalSpace_iff h.some).2 v_cantor_set_times_naturals__weakly_infinite_dimensional
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ weakly-lindelof
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.WeaklyLindelofSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.WeaklyLindelofSpace.invariant h.some).2 v_cantor_set__weakly_lindelof
  · exact (TopologyByExample.WeaklyLindelofSpace.invariant h.some).2 v_cantor_set_times_naturals__weakly_lindelof
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ weakly-locally-compact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    WeaklyLocallyCompactSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.weaklyLocallyCompactSpace_iff h.some).2 v_cantor_set__weakly_locally_compact
  · exact (TopologyByExample.Homeomorph.weaklyLocallyCompactSpace_iff h.some).2 v_cantor_set_times_naturals__weakly_locally_compact
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~weakly-locally-contractible
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__weakly_locally_contractible ((TopologyByExample.LocalHomotopy.WeakLocalContractible.congr h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__weakly_locally_contractible ((TopologyByExample.LocalHomotopy.WeakLocalContractible.congr h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~weakly-locally-simply-connected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__weakly_locally_simply_connected ((TopologyByExample.LocalHomotopy.WeakLocalSimple.congr h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__weakly_locally_simply_connected ((TopologyByExample.LocalHomotopy.WeakLocalSimple.congr h.some).1 hx)
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ weight-at-most-c
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.WeightAtMostContinuum X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.weightAtMostContinuum_iff h.some).2 v_cantor_set__weight_at_most_c
  · exact (TopologyByExample.Homeomorph.weightAtMostContinuum_iff h.some).2 v_cantor_set_times_naturals__weight_at_most_c
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ well-based
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.RadialMore.WellBased X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.RadialMore.well_iff h.some).2 v_cantor_set__well_based
  · exact (TopologyByExample.RadialMore.well_iff h.some).2 v_cantor_set_times_naturals__well_based
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ well-filtered
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    TopologyByExample.WellFilteredSpace X := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact (TopologyByExample.Homeomorph.wellFilteredSpace_iff h.some).2 v_cantor_set__well_filtered
  · exact (TopologyByExample.Homeomorph.wellFilteredSpace_iff h.some).2 v_cantor_set_times_naturals__well_filtered
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation ⇒ ~zero-set-f-space
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.ZeroSetFSpace X) := by
  rcases TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6 with h | h
  · exact fun hx ↦ v_cantor_set__zero_set_f_space ((TopologyByExample.Homeomorph.zeroSetFSpace_iff h.some).1 hx)
  · exact fun hx ↦ v_cantor_set_times_naturals__zero_set_f_space ((TopologyByExample.Homeomorph.zeroSetFSpace_iff h.some).1 hx)

end TopologyByExample.Generated.ContentCheck.Induced05
