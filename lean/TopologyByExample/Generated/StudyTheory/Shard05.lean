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
import TopologyByExample.Cardinals.StandardQualitative
import TopologyByExample.ForbiddenTriples.Cardinals
import TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.ForbiddenTriples.GamesCompact
import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
import TopologyByExample.ForbiddenTriples.LocalPaths
import TopologyByExample.ForbiddenTriples.Orbits
import TopologyByExample.ForbiddenTriples.Separation
import TopologyByExample.ForbiddenTriples.SeparationRadial
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.CWThetaProductsCircle
import TopologyByExample.Spaces.CWWild
import TopologyByExample.Spaces.CWWildCylinder
import TopologyByExample.Spaces.CWWildOrbits
import TopologyByExample.Spaces.ColumnLimitProfile
import TopologyByExample.Theorems.AbelianCog
import TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcObstructions
import TopologyByExample.Theorems.CWAbelian
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CardinalityBounds
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CdhLocalConnectedness
import TopologyByExample.Theorems.ClopenLocalHomogeneity
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactScatteredAndT1Biconnected
import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ContractibleOrder
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.DieudonneRealcompact
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleUltrafilterWeakHausdorff
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.FiniteOrbitsRank
import TopologyByExample.Theorems.FirstCountableGroup
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.GeneralTopologyDefinitions
import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HemicompactKOmega
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IsolatedComposition
import TopologyByExample.Theorems.KOmegaSeparation
import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.LongCycles
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.NagataSmirnov
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.NotT1BiconnectedNoDispersion
import TopologyByExample.Theorems.OmegaBounded
import TopologyByExample.Theorems.OpenOrbitSeparation
import TopologyByExample.Theorems.OpenProblemTheorems
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.ParaDirected
import TopologyByExample.Theorems.ParacompactScattered
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PathDispersion
import TopologyByExample.Theorems.PathDispersionUltraconnected
import TopologyByExample.Theorems.PerfectlyNormalSigmaBasis
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishCdhDispersion
import TopologyByExample.Theorems.PolishCdhPunctiform
import TopologyByExample.Theorems.PolishHomogeneousCut
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesExclusionsV3
import TopologyByExample.Theorems.PolishSpacesGlue
import TopologyByExample.Theorems.PolishSpacesOrderDim
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.PropertyCombinations
import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.PseudocompactCovers
import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.RadialSequentiallyDiscrete
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.RegularSigmaBasis
import TopologyByExample.Theorems.ScatteredActions
import TopologyByExample.Theorems.ScatteredAnticompact
import TopologyByExample.Theorems.ScatteredGaps
import TopologyByExample.Theorems.ScatteredMetricGDelta
import TopologyByExample.Theorems.ScatteredObstructions
import TopologyByExample.Theorems.ScatteredZeroDimensional
import TopologyByExample.Theorems.ScottKOneSpace
import TopologyByExample.Theorems.SecondScottSobriety
import TopologyByExample.Theorems.SeparableCompression
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteNormal
import TopologyByExample.Theorems.SigmaRelativelyCompact
import TopologyByExample.Theorems.SizeThreeGapResolutions
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.StronglyConnectedHomology
import TopologyByExample.Theorems.T0BiconnectedNoDispersionObstructions
import TopologyByExample.Theorems.TargetSpaceClosures
import TopologyByExample.Theorems.TelgarskyMenger
import TopologyByExample.Theorems.TorsionOrbits
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.ZeroDimAndScatteredChar

/-!
# Shared study theory proof shard 05 (clauses 1730..2075)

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
namespace TopologyByExample.Generated.StudyTheory.Shard05
universe u
open Set Filter Topology Cardinal
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1730 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.StronglyConnectedSpace X)) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    3 ≤ Cardinal.mk X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T210 _ _ hn h1 h2)
private theorem clause1730 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.StronglyConnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (3 ≤ Cardinal.mk X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule1730 X t h0 h1)) Or.inl))
private theorem satisfies1730 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, true), (⟨293, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1730 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1731 (X : Type u) [TopologicalSpace X] (h1 : ¬(Subsingleton X)) :
    Nontrivial X :=
    not_subsingleton_iff_nontrivial.1 ‹¬ Subsingleton X›
private theorem clause1731 (X : Type u) [t : TopologicalSpace X] : (Subsingleton X) ∨ (Nontrivial X) :=
  (Classical.em (Subsingleton X)).elim Or.inl (fun h0 ↦ Or.inr (@rule1731 X t h0))
private theorem satisfies1731 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, true), (⟨185, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1731 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1732 (X : Type u) [TopologicalSpace X] (h1 : ¬(T1Space X)) [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_not_t1_biconnected_not_dispersion h1 h3
private theorem clause1732 (X : Type u) [t : TopologicalSpace X] : (T1Space X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.HasDispersionPoint X) ∨ (CompletelyNormalSpace X) :=
  (Classical.em (T1Space X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h2 ↦ Or.inr (@rule1732 X t h0 h1 h2)))) Or.inl))
private theorem satisfies1732 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1732 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1733 (X : Type u) [TopologicalSpace X] (h1 : ¬(T1Space X)) [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) :
    Finite X :=
    TopologyByExample.finite_of_not_t1_biconnected_not_dispersion h1 h3
private theorem clause1733 (X : Type u) [t : TopologicalSpace X] : (T1Space X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.HasDispersionPoint X) ∨ (Finite X) :=
  (Classical.em (T1Space X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h2 ↦ Or.inr (@rule1733 X t h0 h1 h2)))) Or.inl))
private theorem satisfies1733 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1733 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1734 (X : Type u) [TopologicalSpace X] (h1 : ¬(T1Space X)) [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) [LocallyConnectedSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_not_t1_biconnected_not_dispersion_locallyConnected h1 h3
private theorem clause1734 (X : Type u) [t : TopologicalSpace X] : (T1Space X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.HasDispersionPoint X) ∨ ¬(LocallyConnectedSpace X) ∨ (CompletelyNormalSpace X) :=
  (Classical.em (T1Space X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h2 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h3 ↦ Or.inr (@rule1734 X t h0 h1 h2 h3)) Or.inl)))) Or.inl))
private theorem satisfies1734 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1734 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1735 (X : Type u) [TopologicalSpace X] (h1 : ¬(T1Space X)) [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) [LocallyConnectedSpace X] :
    Finite X :=
    TopologyByExample.finite_of_not_t1_biconnected_not_dispersion_locallyConnected h1 h3
private theorem clause1735 (X : Type u) [t : TopologicalSpace X] : (T1Space X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.HasDispersionPoint X) ∨ ¬(LocallyConnectedSpace X) ∨ (Finite X) :=
  (Classical.em (T1Space X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h2 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h3 ↦ Or.inr (@rule1735 X t h0 h1 h2 h3)) Or.inl)))) Or.inl))
private theorem satisfies1735 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1735 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1736 (X : Type u) [TopologicalSpace X] (h1 : ¬(T1Space X)) [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) [TopologyByExample.PathPreconnectedSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_not_t1_biconnected_not_dispersion_pathConnected h1 h3
private theorem clause1736 (X : Type u) [t : TopologicalSpace X] : (T1Space X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.PathPreconnectedSpace X) ∨ (CompletelyNormalSpace X) :=
  (Classical.em (T1Space X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h3 ↦ Or.inr (@rule1736 X t h0 h1 h2 h3)) Or.inl)))) Or.inl))
private theorem satisfies1736 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1736 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1737 (X : Type u) [TopologicalSpace X] (h1 : ¬(T1Space X)) [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) [TopologyByExample.PathPreconnectedSpace X] :
    Finite X :=
    TopologyByExample.finite_of_not_t1_biconnected_not_dispersion_pathConnected h1 h3
private theorem clause1737 (X : Type u) [t : TopologicalSpace X] : (T1Space X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.PathPreconnectedSpace X) ∨ (Finite X) :=
  (Classical.em (T1Space X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h3 ↦ Or.inr (@rule1737 X t h0 h1 h2 h3)) Or.inl)))) Or.inl))
private theorem satisfies1737 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1737 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1738 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.HasCountableDispersionSet X] [T2Space X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.PolishSpaces.punctiform_of_cdh_countableDispersionSet
private theorem clause1738 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ ¬(TopologyByExample.HasCountableDispersionSet X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ (TopologyByExample.PunctiformSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasCountableDispersionSet X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h4 ↦ Or.inr (@rule1738 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1738 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause1738 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1739 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_omegaBounded h1
private theorem clause1739 (X : Type u) [t : TopologicalSpace X] : ¬(∀ s : Set X, s.Countable → IsCompact (closure s)) ∨ (CountablyCompactSpace X) :=
  (Classical.em (∀ s : Set X, s.Countable → IsCompact (closure s))).elim (fun h0 ↦ Or.inr (@rule1739 X t h0)) Or.inl
private theorem satisfies1739 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨189, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1739 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1740 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Countable → IsCompact (closure s)) [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T337 _ _ hn h1 inferInstance)
private theorem clause1740 (X : Type u) [t : TopologicalSpace X] : ¬(∀ s : Set X, s.Countable → IsCompact (closure s)) ∨ ¬(TopologyByExample.SigmaLocallyFiniteBase X) ∨ (TopologyByExample.CoverGames.CountableSubcover .compact X) :=
  (Classical.em (∀ s : Set X, s.Countable → IsCompact (closure s))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteBase X)).elim (fun h1 ↦ Or.inr (@rule1740 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1740 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨189, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1740 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1741 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.CountableSubcover .omega X) :
    LindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k2_2 _ _ h1 hn)
private theorem clause1741 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.CountableSubcover .omega X) ∨ (LindelofSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.CountableSubcover .omega X)).elim (fun h0 ↦ Or.inr (@rule1741 X t h0)) Or.inl
private theorem satisfies1741 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨190, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1741 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1742 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X :=
    TopologyByExample.TargetSpaceClosures.menger_of_omegaMenger h1
private theorem clause1742 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence X) ∨ (TopologyByExample.CoverGames.Wins .point .fin .sequence X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .omega .fin .sequence X)).elim (fun h0 ↦ Or.inr (@rule1742 X t h0)) Or.inl
private theorem satisfies1742 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨191, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1742 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1743 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    TopologyByExample.CoverGames.Wins.countable h1
private theorem clause1743 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence X) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .omega .fin .sequence X)).elim (fun h0 ↦ Or.inr (@rule1743 X t h0)) Or.inl
private theorem satisfies1743 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨191, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1743 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1744 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.finite h1
private theorem clause1744 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h0 ↦ Or.inr (@rule1744 X t h0)) Or.inl
private theorem satisfies1744 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨192, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1744 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1745 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CoverGames.Wins .point .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_4 _ _ h1 hn)
private theorem clause1745 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.CoverGames.Wins .point .one .sequence X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h0 ↦ Or.inr (@rule1745 X t h0)) Or.inl
private theorem satisfies1745 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨192, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1745 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1746 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.FullyT4Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T399 _ _ hn h1 inferInstance)
private theorem clause1746 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ ¬(TopologyByExample.OrdinalTopologySpace X) ∨ (TopologyByExample.FullyT4Space X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.OrdinalTopologySpace X)).elim (fun h1 ↦ Or.inr (@rule1746 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1746 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨192, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1746 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1747 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T235 _ _ h1 inferInstance hn)
private theorem clause1747 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ ¬(TopologyByExample.OrdinalTopologySpace X) ∨ (TopologyByExample.VanDouwenDSpace (X)) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.OrdinalTopologySpace X)).elim (fun h1 ↦ Or.inr (@rule1747 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1747 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨192, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1747 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1748 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) [TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T161 _ _ h1 inferInstance hn)
private theorem clause1748 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ ¬(TopologyByExample.RationallyAcyclicSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RationallyAcyclicSpace X)).elim (fun h1 ↦ Or.inr (@rule1748 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1748 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨192, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1748 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1749 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) [TopologyByExample.SeparableCompression X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T635 _ _ h1 inferInstance hn)
private theorem clause1749 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ ¬(TopologyByExample.SeparableCompression X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SeparableCompression X)).elim (fun h1 ↦ Or.inr (@rule1749 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1749 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨192, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1749 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1750 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) [TopologyByExample.RadialMore.SigmaConnected X] :
    TopologyByExample.StronglyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T225 _ _ h1 inferInstance hn)
private theorem clause1750 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ ¬(TopologyByExample.RadialMore.SigmaConnected X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RadialMore.SigmaConnected X)).elim (fun h1 ↦ Or.inr (@rule1750 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1750 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨192, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1750 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1751 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.ScottTopologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T608 _ _ h1 hn h2)
private theorem clause1751 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ ¬(TopologyByExample.LocalModels.Manifold false X) ∨ (TopologyByExample.ScottTopologySpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold false X)).elim (fun h1 ↦ Or.inr (@rule1751 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1751 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨192, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1751 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1752 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.CSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T629 _ _ hn h1 h2)
private theorem clause1752 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (TopologyByExample.CSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule1752 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1752 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨192, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1752 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1753 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_openComponents h1
private theorem clause1753 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) ∨ (TopologyByExample.ConnectedQuasicomponents X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenComponents (X))).elim (fun h0 ↦ Or.inr (@rule1753 X t h0)) Or.inl
private theorem satisfies1753 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨193, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1753 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1754 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T402 _ _ hn h1 h2)
private theorem clause1754 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) ∨ ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∨ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1754 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1754 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨193, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1754 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1755 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TopologyByExample.CozeroComplementedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T061 _ _ hn h1 h2)
private theorem clause1755 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) ∨ ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∨ (TopologyByExample.CozeroComplementedSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1755 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1755 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨193, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1755 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1756 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TopologyByExample.HereditarilyRealcompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T268 _ _ hn h1 h2)
private theorem clause1756 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) ∨ ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∨ (TopologyByExample.HereditarilyRealcompactSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1756 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1756 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨193, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1756 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1757 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T293 _ _ hn h1 h2)
private theorem clause1757 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) ∨ ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1757 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1757 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨193, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1757 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1758 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TopologyByExample.TorontoSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T082 _ _ h1 h2 hn)
private theorem clause1758 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) ∨ ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∨ (TopologyByExample.TorontoSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1758 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1758 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨193, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1758 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1759 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T369 _ _ h1 h2 hn)
private theorem clause1759 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) ∨ ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∨ (TopologyByExample.TorsionHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1759 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1759 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨193, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1759 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1760 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_2 _ _ h1 inferInstance hn)
private theorem clause1760 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) ∨ ¬(TotallyDisconnectedSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1760 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1760 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨193, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1760 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1761 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) [TotallySeparatedSpace X] :
    LocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T869 _ _ hn h1 inferInstance)
private theorem clause1761 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1761 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1761 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨193, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1761 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1762 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) [TotallySeparatedSpace X] :
    ¬(TopologyByExample.DowkerSpace (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T870 _ _ hn h1 inferInstance)
private theorem clause1762 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ ¬(TopologyByExample.DowkerSpace (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1762 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1762 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨193, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1762 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1763 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) [TopologyByExample.UltrametrizableSpace X] :
    LocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T607 _ _ hn h1 inferInstance)
private theorem clause1763 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) ∨ ¬(TopologyByExample.UltrametrizableSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltrametrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1763 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1763 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨193, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1763 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1764 (X : Type u) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [TopologyByExample.CompactOpenHomeoGroup X] :
    R0Space X :=
    TopologyByExample.r0Space_of_openOrbits_abelian_compactOpenHomeoGroup
private theorem clause1764 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.OpenOrbitsSpace X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ ¬(TopologyByExample.CompactOpenHomeoGroup X) ∨ (R0Space X) :=
  (Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CompactOpenHomeoGroup X)).elim (fun h2 ↦ Or.inr (@rule1764 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1764 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨194, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1764 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1765 (X : Type u) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [CompactSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.openOrbits_compact_finitelyManyOrbits
private theorem clause1765 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.OpenOrbitsSpace X) ∨ ¬(CompactSpace X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  (Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1765 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1765 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨194, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1765 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1766 (X : Type u) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [PreconnectedSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.HomeoGroups.openOrbits_connected_homogeneous
private theorem clause1766 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.OpenOrbitsSpace X) ∨ ¬(PreconnectedSpace X) ∨ (TopologyByExample.HomogeneousSpace X) :=
  (Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1766 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1766 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨194, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1766 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1767 (X : Type u) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.RigidSpace X] :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.openOrbits_rigid_subsingleton
private theorem clause1767 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.OpenOrbitsSpace X) ∨ ¬(TopologyByExample.RigidSpace X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RigidSpace X)).elim (fun h1 ↦ Or.inr (@rule1767 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1767 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨194, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1767 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1768 (X : Type u) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    R0Space X :=
    TopologyByExample.r0Space_of_openOrbits_torsion
private theorem clause1768 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.OpenOrbitsSpace X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∨ (R0Space X) :=
  (Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionHomeomorphismGroup X)).elim (fun h1 ↦ Or.inr (@rule1768 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1768 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨194, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1768 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1769 (X : Type u) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T694 _ _ hn inferInstance h2)
private theorem clause1769 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.OpenOrbitsSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  (Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule1769 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1769 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨194, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1769 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1770 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.openOrbits_zeroDimensional_slh
private theorem clause1770 (X : Type u) [t : TopologicalSpace X] : ¬(ZeroDimensionalSpace X) ∨ ¬(TopologyByExample.OpenOrbitsSpace X) ∨ (TopologyByExample.StronglyLocallyHomogeneousSpace X) :=
  (Classical.em (ZeroDimensionalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h1 ↦ Or.inr (@rule1770 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1770 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨303, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1770 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1771 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [PreconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_3 _ _ h1 inferInstance hn)
private theorem clause1771 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(PreconnectedSpace X) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1771 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1771 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1771 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1772 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.LocalHomotopy.components_of_paths h1
private theorem clause1772 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ (TopologyByExample.LocalHomotopy.OpenComponents (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr (@rule1772 X t h0)) Or.inl
private theorem satisfies1772 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1772 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1773 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.PunctiformSpace X] :
    RegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T875 _ _ h1 inferInstance hn)
private theorem clause1773 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TopologyByExample.PunctiformSpace X) ∨ (RegularSpace X ∧ T2Space X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h1 ↦ Or.inr (@rule1773 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1773 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1773 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1774 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T359 _ _ hn h1 inferInstance)
private theorem clause1774 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.CollectionwiseHausdorffSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule1774 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1774 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1774 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1775 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T542 _ _ hn h1 inferInstance)
private theorem clause1775 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule1775 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1775 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1775 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1776 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T351 _ _ hn h1 inferInstance)
private theorem clause1776 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.CozeroComplementedSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule1776 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1776 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1776 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1777 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T809 _ _ hn h1 inferInstance)
private theorem clause1777 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.Develop.Developable X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule1777 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1777 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1777 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1778 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T839 _ _ hn h1 inferInstance)
private theorem clause1778 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.CompactTests.KOneHausdorff X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule1778 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1778 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1778 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1779 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.MetaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T375 _ _ hn h1 inferInstance)
private theorem clause1779 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.MetaLindelofSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule1779 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1779 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1779 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1780 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.DowkerSpace (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T352 _ _ hn h1 inferInstance)
private theorem clause1780 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.DowkerSpace (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule1780 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1780 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1780 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1781 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T428 _ _ hn h1 inferInstance)
private theorem clause1781 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.OpenOrbitsSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule1781 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1781 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1781 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1782 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T555 _ _ h1 inferInstance hn)
private theorem clause1782 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.StronglyChoquetSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule1782 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1782 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1782 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1783 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.SubmetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T373 _ _ h1 inferInstance hn)
private theorem clause1783 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.SubmetacompactSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule1783 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1783 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1783 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1784 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.TorontoSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T537 _ _ h1 inferInstance hn)
private theorem clause1784 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.TorontoSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule1784 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1784 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1784 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1785 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T460 _ _ h1 inferInstance hn)
private theorem clause1785 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (WeaklyLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule1785 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1785 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1785 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1786 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TopologyByExample.CozeroComplementedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T731 _ _ hn h1 h2)
private theorem clause1786 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∨ (TopologyByExample.CozeroComplementedSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1786 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1786 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1786 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1787 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.Alpha.Space .three X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T776 _ _ hn h1 inferInstance)
private theorem clause1787 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.Alpha.Space .three X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1787 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1787 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1787 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1788 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.Alpha.Space .three X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T189 _ _ hn h1 inferInstance)
private theorem clause1788 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.Alpha.Space .three X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1788 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1788 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1788 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1789 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T193 _ _ hn h1 inferInstance)
private theorem clause1789 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.CollectionwiseHausdorffSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1789 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1789 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1789 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1790 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T215 _ _ hn h1 inferInstance)
private theorem clause1790 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1790 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1790 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1790 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1791 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T566 _ _ hn h1 inferInstance)
private theorem clause1791 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1791 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1791 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1791 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1792 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T184 _ _ hn h1 inferInstance)
private theorem clause1792 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.CozeroComplementedSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1792 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1792 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1792 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1793 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T557 _ _ hn h1 inferInstance)
private theorem clause1793 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.FiniteDimensionalSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1793 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1793 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1793 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1794 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T221 _ _ hn h1 inferInstance)
private theorem clause1794 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1794 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1794 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1794 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1795 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    ¬(TopologyByExample.AlmostDiscreteSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T703 _ _ hn h1 inferInstance)
private theorem clause1795 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ ¬(TopologyByExample.AlmostDiscreteSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1795 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1795 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1795 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1796 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    ¬(TopologyByExample.DowkerSpace (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T185 _ _ hn h1 inferInstance)
private theorem clause1796 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ ¬(TopologyByExample.DowkerSpace (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1796 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1796 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1796 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1797 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T265 _ _ hn h1 inferInstance)
private theorem clause1797 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.OpenOrbitsSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1797 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1797 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1797 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1798 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.RadialMore.Pseudo X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T541 _ _ h1 hn inferInstance)
private theorem clause1798 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.RadialMore.Pseudo X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1798 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1798 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1798 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1799 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    RegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T330 _ _ h1 hn inferInstance)
private theorem clause1799 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (RegularSpace X ∧ T2Space X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1799 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1799 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1799 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1800 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.ScottTopologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T780 _ _ h1 hn inferInstance)
private theorem clause1800 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.ScottTopologySpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1800 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1800 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1800 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1801 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T231 _ _ h1 hn inferInstance)
private theorem clause1801 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.StronglyChoquetSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1801 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1801 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1801 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1802 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.TorontoSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T377 _ _ h1 hn inferInstance)
private theorem clause1802 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.TorontoSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1802 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1802 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1802 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1803 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T679 _ _ h1 inferInstance hn)
private theorem clause1803 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.VanDouwenDSpace (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1803 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1803 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1803 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1804 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.UltrametrizableSpace X] :
    TopologyByExample.ScottTopologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T141 _ _ h1 hn inferInstance)
private theorem clause1804 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∨ ¬(TopologyByExample.UltrametrizableSpace X) ∨ (TopologyByExample.ScottTopologySpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.OpenPathComponents (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltrametrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1804 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1804 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨195, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1804 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1805 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_preirreducibleSpace
private theorem clause1805 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr (@rule1805 X t h0)) Or.inl
private theorem satisfies1805 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1805 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1806 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.orderable_of_ordinal
private theorem clause1806 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.OrdinalTopologySpace X) ∨ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :=
  (Classical.em (TopologyByExample.OrdinalTopologySpace X)).elim (fun h0 ↦ Or.inr (@rule1806 X t h0)) Or.inl
private theorem satisfies1806 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨196, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1806 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1807 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.scattered_of_ordinal
private theorem clause1807 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.OrdinalTopologySpace X) ∨ (TopologyByExample.ScatteredSpace X) :=
  (Classical.em (TopologyByExample.OrdinalTopologySpace X)).elim (fun h0 ↦ Or.inr (@rule1807 X t h0)) Or.inl
private theorem satisfies1807 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨196, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1807 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1808 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [PreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.PSpace.stronglyConnectedSpace
private theorem clause1808 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PSpace X) ∨ ¬(PreconnectedSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (TopologyByExample.PSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1808 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1808 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨197, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1808 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1809 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [Countable X] [T1Space X] :
    DiscreteTopology X :=
    TopologyByExample.PSpace.discreteTopology_of_countable
private theorem clause1809 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PSpace X) ∨ ¬(Countable X) ∨ ¬(T1Space X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.PSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Countable X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr (@rule1809 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1809 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨197, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1809 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1810 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] [CountablyCompactSpace X] :
    Finite X :=
    TopologyByExample.PSpace.finite_of_countablyCompactSpace
private theorem clause1810 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PSpace X) ∨ ¬(T1Space X) ∨ ¬(CountablyCompactSpace X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.PSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (CountablyCompactSpace X)).elim (fun h2 ↦ Or.inr (@rule1810 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1810 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1810 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1811 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [FirstCountableTopology X] [T1Space X] :
    DiscreteTopology X :=
    TopologyByExample.PSpace.discreteTopology
private theorem clause1811 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PSpace X) ∨ ¬(FirstCountableTopology X) ∨ ¬(T1Space X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.PSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr (@rule1811 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1811 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨197, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1811 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1812 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    TotallySeparatedSpace X :=
    TopologyByExample.PSpace.totallySeparatedSpace
private theorem clause1812 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PSpace X) ∨ ¬(TopologyByExample.FunctionallyHausdorffSpace X) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (TopologyByExample.PSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FunctionallyHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule1812 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1812 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨197, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1812 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1813 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] (h2 : ∀ x : X, IsGδ ({x} : Set X)) :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_pSpace_of_gdeltaPoints h2
private theorem clause1813 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PSpace X) ∨ ¬(∀ x : X, IsGδ ({x} : Set X)) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.PSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ x : X, IsGδ ({x} : Set X))).elim (fun h1 ↦ Or.inr (@rule1813 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1813 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨197, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1813 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1814 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.pSpace_basicallyDisconnected
private theorem clause1814 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PSpace X) ∨ (TopologyByExample.BasicallyDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.PSpace X)).elim (fun h0 ↦ Or.inr (@rule1814 X t h0)) Or.inl
private theorem satisfies1814 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨197, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1814 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1815 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T2Space X] [LindelofSpace X] :
    NormalSpace X :=
    TopologyByExample.PSpace.normalSpace_of_lindelofSpace
private theorem clause1815 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PSpace X) ∨ ¬(T2Space X) ∨ ¬(LindelofSpace X) ∨ (NormalSpace X) :=
  (Classical.em (TopologyByExample.PSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h2 ↦ Or.inr (@rule1815 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1815 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨197, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1815 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1816 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T2Space X] [LindelofSpace X] :
    RegularSpace X :=
    TopologyByExample.PSpace.regularSpace_of_lindelofSpace
private theorem clause1816 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PSpace X) ∨ ¬(T2Space X) ∨ ¬(LindelofSpace X) ∨ (RegularSpace X) :=
  (Classical.em (TopologyByExample.PSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h2 ↦ Or.inr (@rule1816 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1816 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨197, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1816 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1817 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [RegularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PSpace.zeroDimensionalSpace
private theorem clause1817 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PSpace X) ∨ ¬(RegularSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.PSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr (@rule1817 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1817 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨197, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1817 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1818 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.PSpace.sequentiallyDiscreteSpace
private theorem clause1818 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PSpace X) ∨ ¬(T1Space X) ∨ (TopologyByExample.SequentiallyDiscreteSpace X) :=
  (Classical.em (TopologyByExample.PSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule1818 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1818 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1818 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1819 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.anticompactSpace_of_pSpace_of_t1Space
private theorem clause1819 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PSpace X) ∨ ¬(T1Space X) ∨ (TopologyByExample.AnticompactSpace X) :=
  (Classical.em (TopologyByExample.PSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule1819 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1819 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1819 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1820 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.CompactTests.KTwoHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T133 _ _ hn inferInstance inferInstance)
private theorem clause1820 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PSpace X) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.CompactTests.KTwoHausdorff X) :=
  (Classical.em (TopologyByExample.PSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1820 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1820 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨197, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1820 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1821 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] [WeaklyLocallyCompactSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PSpace.discreteTopology_of_weaklyLocallyCompactSpace
private theorem clause1821 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PSpace X) ∨ ¬(T1Space X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.PSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h2 ↦ Or.inr (@rule1821 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1821 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1821 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1822 (X : Type u) [TopologicalSpace X] [TopologyByExample.ParaLindelofSpace X] :
    TopologyByExample.MetaLindelofSpace X :=
    TopologyByExample.meta_of_para
private theorem clause1822 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ParaLindelofSpace X) ∨ (TopologyByExample.MetaLindelofSpace X) :=
  (Classical.em (TopologyByExample.ParaLindelofSpace X)).elim (fun h0 ↦ Or.inr (@rule1822 X t h0)) Or.inl
private theorem satisfies1822 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨198, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1822 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1823 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_paracompactSpace_of_ccc h2
private theorem clause1823 (X : Type u) [t : TopologicalSpace X] : ¬(ParacompactSpace X) ∨ ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (LindelofSpace X) :=
  (Classical.em (ParacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h1 ↦ Or.inr (@rule1823 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1823 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨199, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1823 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1824 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_paracompactSpace_of_countablyCompactSpace
private theorem clause1824 (X : Type u) [t : TopologicalSpace X] : ¬(ParacompactSpace X) ∨ ¬(CountablyCompactSpace X) ∨ (CompactSpace X) :=
  (Classical.em (ParacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CountablyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1824 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1824 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨199, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1824 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1825 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [PreirreducibleSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_paracompact_hyperconnected
private theorem clause1825 (X : Type u) [t : TopologicalSpace X] : ¬(ParacompactSpace X) ∨ ¬(PreirreducibleSpace X) ∨ (CompactSpace X) :=
  (Classical.em (ParacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr (@rule1825 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1825 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨199, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1825 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1826 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance
private theorem clause1826 (X : Type u) [t : TopologicalSpace X] : ¬(ParacompactSpace X) ∨ (TopologyByExample.CountablyParacompactSpace X) :=
  (Classical.em (ParacompactSpace X)).elim (fun h0 ↦ Or.inr (@rule1826 X t h0)) Or.inl
private theorem satisfies1826 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨199, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1826 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1827 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
    inferInstance
private theorem clause1827 (X : Type u) [t : TopologicalSpace X] : ¬(ParacompactSpace X) ∨ (TopologyByExample.MetacompactSpace X) :=
  (Classical.em (ParacompactSpace X)).elim (fun h0 ↦ Or.inr (@rule1827 X t h0)) Or.inl
private theorem satisfies1827 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨199, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1827 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1828 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    TopologyByExample.para_of_paracompact
private theorem clause1828 (X : Type u) [t : TopologicalSpace X] : ¬(ParacompactSpace X) ∨ (TopologyByExample.ParaLindelofSpace X) :=
  (Classical.em (ParacompactSpace X)).elim (fun h0 ↦ Or.inr (@rule1828 X t h0)) Or.inl
private theorem satisfies1828 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨199, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1828 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1829 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.hereditarilyParacompact_of_paracompact_perfectlyNormal
private theorem clause1829 (X : Type u) [t : TopologicalSpace X] : ¬(ParacompactSpace X) ∨ ¬(PerfectlyNormalSpace X) ∨ (TopologyByExample.HereditarilyParacompactSpace X) :=
  (Classical.em (ParacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PerfectlyNormalSpace X)).elim (fun h1 ↦ Or.inr (@rule1829 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1829 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨199, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1829 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1830 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [RegularSpace X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_regularSpace
private theorem clause1830 (X : Type u) [t : TopologicalSpace X] : ¬(ParacompactSpace X) ∨ ¬(RegularSpace X) ∨ (NormalSpace X) :=
  (Classical.em (ParacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr (@rule1830 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1830 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨199, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1830 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1831 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.HasDispersionPoint X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_paracompactSpace_of_scatteredSpace_of_hasDispersionPoint
private theorem clause1831 (X : Type u) [t : TopologicalSpace X] : ¬(ParacompactSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(TopologyByExample.HasDispersionPoint X) ∨ (CompactSpace X) :=
  (Classical.em (ParacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h2 ↦ Or.inr (@rule1831 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1831 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨199, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1831 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1832 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.SatC.dieudonneComplete_of_paracompact_t2
private theorem clause1832 (X : Type u) [t : TopologicalSpace X] : ¬(ParacompactSpace X) ∨ ¬(T2Space X) ∨ (TopologyByExample.DieudonneCompleteSpace X) :=
  (Classical.em (ParacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule1832 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1832 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1832 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1833 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
private theorem clause1833 (X : Type u) [t : TopologicalSpace X] : ¬(ParacompactSpace X) ∨ ¬(T2Space X) ∨ (NormalSpace X) :=
  (Classical.em (ParacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule1833 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1833 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1833 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1834 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace
private theorem clause1834 (X : Type u) [t : TopologicalSpace X] : ¬(ParacompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (ParacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h2 ↦ Or.inr (@rule1834 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1834 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1834 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1835 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [WeaklyLocallyCompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.strong_of_paracompact
private theorem clause1835 (X : Type u) [t : TopologicalSpace X] : ¬(ParacompactSpace X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (TopologyByExample.StronglyParacompactSpace X) :=
  (Classical.em (ParacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1835 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1835 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨199, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1835 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1836 (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.PartitionTopologySpace.alexandrov
private theorem clause1836 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PartitionTopologySpace X) ∨ (AlexandrovDiscrete X) :=
  (Classical.em (TopologyByExample.PartitionTopologySpace X)).elim (fun h0 ↦ Or.inr (@rule1836 X t h0)) Or.inl
private theorem satisfies1836 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨200, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1836 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1837 (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.PartitionTopologySpace.pseudoMetrizable
private theorem clause1837 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PartitionTopologySpace X) ∨ (TopologicalSpace.PseudoMetrizableSpace X) :=
  (Classical.em (TopologyByExample.PartitionTopologySpace X)).elim (fun h0 ↦ Or.inr (@rule1837 X t h0)) Or.inl
private theorem satisfies1837 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨200, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1837 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1838 (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] [TopologyByExample.RigidSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T835 _ _ hn inferInstance inferInstance)
private theorem clause1838 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PartitionTopologySpace X) ∨ ¬(TopologyByExample.RigidSpace X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :=
  (Classical.em (TopologyByExample.PartitionTopologySpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RigidSpace X)).elim (fun h1 ↦ Or.inr (@rule1838 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1838 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨200, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1838 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1839 (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.BihomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T506 _ _ hn inferInstance h2)
private theorem clause1839 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PartitionTopologySpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.BihomogeneousSpace X) :=
  (Classical.em (TopologyByExample.PartitionTopologySpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule1839 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1839 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨200, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1839 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1840 (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    Finite (TopologicalSpace.Opens X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T230 _ _ hn inferInstance h2)
private theorem clause1840 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PartitionTopologySpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (Finite (TopologicalSpace.Opens X)) :=
  (Classical.em (TopologyByExample.PartitionTopologySpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule1840 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1840 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨200, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1840 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1841 (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.WeaklyLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T803 _ _ inferInstance h2 hn)
private theorem clause1841 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PartitionTopologySpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.WeaklyLindelofSpace X) :=
  (Classical.em (TopologyByExample.PartitionTopologySpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule1841 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1841 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨200, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1841 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1842 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] [TopologyByExample.TorsionFreeFundamentalGroupSpace X] [Nonempty X] :
    SimplyConnectedSpace X :=
    TopologyByExample.CWComplexes.pathPreconnected_nonempty_finite_torsionFree_simplyConnected
private theorem clause1842 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PathPreconnectedSpace X) ∨ ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∨ ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X) ∨ (SimplyConnectedSpace X) ∨ ¬(Nonempty X) :=
  (Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FiniteFundamentalGroupSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionFreeFundamentalGroupSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (SimplyConnectedSpace X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h4 ↦ False.elim (h3 (@rule1842 X t h0 h1 h2 h4))) id)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1842 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨201, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause1842 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1843 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.AdmitsHSpaceStructure X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup
private theorem clause1843 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PathPreconnectedSpace X) ∨ ¬(TopologyByExample.AdmitsHSpaceStructure X) ∨ (TopologyByExample.AbelianFundamentalGroupSpace X) :=
  (Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsHSpaceStructure X)).elim (fun h1 ↦ Or.inr (@rule1843 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1843 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨201, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1843 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1844 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance
private theorem clause1844 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PathPreconnectedSpace X) ∨ (PreconnectedSpace X) :=
  (Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule1844 X t h0)) Or.inl
private theorem satisfies1844 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨201, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1844 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1845 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.LocalHomotopy.paths_of_connected
private theorem clause1845 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PathPreconnectedSpace X) ∨ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :=
  (Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule1845 X t h0)) Or.inl
private theorem satisfies1845 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨201, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1845 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1846 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.RadialMore.SigmaConnected X :=
    TopologyByExample.RadialMore.path
private theorem clause1846 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PathPreconnectedSpace X) ∨ (TopologyByExample.RadialMore.SigmaConnected X) :=
  (Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule1846 X t h0)) Or.inl
private theorem satisfies1846 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨201, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1846 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1847 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.firstCountableTopology_of_pathPreconnected_orderTopology
private theorem clause1847 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PathPreconnectedSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (FirstCountableTopology X) :=
  (Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr (@rule1847 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1847 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨201, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1847 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1848 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_scatteredSpace
private theorem clause1848 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PathPreconnectedSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule1848 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1848 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨201, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1848 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1849 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.HasDispersionPoint X] (h3 : ¬(PreirreducibleSpace X)) :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnectedSpace_of_path_dispersion_not_preirreducible h3
private theorem clause1849 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PathPreconnectedSpace X) ∨ ¬(TopologyByExample.HasDispersionPoint X) ∨ (PreirreducibleSpace X) ∨ (TopologyByExample.UltraconnectedSpace X) :=
  (Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h1 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim Or.inl (fun h2 ↦ Or.inr (@rule1849 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies1849 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨201, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true), (⟨282, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1849 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1850 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.HasDispersionPoint X] (h3 : ¬(LocallyPathConnectedSpace X)) :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnectedSpace_of_path_dispersion_not_locallyPathConnected h3
private theorem clause1850 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PathPreconnectedSpace X) ∨ ¬(TopologyByExample.HasDispersionPoint X) ∨ (LocallyPathConnectedSpace X) ∨ (TopologyByExample.UltraconnectedSpace X) :=
  (Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h1 ↦ Or.inr ((Classical.em (LocallyPathConnectedSpace X)).elim Or.inl (fun h2 ↦ Or.inr (@rule1850 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies1850 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨201, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true), (⟨282, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1850 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1851 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
private theorem clause1851 (X : Type u) [t : TopologicalSpace X] : ¬(PerfectlyNormalSpace X) ∨ (CompletelyNormalSpace X) :=
  (Classical.em (PerfectlyNormalSpace X)).elim (fun h0 ↦ Or.inr (@rule1851 X t h0)) Or.inl
private theorem satisfies1851 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨203, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1851 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1852 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace
private theorem clause1852 (X : Type u) [t : TopologicalSpace X] : ¬(PerfectlyNormalSpace X) ∨ (TopologyByExample.CountablyParacompactSpace X) :=
  (Classical.em (PerfectlyNormalSpace X)).elim (fun h0 ↦ Or.inr (@rule1852 X t h0)) Or.inl
private theorem satisfies1852 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨203, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1852 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1853 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.perfectlyNormal_cozeroComplemented
private theorem clause1853 (X : Type u) [t : TopologicalSpace X] : ¬(PerfectlyNormalSpace X) ∨ (TopologyByExample.CozeroComplementedSpace X) :=
  (Classical.em (PerfectlyNormalSpace X)).elim (fun h0 ↦ Or.inr (@rule1853 X t h0)) Or.inl
private theorem satisfies1853 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨203, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1853 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1854 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.GDeltaSpace.of_perfectlyNormal
private theorem clause1854 (X : Type u) [t : TopologicalSpace X] : ¬(PerfectlyNormalSpace X) ∨ (TopologyByExample.GDeltaSpace X) :=
  (Classical.em (PerfectlyNormalSpace X)).elim (fun h0 ↦ Or.inr (@rule1854 X t h0)) Or.inl
private theorem satisfies1854 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨203, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1854 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1855 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
private theorem clause1855 (X : Type u) [t : TopologicalSpace X] : ¬(PerfectlyNormalSpace X) ∨ (R0Space X) :=
  (Classical.em (PerfectlyNormalSpace X)).elim (fun h0 ↦ Or.inr (@rule1855 X t h0)) Or.inl
private theorem satisfies1855 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨203, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1855 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1856 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_perfectlyNormal
private theorem clause1856 (X : Type u) [t : TopologicalSpace X] : ¬(PerfectlyNormalSpace X) ∨ ¬(T1Space X) ∨ (∀ x : X, IsGδ ({x} : Set X)) :=
  (Classical.em (PerfectlyNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule1856 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1856 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨203, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1856 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1857 (X : Type u) [TopologicalSpace X] (h1 : PerfectlyNormalSpace X ∧ T1Space X) :
    PerfectlyNormalSpace X :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.toPerfectlyNormal h1
private theorem clause1857 (X : Type u) [t : TopologicalSpace X] : ¬(PerfectlyNormalSpace X ∧ T1Space X) ∨ (PerfectlyNormalSpace X) :=
  (Classical.em (PerfectlyNormalSpace X ∧ T1Space X)).elim (fun h0 ↦ Or.inr (@rule1857 X t h0)) Or.inl
private theorem satisfies1857 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨202, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1857 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1858 (X : Type u) [TopologicalSpace X] (h1 : PerfectlyNormalSpace X ∧ T1Space X) :
    T1Space X :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.toT1 h1
private theorem clause1858 (X : Type u) [t : TopologicalSpace X] : ¬(PerfectlyNormalSpace X ∧ T1Space X) ∨ (T1Space X) :=
  (Classical.em (PerfectlyNormalSpace X ∧ T1Space X)).elim (fun h0 ↦ Or.inr (@rule1858 X t h0)) Or.inl
private theorem satisfies1858 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨202, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1858 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1859 (X : Type u) [TopologicalSpace X] (h1 : PerfectlyNormalSpace X ∧ T1Space X) (h2 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T639 _ _ hn h1 h2)
private theorem clause1859 (X : Type u) [t : TopologicalSpace X] : ¬(PerfectlyNormalSpace X ∧ T1Space X) ∨ ¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (PerfectlyNormalSpace X ∧ T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1859 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1859 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨202, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1859 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1860 (X : Type u) [TopologicalSpace X] (h1 : PerfectlyNormalSpace X ∧ T1Space X) [SpectralSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T837 _ _ hn h1 inferInstance)
private theorem clause1860 (X : Type u) [t : TopologicalSpace X] : ¬(PerfectlyNormalSpace X ∧ T1Space X) ∨ ¬(SpectralSpace X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (PerfectlyNormalSpace X ∧ T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (SpectralSpace X)).elim (fun h1 ↦ Or.inr (@rule1860 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1860 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨202, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1860 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1861 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    TopologyByExample.hasCountableDispersionSet_of_polishSpace_biconnected
private theorem clause1861 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h2 ↦ Or.inr (@rule1861 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1861 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1861 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1862 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.HasCountableDispersionSet X] [LocallyConnectedSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.locallyCompact_of_polish_cdh_cds_locallyConnected
private theorem clause1862 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ ¬(TopologyByExample.HasCountableDispersionSet X) ∨ ¬(LocallyConnectedSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCountableDispersionSet X)).elim (fun h3 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h4 ↦ Or.inr (@rule1862 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1862 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause1862 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1863 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.HasCountableDispersionSet X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.PolishSpaces.punctiform_of_polish_cdh_cds_tpd
private theorem clause1863 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ ¬(TopologyByExample.HasCountableDispersionSet X) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.PunctiformSpace X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCountableDispersionSet X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h4 ↦ Or.inr (@rule1863 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1863 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause1863 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1864 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.PolishSpaces.punctiform_of_polish_cdh_tpd
private theorem clause1864 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.PunctiformSpace X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h3 ↦ Or.inr (@rule1864 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1864 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1864 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1865 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasCountableDispersionSet X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.locallyCompact_of_homogeneous_locallyConnected_cds
private theorem clause1865 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.HasCountableDispersionSet X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HasCountableDispersionSet X)).elim (fun h4 ↦ Or.inr (@rule1865 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1865 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause1865 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1866 (X : Type u) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.toCompletelyMetrizable h1
private theorem clause1866 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ (TopologicalSpace.IsCompletelyMetrizableSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1866 X t h0)) Or.inl
private theorem satisfies1866 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨204, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1866 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1867 (X : Type u) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.toSeparable h1
private theorem clause1867 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1867 X t h0)) Or.inl
private theorem satisfies1867 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨204, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1867 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1868 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [LocallyCompactSpace X] [LocallyConnectedSpace X] (h5 : ¬(CompactSpace X)) :
    ¬(TopologyByExample.FixedPointProperty X) :=
    TopologyByExample.PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact h5
private theorem clause1868 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(LocallyCompactSpace X) ∨ ¬(LocallyConnectedSpace X) ∨ (CompactSpace X) ∨ ¬(TopologyByExample.FixedPointProperty X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h4 ↦ Or.inr (@rule1868 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1868 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause1868 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1869 (X : Type u) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T500 _ _ h1 hn inferInstance)
private theorem clause1869 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1869 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1869 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨204, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1869 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1870 (X : Type u) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T340 _ _ h1 hn inferInstance)
private theorem clause1870 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1870 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1870 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨204, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1870 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1871 (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.ProximalSpace.completelyRegular
private theorem clause1871 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ProximalSpace X) ∨ (CompletelyRegularSpace X) :=
  (Classical.em (TopologyByExample.ProximalSpace X)).elim (fun h0 ↦ Or.inr (@rule1871 X t h0)) Or.inl
private theorem satisfies1871 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨205, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1871 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1872 (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.ProximalSpace.wSpace
private theorem clause1872 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ProximalSpace X) ∨ (TopologyByExample.WSpace X) :=
  (Classical.em (TopologyByExample.ProximalSpace X)).elim (fun h0 ↦ Or.inr (@rule1872 X t h0)) Or.inl
private theorem satisfies1872 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨205, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1872 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1873 (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.ProximalSpace.second_countable
private theorem clause1873 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ProximalSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ (SecondCountableTopology X) :=
  (Classical.em (TopologyByExample.ProximalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr (@rule1873 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1873 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨205, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1873 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1874 (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T391 _ _ inferInstance inferInstance hn)
private theorem clause1874 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ProximalSpace X) ∨ ¬(TopologyByExample.Develop.Symmetrizable X) ∨ (TopologyByExample.RadialMore.WellBased X) :=
  (Classical.em (TopologyByExample.ProximalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Symmetrizable X)).elim (fun h1 ↦ Or.inr (@rule1874 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1874 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨205, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1874 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1875 (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] [T0Space X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.SatA.proximal_t0_stronglyKC
private theorem clause1875 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ProximalSpace X) ∨ ¬(T0Space X) ∨ (TopologyByExample.StronglyKCSpace X) :=
  (Classical.em (TopologyByExample.ProximalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule1875 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1875 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨205, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1875 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1876 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.PseudocompactSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_pseudocompact_of_countablyParacompact
private theorem clause1876 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyRegularSpace X) ∨ ¬(TopologyByExample.PseudocompactSpace X) ∨ ¬(TopologyByExample.CountablyParacompactSpace X) ∨ (CountablyCompactSpace X) :=
  (Classical.em (CompletelyRegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PseudocompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountablyParacompactSpace X)).elim (fun h2 ↦ Or.inr (@rule1876 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1876 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨48, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1876 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1877 (X : Type u) [TopologicalSpace X] [TopologyByExample.PseudocompactSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s12_1 _ _ inferInstance inferInstance hn)
private theorem clause1877 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PseudocompactSpace X) ∨ ¬(TopologyByExample.OpenOrbitsSpace X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  (Classical.em (TopologyByExample.PseudocompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h1 ↦ Or.inr (@rule1877 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1877 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨206, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1877 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1878 (X : Type u) [TopologicalSpace X] [TopologyByExample.PseudocompactSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T727 _ _ hn inferInstance inferInstance)
private theorem clause1878 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PseudocompactSpace X) ∨ ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ (TopologyByExample.CoverGames.CountableSubcover .compact X) :=
  (Classical.em (TopologyByExample.PseudocompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1878 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1878 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨206, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1878 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1879 (X : Type u) [TopologicalSpace X] [TopologyByExample.PseudocompactSpace X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T684 _ _ hn inferInstance h2)
private theorem clause1879 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PseudocompactSpace X) ∨ ¬(TopologyByExample.LocalModels.Manifold false X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.PseudocompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold false X)).elim (fun h1 ↦ Or.inr (@rule1879 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1879 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨206, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1879 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1880 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    TopologyByExample.PointGames.pseudometrizable_group
private theorem clause1880 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ (TopologyByExample.EmbedsInWGroup X) :=
  (Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1880 X t h0)) Or.inl
private theorem satisfies1880 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨207, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1880 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1881 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f11_3 _ _ inferInstance hn)
private theorem clause1881 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ (TopologyByExample.HereditarilyParacompactSpace X) :=
  (Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1881 X t h0)) Or.inl
private theorem satisfies1881 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨207, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1881 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1882 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.of_pseudoMetrizable
private theorem clause1882 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ (TopologyByExample.LocallyPseudoMetrizableSpace X) :=
  (Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1882 X t h0)) Or.inl
private theorem satisfies1882 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨207, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1882 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1883 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace
private theorem clause1883 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ (ParacompactSpace X) :=
  (Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1883 X t h0)) Or.inl
private theorem satisfies1883 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨207, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1883 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1884 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    PerfectlyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f11_1 _ _ inferInstance hn)
private theorem clause1884 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ (PerfectlyNormalSpace X) :=
  (Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1884 X t h0)) Or.inl
private theorem satisfies1884 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨207, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1884 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1885 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.ProximalSpace X :=
    TopologyByExample.ProximalSpace.of_pseudometrizable
private theorem clause1885 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ (TopologyByExample.ProximalSpace X) :=
  (Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1885 X t h0)) Or.inl
private theorem satisfies1885 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨207, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1885 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1886 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    RegularSpace X :=
    inferInstance
private theorem clause1886 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ (RegularSpace X) :=
  (Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1886 X t h0)) Or.inl
private theorem satisfies1886 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨207, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1886 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1887 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.sigmaLocallyFiniteBase_of_pseudoMetrizableSpace
private theorem clause1887 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ (TopologyByExample.SigmaLocallyFiniteBase X) :=
  (Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1887 X t h0)) Or.inl
private theorem satisfies1887 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨207, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1887 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1888 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k11_1 _ _ inferInstance h2 hn)
private theorem clause1888 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X) ∨ (TopologyByExample.CompactTests.Hemicompact X) :=
  (Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .sequence X)).elim (fun h1 ↦ Or.inr (@rule1888 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1888 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨207, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1888 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1889 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .fin .history X) :
    BaireSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T512 _ _ hn inferInstance h2)
private theorem clause1889 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .compact .fin .history X) ∨ (BaireSpace X) :=
  (Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .history X)).elim (fun h1 ↦ Or.inr (@rule1889 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1889 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨207, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1889 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1890 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .fin .history X) :
    LocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T854 _ _ hn inferInstance h2)
private theorem clause1890 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .compact .fin .history X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .history X)).elim (fun h1 ↦ Or.inr (@rule1890 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1890 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨207, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1890 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1891 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T172 _ _ hn inferInstance h2)
private theorem clause1891 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .compact .one .history X) ∨ (TopologyByExample.LocallyRelativelyCompactSpace X) :=
  (Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .compact .one .history X)).elim (fun h1 ↦ Or.inr (@rule1891 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1891 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨207, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1891 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1892 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.CoverGames.SigmaRelative X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T327 _ _ inferInstance hn h2)
private theorem clause1892 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .compact .one .history X) ∨ (TopologyByExample.CoverGames.SigmaRelative X) :=
  (Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .compact .one .history X)).elim (fun h1 ↦ Or.inr (@rule1892 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1892 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨207, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1892 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1893 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.CoverGames.SigmaRelative X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T169 _ _ inferInstance hn h2)
private theorem clause1893 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .history X) ∨ (TopologyByExample.CoverGames.SigmaRelative X) :=
  (Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .history X)).elim (fun h1 ↦ Or.inr (@rule1893 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1893 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨207, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1893 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1894 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] [T0Space X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance
private theorem clause1894 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ ¬(T0Space X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule1894 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1894 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨207, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1894 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1895 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] [TopologyByExample.WeaklyLindelofSpace X] :
    SecondCountableTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T085 _ _ inferInstance hn inferInstance)
private theorem clause1895 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ ¬(TopologyByExample.WeaklyLindelofSpace X) ∨ (SecondCountableTopology X) :=
  (Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeaklyLindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule1895 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1895 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨207, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1895 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1896 (X : Type u) [TopologicalSpace X] [TopologyByExample.PseudonormalSpace X] [Countable X] :
    NormalSpace X :=
    TopologyByExample.PseudonormalSpace.normal
private theorem clause1896 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PseudonormalSpace X) ∨ ¬(Countable X) ∨ (NormalSpace X) :=
  (Classical.em (TopologyByExample.PseudonormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Countable X)).elim (fun h1 ↦ Or.inr (@rule1896 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1896 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨208, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1896 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1897 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Pseudo X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.RadialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r5_3 _ _ inferInstance inferInstance hn)
private theorem clause1897 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RadialMore.Pseudo X) ∨ ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ (TopologyByExample.RadialSpace X) :=
  (Classical.em (TopologyByExample.RadialMore.Pseudo X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule1897 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1897 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨209, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1897 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1898 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Pseudo X] [Countable X] :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r5_2 _ _ inferInstance inferInstance hn)
private theorem clause1898 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RadialMore.Pseudo X) ∨ ¬(Countable X) ∨ (SequentialSpace X) :=
  (Classical.em (TopologyByExample.RadialMore.Pseudo X)).elim (fun h0 ↦ Or.inr ((Classical.em (Countable X)).elim (fun h1 ↦ Or.inr (@rule1898 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1898 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨209, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1898 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1899 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Pseudo X] (h2 : ∀ x : X, IsGδ ({x} : Set X)) :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r5_1 _ _ inferInstance h2 hn)
private theorem clause1899 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RadialMore.Pseudo X) ∨ ¬(∀ x : X, IsGδ ({x} : Set X)) ∨ (SequentialSpace X) :=
  (Classical.em (TopologyByExample.RadialMore.Pseudo X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ x : X, IsGδ ({x} : Set X))).elim (fun h1 ↦ Or.inr (@rule1899 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1899 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨209, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1899 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1900 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.PolishSpaces.punctiform_totallyPathDisconnected
private theorem clause1900 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr (@rule1900 X t h0)) Or.inl
private theorem satisfies1900 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1900 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1901 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.Alpha.Space .three X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T065 _ _ hn inferInstance h2)
private theorem clause1901 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ (TopologyByExample.Alpha.Space .three X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h1 ↦ Or.inr (@rule1901 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1901 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1901 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1902 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.CoherentSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T084 _ _ hn inferInstance h2)
private theorem clause1902 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ (TopologyByExample.CoherentSpace X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h1 ↦ Or.inr (@rule1902 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1902 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1902 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1903 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T069 _ _ hn inferInstance h2)
private theorem clause1903 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ (TopologyByExample.CollectionwiseHausdorffSpace X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h1 ↦ Or.inr (@rule1903 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1903 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1903 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1904 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.CountablyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T259 _ _ hn inferInstance h2)
private theorem clause1904 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ (TopologyByExample.CountablyParacompactSpace X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h1 ↦ Or.inr (@rule1904 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1904 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1904 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1905 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.LocallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T584 _ _ hn inferInstance h2)
private theorem clause1905 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ (TopologyByExample.LocallyHausdorffSpace X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h1 ↦ Or.inr (@rule1905 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1905 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1905 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1906 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T367 _ _ hn inferInstance h2)
private theorem clause1906 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule1906 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1906 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1906 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1907 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.Alpha.Space .three X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T356 _ _ hn inferInstance h2)
private theorem clause1907 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.Alpha.Space .three X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule1907 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1907 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1907 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1908 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CoherentSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T379 _ _ hn inferInstance h2)
private theorem clause1908 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.CoherentSpace X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule1908 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1908 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1908 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1909 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CountableHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T385 _ _ hn inferInstance h2)
private theorem clause1909 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.CountableHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule1909 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1909 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1909 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1910 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(TopologyByExample.ContainsBetaNat X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T360 _ _ hn inferInstance h2)
private theorem clause1910 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(TopologyByExample.ContainsBetaNat X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule1910 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1910 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1910 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1911 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(Cardinal.mk X = Cardinal.aleph0) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T623 _ _ hn inferInstance h2)
private theorem clause1911 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(Cardinal.mk X = Cardinal.aleph0) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule1911 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1911 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1911 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1912 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    RegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T643 _ _ inferInstance hn h2)
private theorem clause1912 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (RegularSpace X ∧ T2Space X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h1 ↦ Or.inr (@rule1912 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1912 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1912 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1913 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.Alpha.Space .four X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T355 _ _ hn inferInstance h2)
private theorem clause1913 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ∨ (TopologyByExample.Alpha.Space .four X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalSimple (X))).elim (fun h1 ↦ Or.inr (@rule1913 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1913 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1913 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1914 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.CoherentSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T213 _ _ hn inferInstance h2)
private theorem clause1914 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ∨ (TopologyByExample.CoherentSpace X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalSimple (X))).elim (fun h1 ↦ Or.inr (@rule1914 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1914 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1914 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1915 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T525 _ _ hn inferInstance h2)
private theorem clause1915 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ∨ (TopologyByExample.CollectionwiseHausdorffSpace X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalSimple (X))).elim (fun h1 ↦ Or.inr (@rule1915 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1915 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1915 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1916 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.CountablyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T420 _ _ hn inferInstance h2)
private theorem clause1916 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ∨ (TopologyByExample.CountablyParacompactSpace X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalSimple (X))).elim (fun h1 ↦ Or.inr (@rule1916 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1916 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1916 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1917 (X : Type u) [TopologicalSpace X] [QuasiSober X] [PreirreducibleSpace X] [Nonempty X] :
    TopologyByExample.HasGenericPoint X :=
    TopologyByExample.HasGenericPoint.of_quasi_sober
private theorem clause1917 (X : Type u) [t : TopologicalSpace X] : ¬(QuasiSober X) ∨ ¬(PreirreducibleSpace X) ∨ (TopologyByExample.HasGenericPoint X) ∨ ¬(Nonempty X) :=
  (Classical.em (QuasiSober X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasGenericPoint X)).elim Or.inl (fun h2 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h3 ↦ False.elim (h2 (@rule1917 X t h0 h1 h3))) id)))) Or.inl)) Or.inl
private theorem satisfies1917 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨211, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) (clause1917 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1918 (X : Type u) [TopologicalSpace X] [QuasiSober X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.SatF.wellFilteredSpace_of_quasiSober
private theorem clause1918 (X : Type u) [t : TopologicalSpace X] : ¬(QuasiSober X) ∨ (TopologyByExample.WellFilteredSpace X) :=
  (Classical.em (QuasiSober X)).elim (fun h0 ↦ Or.inr (@rule1918 X t h0)) Or.inl
private theorem satisfies1918 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨211, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1918 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1919 (X : Type u) [TopologicalSpace X] [QuasiSober X] [T0Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.sober_of_quasiSober
private theorem clause1919 (X : Type u) [t : TopologicalSpace X] : ¬(QuasiSober X) ∨ ¬(T0Space X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (QuasiSober X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule1919 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1919 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨211, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1919 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1920 (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance
private theorem clause1920 (X : Type u) [t : TopologicalSpace X] : ¬(R0Space X) ∨ ¬(T0Space X) ∨ (T1Space X) :=
  (Classical.em (R0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule1920 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1920 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨212, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1920 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1921 (X : Type u) [TopologicalSpace X] [R0Space X] (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    T1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_1 _ _ inferInstance h2 hn)
private theorem clause1921 (X : Type u) [t : TopologicalSpace X] : ¬(R0Space X) ∨ ¬(TopologyByExample.VanDouwenDSpace (X)) ∨ (T1Space X) :=
  (Classical.em (R0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.VanDouwenDSpace (X))).elim (fun h1 ↦ Or.inr (@rule1921 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1921 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨212, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1921 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1922 (X : Type u) [TopologicalSpace X] [R1Space X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.R1Space.coherentSpace
private theorem clause1922 (X : Type u) [t : TopologicalSpace X] : ¬(R1Space X) ∨ (TopologyByExample.CoherentSpace X) :=
  (Classical.em (R1Space X)).elim (fun h0 ↦ Or.inr (@rule1922 X t h0)) Or.inl
private theorem satisfies1922 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨213, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1922 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1923 (X : Type u) [TopologicalSpace X] [R1Space X] :
    R0Space X :=
    inferInstance
private theorem clause1923 (X : Type u) [t : TopologicalSpace X] : ¬(R1Space X) ∨ (R0Space X) :=
  (Classical.em (R1Space X)).elim (fun h0 ↦ Or.inr (@rule1923 X t h0)) Or.inl
private theorem satisfies1923 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨213, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1923 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1924 (X : Type u) [TopologicalSpace X] [R1Space X] [T0Space X] :
    T2Space X :=
    TopologyByExample.t2_of_r1_t0
private theorem clause1924 (X : Type u) [t : TopologicalSpace X] : ¬(R1Space X) ∨ ¬(T0Space X) ∨ (T2Space X) :=
  (Classical.em (R1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule1924 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1924 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨213, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1924 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1925 (X : Type u) [TopologicalSpace X] [R1Space X] [TopologyByExample.UltraparacompactSpace X] :
    CompletelyRegularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T633 _ _ hn inferInstance inferInstance)
private theorem clause1925 (X : Type u) [t : TopologicalSpace X] : ¬(R1Space X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (CompletelyRegularSpace X) :=
  (Classical.em (R1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1925 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1925 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨213, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1925 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1926 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
private theorem clause1926 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RadialSpace X) ∨ ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ (SeqCompactSpace X) :=
  (Classical.em (TopologyByExample.RadialSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr (@rule1926 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1926 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨214, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1926 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1927 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [TopologyByExample.CountablyTightSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.radial_countablyTight_frechetUrysohn
private theorem clause1927 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RadialSpace X) ∨ ¬(TopologyByExample.CountablyTightSpace X) ∨ (FrechetUrysohnSpace X) :=
  (Classical.em (TopologyByExample.RadialSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountablyTightSpace X)).elim (fun h1 ↦ Or.inr (@rule1927 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1927 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨214, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1927 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1928 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] :
    TopologyByExample.RadialMore.Pseudo X :=
    TopologyByExample.RadialMore.pseudo_radial
private theorem clause1928 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RadialSpace X) ∨ (TopologyByExample.RadialMore.Pseudo X) :=
  (Classical.em (TopologyByExample.RadialSpace X)).elim (fun h0 ↦ Or.inr (@rule1928 X t h0)) Or.inl
private theorem satisfies1928 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨214, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1928 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1929 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.radial_sequentiallyDiscrete_countableDenseHomogeneous
private theorem clause1929 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RadialSpace X) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (TopologyByExample.RadialSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule1929 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1929 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨214, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1929 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1930 (X : Type u) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] [TopologyByExample.FinitelyGeneratedHomologySpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.rationallyAcyclic_fgHomology_abelian_finiteFundamentalGroup
private theorem clause1930 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RationallyAcyclicSpace X) ∨ ¬(TopologyByExample.FinitelyGeneratedHomologySpace X) ∨ ¬(TopologyByExample.AbelianFundamentalGroupSpace X) ∨ (TopologyByExample.FiniteFundamentalGroupSpace X) :=
  (Classical.em (TopologyByExample.RationallyAcyclicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FinitelyGeneratedHomologySpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianFundamentalGroupSpace X)).elim (fun h2 ↦ Or.inr (@rule1930 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1930 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨215, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1930 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1931 (X : Type u) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.CWComplexes.rationallyAcyclic_connected
private theorem clause1931 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RationallyAcyclicSpace X) ∨ (PreconnectedSpace X) :=
  (Classical.em (TopologyByExample.RationallyAcyclicSpace X)).elim (fun h0 ↦ Or.inr (@rule1931 X t h0)) Or.inl
private theorem satisfies1931 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨215, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1931 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1932 (X : Type u) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    TopologyByExample.CWComplexes.rationallyAcyclic_not_eulerCharacteristicZero
private theorem clause1932 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RationallyAcyclicSpace X) ∨ ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
  (Classical.em (TopologyByExample.RationallyAcyclicSpace X)).elim (fun h0 ↦ Or.inr (@rule1932 X t h0)) Or.inl
private theorem satisfies1932 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨215, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause1932 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1933 (X : Type u) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.SatH.pathPreconnected_of_rationallyAcyclic
private theorem clause1933 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RationallyAcyclicSpace X) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (TopologyByExample.RationallyAcyclicSpace X)).elim (fun h0 ↦ Or.inr (@rule1933 X t h0)) Or.inl
private theorem satisfies1933 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨215, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1933 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1934 (X : Type u) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] [TopologyByExample.TorsionFreeHomologySpace X] :
    TopologyByExample.AcyclicSpace X :=
    TopologyByExample.CWComplexes.rationallyAcyclic_torsionFreeHomology_acyclic
private theorem clause1934 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RationallyAcyclicSpace X) ∨ ¬(TopologyByExample.TorsionFreeHomologySpace X) ∨ (TopologyByExample.AcyclicSpace X) :=
  (Classical.em (TopologyByExample.RationallyAcyclicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionFreeHomologySpace X)).elim (fun h1 ↦ Or.inr (@rule1934 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1934 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨215, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1934 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1935 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.group_of_vector
private theorem clause1935 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RealVectorTopologySpace X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (TopologyByExample.RealVectorTopologySpace X)).elim (fun h0 ↦ Or.inr (@rule1935 X t h0)) Or.inl
private theorem satisfies1935 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨216, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1935 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1936 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnected_of_vector
private theorem clause1936 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RealVectorTopologySpace X) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em (TopologyByExample.RealVectorTopologySpace X)).elim (fun h0 ↦ Or.inr (@rule1936 X t h0)) Or.inl
private theorem satisfies1936 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨216, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1936 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1937 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    ContractibleSpace X :=
    TopologyByExample.contractible_of_vector
private theorem clause1937 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RealVectorTopologySpace X) ∨ (ContractibleSpace X) :=
  (Classical.em (TopologyByExample.RealVectorTopologySpace X)).elim (fun h0 ↦ Or.inr (@rule1937 X t h0)) Or.inl
private theorem satisfies1937 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨216, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1937 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1938 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    CompletelyRegularSpace X :=
    inferInstance
private theorem clause1938 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RealcompactSpace X) ∨ (CompletelyRegularSpace X) :=
  (Classical.em (TopologyByExample.RealcompactSpace X)).elim (fun h0 ↦ Or.inr (@rule1938 X t h0)) Or.inl
private theorem satisfies1938 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨217, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1938 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1939 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.dieudonneComplete_of_realcompact
private theorem clause1939 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RealcompactSpace X) ∨ (TopologyByExample.DieudonneCompleteSpace X) :=
  (Classical.em (TopologyByExample.RealcompactSpace X)).elim (fun h0 ↦ Or.inr (@rule1939 X t h0)) Or.inl
private theorem satisfies1939 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨217, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1939 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1940 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    T2Space X :=
    inferInstance
private theorem clause1940 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RealcompactSpace X) ∨ (T2Space X) :=
  (Classical.em (TopologyByExample.RealcompactSpace X)).elim (fun h0 ↦ Or.inr (@rule1940 X t h0)) Or.inl
private theorem satisfies1940 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨217, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1940 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1941 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] [TopologyByExample.PseudocompactSpace X] :
    CompactSpace X :=
    TopologyByExample.RealcompactSpace.compactSpace
private theorem clause1941 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RealcompactSpace X) ∨ ¬(TopologyByExample.PseudocompactSpace X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.RealcompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PseudocompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1941 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1941 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨217, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1941 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1942 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] [SeqCompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T156 _ _ hn inferInstance inferInstance)
private theorem clause1942 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RealcompactSpace X) ∨ ¬(SeqCompactSpace X) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (TopologyByExample.RealcompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SeqCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1942 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1942 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨217, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1942 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1943 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.GDeltaSpace X] (h3 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    SigmaCompactSpace X :=
    TopologyByExample.SatE.sigmaCompact_of_strategicallyMenger h3
private theorem clause1943 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(TopologyByExample.GDeltaSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .fin .history X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.GDeltaSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .fin .history X)).elim (fun h2 ↦ Or.inr (@rule1943 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1943 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1943 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1944 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.CountableKNetwork X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X :=
    TopologyByExample.Networks.AlephZero.intro h1
private theorem clause1944 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X ∧ T2Space X) ∨ ¬(TopologyByExample.CountableKNetwork X) ∨ ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) :=
  (Classical.em (RegularSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableKNetwork X)).elim (fun h1 ↦ Or.inr (@rule1944 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1944 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨218, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1944 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1945 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.CountableNetwork X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X :=
    TopologyByExample.Networks.Cosmic.intro h1
private theorem clause1945 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X ∧ T2Space X) ∨ ¬(TopologyByExample.CountableNetwork X) ∨ ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :=
  (Classical.em (RegularSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableNetwork X)).elim (fun h1 ↦ Or.inr (@rule1945 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1945 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨218, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1945 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1946 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.Develop.Developable X] :
    TopologyByExample.Develop.Moore X :=
    TopologyByExample.Develop.moore h1
private theorem clause1946 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X ∧ T2Space X) ∨ ¬(TopologyByExample.Develop.Developable X) ∨ (TopologyByExample.Develop.Moore X) :=
  (Classical.em (RegularSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Developable X)).elim (fun h1 ↦ Or.inr (@rule1946 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1946 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨218, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1946 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1947 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) :
    RegularSpace X :=
    TopologyByExample.PropertyCombinations.RegularHausdorff.toRegular h1
private theorem clause1947 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X ∧ T2Space X) ∨ (RegularSpace X) :=
  (Classical.em (RegularSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr (@rule1947 X t h0)) Or.inl
private theorem satisfies1947 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨218, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1947 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1948 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.RegularHausdorff.toT2 h1
private theorem clause1948 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X ∧ T2Space X) ∨ (T2Space X) :=
  (Classical.em (RegularSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr (@rule1948 X t h0)) Or.inl
private theorem satisfies1948 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨218, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1948 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1949 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.SigmaLocallyFiniteKNetwork X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.Networks.Aleph.intro h1
private theorem clause1949 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X ∧ T2Space X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteKNetwork X) ∨ ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) :=
  (Classical.em (RegularSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteKNetwork X)).elim (fun h1 ↦ Or.inr (@rule1949 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1949 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨218, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1949 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1950 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.Networks.Sigma.intro h1
private theorem clause1950 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X ∧ T2Space X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :=
  (Classical.em (RegularSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h1 ↦ Or.inr (@rule1950 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1950 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨218, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1950 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1951 (X : Type u) [TopologicalSpace X] [RegularSpace X] [HereditarilyLindelofSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
private theorem clause1951 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(HereditarilyLindelofSpace X) ∨ (PerfectlyNormalSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (HereditarilyLindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule1951 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1951 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1951 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1952 (X : Type u) [TopologicalSpace X] [RegularSpace X] [HereditarilyLindelofSpace X] (h3 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k8_1 _ _ inferInstance inferInstance h3 hn)
private theorem clause1952 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(HereditarilyLindelofSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .fin .history X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (HereditarilyLindelofSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .fin .history X)).elim (fun h2 ↦ Or.inr (@rule1952 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1952 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1952 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1953 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.SizeTwoGapResolutions.coherentSpace_of_regular
private theorem clause1953 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ (TopologyByExample.CoherentSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr (@rule1953 X t h0)) Or.inl
private theorem satisfies1953 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1953 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1954 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_regularSpace
private theorem clause1954 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ (R0Space X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr (@rule1954 X t h0)) Or.inl
private theorem satisfies1954 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1954 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1955 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    R1Space X :=
    inferInstance
private theorem clause1955 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ (R1Space X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr (@rule1955 X t h0)) Or.inl
private theorem satisfies1955 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1955 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1956 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.SemiregularSpace X :=
    inferInstance
private theorem clause1956 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ (TopologyByExample.SemiregularSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr (@rule1956 X t h0)) Or.inl
private theorem satisfies1956 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1956 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1957 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.regular_wellFilteredSpace
private theorem clause1957 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ (TopologyByExample.WellFilteredSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr (@rule1957 X t h0)) Or.inl
private theorem satisfies1957 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1957 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1958 (X : Type u) [TopologicalSpace X] [RegularSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.SatA.regular_omega_hemicompact h2
private theorem clause1958 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (TopologyByExample.CompactTests.Hemicompact X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h1 ↦ Or.inr (@rule1958 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1958 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1958 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1959 (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    NormalSpace X :=
    inferInstance
private theorem clause1959 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(LindelofSpace X) ∨ (NormalSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule1959 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1959 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1959 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1960 (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_regularSpace_of_lindelofSpace
private theorem clause1960 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(LindelofSpace X) ∨ (ParacompactSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule1960 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1960 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1960 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1961 (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.SatV1.stronglyParacompactSpace_of_regular_lindelof
private theorem clause1961 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(LindelofSpace X) ∨ (TopologyByExample.StronglyParacompactSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule1961 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1961 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1961 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1962 (X : Type u) [TopologicalSpace X] [RegularSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k7_1 _ _ inferInstance h2 hn)
private theorem clause1962 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .fin .current X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .fin .current X)).elim (fun h1 ↦ Or.inr (@rule1962 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1962 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1962 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1963 (X : Type u) [TopologicalSpace X] [RegularSpace X] [NormalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_regularSpace_of_normalSpace_of_finiteCBRank
private theorem clause1963 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(NormalSpace X) ∨ ¬(TopologyByExample.FiniteCantorBendixsonRankSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (NormalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.FiniteCantorBendixsonRankSpace X)).elim (fun h2 ↦ Or.inr (@rule1963 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1963 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1963 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1964 (X : Type u) [TopologicalSpace X] [RegularSpace X] [NormalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_normalSpace_of_sigmaLocallyFiniteBase
private theorem clause1964 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(NormalSpace X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteBase X) ∨ (PerfectlyNormalSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (NormalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteBase X)).elim (fun h2 ↦ Or.inr (@rule1964 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1964 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1964 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1965 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_regular_pSpace
private theorem clause1965 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(TopologyByExample.PSpace X) ∨ (TopologyByExample.PseudonormalSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PSpace X)).elim (fun h1 ↦ Or.inr (@rule1965 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1965 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1965 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1966 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnectedSpace_of_regular_pathPreconnected_locallyArcConnected
private theorem clause1966 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(TopologyByExample.PathPreconnectedSpace X) ∨ ¬(TopologyByExample.LocallyArcConnectedSpace X) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyArcConnectedSpace X)).elim (fun h2 ↦ Or.inr (@rule1966 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1966 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1966 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1967 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.regular_scattered_countableHomeo_finite
private theorem clause1967 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h2 ↦ Or.inr (@rule1967 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1967 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1967 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1968 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.regular_scattered_torsion_finite
private theorem clause1968 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionHomeomorphismGroup X)).elim (fun h2 ↦ Or.inr (@rule1968 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1968 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1968 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1969 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.countablyParacompactSpace_of_regularSpace_of_sigmaLocallyFiniteBase
private theorem clause1969 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteBase X) ∨ (TopologyByExample.CountablyParacompactSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteBase X)).elim (fun h1 ↦ Or.inr (@rule1969 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1969 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1969 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1970 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_sigmaLocallyFiniteBase
private theorem clause1970 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteBase X) ∨ (NormalSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteBase X)).elim (fun h1 ↦ Or.inr (@rule1970 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1970 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1970 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1971 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    ParacompactSpace X :=
    TopologyByExample.SizeThreeGapResolutions.paracompactSpace_of_regular_sigmaLocallyFiniteBase
private theorem clause1971 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteBase X) ∨ (ParacompactSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteBase X)).elim (fun h1 ↦ Or.inr (@rule1971 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1971 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1971 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1972 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.pseudoMetrizableSpace_of_sigmaLocallyFiniteBase
private theorem clause1972 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteBase X) ∨ (TopologicalSpace.PseudoMetrizableSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteBase X)).elim (fun h1 ↦ Or.inr (@rule1972 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1972 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1972 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1973 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.GDeltaSpace.of_network
private theorem clause1973 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ (TopologyByExample.GDeltaSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h1 ↦ Or.inr (@rule1973 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1973 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1973 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1974 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.CoverGames.SigmaRelative X] :
    SigmaCompactSpace X :=
    TopologyByExample.SatE.regular_sigmaRelative_sigmaCompact
private theorem clause1974 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(TopologyByExample.CoverGames.SigmaRelative X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.SigmaRelative X)).elim (fun h1 ↦ Or.inr (@rule1974 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1974 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1974 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1975 (X : Type u) [TopologicalSpace X] [RegularSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.CollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T597 _ _ hn inferInstance h2)
private theorem clause1975 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .compact .one .history X) ∨ (TopologyByExample.CollectionwiseNormalSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .compact .one .history X)).elim (fun h1 ↦ Or.inr (@rule1975 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1975 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1975 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1976 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T0Space X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.SeparableCompression X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c7_1 _ _ inferInstance inferInstance inferInstance hn)
private theorem clause1976 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(T0Space X) ∨ ¬(TopologyByExample.CountableNetwork X) ∨ (TopologyByExample.SeparableCompression X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableNetwork X)).elim (fun h2 ↦ Or.inr (@rule1976 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1976 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1976 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1977 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T0Space X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_sigmaLocallyFiniteBase
private theorem clause1977 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(T0Space X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteBase X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteBase X)).elim (fun h2 ↦ Or.inr (@rule1977 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1977 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1977 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1978 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] [SecondCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance
private theorem clause1978 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(T2Space X) ∨ ¬(SecondCountableTopology X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr (@rule1978 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1978 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1978 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1979 (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace
private theorem clause1979 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (BaireSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1979 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1979 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1979 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1980 (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace
private theorem clause1980 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (CompletelyRegularSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1980 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1980 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1980 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1981 (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_regularSpace_of_weaklyLocallyCompactSpace
private theorem clause1981 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1981 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1981 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1981 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1982 (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace
private theorem clause1982 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (TopologyByExample.LocallyRelativelyCompactSpace X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1982 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1982 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1982 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1983 (X : Type u) [TopologicalSpace X] [TopologyByExample.RigidSpace X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.rigid_abelianHomeomorphismGroup
private theorem clause1983 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RigidSpace X) ∨ (TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.RigidSpace X)).elim (fun h0 ↦ Or.inr (@rule1983 X t h0)) Or.inl
private theorem satisfies1983 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨220, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1983 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1984 (X : Type u) [TopologicalSpace X] [TopologyByExample.RigidSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.rigid_compactOpenHomeoGroup
private theorem clause1984 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RigidSpace X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (TopologyByExample.RigidSpace X)).elim (fun h0 ↦ Or.inr (@rule1984 X t h0)) Or.inl
private theorem satisfies1984 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨220, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1984 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1985 (X : Type u) [TopologicalSpace X] [TopologyByExample.RigidSpace X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.rigid_finiteHomeomorphismGroup
private theorem clause1985 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RigidSpace X) ∨ (TopologyByExample.FiniteHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.RigidSpace X)).elim (fun h0 ↦ Or.inr (@rule1985 X t h0)) Or.inl
private theorem satisfies1985 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨220, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1985 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1986 (X : Type u) [TopologicalSpace X] [TopologyByExample.RigidSpace X] :
    T0Space X :=
    TopologyByExample.rigid_t0Space
private theorem clause1986 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RigidSpace X) ∨ (T0Space X) :=
  (Classical.em (TopologyByExample.RigidSpace X)).elim (fun h0 ↦ Or.inr (@rule1986 X t h0)) Or.inl
private theorem satisfies1986 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨220, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1986 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1987 (X : Type u) [TopologicalSpace X] [TopologyByExample.RigidSpace X] (h2 : ¬(TopologyByExample.HomeomorphismFixedPointProperty X)) :
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) :=
    TopologyByExample.HomeoGroups.rigid_not_hfpp_not_admitsGroup h2
private theorem clause1987 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RigidSpace X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty X) ∨ ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (TopologyByExample.RigidSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1987 X t h0 h1)))) Or.inl
private theorem satisfies1987 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨220, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1987 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1988 (X : Type u) [TopologicalSpace X] [TopologyByExample.RigidSpace X] (h2 : ¬(TopologyByExample.HomeomorphismFixedPointProperty X)) :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.rigid_not_hfpp_subsingleton h2
private theorem clause1988 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RigidSpace X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.RigidSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1988 X t h0 h1)))) Or.inl
private theorem satisfies1988 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨220, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1988 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1989 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.finite h1
private theorem clause1989 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) ∨ (TopologyByExample.CoverGames.Wins .point .fin .sequence X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .one .sequence X)).elim (fun h0 ↦ Or.inr (@rule1989 X t h0)) Or.inl
private theorem satisfies1989 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨221, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1989 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1990 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold false X) :
    Cardinal.mk X < Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T140 _ _ hn h1 h2)
private theorem clause1990 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) ∨ ¬(TopologyByExample.LocalModels.Manifold false X) ∨ (Cardinal.mk X < Cardinal.continuum) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .one .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold false X)).elim (fun h1 ↦ Or.inr (@rule1990 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1990 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨221, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1990 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1991 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.EmbeddableInRealLine X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T347 _ _ hn h1 h2)
private theorem clause1991 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) ∨ ¬(TopologyByExample.LocalModels.Manifold false X) ∨ (TopologyByExample.EmbeddableInRealLine X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .one .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold false X)).elim (fun h1 ↦ Or.inr (@rule1991 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1991 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨221, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1991 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1992 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.CSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T479 _ _ hn h1 h2)
private theorem clause1992 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (TopologyByExample.CSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .one .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule1992 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1992 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨221, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1992 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1993 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold true X) :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T848 _ _ hn h1 h2)
private theorem clause1993 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (Countable X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .one .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule1993 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1993 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨221, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1993 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1994 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.scattered_anticompact_compactOpenHomeoGroup
private theorem clause1994 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(TopologyByExample.AnticompactSpace X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1994 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1994 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1994 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1995 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.scattered_ccc_separable h2
private theorem clause1995 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h1 ↦ Or.inr (@rule1995 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1995 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1995 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1996 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.CountableSpread X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.Cardinals.Standard.hereditarilySeparable_of_scattered
private theorem clause1996 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(TopologyByExample.CountableSpread X) ∨ (TopologyByExample.HereditarilySeparableSpace X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableSpread X)).elim (fun h1 ↦ Or.inr (@rule1996 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1996 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1996 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1997 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X :=
    TopologyByExample.finiteCantorBendixsonRankSpace_of_scattered_finitelyManyOrbits
private theorem clause1997 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∨ (TopologyByExample.FiniteCantorBendixsonRankSpace X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FinitelyManyOrbitsSpace X)).elim (fun h1 ↦ Or.inr (@rule1997 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1997 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1997 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1998 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_scatteredSpace
private theorem clause1998 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ (BaireSpace X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr (@rule1998 X t h0)) Or.inl
private theorem satisfies1998 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1998 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1999 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.TDSpace X :=
    TopologyByExample.ScatteredGaps.td
private theorem clause1999 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.TDSpace X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr (@rule1999 X t h0)) Or.inl
private theorem satisfies1999 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1999 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2000 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
private theorem clause2000 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ (T0Space X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr (@rule2000 X t h0)) Or.inl
private theorem satisfies2000 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2000 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2001 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [LocallyCompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.LocallyCountableSpace X :=
    TopologyByExample.Characterisations.locallyCountableSpace_of_scattered_locallyCompact_metrizable
private theorem clause2001 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(LocallyCompactSpace X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ (TopologyByExample.LocallyCountableSpace X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h2 ↦ Or.inr (@rule2001 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2001 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2001 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2002 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [LocallyCompactSpace X] [SecondCountableTopology X] [T2Space X] :
    TopologyByExample.OrdinalTopologySpace X :=
    TopologyByExample.Characterisations.ordinalTopologySpace_of_scattered_locallyCompact_secondCountable_t2
private theorem clause2002 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(LocallyCompactSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ (TopologyByExample.OrdinalTopologySpace X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr (@rule2002 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2002 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2002 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2003 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_scatteredSpace
private theorem clause2003 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ (TopologicalSpace.IsCompletelyMetrizableSpace X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule2003 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2003 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2003 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2004 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.Characterisations.ultranormalSpace_of_scattered_metrizable
private theorem clause2004 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule2004 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2004 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2004 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2005 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.MetrizableSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_scatteredSpace_of_metrizableSpace
private theorem clause2005 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule2005 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2005 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2005 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2006 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(ContractibleSpace X) :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_not_contractible h2
private theorem clause2006 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ ¬(ContractibleSpace X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2006 X t h0 h1)))) Or.inl
private theorem satisfies2006 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2006 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2007 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.HasDispersionPoint X) :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_not_hasDispersionPoint h2
private theorem clause2007 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ ¬(TopologyByExample.HasDispersionPoint X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2007 X t h0 h1)))) Or.inl
private theorem satisfies2007 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨121, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2007 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2008 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.FixedPointProperty X) :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_not_fixedPointProperty h2
private theorem clause2008 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ ¬(TopologyByExample.FixedPointProperty X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2008 X t h0 h1)))) Or.inl
private theorem satisfies2008 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2008 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2009 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_not_admitsTopologicalGroupStructure h2
private theorem clause2009 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2009 X t h0 h1)))) Or.inl
private theorem satisfies2009 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2009 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2010 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_nowhereLocallyCompact h2
private theorem clause2010 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.NowhereLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2010 X t h0 h1)))) Or.inl
private theorem satisfies2010 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2010 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2011 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_scatteredSpace_of_not_hasIsolatedPoint h2
private theorem clause2011 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2011 X t h0 h1)))) Or.inl
private theorem satisfies2011 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2011 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2012 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_scattered_openOrbits
private theorem clause2012 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(TopologyByExample.OpenOrbitsSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h1 ↦ Or.inr (@rule2012 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2012 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2012 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2013 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [RegularSpace X] [FrechetUrysohnSpace X] [TopologyByExample.CompactOpenHomeoGroup X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.HomeoGroups.weaklyLocallyCompactSpace_of_scattered_compactOpenHomeoGroup
private theorem clause2013 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(RegularSpace X) ∨ ¬(FrechetUrysohnSpace X) ∨ ¬(TopologyByExample.CompactOpenHomeoGroup X) ∨ (WeaklyLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (FrechetUrysohnSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.CompactOpenHomeoGroup X)).elim (fun h3 ↦ Or.inr (@rule2013 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2013 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2013 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2014 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.scattered_secondCountable_cdh_discrete
private theorem clause2014 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h2 ↦ Or.inr (@rule2014 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2014 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2014 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2015 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
    TopologyByExample.PolishSpaces.scattered_secondCountable_countable
private theorem clause2015 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (Countable X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule2015 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2015 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2015 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2016 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.ScatteredSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.PolishSpaces.scattered_secondCountable_sigmaCompact
private theorem clause2016 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule2016 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2016 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2016 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2017 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.CountablePiWeight X :=
    TopologyByExample.CountablePiWeight.of_scattered
private theorem clause2017 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ (TopologyByExample.CountablePiWeight X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr (@rule2017 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2017 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2017 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2018 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T168 _ _ inferInstance inferInstance hn)
private theorem clause2018 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(SimplyConnectedSpace X) ∨ (TopologyByExample.StronglyZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SimplyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2018 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2018 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2018 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2019 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T0Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_scatteredSpace
private theorem clause2019 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(T0Space X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule2019 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2019 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2019 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2020 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.scattered_t1_abelian_finite
private theorem clause2020 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h2 ↦ Or.inr (@rule2020 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2020 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2020 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2021 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.scattered_t1_finiteHomeo_finite
private theorem clause2021 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.FiniteHomeomorphismGroup X)).elim (fun h2 ↦ Or.inr (@rule2021 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2021 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2021 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2022 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] :
    TotallyDisconnectedSpace X :=
    inferInstance
private theorem clause2022 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(T1Space X) ∨ (TotallyDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule2022 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2022 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2022 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2023 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] [TopologyByExample.RigidSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.scattered_t1_rigid_discrete
private theorem clause2023 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.RigidSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.RigidSpace X)).elim (fun h2 ↦ Or.inr (@rule2023 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2023 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2023 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2024 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] [TopologyByExample.RigidSpace X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.scattered_t1_rigid_subsingleton
private theorem clause2024 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.RigidSpace X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.RigidSpace X)).elim (fun h2 ↦ Or.inr (@rule2024 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2024 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2024 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2025 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.CountablyTightSpace X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.Cardinals.Standard.countablePiCharacter_of_scattered
private theorem clause2025 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(TopologyByExample.CountablyTightSpace X) ∨ (TopologyByExample.CountablePiCharacter X) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountablyTightSpace X)).elim (fun h1 ↦ Or.inr (@rule2025 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2025 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2025 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2026 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.scattered_weightAtMostContinuum_cardAtMostContinuum
private theorem clause2026 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(TopologyByExample.WeightAtMostContinuum X) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeightAtMostContinuum X)).elim (fun h1 ↦ Or.inr (@rule2026 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2026 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨222, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2026 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2027 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScottTopologySpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.SatF.basicallyDisconnected_of_scott
private theorem clause2027 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScottTopologySpace X) ∨ (TopologyByExample.BasicallyDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.ScottTopologySpace X)).elim (fun h0 ↦ Or.inr (@rule2027 X t h0)) Or.inl
private theorem satisfies2027 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨223, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2027 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2028 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScottTopologySpace X] :
    CompactlyCoherentSpace X :=
    TopologyByExample.SatM.compactlyCoherentSpace_of_scott
private theorem clause2028 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScottTopologySpace X) ∨ (CompactlyCoherentSpace X) :=
  (Classical.em (TopologyByExample.ScottTopologySpace X)).elim (fun h0 ↦ Or.inr (@rule2028 X t h0)) Or.inl
private theorem satisfies2028 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨223, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2028 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2029 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScottTopologySpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.SatF.openComponents_of_scott
private theorem clause2029 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ScottTopologySpace X) ∨ (TopologyByExample.LocalHomotopy.OpenComponents (X)) :=
  (Classical.em (TopologyByExample.ScottTopologySpace X)).elim (fun h0 ↦ Or.inr (@rule2029 X t h0)) Or.inl
private theorem satisfies2029 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨223, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2029 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2030 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
    TopologyByExample.OpenProblemTheorems.openOrbitsSpace_of_secondCountable_cdh
private theorem clause2030 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ (TopologyByExample.OpenOrbitsSpace X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule2030 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2030 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2030 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2031 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.HomogeneousSpace X] [TotallySeparatedSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Countable X :=
    TopologyByExample.HomeoGroups.LongCycles.countable_of_torsion
private theorem clause2031 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TotallySeparatedSpace X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∨ (Countable X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule2031 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2031 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2031 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2032 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.CountableKNetwork.of_secondCountable
private theorem clause2032 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ (TopologyByExample.CountableKNetwork X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule2032 X t h0)) Or.inl
private theorem satisfies2032 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2032 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2033 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.CountablePiWeight X :=
    TopologyByExample.CountablePiWeight.of_second
private theorem clause2033 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ (TopologyByExample.CountablePiWeight X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule2033 X t h0)) Or.inl
private theorem satisfies2033 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2033 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2034 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    FirstCountableTopology X :=
    inferInstance
private theorem clause2034 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ (FirstCountableTopology X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule2034 X t h0)) Or.inl
private theorem satisfies2034 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2034 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2035 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    HereditarilyLindelofSpace X :=
    inferInstance
private theorem clause2035 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ (HereditarilyLindelofSpace X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule2035 X t h0)) Or.inl
private theorem satisfies2035 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2035 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2036 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable
private theorem clause2036 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ (TopologyByExample.HereditarilySeparableSpace X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule2036 X t h0)) Or.inl
private theorem satisfies2036 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2036 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2037 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k4_1 _ _ inferInstance hn)
private theorem clause2037 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ (TopologyByExample.CoverGames.CountableSubcover .compact X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule2037 X t h0)) Or.inl
private theorem satisfies2037 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2037 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2038 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
    inferInstance
private theorem clause2038 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ (LindelofSpace X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule2038 X t h0)) Or.inl
private theorem satisfies2038 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2038 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2039 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    TopologyByExample.TargetSpaceClosures.omegaLindelof_of_secondCountable
private theorem clause2039 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule2039 X t h0)) Or.inl
private theorem satisfies2039 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2039 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2040 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologicalSpace.SeparableSpace X :=
    inferInstance
private theorem clause2040 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule2040 X t h0)) Or.inl
private theorem satisfies2040 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2040 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2041 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    inferInstance
private theorem clause2041 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ (TopologyByExample.SigmaLocallyFiniteBase X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule2041 X t h0)) Or.inl
private theorem satisfies2041 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2041 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2042 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.secondCountable_weightAtMostContinuum
private theorem clause2042 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ (TopologyByExample.WeightAtMostContinuum X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule2042 X t h0)) Or.inl
private theorem satisfies2042 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2042 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2043 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.EmbeddableInRealLine X :=
    TopologyByExample.PolishSpaces.secondCountable_linearlyOrderable_embeddableInRealLine h2
private theorem clause2043 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.EmbeddableInRealLine X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr (@rule2043 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2043 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2043 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2044 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [LocallyCompactSpace X] [TopologyByExample.ScottTopologySpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.SecondScott.soberSpace
private theorem clause2044 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ ¬(LocallyCompactSpace X) ∨ ¬(TopologyByExample.ScottTopologySpace X) ∨ ¬(TopologyByExample.DSpace X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.ScottTopologySpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DSpace X)).elim (fun h3 ↦ Or.inr (@rule2044 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2044 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2044 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2045 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0
private theorem clause2045 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ ¬(T0Space X) ∨ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule2045 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2045 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2045 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2046 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
private theorem clause2046 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ ¬(T0Space X) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule2046 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2046 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2046 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2047 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] (h3 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    Cardinal.mk X = Cardinal.continuum :=
    TopologyByExample.cardinalityContinuum_of_secondCountable_t0_not_less h3
private theorem clause2047 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ ¬(T0Space X) ∨ (Cardinal.mk X < Cardinal.continuum) ∨ (Cardinal.mk X = Cardinal.continuum) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (Cardinal.mk X < Cardinal.continuum)).elim Or.inl (fun h2 ↦ Or.inr (@rule2047 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies2047 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2047 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2048 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [T1Space X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    TopologyByExample.TargetSpaceClosures.vanDouwenDSpace_of_secondCountable_t1
private theorem clause2048 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ (TopologyByExample.VanDouwenDSpace (X)) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule2048 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2048 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2048 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2049 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [T2Space X] [SigmaCompactSpace X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.sigma
private theorem clause2049 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(SigmaCompactSpace X) ∨ (TopologyByExample.Develop.Developable X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (SigmaCompactSpace X)).elim (fun h2 ↦ Or.inr (@rule2049 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2049 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2049 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2050 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.WeakHausdorffSpace X] :
    R1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T332 _ _ hn inferInstance inferInstance)
private theorem clause2050 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ ¬(TopologyByExample.WeakHausdorffSpace X) ∨ (R1Space X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeakHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule2050 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2050 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2050 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2051 (X : Type u) [TopologicalSpace X] [TopologyByExample.SemiHausdorffSpace X] :
    T1Space X :=
    TopologyByExample.SemiHausdorffSpace.t1
private theorem clause2051 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SemiHausdorffSpace X) ∨ (T1Space X) :=
  (Classical.em (TopologyByExample.SemiHausdorffSpace X)).elim (fun h0 ↦ Or.inr (@rule2051 X t h0)) Or.inl
private theorem satisfies2051 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨226, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2051 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2052 (X : Type u) [TopologicalSpace X] [TopologyByExample.SemiHausdorffSpace X] (h2 : ¬(Subsingleton X)) :
    ¬(PreirreducibleSpace X) :=
    TopologyByExample.SemiHausdorffSpace.not_hyperconnected h2
private theorem clause2052 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SemiHausdorffSpace X) ∨ (Subsingleton X) ∨ ¬(PreirreducibleSpace X) :=
  (Classical.em (TopologyByExample.SemiHausdorffSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2052 X t h0 h1)))) Or.inl
private theorem satisfies2052 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨226, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2052 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2053 (X : Type u) [TopologicalSpace X] [TopologyByExample.SemiHausdorffSpace X] [TopologyByExample.UltraparacompactSpace X] :
    T25Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T138 _ _ inferInstance inferInstance hn)
private theorem clause2053 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SemiHausdorffSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (T25Space X) :=
  (Classical.em (TopologyByExample.SemiHausdorffSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2053 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2053 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨226, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2053 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2054 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_4 _ _ h1 hn)
private theorem clause2054 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr (@rule2054 X t h0)) Or.inl
private theorem satisfies2054 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2054 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2055 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T438 _ _ hn h1 inferInstance)
private theorem clause2055 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.BihomogeneousSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule2055 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2055 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2055 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2056 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.FullyT4Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T304 _ _ hn h1 inferInstance)
private theorem clause2056 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.FullyT4Space X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule2056 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2056 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2056 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2057 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.GeneralizedOrderedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T590 _ _ hn h1 inferInstance)
private theorem clause2057 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.GeneralizedOrderedSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule2057 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2057 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2057 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2058 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T333 _ _ hn h1 inferInstance)
private theorem clause2058 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.LocallyRelativelyCompactSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule2058 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2058 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2058 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2059 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T443 _ _ h1 inferInstance hn)
private theorem clause2059 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.StronglyLocallyHomogeneousSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule2059 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2059 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2059 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2060 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.RadialMore.SigmaConnected X] :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T388 _ _ hn h1 inferInstance)
private theorem clause2060 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TopologyByExample.RadialMore.SigmaConnected X) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RadialMore.SigmaConnected X)).elim (fun h1 ↦ Or.inr (@rule2060 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2060 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2060 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2061 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T561 _ _ hn h1 h2)
private theorem clause2061 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∨ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2061 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2061 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2061 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2062 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TopologyByExample.HereditarilyRealcompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T433 _ _ hn h1 h2)
private theorem clause2062 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∨ (TopologyByExample.HereditarilyRealcompactSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2062 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2062 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2062 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2063 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T456 _ _ hn h1 h2)
private theorem clause2063 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2063 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2063 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2063 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2064 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T531 _ _ h1 h2 hn)
private theorem clause2064 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∨ (TopologyByExample.TorsionHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2064 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2064 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2064 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2065 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) (h2 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    TopologyByExample.ArtinianSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T180 _ _ hn h1 h2)
private theorem clause2065 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) ∨ (TopologyByExample.ArtinianSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X)).elim (fun h1 ↦ Or.inr (@rule2065 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2065 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2065 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2066 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TotallyDisconnectedSpace X] :
    TopologyByExample.Alpha.Space .two X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T523 _ _ hn h1 inferInstance)
private theorem clause2066 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TotallyDisconnectedSpace X) ∨ (TopologyByExample.Alpha.Space .two X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2066 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2066 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2066 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2067 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TotallyDisconnectedSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T850 _ _ hn h1 inferInstance)
private theorem clause2067 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TotallyDisconnectedSpace X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2067 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2067 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2067 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2068 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TotallyDisconnectedSpace X] :
    RegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T491 _ _ hn h1 inferInstance)
private theorem clause2068 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TotallyDisconnectedSpace X) ∨ (RegularSpace X ∧ T2Space X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2068 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2068 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2068 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2069 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.Alpha.Space .four X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T521 _ _ hn h1 inferInstance)
private theorem clause2069 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.Alpha.Space .four X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2069 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2069 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2069 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2070 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.SemiHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T603 _ _ hn h1 inferInstance)
private theorem clause2070 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.SemiHausdorffSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2070 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2070 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2070 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2071 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T430 _ _ h1 inferInstance hn)
private theorem clause2071 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.UniqueSequentialLimitsSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2071 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2071 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2071 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2072 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T361 _ _ h1 inferInstance hn)
private theorem clause2072 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.WellFilteredSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2072 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2072 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2072 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2073 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TotallySeparatedSpace X] :
    TopologyByExample.Alpha.Space .half X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T358 _ _ hn h1 inferInstance)
private theorem clause2073 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.Alpha.Space .half X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule2073 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2073 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2073 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2074 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TotallySeparatedSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T381 _ _ hn h1 inferInstance)
private theorem clause2074 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule2074 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2074 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2074 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2075 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TotallySeparatedSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T384 _ _ hn h1 inferInstance)
private theorem clause2075 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule2075 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2075 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2075 X))
private theorem chunk0 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 1730 ≤ i.val) (hhi : i.val < 1858) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 1794 then if h1 : i.val < 1762 then if h2 : i.val < 1746 then if h3 : i.val < 1738 then if h4 : i.val < 1734 then if h5 : i.val < 1732 then if h6 : i.val < 1731 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨1730, of_decide_eq_true rfl⟩).symm (satisfies1730 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1731, of_decide_eq_true rfl⟩).symm (satisfies1731 X) else if h6 : i.val < 1733 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1732, of_decide_eq_true rfl⟩).symm (satisfies1732 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1733, of_decide_eq_true rfl⟩).symm (satisfies1733 X) else if h5 : i.val < 1736 then if h6 : i.val < 1735 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1734, of_decide_eq_true rfl⟩).symm (satisfies1734 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1735, of_decide_eq_true rfl⟩).symm (satisfies1735 X) else if h6 : i.val < 1737 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1736, of_decide_eq_true rfl⟩).symm (satisfies1736 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1737, of_decide_eq_true rfl⟩).symm (satisfies1737 X) else if h4 : i.val < 1742 then if h5 : i.val < 1740 then if h6 : i.val < 1739 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1738, of_decide_eq_true rfl⟩).symm (satisfies1738 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1739, of_decide_eq_true rfl⟩).symm (satisfies1739 X) else if h6 : i.val < 1741 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1740, of_decide_eq_true rfl⟩).symm (satisfies1740 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1741, of_decide_eq_true rfl⟩).symm (satisfies1741 X) else if h5 : i.val < 1744 then if h6 : i.val < 1743 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1742, of_decide_eq_true rfl⟩).symm (satisfies1742 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1743, of_decide_eq_true rfl⟩).symm (satisfies1743 X) else if h6 : i.val < 1745 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1744, of_decide_eq_true rfl⟩).symm (satisfies1744 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1745, of_decide_eq_true rfl⟩).symm (satisfies1745 X) else if h3 : i.val < 1754 then if h4 : i.val < 1750 then if h5 : i.val < 1748 then if h6 : i.val < 1747 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1746, of_decide_eq_true rfl⟩).symm (satisfies1746 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1747, of_decide_eq_true rfl⟩).symm (satisfies1747 X) else if h6 : i.val < 1749 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1748, of_decide_eq_true rfl⟩).symm (satisfies1748 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1749, of_decide_eq_true rfl⟩).symm (satisfies1749 X) else if h5 : i.val < 1752 then if h6 : i.val < 1751 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1750, of_decide_eq_true rfl⟩).symm (satisfies1750 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1751, of_decide_eq_true rfl⟩).symm (satisfies1751 X) else if h6 : i.val < 1753 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1752, of_decide_eq_true rfl⟩).symm (satisfies1752 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1753, of_decide_eq_true rfl⟩).symm (satisfies1753 X) else if h4 : i.val < 1758 then if h5 : i.val < 1756 then if h6 : i.val < 1755 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1754, of_decide_eq_true rfl⟩).symm (satisfies1754 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1755, of_decide_eq_true rfl⟩).symm (satisfies1755 X) else if h6 : i.val < 1757 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1756, of_decide_eq_true rfl⟩).symm (satisfies1756 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1757, of_decide_eq_true rfl⟩).symm (satisfies1757 X) else if h5 : i.val < 1760 then if h6 : i.val < 1759 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1758, of_decide_eq_true rfl⟩).symm (satisfies1758 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1759, of_decide_eq_true rfl⟩).symm (satisfies1759 X) else if h6 : i.val < 1761 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1760, of_decide_eq_true rfl⟩).symm (satisfies1760 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1761, of_decide_eq_true rfl⟩).symm (satisfies1761 X) else if h2 : i.val < 1778 then if h3 : i.val < 1770 then if h4 : i.val < 1766 then if h5 : i.val < 1764 then if h6 : i.val < 1763 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨1762, of_decide_eq_true rfl⟩).symm (satisfies1762 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1763, of_decide_eq_true rfl⟩).symm (satisfies1763 X) else if h6 : i.val < 1765 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1764, of_decide_eq_true rfl⟩).symm (satisfies1764 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1765, of_decide_eq_true rfl⟩).symm (satisfies1765 X) else if h5 : i.val < 1768 then if h6 : i.val < 1767 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1766, of_decide_eq_true rfl⟩).symm (satisfies1766 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1767, of_decide_eq_true rfl⟩).symm (satisfies1767 X) else if h6 : i.val < 1769 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1768, of_decide_eq_true rfl⟩).symm (satisfies1768 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1769, of_decide_eq_true rfl⟩).symm (satisfies1769 X) else if h4 : i.val < 1774 then if h5 : i.val < 1772 then if h6 : i.val < 1771 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1770, of_decide_eq_true rfl⟩).symm (satisfies1770 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1771, of_decide_eq_true rfl⟩).symm (satisfies1771 X) else if h6 : i.val < 1773 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1772, of_decide_eq_true rfl⟩).symm (satisfies1772 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1773, of_decide_eq_true rfl⟩).symm (satisfies1773 X) else if h5 : i.val < 1776 then if h6 : i.val < 1775 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1774, of_decide_eq_true rfl⟩).symm (satisfies1774 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1775, of_decide_eq_true rfl⟩).symm (satisfies1775 X) else if h6 : i.val < 1777 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1776, of_decide_eq_true rfl⟩).symm (satisfies1776 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1777, of_decide_eq_true rfl⟩).symm (satisfies1777 X) else if h3 : i.val < 1786 then if h4 : i.val < 1782 then if h5 : i.val < 1780 then if h6 : i.val < 1779 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1778, of_decide_eq_true rfl⟩).symm (satisfies1778 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1779, of_decide_eq_true rfl⟩).symm (satisfies1779 X) else if h6 : i.val < 1781 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1780, of_decide_eq_true rfl⟩).symm (satisfies1780 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1781, of_decide_eq_true rfl⟩).symm (satisfies1781 X) else if h5 : i.val < 1784 then if h6 : i.val < 1783 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1782, of_decide_eq_true rfl⟩).symm (satisfies1782 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1783, of_decide_eq_true rfl⟩).symm (satisfies1783 X) else if h6 : i.val < 1785 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1784, of_decide_eq_true rfl⟩).symm (satisfies1784 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1785, of_decide_eq_true rfl⟩).symm (satisfies1785 X) else if h4 : i.val < 1790 then if h5 : i.val < 1788 then if h6 : i.val < 1787 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1786, of_decide_eq_true rfl⟩).symm (satisfies1786 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1787, of_decide_eq_true rfl⟩).symm (satisfies1787 X) else if h6 : i.val < 1789 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1788, of_decide_eq_true rfl⟩).symm (satisfies1788 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1789, of_decide_eq_true rfl⟩).symm (satisfies1789 X) else if h5 : i.val < 1792 then if h6 : i.val < 1791 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1790, of_decide_eq_true rfl⟩).symm (satisfies1790 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1791, of_decide_eq_true rfl⟩).symm (satisfies1791 X) else if h6 : i.val < 1793 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1792, of_decide_eq_true rfl⟩).symm (satisfies1792 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨1793, of_decide_eq_true rfl⟩).symm (satisfies1793 X) else if h1 : i.val < 1826 then if h2 : i.val < 1810 then if h3 : i.val < 1802 then if h4 : i.val < 1798 then if h5 : i.val < 1796 then if h6 : i.val < 1795 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨1794, of_decide_eq_true rfl⟩).symm (satisfies1794 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1795, of_decide_eq_true rfl⟩).symm (satisfies1795 X) else if h6 : i.val < 1797 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1796, of_decide_eq_true rfl⟩).symm (satisfies1796 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1797, of_decide_eq_true rfl⟩).symm (satisfies1797 X) else if h5 : i.val < 1800 then if h6 : i.val < 1799 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1798, of_decide_eq_true rfl⟩).symm (satisfies1798 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1799, of_decide_eq_true rfl⟩).symm (satisfies1799 X) else if h6 : i.val < 1801 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1800, of_decide_eq_true rfl⟩).symm (satisfies1800 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1801, of_decide_eq_true rfl⟩).symm (satisfies1801 X) else if h4 : i.val < 1806 then if h5 : i.val < 1804 then if h6 : i.val < 1803 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1802, of_decide_eq_true rfl⟩).symm (satisfies1802 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1803, of_decide_eq_true rfl⟩).symm (satisfies1803 X) else if h6 : i.val < 1805 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1804, of_decide_eq_true rfl⟩).symm (satisfies1804 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1805, of_decide_eq_true rfl⟩).symm (satisfies1805 X) else if h5 : i.val < 1808 then if h6 : i.val < 1807 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1806, of_decide_eq_true rfl⟩).symm (satisfies1806 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1807, of_decide_eq_true rfl⟩).symm (satisfies1807 X) else if h6 : i.val < 1809 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1808, of_decide_eq_true rfl⟩).symm (satisfies1808 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1809, of_decide_eq_true rfl⟩).symm (satisfies1809 X) else if h3 : i.val < 1818 then if h4 : i.val < 1814 then if h5 : i.val < 1812 then if h6 : i.val < 1811 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1810, of_decide_eq_true rfl⟩).symm (satisfies1810 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1811, of_decide_eq_true rfl⟩).symm (satisfies1811 X) else if h6 : i.val < 1813 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1812, of_decide_eq_true rfl⟩).symm (satisfies1812 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1813, of_decide_eq_true rfl⟩).symm (satisfies1813 X) else if h5 : i.val < 1816 then if h6 : i.val < 1815 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1814, of_decide_eq_true rfl⟩).symm (satisfies1814 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1815, of_decide_eq_true rfl⟩).symm (satisfies1815 X) else if h6 : i.val < 1817 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1816, of_decide_eq_true rfl⟩).symm (satisfies1816 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1817, of_decide_eq_true rfl⟩).symm (satisfies1817 X) else if h4 : i.val < 1822 then if h5 : i.val < 1820 then if h6 : i.val < 1819 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1818, of_decide_eq_true rfl⟩).symm (satisfies1818 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1819, of_decide_eq_true rfl⟩).symm (satisfies1819 X) else if h6 : i.val < 1821 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1820, of_decide_eq_true rfl⟩).symm (satisfies1820 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1821, of_decide_eq_true rfl⟩).symm (satisfies1821 X) else if h5 : i.val < 1824 then if h6 : i.val < 1823 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1822, of_decide_eq_true rfl⟩).symm (satisfies1822 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1823, of_decide_eq_true rfl⟩).symm (satisfies1823 X) else if h6 : i.val < 1825 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1824, of_decide_eq_true rfl⟩).symm (satisfies1824 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1825, of_decide_eq_true rfl⟩).symm (satisfies1825 X) else if h2 : i.val < 1842 then if h3 : i.val < 1834 then if h4 : i.val < 1830 then if h5 : i.val < 1828 then if h6 : i.val < 1827 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨1826, of_decide_eq_true rfl⟩).symm (satisfies1826 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1827, of_decide_eq_true rfl⟩).symm (satisfies1827 X) else if h6 : i.val < 1829 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1828, of_decide_eq_true rfl⟩).symm (satisfies1828 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1829, of_decide_eq_true rfl⟩).symm (satisfies1829 X) else if h5 : i.val < 1832 then if h6 : i.val < 1831 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1830, of_decide_eq_true rfl⟩).symm (satisfies1830 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1831, of_decide_eq_true rfl⟩).symm (satisfies1831 X) else if h6 : i.val < 1833 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1832, of_decide_eq_true rfl⟩).symm (satisfies1832 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1833, of_decide_eq_true rfl⟩).symm (satisfies1833 X) else if h4 : i.val < 1838 then if h5 : i.val < 1836 then if h6 : i.val < 1835 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1834, of_decide_eq_true rfl⟩).symm (satisfies1834 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1835, of_decide_eq_true rfl⟩).symm (satisfies1835 X) else if h6 : i.val < 1837 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1836, of_decide_eq_true rfl⟩).symm (satisfies1836 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1837, of_decide_eq_true rfl⟩).symm (satisfies1837 X) else if h5 : i.val < 1840 then if h6 : i.val < 1839 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1838, of_decide_eq_true rfl⟩).symm (satisfies1838 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1839, of_decide_eq_true rfl⟩).symm (satisfies1839 X) else if h6 : i.val < 1841 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1840, of_decide_eq_true rfl⟩).symm (satisfies1840 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1841, of_decide_eq_true rfl⟩).symm (satisfies1841 X) else if h3 : i.val < 1850 then if h4 : i.val < 1846 then if h5 : i.val < 1844 then if h6 : i.val < 1843 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1842, of_decide_eq_true rfl⟩).symm (satisfies1842 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1843, of_decide_eq_true rfl⟩).symm (satisfies1843 X) else if h6 : i.val < 1845 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1844, of_decide_eq_true rfl⟩).symm (satisfies1844 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1845, of_decide_eq_true rfl⟩).symm (satisfies1845 X) else if h5 : i.val < 1848 then if h6 : i.val < 1847 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1846, of_decide_eq_true rfl⟩).symm (satisfies1846 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1847, of_decide_eq_true rfl⟩).symm (satisfies1847 X) else if h6 : i.val < 1849 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1848, of_decide_eq_true rfl⟩).symm (satisfies1848 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1849, of_decide_eq_true rfl⟩).symm (satisfies1849 X) else if h4 : i.val < 1854 then if h5 : i.val < 1852 then if h6 : i.val < 1851 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1850, of_decide_eq_true rfl⟩).symm (satisfies1850 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1851, of_decide_eq_true rfl⟩).symm (satisfies1851 X) else if h6 : i.val < 1853 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1852, of_decide_eq_true rfl⟩).symm (satisfies1852 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1853, of_decide_eq_true rfl⟩).symm (satisfies1853 X) else if h5 : i.val < 1856 then if h6 : i.val < 1855 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1854, of_decide_eq_true rfl⟩).symm (satisfies1854 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1855, of_decide_eq_true rfl⟩).symm (satisfies1855 X) else if h6 : i.val < 1857 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1856, of_decide_eq_true rfl⟩).symm (satisfies1856 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨1857, of_decide_eq_true rfl⟩).symm (satisfies1857 X)
private theorem chunk1 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 1858 ≤ i.val) (hhi : i.val < 1986) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 1922 then if h1 : i.val < 1890 then if h2 : i.val < 1874 then if h3 : i.val < 1866 then if h4 : i.val < 1862 then if h5 : i.val < 1860 then if h6 : i.val < 1859 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨1858, of_decide_eq_true rfl⟩).symm (satisfies1858 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1859, of_decide_eq_true rfl⟩).symm (satisfies1859 X) else if h6 : i.val < 1861 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1860, of_decide_eq_true rfl⟩).symm (satisfies1860 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1861, of_decide_eq_true rfl⟩).symm (satisfies1861 X) else if h5 : i.val < 1864 then if h6 : i.val < 1863 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1862, of_decide_eq_true rfl⟩).symm (satisfies1862 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1863, of_decide_eq_true rfl⟩).symm (satisfies1863 X) else if h6 : i.val < 1865 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1864, of_decide_eq_true rfl⟩).symm (satisfies1864 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1865, of_decide_eq_true rfl⟩).symm (satisfies1865 X) else if h4 : i.val < 1870 then if h5 : i.val < 1868 then if h6 : i.val < 1867 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1866, of_decide_eq_true rfl⟩).symm (satisfies1866 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1867, of_decide_eq_true rfl⟩).symm (satisfies1867 X) else if h6 : i.val < 1869 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1868, of_decide_eq_true rfl⟩).symm (satisfies1868 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1869, of_decide_eq_true rfl⟩).symm (satisfies1869 X) else if h5 : i.val < 1872 then if h6 : i.val < 1871 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1870, of_decide_eq_true rfl⟩).symm (satisfies1870 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1871, of_decide_eq_true rfl⟩).symm (satisfies1871 X) else if h6 : i.val < 1873 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1872, of_decide_eq_true rfl⟩).symm (satisfies1872 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1873, of_decide_eq_true rfl⟩).symm (satisfies1873 X) else if h3 : i.val < 1882 then if h4 : i.val < 1878 then if h5 : i.val < 1876 then if h6 : i.val < 1875 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1874, of_decide_eq_true rfl⟩).symm (satisfies1874 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1875, of_decide_eq_true rfl⟩).symm (satisfies1875 X) else if h6 : i.val < 1877 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1876, of_decide_eq_true rfl⟩).symm (satisfies1876 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1877, of_decide_eq_true rfl⟩).symm (satisfies1877 X) else if h5 : i.val < 1880 then if h6 : i.val < 1879 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1878, of_decide_eq_true rfl⟩).symm (satisfies1878 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1879, of_decide_eq_true rfl⟩).symm (satisfies1879 X) else if h6 : i.val < 1881 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1880, of_decide_eq_true rfl⟩).symm (satisfies1880 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1881, of_decide_eq_true rfl⟩).symm (satisfies1881 X) else if h4 : i.val < 1886 then if h5 : i.val < 1884 then if h6 : i.val < 1883 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1882, of_decide_eq_true rfl⟩).symm (satisfies1882 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1883, of_decide_eq_true rfl⟩).symm (satisfies1883 X) else if h6 : i.val < 1885 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1884, of_decide_eq_true rfl⟩).symm (satisfies1884 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1885, of_decide_eq_true rfl⟩).symm (satisfies1885 X) else if h5 : i.val < 1888 then if h6 : i.val < 1887 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1886, of_decide_eq_true rfl⟩).symm (satisfies1886 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1887, of_decide_eq_true rfl⟩).symm (satisfies1887 X) else if h6 : i.val < 1889 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1888, of_decide_eq_true rfl⟩).symm (satisfies1888 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1889, of_decide_eq_true rfl⟩).symm (satisfies1889 X) else if h2 : i.val < 1906 then if h3 : i.val < 1898 then if h4 : i.val < 1894 then if h5 : i.val < 1892 then if h6 : i.val < 1891 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨1890, of_decide_eq_true rfl⟩).symm (satisfies1890 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1891, of_decide_eq_true rfl⟩).symm (satisfies1891 X) else if h6 : i.val < 1893 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1892, of_decide_eq_true rfl⟩).symm (satisfies1892 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1893, of_decide_eq_true rfl⟩).symm (satisfies1893 X) else if h5 : i.val < 1896 then if h6 : i.val < 1895 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1894, of_decide_eq_true rfl⟩).symm (satisfies1894 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1895, of_decide_eq_true rfl⟩).symm (satisfies1895 X) else if h6 : i.val < 1897 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1896, of_decide_eq_true rfl⟩).symm (satisfies1896 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1897, of_decide_eq_true rfl⟩).symm (satisfies1897 X) else if h4 : i.val < 1902 then if h5 : i.val < 1900 then if h6 : i.val < 1899 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1898, of_decide_eq_true rfl⟩).symm (satisfies1898 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1899, of_decide_eq_true rfl⟩).symm (satisfies1899 X) else if h6 : i.val < 1901 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1900, of_decide_eq_true rfl⟩).symm (satisfies1900 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1901, of_decide_eq_true rfl⟩).symm (satisfies1901 X) else if h5 : i.val < 1904 then if h6 : i.val < 1903 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1902, of_decide_eq_true rfl⟩).symm (satisfies1902 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1903, of_decide_eq_true rfl⟩).symm (satisfies1903 X) else if h6 : i.val < 1905 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1904, of_decide_eq_true rfl⟩).symm (satisfies1904 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1905, of_decide_eq_true rfl⟩).symm (satisfies1905 X) else if h3 : i.val < 1914 then if h4 : i.val < 1910 then if h5 : i.val < 1908 then if h6 : i.val < 1907 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1906, of_decide_eq_true rfl⟩).symm (satisfies1906 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1907, of_decide_eq_true rfl⟩).symm (satisfies1907 X) else if h6 : i.val < 1909 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1908, of_decide_eq_true rfl⟩).symm (satisfies1908 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1909, of_decide_eq_true rfl⟩).symm (satisfies1909 X) else if h5 : i.val < 1912 then if h6 : i.val < 1911 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1910, of_decide_eq_true rfl⟩).symm (satisfies1910 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1911, of_decide_eq_true rfl⟩).symm (satisfies1911 X) else if h6 : i.val < 1913 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1912, of_decide_eq_true rfl⟩).symm (satisfies1912 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1913, of_decide_eq_true rfl⟩).symm (satisfies1913 X) else if h4 : i.val < 1918 then if h5 : i.val < 1916 then if h6 : i.val < 1915 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1914, of_decide_eq_true rfl⟩).symm (satisfies1914 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1915, of_decide_eq_true rfl⟩).symm (satisfies1915 X) else if h6 : i.val < 1917 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1916, of_decide_eq_true rfl⟩).symm (satisfies1916 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1917, of_decide_eq_true rfl⟩).symm (satisfies1917 X) else if h5 : i.val < 1920 then if h6 : i.val < 1919 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1918, of_decide_eq_true rfl⟩).symm (satisfies1918 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1919, of_decide_eq_true rfl⟩).symm (satisfies1919 X) else if h6 : i.val < 1921 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1920, of_decide_eq_true rfl⟩).symm (satisfies1920 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨1921, of_decide_eq_true rfl⟩).symm (satisfies1921 X) else if h1 : i.val < 1954 then if h2 : i.val < 1938 then if h3 : i.val < 1930 then if h4 : i.val < 1926 then if h5 : i.val < 1924 then if h6 : i.val < 1923 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨1922, of_decide_eq_true rfl⟩).symm (satisfies1922 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1923, of_decide_eq_true rfl⟩).symm (satisfies1923 X) else if h6 : i.val < 1925 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1924, of_decide_eq_true rfl⟩).symm (satisfies1924 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1925, of_decide_eq_true rfl⟩).symm (satisfies1925 X) else if h5 : i.val < 1928 then if h6 : i.val < 1927 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1926, of_decide_eq_true rfl⟩).symm (satisfies1926 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1927, of_decide_eq_true rfl⟩).symm (satisfies1927 X) else if h6 : i.val < 1929 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1928, of_decide_eq_true rfl⟩).symm (satisfies1928 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1929, of_decide_eq_true rfl⟩).symm (satisfies1929 X) else if h4 : i.val < 1934 then if h5 : i.val < 1932 then if h6 : i.val < 1931 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1930, of_decide_eq_true rfl⟩).symm (satisfies1930 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1931, of_decide_eq_true rfl⟩).symm (satisfies1931 X) else if h6 : i.val < 1933 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1932, of_decide_eq_true rfl⟩).symm (satisfies1932 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1933, of_decide_eq_true rfl⟩).symm (satisfies1933 X) else if h5 : i.val < 1936 then if h6 : i.val < 1935 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1934, of_decide_eq_true rfl⟩).symm (satisfies1934 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1935, of_decide_eq_true rfl⟩).symm (satisfies1935 X) else if h6 : i.val < 1937 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1936, of_decide_eq_true rfl⟩).symm (satisfies1936 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1937, of_decide_eq_true rfl⟩).symm (satisfies1937 X) else if h3 : i.val < 1946 then if h4 : i.val < 1942 then if h5 : i.val < 1940 then if h6 : i.val < 1939 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1938, of_decide_eq_true rfl⟩).symm (satisfies1938 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1939, of_decide_eq_true rfl⟩).symm (satisfies1939 X) else if h6 : i.val < 1941 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1940, of_decide_eq_true rfl⟩).symm (satisfies1940 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1941, of_decide_eq_true rfl⟩).symm (satisfies1941 X) else if h5 : i.val < 1944 then if h6 : i.val < 1943 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1942, of_decide_eq_true rfl⟩).symm (satisfies1942 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1943, of_decide_eq_true rfl⟩).symm (satisfies1943 X) else if h6 : i.val < 1945 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1944, of_decide_eq_true rfl⟩).symm (satisfies1944 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1945, of_decide_eq_true rfl⟩).symm (satisfies1945 X) else if h4 : i.val < 1950 then if h5 : i.val < 1948 then if h6 : i.val < 1947 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1946, of_decide_eq_true rfl⟩).symm (satisfies1946 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1947, of_decide_eq_true rfl⟩).symm (satisfies1947 X) else if h6 : i.val < 1949 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1948, of_decide_eq_true rfl⟩).symm (satisfies1948 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1949, of_decide_eq_true rfl⟩).symm (satisfies1949 X) else if h5 : i.val < 1952 then if h6 : i.val < 1951 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1950, of_decide_eq_true rfl⟩).symm (satisfies1950 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1951, of_decide_eq_true rfl⟩).symm (satisfies1951 X) else if h6 : i.val < 1953 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1952, of_decide_eq_true rfl⟩).symm (satisfies1952 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1953, of_decide_eq_true rfl⟩).symm (satisfies1953 X) else if h2 : i.val < 1970 then if h3 : i.val < 1962 then if h4 : i.val < 1958 then if h5 : i.val < 1956 then if h6 : i.val < 1955 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨1954, of_decide_eq_true rfl⟩).symm (satisfies1954 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1955, of_decide_eq_true rfl⟩).symm (satisfies1955 X) else if h6 : i.val < 1957 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1956, of_decide_eq_true rfl⟩).symm (satisfies1956 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1957, of_decide_eq_true rfl⟩).symm (satisfies1957 X) else if h5 : i.val < 1960 then if h6 : i.val < 1959 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1958, of_decide_eq_true rfl⟩).symm (satisfies1958 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1959, of_decide_eq_true rfl⟩).symm (satisfies1959 X) else if h6 : i.val < 1961 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1960, of_decide_eq_true rfl⟩).symm (satisfies1960 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1961, of_decide_eq_true rfl⟩).symm (satisfies1961 X) else if h4 : i.val < 1966 then if h5 : i.val < 1964 then if h6 : i.val < 1963 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1962, of_decide_eq_true rfl⟩).symm (satisfies1962 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1963, of_decide_eq_true rfl⟩).symm (satisfies1963 X) else if h6 : i.val < 1965 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1964, of_decide_eq_true rfl⟩).symm (satisfies1964 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1965, of_decide_eq_true rfl⟩).symm (satisfies1965 X) else if h5 : i.val < 1968 then if h6 : i.val < 1967 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1966, of_decide_eq_true rfl⟩).symm (satisfies1966 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1967, of_decide_eq_true rfl⟩).symm (satisfies1967 X) else if h6 : i.val < 1969 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1968, of_decide_eq_true rfl⟩).symm (satisfies1968 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1969, of_decide_eq_true rfl⟩).symm (satisfies1969 X) else if h3 : i.val < 1978 then if h4 : i.val < 1974 then if h5 : i.val < 1972 then if h6 : i.val < 1971 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1970, of_decide_eq_true rfl⟩).symm (satisfies1970 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1971, of_decide_eq_true rfl⟩).symm (satisfies1971 X) else if h6 : i.val < 1973 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1972, of_decide_eq_true rfl⟩).symm (satisfies1972 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1973, of_decide_eq_true rfl⟩).symm (satisfies1973 X) else if h5 : i.val < 1976 then if h6 : i.val < 1975 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1974, of_decide_eq_true rfl⟩).symm (satisfies1974 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1975, of_decide_eq_true rfl⟩).symm (satisfies1975 X) else if h6 : i.val < 1977 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1976, of_decide_eq_true rfl⟩).symm (satisfies1976 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1977, of_decide_eq_true rfl⟩).symm (satisfies1977 X) else if h4 : i.val < 1982 then if h5 : i.val < 1980 then if h6 : i.val < 1979 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1978, of_decide_eq_true rfl⟩).symm (satisfies1978 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1979, of_decide_eq_true rfl⟩).symm (satisfies1979 X) else if h6 : i.val < 1981 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1980, of_decide_eq_true rfl⟩).symm (satisfies1980 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1981, of_decide_eq_true rfl⟩).symm (satisfies1981 X) else if h5 : i.val < 1984 then if h6 : i.val < 1983 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1982, of_decide_eq_true rfl⟩).symm (satisfies1982 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1983, of_decide_eq_true rfl⟩).symm (satisfies1983 X) else if h6 : i.val < 1985 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1984, of_decide_eq_true rfl⟩).symm (satisfies1984 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨1985, of_decide_eq_true rfl⟩).symm (satisfies1985 X)
private theorem chunk2 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 1986 ≤ i.val) (hhi : i.val < 2076) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 2031 then if h1 : i.val < 2008 then if h2 : i.val < 1997 then if h3 : i.val < 1991 then if h4 : i.val < 1988 then if h5 : i.val < 1987 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) hlo) : i = ⟨1986, of_decide_eq_true rfl⟩).symm (satisfies1986 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨1987, of_decide_eq_true rfl⟩).symm (satisfies1987 X) else if h5 : i.val < 1989 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1988, of_decide_eq_true rfl⟩).symm (satisfies1988 X) else if h6 : i.val < 1990 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1989, of_decide_eq_true rfl⟩).symm (satisfies1989 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1990, of_decide_eq_true rfl⟩).symm (satisfies1990 X) else if h4 : i.val < 1994 then if h5 : i.val < 1992 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1991, of_decide_eq_true rfl⟩).symm (satisfies1991 X) else if h6 : i.val < 1993 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1992, of_decide_eq_true rfl⟩).symm (satisfies1992 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1993, of_decide_eq_true rfl⟩).symm (satisfies1993 X) else if h5 : i.val < 1995 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1994, of_decide_eq_true rfl⟩).symm (satisfies1994 X) else if h6 : i.val < 1996 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1995, of_decide_eq_true rfl⟩).symm (satisfies1995 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1996, of_decide_eq_true rfl⟩).symm (satisfies1996 X) else if h3 : i.val < 2002 then if h4 : i.val < 1999 then if h5 : i.val < 1998 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨1997, of_decide_eq_true rfl⟩).symm (satisfies1997 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨1998, of_decide_eq_true rfl⟩).symm (satisfies1998 X) else if h5 : i.val < 2000 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1999, of_decide_eq_true rfl⟩).symm (satisfies1999 X) else if h6 : i.val < 2001 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2000, of_decide_eq_true rfl⟩).symm (satisfies2000 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2001, of_decide_eq_true rfl⟩).symm (satisfies2001 X) else if h4 : i.val < 2005 then if h5 : i.val < 2003 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2002, of_decide_eq_true rfl⟩).symm (satisfies2002 X) else if h6 : i.val < 2004 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2003, of_decide_eq_true rfl⟩).symm (satisfies2003 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2004, of_decide_eq_true rfl⟩).symm (satisfies2004 X) else if h5 : i.val < 2006 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2005, of_decide_eq_true rfl⟩).symm (satisfies2005 X) else if h6 : i.val < 2007 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2006, of_decide_eq_true rfl⟩).symm (satisfies2006 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨2007, of_decide_eq_true rfl⟩).symm (satisfies2007 X) else if h2 : i.val < 2019 then if h3 : i.val < 2013 then if h4 : i.val < 2010 then if h5 : i.val < 2009 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨2008, of_decide_eq_true rfl⟩).symm (satisfies2008 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2009, of_decide_eq_true rfl⟩).symm (satisfies2009 X) else if h5 : i.val < 2011 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2010, of_decide_eq_true rfl⟩).symm (satisfies2010 X) else if h6 : i.val < 2012 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2011, of_decide_eq_true rfl⟩).symm (satisfies2011 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2012, of_decide_eq_true rfl⟩).symm (satisfies2012 X) else if h4 : i.val < 2016 then if h5 : i.val < 2014 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2013, of_decide_eq_true rfl⟩).symm (satisfies2013 X) else if h6 : i.val < 2015 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2014, of_decide_eq_true rfl⟩).symm (satisfies2014 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2015, of_decide_eq_true rfl⟩).symm (satisfies2015 X) else if h5 : i.val < 2017 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2016, of_decide_eq_true rfl⟩).symm (satisfies2016 X) else if h6 : i.val < 2018 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2017, of_decide_eq_true rfl⟩).symm (satisfies2017 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2018, of_decide_eq_true rfl⟩).symm (satisfies2018 X) else if h3 : i.val < 2025 then if h4 : i.val < 2022 then if h5 : i.val < 2020 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨2019, of_decide_eq_true rfl⟩).symm (satisfies2019 X) else if h6 : i.val < 2021 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2020, of_decide_eq_true rfl⟩).symm (satisfies2020 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2021, of_decide_eq_true rfl⟩).symm (satisfies2021 X) else if h5 : i.val < 2023 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2022, of_decide_eq_true rfl⟩).symm (satisfies2022 X) else if h6 : i.val < 2024 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2023, of_decide_eq_true rfl⟩).symm (satisfies2023 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2024, of_decide_eq_true rfl⟩).symm (satisfies2024 X) else if h4 : i.val < 2028 then if h5 : i.val < 2026 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2025, of_decide_eq_true rfl⟩).symm (satisfies2025 X) else if h6 : i.val < 2027 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2026, of_decide_eq_true rfl⟩).symm (satisfies2026 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2027, of_decide_eq_true rfl⟩).symm (satisfies2027 X) else if h5 : i.val < 2029 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2028, of_decide_eq_true rfl⟩).symm (satisfies2028 X) else if h6 : i.val < 2030 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2029, of_decide_eq_true rfl⟩).symm (satisfies2029 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨2030, of_decide_eq_true rfl⟩).symm (satisfies2030 X) else if h1 : i.val < 2053 then if h2 : i.val < 2042 then if h3 : i.val < 2036 then if h4 : i.val < 2033 then if h5 : i.val < 2032 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h0)) : i = ⟨2031, of_decide_eq_true rfl⟩).symm (satisfies2031 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2032, of_decide_eq_true rfl⟩).symm (satisfies2032 X) else if h5 : i.val < 2034 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2033, of_decide_eq_true rfl⟩).symm (satisfies2033 X) else if h6 : i.val < 2035 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2034, of_decide_eq_true rfl⟩).symm (satisfies2034 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2035, of_decide_eq_true rfl⟩).symm (satisfies2035 X) else if h4 : i.val < 2039 then if h5 : i.val < 2037 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2036, of_decide_eq_true rfl⟩).symm (satisfies2036 X) else if h6 : i.val < 2038 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2037, of_decide_eq_true rfl⟩).symm (satisfies2037 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2038, of_decide_eq_true rfl⟩).symm (satisfies2038 X) else if h5 : i.val < 2040 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2039, of_decide_eq_true rfl⟩).symm (satisfies2039 X) else if h6 : i.val < 2041 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2040, of_decide_eq_true rfl⟩).symm (satisfies2040 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2041, of_decide_eq_true rfl⟩).symm (satisfies2041 X) else if h3 : i.val < 2047 then if h4 : i.val < 2044 then if h5 : i.val < 2043 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨2042, of_decide_eq_true rfl⟩).symm (satisfies2042 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2043, of_decide_eq_true rfl⟩).symm (satisfies2043 X) else if h5 : i.val < 2045 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2044, of_decide_eq_true rfl⟩).symm (satisfies2044 X) else if h6 : i.val < 2046 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2045, of_decide_eq_true rfl⟩).symm (satisfies2045 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2046, of_decide_eq_true rfl⟩).symm (satisfies2046 X) else if h4 : i.val < 2050 then if h5 : i.val < 2048 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2047, of_decide_eq_true rfl⟩).symm (satisfies2047 X) else if h6 : i.val < 2049 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2048, of_decide_eq_true rfl⟩).symm (satisfies2048 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2049, of_decide_eq_true rfl⟩).symm (satisfies2049 X) else if h5 : i.val < 2051 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2050, of_decide_eq_true rfl⟩).symm (satisfies2050 X) else if h6 : i.val < 2052 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2051, of_decide_eq_true rfl⟩).symm (satisfies2051 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨2052, of_decide_eq_true rfl⟩).symm (satisfies2052 X) else if h2 : i.val < 2064 then if h3 : i.val < 2058 then if h4 : i.val < 2055 then if h5 : i.val < 2054 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨2053, of_decide_eq_true rfl⟩).symm (satisfies2053 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2054, of_decide_eq_true rfl⟩).symm (satisfies2054 X) else if h5 : i.val < 2056 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2055, of_decide_eq_true rfl⟩).symm (satisfies2055 X) else if h6 : i.val < 2057 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2056, of_decide_eq_true rfl⟩).symm (satisfies2056 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2057, of_decide_eq_true rfl⟩).symm (satisfies2057 X) else if h4 : i.val < 2061 then if h5 : i.val < 2059 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2058, of_decide_eq_true rfl⟩).symm (satisfies2058 X) else if h6 : i.val < 2060 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2059, of_decide_eq_true rfl⟩).symm (satisfies2059 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2060, of_decide_eq_true rfl⟩).symm (satisfies2060 X) else if h5 : i.val < 2062 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2061, of_decide_eq_true rfl⟩).symm (satisfies2061 X) else if h6 : i.val < 2063 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2062, of_decide_eq_true rfl⟩).symm (satisfies2062 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2063, of_decide_eq_true rfl⟩).symm (satisfies2063 X) else if h3 : i.val < 2070 then if h4 : i.val < 2067 then if h5 : i.val < 2065 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨2064, of_decide_eq_true rfl⟩).symm (satisfies2064 X) else if h6 : i.val < 2066 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2065, of_decide_eq_true rfl⟩).symm (satisfies2065 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2066, of_decide_eq_true rfl⟩).symm (satisfies2066 X) else if h5 : i.val < 2068 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2067, of_decide_eq_true rfl⟩).symm (satisfies2067 X) else if h6 : i.val < 2069 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2068, of_decide_eq_true rfl⟩).symm (satisfies2068 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2069, of_decide_eq_true rfl⟩).symm (satisfies2069 X) else if h4 : i.val < 2073 then if h5 : i.val < 2071 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2070, of_decide_eq_true rfl⟩).symm (satisfies2070 X) else if h6 : i.val < 2072 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2071, of_decide_eq_true rfl⟩).symm (satisfies2071 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2072, of_decide_eq_true rfl⟩).symm (satisfies2072 X) else if h5 : i.val < 2074 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2073, of_decide_eq_true rfl⟩).symm (satisfies2073 X) else if h6 : i.val < 2075 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2074, of_decide_eq_true rfl⟩).symm (satisfies2074 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨2075, of_decide_eq_true rfl⟩).symm (satisfies2075 X)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Clause satisfaction for canonical clauses in `[1730, 2076)`. -/
theorem satisfies_shard (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 1730 ≤ i.val) (hhi : i.val < 2076) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 1858 then chunk0 X i hlo h0 else if h1 : i.val < 1986 then chunk1 X i (Nat.not_lt.mp h0) h1 else chunk2 X i (Nat.not_lt.mp h1) hhi
end TopologyByExample.Generated.StudyTheory.Shard05
