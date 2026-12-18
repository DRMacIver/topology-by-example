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
import TopologyByExample.Cardinals.Basic
import TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
import TopologyByExample.ForbiddenTriples.SeparationUniform
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.CWThetaProductsCircle
import TopologyByExample.Spaces.CWWild
import TopologyByExample.Spaces.CWWildCylinder
import TopologyByExample.Spaces.CWWildOrbits
import TopologyByExample.Spaces.StarMetrization
import TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.BinaryCW
import TopologyByExample.Theorems.CWAspherical
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.CWCompactTheorems
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWCoverEulerHSpace
import TopologyByExample.Theorems.CWGraphRank
import TopologyByExample.Theorems.CWHopf
import TopologyByExample.Theorems.CWLefschetz
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.CWSubmetrizable
import TopologyByExample.Theorems.CWTorsion
import TopologyByExample.Theorems.CWTorus
import TopologyByExample.Theorems.CWWhiteheadContractible
import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
import TopologyByExample.Theorems.ChaberCountablyCompact
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.CoherentFirstLocal
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CountableEndomorphisms
import TopologyByExample.Theorems.CountableExtent
import TopologyByExample.Theorems.CountablyCompactFullNormality
import TopologyByExample.Theorems.CountablyInfinite
import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CuratedHundredResolutions
import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DispersionLocallyConnectedObstructions
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DispersionT0
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryFrontierTheorems
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.EmbeddedArcs
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.EuclideanEmbedding
import TopologyByExample.Theorems.FiniteDimensionalSobriety
import TopologyByExample.Theorems.FiniteOrbitsRank
import TopologyByExample.Theorems.FiniteT0Biconnected
import TopologyByExample.Theorems.FirstCountableGroup
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.GeneralTopologyDefinitions
import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HarvestedImplications
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.MoreCompressions
import TopologyByExample.Theorems.NetworkExtensions
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.NoetherianSemiregular
import TopologyByExample.Theorems.OpenOrbitDomain
import TopologyByExample.Theorems.OpenProblemTheorems
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PathClasses
import TopologyByExample.Theorems.PathlessDegreeZero
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesOrderDim
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.PunctiformActions
import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.RealEmbeddings
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SeparableCompression
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SmallPropertySets
import TopologyByExample.Theorems.StronglyConnectedHomology
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.TriageBatch2Theorems
import TopologyByExample.Theorems.TriageBatch3Theorems
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.TriageBatch6Theorems
import TopologyByExample.Theorems.TripleCW
import TopologyByExample.Theorems.TripleCuts
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WGroupEmbeddings
import TopologyByExample.Theorems.WeightBounds

/-!
# Shared study theory proof shard 02 (clauses 692..1037)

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
namespace TopologyByExample.Generated.StudyTheory.Shard02
universe u
open Set Filter Topology Cardinal
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule692 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.WellFilteredSpace X] [LocallyCompactSpace X] :
    PrespectralSpace X :=
    TopologyByExample.prespectralSpace_of_countable_of_wellFiltered_of_locallyCompact
private theorem clause692 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.WellFilteredSpace X) ∨ ¬(LocallyCompactSpace X) ∨ (PrespectralSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WellFilteredSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h2 ↦ Or.inr (@rule692 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies692 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause692 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule693 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.WellFilteredSpace X] [LocallyCompactSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.OpenProblemTheorems.firstCountableTopology_of_countable_wellFiltered_locallyCompact
private theorem clause693 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.WellFilteredSpace X) ∨ ¬(LocallyCompactSpace X) ∨ (FirstCountableTopology X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WellFilteredSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h2 ↦ Or.inr (@rule693 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies693 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause693 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule694 (X : Type u) [TopologicalSpace X] [Countable X] [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T786 _ _ inferInstance hn inferInstance)
private theorem clause694 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule694 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies694 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause694 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule695 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.DieudonneCompleteSpace X] :
    CompactSpace X :=
    TopologyByExample.SatV2.compactSpace_of_countablyCompact_dieudonneComplete
private theorem clause695 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ ¬(TopologyByExample.DieudonneCompleteSpace X) ∨ (CompactSpace X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.DieudonneCompleteSpace X)).elim (fun h1 ↦ Or.inr (@rule695 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies695 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause695 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule696 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.DieudonneCompleteSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T336 _ _ inferInstance inferInstance hn)
private theorem clause696 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ ¬(TopologyByExample.DieudonneCompleteSpace X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.DieudonneCompleteSpace X)).elim (fun h1 ↦ Or.inr (@rule696 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies696 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause696 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule697 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.DieudonneCompleteSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T791 _ _ inferInstance inferInstance hn)
private theorem clause697 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ ¬(TopologyByExample.DieudonneCompleteSpace X) ∨ (TopologyByExample.LocallyRelativelyCompactSpace X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.DieudonneCompleteSpace X)).elim (fun h1 ↦ Or.inr (@rule697 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies697 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause697 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule698 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.FullyT4Space X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_countablyCompactSpace_of_fullyT4Space
private theorem clause698 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ ¬(TopologyByExample.FullyT4Space X) ∨ (CompactSpace X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FullyT4Space X)).elim (fun h1 ↦ Or.inr (@rule698 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies698 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause698 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule699 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] (h2 : IsGδ (Set.diagonal X)) :
    CompactSpace X :=
    TopologyByExample.SatG.compact_of_countablyCompact_gdelta_diagonal h2
private theorem clause699 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ ¬(IsGδ (Set.diagonal X)) ∨ (CompactSpace X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (IsGδ (Set.diagonal X))).elim (fun h1 ↦ Or.inr (@rule699 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies699 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause699 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule700 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance
private theorem clause700 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ (TopologyByExample.CountablyParacompactSpace X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule700 X t h0)) Or.inl
private theorem satisfies700 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause700 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule701 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_countablyCompactSpace
private theorem clause701 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule701 X t h0)) Or.inl
private theorem satisfies701 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause701 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule702 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.PseudocompactSpace X :=
    inferInstance
private theorem clause702 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ (TopologyByExample.PseudocompactSpace X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule702 X t h0)) Or.inl
private theorem satisfies702 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause702 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule703 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.MetaLindelofSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_meta
private theorem clause703 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ ¬(TopologyByExample.MetaLindelofSpace X) ∨ (CompactSpace X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.MetaLindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule703 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies703 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause703 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule704 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T706 _ _ inferInstance hn h2)
private theorem clause704 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .fin .sequence X)).elim (fun h1 ↦ Or.inr (@rule704 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies704 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause704 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule705 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T617 _ _ inferInstance hn h2)
private theorem clause705 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.CompactTests.Hemicompact X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule705 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies705 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause705 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule706 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.PartitionTopologySpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T652 _ _ inferInstance hn inferInstance)
private theorem clause706 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ ¬(TopologyByExample.PartitionTopologySpace X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PartitionTopologySpace X)).elim (fun h1 ↦ Or.inr (@rule706 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies706 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause706 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule707 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
private theorem clause707 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ ¬(PerfectlyNormalSpace X) ∨ (FirstCountableTopology X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PerfectlyNormalSpace X)).elim (fun h1 ↦ Or.inr (@rule707 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies707 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause707 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule708 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [RegularSpace X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_countablyCompact_of_gdeltaPoints h3
private theorem clause708 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ ¬(RegularSpace X) ∨ ¬(∀ x : X, IsGδ ({x} : Set X)) ∨ (FirstCountableTopology X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (∀ x : X, IsGδ ({x} : Set X))).elim (fun h2 ↦ Or.inr (@rule708 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies708 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause708 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule709 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [RegularSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_countablyCompactSpace_of_regularSpace
private theorem clause709 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ ¬(RegularSpace X) ∨ (BaireSpace X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr (@rule709 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies709 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause709 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule710 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace
private theorem clause710 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteBase X) ∨ (SecondCountableTopology X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteBase X)).elim (fun h1 ↦ Or.inr (@rule710 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies710 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause710 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule711 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_countablyCompact
private theorem clause711 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ (TopologyByExample.CountableNetwork X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h1 ↦ Or.inr (@rule711 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies711 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause711 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule712 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T496 _ _ inferInstance hn h2)
private theorem clause712 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .compact .one .history X) ∨ (TopologyByExample.LocallyRelativelyCompactSpace X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .compact .one .history X)).elim (fun h1 ↦ Or.inr (@rule712 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies712 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause712 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule713 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.SubmetacompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_submeta
private theorem clause713 (X : Type u) [t : TopologicalSpace X] : ¬(CountablyCompactSpace X) ∨ ¬(TopologyByExample.SubmetacompactSpace X) ∨ (CompactSpace X) :=
  (Classical.em (CountablyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SubmetacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule713 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies713 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨71, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause713 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule714 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) :
    Countable X :=
    TopologyByExample.countable_of_cardinalityAleph0 h1
private theorem clause714 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X = Cardinal.aleph0) ∨ (Countable X) :=
  (Classical.em (Cardinal.mk X = Cardinal.aleph0)).elim (fun h0 ↦ Or.inr (@rule714 X t h0)) Or.inl
private theorem satisfies714 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨72, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause714 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule715 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) :
    ¬(Finite X) :=
    TopologyByExample.not_finite_of_cardinalityAleph0 h1
private theorem clause715 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X = Cardinal.aleph0) ∨ ¬(Finite X) :=
  (Classical.em (Cardinal.mk X = Cardinal.aleph0)).elim (fun h0 ↦ Or.inr (@rule715 X t h0)) Or.inl
private theorem satisfies715 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨72, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause715 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule716 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) [TopologyByExample.KCSpace X] :
    ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T135 _ _ h1 inferInstance hn)
private theorem clause716 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X = Cardinal.aleph0) ∨ ¬(TopologyByExample.KCSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) :=
  (Classical.em (Cardinal.mk X = Cardinal.aleph0)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSpace X)).elim (fun h1 ↦ Or.inr (@rule716 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies716 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨72, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause716 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule717 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) [TopologyByExample.LocallyHausdorffSpace X] :
    ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T264 _ _ h1 inferInstance hn)
private theorem clause717 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X = Cardinal.aleph0) ∨ ¬(TopologyByExample.LocallyHausdorffSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) :=
  (Classical.em (Cardinal.mk X = Cardinal.aleph0)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule717 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies717 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨72, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause717 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule718 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.StronglyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T468 _ _ h1 hn h2)
private theorem clause718 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X = Cardinal.aleph0) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (Cardinal.mk X = Cardinal.aleph0)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule718 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies718 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨72, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause718 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule719 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] [PreirreducibleSpace X] :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace
private theorem clause719 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountablyParacompactSpace X) ∨ ¬(PreirreducibleSpace X) ∨ (CountablyCompactSpace X) :=
  (Classical.em (TopologyByExample.CountablyParacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr (@rule719 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies719 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨74, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause719 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule720 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    inferInstance
private theorem clause720 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountablyParacompactSpace X) ∨ (TopologyByExample.CountablyMetacompactSpace X) :=
  (Classical.em (TopologyByExample.CountablyParacompactSpace X)).elim (fun h0 ↦ Or.inr (@rule720 X t h0)) Or.inl
private theorem satisfies720 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨74, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause720 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule721 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    ParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T119 _ _ inferInstance h2 hn)
private theorem clause721 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountablyParacompactSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (ParacompactSpace X) :=
  (Classical.em (TopologyByExample.CountablyParacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h1 ↦ Or.inr (@rule721 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies721 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨74, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause721 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule722 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] [T2Space X] [SecondCountableTopology X] [TopologyByExample.AbelianHomeomorphismGroup X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
    TopologyByExample.HomeoGroups.punctiform_abelian_nowhere h5
private theorem clause722 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(T2Space X) ∨ ¬(SecondCountableTopology X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.NowhereLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h4 ↦ Or.inr (@rule722 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies722 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause722 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule723 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] [T2Space X] [SecondCountableTopology X] [TopologyByExample.CountableHomeomorphismGroup X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
    TopologyByExample.HomeoGroups.punctiform_countableHomeo_nowhere h5
private theorem clause723 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(T2Space X) ∨ ¬(SecondCountableTopology X) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.NowhereLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h4 ↦ Or.inr (@rule723 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies723 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause723 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule724 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] [T2Space X] [SecondCountableTopology X] [TopologyByExample.TorsionHomeomorphismGroup X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
    TopologyByExample.HomeoGroups.punctiform_torsion_nowhere h5
private theorem clause724 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(T2Space X) ∨ ¬(SecondCountableTopology X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.NowhereLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h4 ↦ Or.inr (@rule724 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies724 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause724 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule725 (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] (h2 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    ¬(TopologyByExample.BasicallyDisconnectedSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T089 _ _ hn inferInstance h2)
private theorem clause725 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CutPointSpace X) ∨ ¬(TopologyByExample.FullyT4Space X ∧ T1Space X) ∨ ¬(TopologyByExample.BasicallyDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.CutPointSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FullyT4Space X ∧ T1Space X)).elim (fun h1 ↦ Or.inr (@rule725 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies725 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨76, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause725 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule726 (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    TopologyByExample.HasCutPoint X :=
    TopologyByExample.CutPointSpace.hasCutPoint
private theorem clause726 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CutPointSpace X) ∨ (TopologyByExample.HasCutPoint X) :=
  (Classical.em (TopologyByExample.CutPointSpace X)).elim (fun h0 ↦ Or.inr (@rule726 X t h0)) Or.inl
private theorem satisfies726 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨76, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause726 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule727 (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    T0Space X :=
    TopologyByExample.ForbiddenTriples.t0Space_of_cutPointSpace
private theorem clause727 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CutPointSpace X) ∨ (T0Space X) :=
  (Classical.em (TopologyByExample.CutPointSpace X)).elim (fun h0 ↦ Or.inr (@rule727 X t h0)) Or.inl
private theorem satisfies727 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨76, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause727 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule728 (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] [PerfectlyNormalSpace X] :
    ¬(TopologyByExample.BasicallyDisconnectedSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T219 _ _ hn inferInstance inferInstance)
private theorem clause728 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CutPointSpace X) ∨ ¬(PerfectlyNormalSpace X) ∨ ¬(TopologyByExample.BasicallyDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.CutPointSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PerfectlyNormalSpace X)).elim (fun h1 ↦ Or.inr (@rule728 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies728 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨76, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause728 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule729 (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T830 _ _ inferInstance hn h2)
private theorem clause729 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CutPointSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (TopologyByExample.CutPointSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h1 ↦ Or.inr (@rule729 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies729 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨76, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause729 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule730 (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T383 _ _ inferInstance hn inferInstance)
private theorem clause730 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CutPointSpace X) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) :=
  (Classical.em (TopologyByExample.CutPointSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule730 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies730 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨76, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause730 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule731 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.AsphericalSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.CWComplexes.cw_abelian_aspherical_torsionFreeHomology
private theorem clause731 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.AsphericalSpace X) ∨ ¬(TopologyByExample.AbelianFundamentalGroupSpace X) ∨ (TopologyByExample.TorsionFreeHomologySpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.AsphericalSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianFundamentalGroupSpace X)).elim (fun h4 ↦ Or.inr (@rule731 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies731 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause731 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule732 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.AsphericalSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] (h6 : ¬(ContractibleSpace X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
    TopologyByExample.CWComplexes.cw_abelian_aspherical_eulerZero h6
private theorem clause732 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.AsphericalSpace X) ∨ ¬(TopologyByExample.AbelianFundamentalGroupSpace X) ∨ (ContractibleSpace X) ∨ (TopologyByExample.EulerCharacteristicZeroSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.AsphericalSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianFundamentalGroupSpace X)).elim (fun h4 ↦ Or.inr ((Classical.em (ContractibleSpace X)).elim Or.inl (fun h5 ↦ Or.inr (@rule732 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies732 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause732 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule733 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.AsphericalSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] (h6 : ¬(Subsingleton X)) :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.CWComplexes.cw_abelian_aspherical_hSpace h6
private theorem clause733 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.AsphericalSpace X) ∨ ¬(TopologyByExample.AbelianFundamentalGroupSpace X) ∨ (Subsingleton X) ∨ (TopologyByExample.AdmitsHSpaceStructure X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.AsphericalSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianFundamentalGroupSpace X)).elim (fun h4 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h5 ↦ Or.inr (@rule733 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies733 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause733 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule734 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.AsphericalSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_aspherical_torsionFree
private theorem clause734 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.AsphericalSpace X) ∨ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.AsphericalSpace X)).elim (fun h3 ↦ Or.inr (@rule734 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies734 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause734 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule735 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] (h6 : ¬(Subsingleton X)) :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_abelian_hSpace h6
private theorem clause735 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.DimAtMostOneSpace X) ∨ ¬(TopologyByExample.AbelianFundamentalGroupSpace X) ∨ (Subsingleton X) ∨ (TopologyByExample.AdmitsHSpaceStructure X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DimAtMostOneSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianFundamentalGroupSpace X)).elim (fun h4 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h5 ↦ Or.inr (@rule735 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies735 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause735 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule736 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] (h6 : ¬(ContractibleSpace X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_abelian_eulerZero h6
private theorem clause736 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.DimAtMostOneSpace X) ∨ ¬(TopologyByExample.AbelianFundamentalGroupSpace X) ∨ (ContractibleSpace X) ∨ (TopologyByExample.EulerCharacteristicZeroSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DimAtMostOneSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianFundamentalGroupSpace X)).elim (fun h4 ↦ Or.inr ((Classical.em (ContractibleSpace X)).elim Or.inl (fun h5 ↦ Or.inr (@rule736 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies736 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause736 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule737 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [ContractibleSpace X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_contractible_fixedPointProperty
private theorem clause737 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(CompactSpace X) ∨ ¬(TopologyByExample.DimAtMostOneSpace X) ∨ ¬(ContractibleSpace X) ∨ (TopologyByExample.FixedPointProperty X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DimAtMostOneSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (ContractibleSpace X)).elim (fun h4 ↦ Or.inr (@rule737 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies737 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause737 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule738 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.EulerCharacteristicZeroSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_eulerZero_abelianPi1
private theorem clause738 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(CompactSpace X) ∨ ¬(TopologyByExample.DimAtMostOneSpace X) ∨ ¬(TopologyByExample.EulerCharacteristicZeroSpace X) ∨ (TopologyByExample.AbelianFundamentalGroupSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DimAtMostOneSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.EulerCharacteristicZeroSpace X)).elim (fun h4 ↦ Or.inr (@rule738 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies738 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause738 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule739 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.EulerCharacteristicZeroSpace X] :
    ¬(SimplyConnectedSpace X) :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_eulerZero_not_simplyConnected
private theorem clause739 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(CompactSpace X) ∨ ¬(TopologyByExample.DimAtMostOneSpace X) ∨ ¬(TopologyByExample.EulerCharacteristicZeroSpace X) ∨ ¬(SimplyConnectedSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DimAtMostOneSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.EulerCharacteristicZeroSpace X)).elim (fun h4 ↦ Or.inr (@rule739 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies739 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause739 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule740 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(Subsingleton X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_homogeneous_not_subsingleton_eulerZero h6
private theorem clause740 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(CompactSpace X) ∨ ¬(TopologyByExample.DimAtMostOneSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (Subsingleton X) ∨ (TopologyByExample.EulerCharacteristicZeroSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DimAtMostOneSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h4 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h5 ↦ Or.inr (@rule740 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies740 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause740 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule741 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(Subsingleton X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_homogeneous_not_subsingleton_admitsGroup h6
private theorem clause741 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(CompactSpace X) ∨ ¬(TopologyByExample.DimAtMostOneSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (Subsingleton X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DimAtMostOneSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h4 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h5 ↦ Or.inr (@rule741 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies741 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause741 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule742 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(Subsingleton X)) :
    ¬(SimplyConnectedSpace X) :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_homogeneous_not_subsingleton_not_simplyConnected h6
private theorem clause742 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(CompactSpace X) ∨ ¬(TopologyByExample.DimAtMostOneSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (Subsingleton X) ∨ ¬(SimplyConnectedSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DimAtMostOneSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h4 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h5 ↦ Or.inr (@rule742 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies742 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause742 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule743 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_aspherical
private theorem clause743 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(CompactSpace X) ∨ ¬(TopologyByExample.DimAtMostOneSpace X) ∨ (TopologyByExample.AsphericalSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DimAtMostOneSpace X)).elim (fun h3 ↦ Or.inr (@rule743 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies743 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause743 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule744 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_torsionFreeFundamentalGroup
private theorem clause744 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(CompactSpace X) ∨ ¬(TopologyByExample.DimAtMostOneSpace X) ∨ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DimAtMostOneSpace X)).elim (fun h3 ↦ Or.inr (@rule744 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies744 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause744 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule745 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] (h5 : ¬(ContractibleSpace X)) (h6 : ¬(Subsingleton X)) :
    ¬(TopologyByExample.FixedPointProperty X) :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_not_contractible_not_fixedPointProperty h5 h6
private theorem clause745 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(CompactSpace X) ∨ ¬(TopologyByExample.DimAtMostOneSpace X) ∨ (ContractibleSpace X) ∨ (Subsingleton X) ∨ ¬(TopologyByExample.FixedPointProperty X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DimAtMostOneSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (ContractibleSpace X)).elim Or.inl (fun h4 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h5 ↦ Or.inr (@rule745 X t h0 h1 h2 h3 h4 h5)))))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies745 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause745 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule746 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.TrivialFirstHomologySpace X] (h6 : ¬(Subsingleton X)) :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_trivialH1_contractible h6
private theorem clause746 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(CompactSpace X) ∨ ¬(TopologyByExample.DimAtMostOneSpace X) ∨ ¬(TopologyByExample.TrivialFirstHomologySpace X) ∨ (Subsingleton X) ∨ (ContractibleSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DimAtMostOneSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.TrivialFirstHomologySpace X)).elim (fun h4 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h5 ↦ Or.inr (@rule746 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies746 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause746 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule747 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.AdmitsHSpaceStructure X] (h5 : ¬(ContractibleSpace X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_hSpace_not_contractible_eulerZero h5
private theorem clause747 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.AdmitsHSpaceStructure X) ∨ (ContractibleSpace X) ∨ (TopologyByExample.EulerCharacteristicZeroSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsHSpaceStructure X)).elim (fun h3 ↦ Or.inr ((Classical.em (ContractibleSpace X)).elim Or.inl (fun h4 ↦ Or.inr (@rule747 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies747 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause747 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule748 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [ContractibleSpace X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.CWComplexes.cw_compact_contractible_admitsHSpaceStructure
private theorem clause748 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ ¬(ContractibleSpace X) ∨ (TopologyByExample.AdmitsHSpaceStructure X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (ContractibleSpace X)).elim (fun h2 ↦ Or.inr (@rule748 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies748 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause748 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule749 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.CWComplexes.cw_compact_dimAtMostOne_finitelyManyOrbits
private theorem clause749 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ ¬(TopologyByExample.DimAtMostOneSpace X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.DimAtMostOneSpace X)).elim (fun h2 ↦ Or.inr (@rule749 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies749 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause749 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule750 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.CWComplexes.cw_compact_dimAtMostOne_torsionFreeHomology
private theorem clause750 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ ¬(TopologyByExample.DimAtMostOneSpace X) ∨ (TopologyByExample.TorsionFreeHomologySpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.DimAtMostOneSpace X)).elim (fun h2 ↦ Or.inr (@rule750 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies750 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause750 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule751 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    TopologyByExample.CWComplexes.cw_compact_finitelyGeneratedHomology
private theorem clause751 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ (TopologyByExample.FinitelyGeneratedHomologySpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr (@rule751 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies751 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause751 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule752 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.cw_compact_finitelyGeneratedFundamentalGroup
private theorem clause752 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr (@rule752 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies752 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause752 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule753 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [TopologyByExample.RationallyAcyclicSpace X] [TopologyByExample.AdmitsHSpaceStructure X] :
    SimplyConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_rationallyAcyclic_hSpace_simplyConnected
private theorem clause753 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ ¬(TopologyByExample.RationallyAcyclicSpace X) ∨ ¬(TopologyByExample.AdmitsHSpaceStructure X) ∨ (SimplyConnectedSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.RationallyAcyclicSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsHSpaceStructure X)).elim (fun h3 ↦ Or.inr (@rule753 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies753 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause753 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule754 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.CWComplexes.cw_compact_rationallyAcyclic_fixedPointProperty
private theorem clause754 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ ¬(TopologyByExample.RationallyAcyclicSpace X) ∨ (TopologyByExample.FixedPointProperty X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.RationallyAcyclicSpace X)).elim (fun h2 ↦ Or.inr (@rule754 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies754 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause754 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule755 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [SimplyConnectedSpace X] [TopologyByExample.AsphericalSpace X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.cw_compact_simplyConnected_aspherical_contractible
private theorem clause755 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ ¬(SimplyConnectedSpace X) ∨ ¬(TopologyByExample.AsphericalSpace X) ∨ (ContractibleSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SimplyConnectedSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.AsphericalSpace X)).elim (fun h3 ↦ Or.inr (@rule755 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies755 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause755 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule756 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    TopologyByExample.CWComplexes.cw_compact_finiteDimensional
private theorem clause756 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ (TopologyByExample.FiniteDimensionalSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr (@rule756 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies756 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause756 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule757 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CWComplexes.cw_compact_locallyCompact
private theorem clause757 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr (@rule757 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies757 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause757 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule758 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CWComplexes.cw_compact_metrizable
private theorem clause758 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr (@rule758 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies758 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause758 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule759 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CWComplexes.cw_compact_separable
private theorem clause759 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(CompactSpace X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr (@rule759 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies759 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause759 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule760 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [TopologyByExample.FiniteDimensionalSpace X] (h4 : ¬(Subsingleton X)) :
    ¬(TopologyByExample.RigidSpace X) :=
    TopologyByExample.CWComplexes.cw_connected_finiteDimensional_not_subsingleton_not_rigid h4
private theorem clause760 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.FiniteDimensionalSpace X) ∨ (Subsingleton X) ∨ ¬(TopologyByExample.RigidSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.FiniteDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h3 ↦ Or.inr (@rule760 X t h0 h1 h2 h3)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies760 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause760 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule761 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.CWComplexes.cw_connected_pathPreconnected
private theorem clause761 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule761 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies761 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause761 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule762 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CWComplexes.cw_connected_locallyCompact_separable
private theorem clause762 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(LocallyCompactSpace X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h2 ↦ Or.inr (@rule762 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies762 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause762 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule763 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] (h4 : ¬(CompactSpace X)) :
    ¬(TopologyByExample.FixedPointProperty X) :=
    TopologyByExample.CWComplexes.cw_connected_locallyCompact_noncompact_not_fixedPointProperty h4
private theorem clause763 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(LocallyCompactSpace X) ∨ (CompactSpace X) ∨ ¬(TopologyByExample.FixedPointProperty X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h3 ↦ Or.inr (@rule763 X t h0 h1 h2 h3)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies763 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause763 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule764 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.CWComplexes.cw_countableExtent_countableKNetwork h2
private theorem clause764 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∨ (TopologyByExample.CountableKNetwork X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))).elim (fun h1 ↦ Or.inr (@rule764 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies764 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause764 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule765 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CWComplexes.cw_countableExtent_separable h2
private theorem clause765 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))).elim (fun h1 ↦ Or.inr (@rule765 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies765 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause765 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule766 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.FiniteDimensionalSpace X] [TopologyByExample.HomogeneousSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CWComplexes.cw_finiteDimensional_homogeneous_locallyCompact
private theorem clause766 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(TopologyByExample.FiniteDimensionalSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FiniteDimensionalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h2 ↦ Or.inr (@rule766 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies766 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause766 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule767 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.FiniteDimensionalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.CWComplexes.cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous
private theorem clause767 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(TopologyByExample.FiniteDimensionalSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (TopologyByExample.StronglyLocallyHomogeneousSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FiniteDimensionalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h2 ↦ Or.inr (@rule767 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies767 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause767 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule768 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.FiniteDimensionalSpace X] :
    BaireSpace X :=
    TopologyByExample.CWComplexes.cw_finiteDimensional_baire
private theorem clause768 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(TopologyByExample.FiniteDimensionalSpace X) ∨ (BaireSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FiniteDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule768 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies768 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause768 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule769 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [FirstCountableTopology X] :
    LocallyCompactSpace X :=
    TopologyByExample.CWComplexes.cw_firstCountable_locallyCompact
private theorem clause769 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(FirstCountableTopology X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h1 ↦ Or.inr (@rule769 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies769 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause769 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule770 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_locallyConnected
private theorem clause770 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr (@rule770 X t h0)) Or.inl
private theorem satisfies770 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause770 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule771 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_locallyPathConnected
private theorem clause771 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ (LocallyPathConnectedSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr (@rule771 X t h0)) Or.inl
private theorem satisfies771 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause771 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule772 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    ParacompactSpace X :=
    TopologyByExample.CWComplexes.cw_paracompact
private theorem clause772 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ (ParacompactSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr (@rule772 X t h0)) Or.inl
private theorem satisfies772 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause772 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule773 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.CWComplexes.cw_perfectlyNormal
private theorem clause773 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ (PerfectlyNormalSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr (@rule773 X t h0)) Or.inl
private theorem satisfies773 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause773 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule774 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    SequentialSpace X :=
    TopologyByExample.CWComplexes.cw_sequential
private theorem clause774 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ (SequentialSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr (@rule774 X t h0)) Or.inl
private theorem satisfies774 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause774 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule775 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.cw_submetrizable
private theorem clause775 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ (TopologyByExample.SubmetrizableSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr (@rule775 X t h0)) Or.inl
private theorem satisfies775 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause775 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule776 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    T2Space X :=
    TopologyByExample.CWComplexes.cw_t2
private theorem clause776 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ (T2Space X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr (@rule776 X t h0)) Or.inl
private theorem satisfies776 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause776 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule777 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [LocallyCompactSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.CWComplexes.cw_locallyCompact_compactOpenHomeoGroup
private theorem clause777 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(LocallyCompactSpace X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule777 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies777 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause777 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule778 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.Alpha.Space .half X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T192 _ _ hn inferInstance h2)
private theorem clause778 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.Alpha.Space .half X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule778 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies778 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause778 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule779 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T246 _ _ hn inferInstance h2)
private theorem clause779 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule779 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies779 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause779 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule780 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    FrechetUrysohnSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T569 _ _ inferInstance hn h2)
private theorem clause780 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (FrechetUrysohnSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule780 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies780 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause780 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule781 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T461 _ _ inferInstance hn h2)
private theorem clause781 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.CompactTests.Hemicompact X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule781 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies781 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause781 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule782 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.HomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T441 _ _ inferInstance hn h2)
private theorem clause782 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.HomogeneousSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule782 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies782 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause782 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule783 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologicalSpace.SeparableSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.CWComplexes.cw_separable_sigmaCompact
private theorem clause783 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr (@rule783 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies783 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause783 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule784 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CWComplexes.cw_sigmaCompact_hemicompact
private theorem clause784 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(SigmaCompactSpace X) ∨ (TopologyByExample.CompactTests.Hemicompact X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SigmaCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule784 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies784 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause784 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule785 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T454 _ _ hn inferInstance h2)
private theorem clause785 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .fin .history X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .fin .history X)).elim (fun h1 ↦ Or.inr (@rule785 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies785 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause785 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule786 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Alpha.Space .half X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T068 _ _ hn inferInstance inferInstance)
private theorem clause786 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.Alpha.Space .half X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule786 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies786 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause786 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule787 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T112 _ _ hn inferInstance inferInstance)
private theorem clause787 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule787 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies787 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause787 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule788 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T733 _ _ inferInstance hn inferInstance)
private theorem clause788 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.Develop.Developable X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule788 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies788 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause788 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule789 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T596 _ _ inferInstance hn inferInstance)
private theorem clause789 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.HomogeneousSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule789 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies789 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause789 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule790 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T598 _ _ inferInstance hn inferInstance)
private theorem clause790 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.StronglyLocallyHomogeneousSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule790 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies790 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause790 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule791 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.FinitelyGeneratedHomologySpace X] (h5 : ¬(Subsingleton X)) :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.cw_connected_abPi1_fgH_not_subsingleton_fgPi1 h5
private theorem clause791 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.AbelianFundamentalGroupSpace X) ∨ ¬(TopologyByExample.FinitelyGeneratedHomologySpace X) ∨ (Subsingleton X) ∨ (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianFundamentalGroupSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.FinitelyGeneratedHomologySpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h4 ↦ Or.inr (@rule791 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies791 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨102, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause791 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule792 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.TorsionFreeHomologySpace X] (h5 : ¬(Subsingleton X)) :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.cw_connected_abPi1_tfH_not_subsingleton_tfPi1 h5
private theorem clause792 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.AbelianFundamentalGroupSpace X) ∨ ¬(TopologyByExample.TorsionFreeHomologySpace X) ∨ (Subsingleton X) ∨ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianFundamentalGroupSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionFreeHomologySpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h4 ↦ Or.inr (@rule792 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies792 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause792 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule793 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.TrivialFirstHomologySpace X] (h5 : ¬(Subsingleton X)) :
    SimplyConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_connected_abelianFundamentalGroup_trivialFirstHomology_not_subsingleton_simplyConnected h5
private theorem clause793 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.AbelianFundamentalGroupSpace X) ∨ ¬(TopologyByExample.TrivialFirstHomologySpace X) ∨ (Subsingleton X) ∨ (SimplyConnectedSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianFundamentalGroupSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TrivialFirstHomologySpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h4 ↦ Or.inr (@rule793 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies793 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause793 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule794 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] [TopologyByExample.TorsionFreeHomologySpace X] (h5 : ¬(Subsingleton X)) :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.CWComplexes.cw_connected_finiteFundamentalGroup_torsionFreeHomology_not_subsingleton_trivialFirstHomology h5
private theorem clause794 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∨ ¬(TopologyByExample.TorsionFreeHomologySpace X) ∨ (Subsingleton X) ∨ (TopologyByExample.TrivialFirstHomologySpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.FiniteFundamentalGroupSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionFreeHomologySpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h4 ↦ Or.inr (@rule794 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies794 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨280, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause794 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule795 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] [TopologyByExample.TorsionFreeFundamentalGroupSpace X] (h5 : ¬(Subsingleton X)) :
    SimplyConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_connected_finite_torsionFree_not_subsingleton_simplyConnected h5
private theorem clause795 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∨ ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X) ∨ (Subsingleton X) ∨ (SimplyConnectedSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.FiniteFundamentalGroupSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionFreeFundamentalGroupSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h4 ↦ Or.inr (@rule795 X t h0 h1 h2 h3 h4)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies795 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause795 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule796 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    (TopologyByExample.CWComplexes.cw_connected_locallyCompact_polish (X := X)).1
private theorem clause796 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(LocallyCompactSpace X) ∨ (TopologicalSpace.IsCompletelyMetrizableSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h2 ↦ Or.inr (@rule796 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies796 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause796 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule797 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [SimplyConnectedSpace X] [TopologyByExample.AsphericalSpace X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.cw_simplyConnected_aspherical_contractible
private theorem clause797 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CWComplexSpace X) ∨ ¬(SimplyConnectedSpace X) ∨ ¬(TopologyByExample.AsphericalSpace X) ∨ (ContractibleSpace X) :=
  (Classical.em (TopologyByExample.CWComplexSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SimplyConnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.AsphericalSpace X)).elim (fun h2 ↦ Or.inr (@rule797 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies797 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨77, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause797 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule798 (X : Type u) [TopologicalSpace X] [TopologyByExample.DSpace X] :
    T0Space X :=
    TopologyByExample.t0Space_of_dSpace
private theorem clause798 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DSpace X) ∨ (T0Space X) :=
  (Classical.em (TopologyByExample.DSpace X)).elim (fun h0 ↦ Or.inr (@rule798 X t h0)) Or.inl
private theorem satisfies798 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨78, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause798 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule799 (X : Type u) [TopologicalSpace X] [TopologyByExample.DSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    T1Space X :=
    TopologyByExample.t1Space_of_dSpace_openOrbits
private theorem clause799 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DSpace X) ∨ ¬(TopologyByExample.OpenOrbitsSpace X) ∨ (T1Space X) :=
  (Classical.em (TopologyByExample.DSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h1 ↦ Or.inr (@rule799 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies799 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨78, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause799 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule800 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) [TopologyByExample.UltrametrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T517 _ _ hn h1 inferInstance)
private theorem clause800 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) ∨ ¬(TopologyByExample.UltrametrizableSpace X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltrametrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule800 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies800 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨79, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause800 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule801 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) [TopologyByExample.UltrametrizableSpace X] :
    TopologyByExample.WeightAtMostContinuum X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T236 _ _ h1 inferInstance hn)
private theorem clause801 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) ∨ ¬(TopologyByExample.UltrametrizableSpace X) ∨ (TopologyByExample.WeightAtMostContinuum X) :=
  (Classical.em (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltrametrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule801 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies801 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨79, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause801 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule802 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] :
    FirstCountableTopology X :=
    TopologyByExample.Develop.first
private theorem clause802 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Develop.Developable X) ∨ (FirstCountableTopology X) :=
  (Classical.em (TopologyByExample.Develop.Developable X)).elim (fun h0 ↦ Or.inr (@rule802 X t h0)) Or.inl
private theorem satisfies802 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨80, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause802 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule803 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] [T1Space X] :
    TopologyByExample.Develop.Semi X :=
    TopologyByExample.Develop.semi
private theorem clause803 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Develop.Developable X) ∨ ¬(T1Space X) ∨ (TopologyByExample.Develop.Semi X) :=
  (Classical.em (TopologyByExample.Develop.Developable X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule803 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies803 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨80, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause803 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule804 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] [TopologyByExample.WeakHausdorffSpace X] :
    R1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T132 _ _ inferInstance hn inferInstance)
private theorem clause804 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Develop.Developable X) ∨ ¬(TopologyByExample.WeakHausdorffSpace X) ∨ (R1Space X) :=
  (Classical.em (TopologyByExample.Develop.Developable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeakHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule804 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies804 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨80, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause804 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule805 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.HasFocalPoint X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T285 _ _ inferInstance inferInstance hn)
private theorem clause805 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DieudonneCompleteSpace X) ∨ ¬(TopologyByExample.HasFocalPoint X) ∨ (TopologyByExample.LocalHomotopy.LocalSimple (X)) :=
  (Classical.em (TopologyByExample.DieudonneCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasFocalPoint X)).elim (fun h1 ↦ Or.inr (@rule805 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies805 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨81, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause805 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule806 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegular_of_dieudonneComplete
private theorem clause806 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DieudonneCompleteSpace X) ∨ (CompletelyRegularSpace X) :=
  (Classical.em (TopologyByExample.DieudonneCompleteSpace X)).elim (fun h0 ↦ Or.inr (@rule806 X t h0)) Or.inl
private theorem satisfies806 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨81, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause806 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule807 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] (h2 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T796 _ _ hn inferInstance h2)
private theorem clause807 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DieudonneCompleteSpace X) ∨ ¬(∀ s : Set X, s.Countable → IsCompact (closure s)) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.DieudonneCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ s : Set X, s.Countable → IsCompact (closure s))).elim (fun h1 ↦ Or.inr (@rule807 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies807 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨81, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause807 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule808 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] (h2 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T795 _ _ inferInstance h2 hn)
private theorem clause808 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DieudonneCompleteSpace X) ∨ ¬(∀ s : Set X, s.Countable → IsCompact (closure s)) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (TopologyByExample.DieudonneCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ s : Set X, s.Countable → IsCompact (closure s))).elim (fun h1 ↦ Or.inr (@rule808 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies808 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨81, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause808 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule809 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T868 _ _ hn inferInstance inferInstance)
private theorem clause809 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DieudonneCompleteSpace X) ∨ ¬(TopologyByExample.PseudocompactSpace X) ∨ (TopologyByExample.CollectionwiseNormalSpace X) :=
  (Classical.em (TopologyByExample.DieudonneCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PseudocompactSpace X)).elim (fun h1 ↦ Or.inr (@rule809 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies809 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨81, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause809 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule810 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f9_1 _ _ inferInstance inferInstance hn)
private theorem clause810 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DieudonneCompleteSpace X) ∨ ¬(TopologyByExample.PseudocompactSpace X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.DieudonneCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PseudocompactSpace X)).elim (fun h1 ↦ Or.inr (@rule810 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies810 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨81, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause810 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule811 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T728 _ _ inferInstance hn inferInstance)
private theorem clause811 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DieudonneCompleteSpace X) ∨ ¬(TopologyByExample.PseudocompactSpace X) ∨ (TopologyByExample.CoverGames.CountableSubcover .compact X) :=
  (Classical.em (TopologyByExample.DieudonneCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PseudocompactSpace X)).elim (fun h1 ↦ Or.inr (@rule811 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies811 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨81, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause811 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule812 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T707 _ _ inferInstance hn inferInstance)
private theorem clause812 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DieudonneCompleteSpace X) ∨ ¬(TopologyByExample.PseudocompactSpace X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :=
  (Classical.em (TopologyByExample.DieudonneCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PseudocompactSpace X)).elim (fun h1 ↦ Or.inr (@rule812 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies812 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨81, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause812 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule813 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T792 _ _ inferInstance hn inferInstance)
private theorem clause813 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DieudonneCompleteSpace X) ∨ ¬(TopologyByExample.PseudocompactSpace X) ∨ (TopologyByExample.LocallyRelativelyCompactSpace X) :=
  (Classical.em (TopologyByExample.DieudonneCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PseudocompactSpace X)).elim (fun h1 ↦ Or.inr (@rule813 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies813 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨81, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause813 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule814 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    ∀ s : Set X, s.Countable → IsCompact (closure s) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T793 _ _ inferInstance hn inferInstance)
private theorem clause814 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DieudonneCompleteSpace X) ∨ ¬(TopologyByExample.PseudocompactSpace X) ∨ (∀ s : Set X, s.Countable → IsCompact (closure s)) :=
  (Classical.em (TopologyByExample.DieudonneCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PseudocompactSpace X)).elim (fun h1 ↦ Or.inr (@rule814 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies814 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨81, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause814 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule815 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T841 _ _ inferInstance hn inferInstance)
private theorem clause815 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DieudonneCompleteSpace X) ∨ ¬(TopologyByExample.PseudocompactSpace X) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (TopologyByExample.DieudonneCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PseudocompactSpace X)).elim (fun h1 ↦ Or.inr (@rule815 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies815 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨81, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause815 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule816 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.CollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T867 _ _ hn inferInstance h2)
private theorem clause816 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DieudonneCompleteSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .compact .one .history X) ∨ (TopologyByExample.CollectionwiseNormalSpace X) :=
  (Classical.em (TopologyByExample.DieudonneCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .compact .one .history X)).elim (fun h1 ↦ Or.inr (@rule816 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies816 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨81, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause816 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule817 (X : Type u) [TopologicalSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional
private theorem clause817 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DimAtMostOneSpace X) ∨ (TopologyByExample.FiniteDimensionalSpace X) :=
  (Classical.em (TopologyByExample.DimAtMostOneSpace X)).elim (fun h0 ↦ Or.inr (@rule817 X t h0)) Or.inl
private theorem satisfies817 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨82, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause817 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule818 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.discrete_abelianHomeo_finite
private theorem clause818 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h1 ↦ Or.inr (@rule818 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies818 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause818 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule819 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.SeparableCompression X :=
    TopologyByExample.SeparableCompression.discrete h2
private theorem clause819 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(Cardinal.mk X ≤ Cardinal.continuum) ∨ (TopologyByExample.SeparableCompression X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (Cardinal.mk X ≤ Cardinal.continuum)).elim (fun h1 ↦ Or.inr (@rule819 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies819 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause819 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule820 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : Cardinal.mk X = Cardinal.continuum) :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompactSpace_of_discreteTopology_of_mk_eq_continuum h2
private theorem clause820 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(Cardinal.mk X = Cardinal.continuum) ∨ (TopologyByExample.RealcompactSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (Cardinal.mk X = Cardinal.continuum)).elim (fun h1 ↦ Or.inr (@rule820 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies820 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause820 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule821 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [CompactSpace X] :
    Finite X :=
    finite_of_compact_of_discrete
private theorem clause821 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(CompactSpace X) ∨ (Finite X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr (@rule821 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies821 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause821 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule822 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [PreconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_discreteTopology_of_preconnectedSpace
private theorem clause822 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(PreconnectedSpace X) ∨ (Subsingleton X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule822 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies822 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause822 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule823 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    Countable X :=
    TopologyByExample.countable_of_countableExtent h2
private theorem clause823 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∨ (Countable X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))).elim (fun h1 ↦ Or.inr (@rule823 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies823 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause823 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule824 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.discrete_countableHomeo_finite
private theorem clause824 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h1 ↦ Or.inr (@rule824 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies824 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause824 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule825 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [Finite X] :
    TopologyByExample.HasCofiniteTopology X :=
    TopologyByExample.HasCofiniteTopology.of_finite_discrete
private theorem clause825 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(Finite X) ∨ (TopologyByExample.HasCofiniteTopology X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (Finite X)).elim (fun h1 ↦ Or.inr (@rule825 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies825 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause825 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule826 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : 3 ≤ Cardinal.mk X) :
    ¬(TopologyByExample.AbelianHomeomorphismGroup X) :=
    TopologyByExample.SmallPropertySets.not_abelianHomeomorphismGroup_of_discrete_ge_three h2
private theorem clause826 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(3 ≤ Cardinal.mk X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (3 ≤ Cardinal.mk X)).elim (fun h1 ↦ Or.inr (@rule826 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies826 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause826 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule827 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : 3 ≤ Cardinal.mk X) :
    ¬(TopologyByExample.UniquelyHomogeneousSpace X) :=
    TopologyByExample.SmallPropertySets.not_uniquelyHomogeneous_of_discrete_ge_three h2
private theorem clause827 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(3 ≤ Cardinal.mk X) ∨ ¬(TopologyByExample.UniquelyHomogeneousSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (3 ≤ Cardinal.mk X)).elim (fun h1 ↦ Or.inr (@rule827 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies827 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause827 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule828 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.discrete_hfpp_subsingleton
private theorem clause828 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∨ (Subsingleton X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)).elim (fun h1 ↦ Or.inr (@rule828 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies828 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause828 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule829 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.discrete_compactOpenHomeoGroup
private theorem clause829 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule829 X t h0)) Or.inl
private theorem satisfies829 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause829 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule830 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology
private theorem clause830 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologicalSpace.IsCompletelyMetrizableSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule830 X t h0)) Or.inl
private theorem satisfies830 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause830 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule831 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete
private theorem clause831 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule831 X t h0)) Or.inl
private theorem satisfies831 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause831 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule832 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CWComplexSpace X :=
    TopologyByExample.CWComplexes.discrete_cwComplexSpace
private theorem clause832 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.CWComplexSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule832 X t h0)) Or.inl
private theorem satisfies832 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause832 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule833 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.DoorSpace X :=
    TopologyByExample.DoorSpace.of_discrete
private theorem clause833 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.DoorSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule833 X t h0)) Or.inl
private theorem satisfies833 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause833 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule834 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ExtremallyDisconnected X :=
    inferInstance
private theorem clause834 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (ExtremallyDisconnected X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule834 X t h0)) Or.inl
private theorem satisfies834 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause834 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule835 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X :=
    TopologyByExample.finiteCantorBendixsonRankSpace_of_discreteTopology
private theorem clause835 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.FiniteCantorBendixsonRankSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule835 X t h0)) Or.inl
private theorem satisfies835 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause835 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule836 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.FullyT4Space X :=
    inferInstance
private theorem clause836 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.FullyT4Space X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule836 X t h0)) Or.inl
private theorem satisfies836 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause836 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule837 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.discrete_linearlyOrderable
private theorem clause837 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule837 X t h0)) Or.inl
private theorem satisfies837 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause837 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule838 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    inferInstance
private theorem clause838 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.LocallyArcConnectedSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule838 X t h0)) Or.inl
private theorem satisfies838 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause838 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule839 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    LocallyConnectedSpace X :=
    inferInstance
private theorem clause839 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule839 X t h0)) Or.inl
private theorem satisfies839 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause839 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule840 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.LocallyFiniteSpace.of_discrete
private theorem clause840 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.LocallyFiniteSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule840 X t h0)) Or.inl
private theorem satisfies840 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause840 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule841 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.fixed_of_discrete
private theorem clause841 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.LocalModels.Fixed true X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule841 X t h0)) Or.inl
private theorem satisfies841 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause841 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule842 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.fixed_of_discrete
private theorem clause842 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.LocalModels.Fixed false X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule842 X t h0)) Or.inl
private theorem satisfies842 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause842 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule843 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance
private theorem clause843 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule843 X t h0)) Or.inl
private theorem satisfies843 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause843 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule844 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.PSpace X :=
    TopologyByExample.DiscreteTopology.pSpace
private theorem clause844 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.PSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule844 X t h0)) Or.inl
private theorem satisfies844 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause844 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule845 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.PartitionTopologySpace.of_discrete
private theorem clause845 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.PartitionTopologySpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule845 X t h0)) Or.inl
private theorem satisfies845 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause845 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule846 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.ScatteredSpace X :=
    inferInstance
private theorem clause846 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.ScatteredSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule846 X t h0)) Or.inl
private theorem satisfies846 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause846 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule847 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    inferInstance
private theorem clause847 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.SigmaLocallyFiniteBase X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule847 X t h0)) Or.inl
private theorem satisfies847 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause847 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule848 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.discrete_slh
private theorem clause848 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.StronglyLocallyHomogeneousSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule848 X t h0)) Or.inl
private theorem satisfies848 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause848 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule849 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.discrete_stronglyTwoHomogeneous
private theorem clause849 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.StronglyTwoHomogeneousSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule849 X t h0)) Or.inl
private theorem satisfies849 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause849 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule850 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.TorontoSpace.of_discrete
private theorem clause850 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.TorontoSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule850 X t h0)) Or.inl
private theorem satisfies850 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause850 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule851 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.UltrametrizableSpace X :=
    TopologyByExample.ultrametrizable_of_discrete
private theorem clause851 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.UltrametrizableSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule851 X t h0)) Or.inl
private theorem satisfies851 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause851 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule852 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.SmallPropertySets.ultraparacompactSpace_of_discreteTopology
private theorem clause852 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.UltraparacompactSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule852 X t h0)) Or.inl
private theorem satisfies852 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause852 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule853 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_4 _ _ inferInstance hn)
private theorem clause853 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.VanDouwenDSpace (X)) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule853 X t h0)) Or.inl
private theorem satisfies853 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause853 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule854 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem clause854 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (WeaklyLocallyCompactSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule854 X t h0)) Or.inl
private theorem satisfies854 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause854 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule855 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ZeroDimensionalSpace X :=
    inferInstance
private theorem clause855 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule855 X t h0)) Or.inl
private theorem satisfies855 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause855 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule856 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [IndiscreteTopology X] :
    Subsingleton X :=
    subsingleton_iff_discrete_and_indiscrete.2 ⟨inferInstance, inferInstance⟩
private theorem clause856 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(IndiscreteTopology X) ∨ (Subsingleton X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (IndiscreteTopology X)).elim (fun h1 ↦ Or.inr (@rule856 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies856 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause856 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule857 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [LindelofSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T585 _ _ inferInstance hn inferInstance)
private theorem clause857 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(LindelofSpace X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule857 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies857 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause857 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule858 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [LindelofSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T426 _ _ inferInstance inferInstance hn)
private theorem clause858 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(LindelofSpace X) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule858 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies858 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause858 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule859 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : ¬(3 ≤ Cardinal.mk X)) :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    TopologyByExample.SmallPropertySets.abelianHomeomorphismGroup_of_discrete_lt_three h2
private theorem clause859 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (3 ≤ Cardinal.mk X) ∨ (TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (3 ≤ Cardinal.mk X)).elim Or.inl (fun h1 ↦ Or.inr (@rule859 X t h0 h1)))) Or.inl
private theorem satisfies859 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨2, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause859 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule860 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : ¬(3 ≤ Cardinal.mk X)) :
    TopologyByExample.UniquelyHomogeneousSpace X :=
    TopologyByExample.SmallPropertySets.uniquelyHomogeneous_of_discrete_lt_three h2
private theorem clause860 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (3 ≤ Cardinal.mk X) ∨ (TopologyByExample.UniquelyHomogeneousSpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (3 ≤ Cardinal.mk X)).elim Or.inl (fun h1 ↦ Or.inr (@rule860 X t h0 h1)))) Or.inl
private theorem satisfies860 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true), (⟨288, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause860 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule861 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.discrete_nonempty_admitsTopologicalGroupStructure
private theorem clause861 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(Nonempty X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h2 ↦ False.elim (h1 (@rule861 X t h0 h2))) id)))) Or.inl
private theorem satisfies861 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause861 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule862 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : ¬(IsEmpty X)) :
    ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :=
    TopologyByExample.LocalModels.not_charts_ici_of_discrete_nonempty h2
private theorem clause862 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (IsEmpty X) ∨ ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h1 ↦ Or.inr (@rule862 X t h0 h1)))) Or.inl
private theorem satisfies862 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨163, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause862 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule863 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.SmallPropertySets.closedDiscreteContinuum_of_discrete_not_lt_continuum h2
private theorem clause863 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (Cardinal.mk X < Cardinal.continuum) ∨ (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (Cardinal.mk X < Cardinal.continuum)).elim Or.inl (fun h1 ↦ Or.inr (@rule863 X t h0 h1)))) Or.inl
private theorem satisfies863 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨36, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause863 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule864 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.PseudocompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T840 _ _ inferInstance hn inferInstance)
private theorem clause864 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(TopologyByExample.PseudocompactSpace X) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PseudocompactSpace X)).elim (fun h1 ↦ Or.inr (@rule864 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies864 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause864 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule865 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.discrete_torsionHomeo_finite
private theorem clause865 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionHomeomorphismGroup X)).elim (fun h1 ↦ Or.inr (@rule865 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies865 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause865 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule866 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : ¬(Countable X)) :
    ¬(TopologyByExample.OrdinalTopologySpace X) :=
    TopologyByExample.SmallPropertySets.not_ordinalTopologySpace_of_uncountable_discrete h2
private theorem clause866 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ (Countable X) ∨ ¬(TopologyByExample.OrdinalTopologySpace X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (Countable X)).elim Or.inl (fun h1 ↦ Or.inr (@rule866 X t h0 h1)))) Or.inl
private theorem satisfies866 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨196, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause866 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule867 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.discrete_uniquelyHomogeneous_abelian
private theorem clause867 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ (TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule867 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies867 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause867 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule868 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    Finite X :=
    TopologyByExample.HomeoGroups.discrete_uniquelyHomogeneous_finite
private theorem clause868 (X : Type u) [t : TopologicalSpace X] : ¬(DiscreteTopology X) ∨ ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ (Finite X) :=
  (Classical.em (DiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule868 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies868 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨83, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause868 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule869 (X : Type u) [TopologicalSpace X] (h1 : ¬ TopologyByExample.HasDispersionPoint X) :
    ¬(TopologyByExample.HasDispersionPoint X) :=
    ‹¬ TopologyByExample.HasDispersionPoint X›
private theorem clause869 (X : Type u) [t : TopologicalSpace X] : ¬(¬ TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.HasDispersionPoint X) :=
  (Classical.em (¬ TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr (@rule869 X t h0)) Or.inl
private theorem satisfies869 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨84, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause869 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule870 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance
private theorem clause870 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ (TopologyByExample.BiconnectedSpace X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr (@rule870 X t h0)) Or.inl
private theorem satisfies870 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause870 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule871 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.HasCountableDispersionSet X :=
    inferInstance
private theorem clause871 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr (@rule871 X t h0)) Or.inl
private theorem satisfies871 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause871 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule872 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] [LocallyConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_hasDispersionPoint_locallyConnected
private theorem clause872 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(LocallyConnectedSpace X) ∨ (LocallyPathConnectedSpace X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule872 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies872 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause872 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule873 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] [LocallyConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathConnectedSpace_of_hasDispersionPoint_locallyConnected
private theorem clause873 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(LocallyConnectedSpace X) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule873 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies873 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause873 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule874 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] [LocallyConnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_hasDispersionPoint_locallyConnected
private theorem clause874 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(LocallyConnectedSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule874 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies874 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause874 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule875 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : ¬(T0Space X)) :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_hasDispersionPoint_not_t0 h2
private theorem clause875 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ (T0Space X) ∨ (IndiscreteTopology X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim Or.inl (fun h1 ↦ Or.inr (@rule875 X t h0 h1)))) Or.inl
private theorem satisfies875 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨136, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause875 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule876 (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.DoorSpace.hasClosedPoint
private theorem clause876 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DoorSpace X) ∨ (TopologyByExample.HasClosedPoint X) ∨ ¬(Nonempty X) :=
  (Classical.em (TopologyByExample.DoorSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasClosedPoint X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h2 ↦ False.elim (h1 (@rule876 X t h0 h2))) id)))) Or.inl
private theorem satisfies876 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨85, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause876 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule877 (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] :
    T0Space X :=
    TopologyByExample.DoorSpace.t0
private theorem clause877 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DoorSpace X) ∨ (T0Space X) :=
  (Classical.em (TopologyByExample.DoorSpace X)).elim (fun h0 ↦ Or.inr (@rule877 X t h0)) Or.inl
private theorem satisfies877 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨85, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause877 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule878 (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [T2Space X] (h3 : ¬(DiscreteTopology X)) :
    TopologyByExample.AlmostDiscreteSpace X :=
    TopologyByExample.DoorSpace.almostDiscrete h3
private theorem clause878 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DoorSpace X) ∨ ¬(T2Space X) ∨ (DiscreteTopology X) ∨ (TopologyByExample.AlmostDiscreteSpace X) :=
  (Classical.em (TopologyByExample.DoorSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (DiscreteTopology X)).elim Or.inl (fun h2 ↦ Or.inr (@rule878 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies878 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨85, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause878 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule879 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.DowkerSpace (X)) :
    NormalSpace X ∧ T2Space X :=
    TopologyByExample.DowkerSpace.normal h1
private theorem clause879 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DowkerSpace (X)) ∨ (NormalSpace X ∧ T2Space X) :=
  (Classical.em (TopologyByExample.DowkerSpace (X))).elim (fun h0 ↦ Or.inr (@rule879 X t h0)) Or.inl
private theorem satisfies879 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨86, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause879 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule880 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.DowkerSpace (X)) :
    ¬(TopologyByExample.CountablyParacompactSpace X) :=
    TopologyByExample.DowkerSpace.not_countablyParacompact h1
private theorem clause880 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DowkerSpace (X)) ∨ ¬(TopologyByExample.CountablyParacompactSpace X) :=
  (Classical.em (TopologyByExample.DowkerSpace (X))).elim (fun h0 ↦ Or.inr (@rule880 X t h0)) Or.inl
private theorem satisfies880 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨86, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause880 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule881 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [CompletelyNormalSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_completelyNormal_metrizable
private theorem clause881 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DyadicSpace X) ∨ ¬(CompletelyNormalSpace X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologyByExample.DyadicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompletelyNormalSpace X)).elim (fun h1 ↦ Or.inr (@rule881 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies881 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨87, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause881 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule882 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [TopologyByExample.CountablyTightSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_countableTightness_metrizable
private theorem clause882 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DyadicSpace X) ∨ ¬(TopologyByExample.CountablyTightSpace X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologyByExample.DyadicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountablyTightSpace X)).elim (fun h1 ↦ Or.inr (@rule882 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies882 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨87, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause882 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule883 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [FirstCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_firstCountable_metrizable
private theorem clause883 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DyadicSpace X) ∨ ¬(FirstCountableTopology X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologyByExample.DyadicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h1 ↦ Or.inr (@rule883 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies883 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨87, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause883 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule884 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.CompactHausdorff.dyadic_ccc
private theorem clause884 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DyadicSpace X) ∨ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  (Classical.em (TopologyByExample.DyadicSpace X)).elim (fun h0 ↦ Or.inr (@rule884 X t h0)) Or.inl
private theorem satisfies884 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨87, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause884 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule885 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    CompactSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_compact
private theorem clause885 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DyadicSpace X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.DyadicSpace X)).elim (fun h0 ↦ Or.inr (@rule885 X t h0)) Or.inl
private theorem satisfies885 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨87, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause885 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule886 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    T2Space X :=
    TopologyByExample.CompactHausdorff.dyadic_t2
private theorem clause886 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DyadicSpace X) ∨ (T2Space X) :=
  (Classical.em (TopologyByExample.DyadicSpace X)).elim (fun h0 ↦ Or.inr (@rule886 X t h0)) Or.inl
private theorem satisfies886 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨87, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause886 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule887 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] (h2 : ¬(Finite X)) :
    TopologyByExample.HasNontrivialConvergentSequence X :=
    TopologyByExample.CompactHausdorff.dyadic_infinite_hasNontrivialConvergentSequence h2
private theorem clause887 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DyadicSpace X) ∨ (Finite X) ∨ (TopologyByExample.HasNontrivialConvergentSequence X) :=
  (Classical.em (TopologyByExample.DyadicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Finite X)).elim Or.inl (fun h1 ↦ Or.inr (@rule887 X t h0 h1)))) Or.inl
private theorem satisfies887 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨87, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨125, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause887 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule888 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] (h2 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T637 _ _ inferInstance h2 hn)
private theorem clause888 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DyadicSpace X) ∨ ¬(LocallyContractibleSpace (X)) ∨ (TopologyByExample.LocallyArcConnectedSpace X) :=
  (Classical.em (TopologyByExample.DyadicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyContractibleSpace (X))).elim (fun h1 ↦ Or.inr (@rule888 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies888 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨87, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause888 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule889 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    TopologyByExample.ContainsBetaNat X :=
    TopologyByExample.CompactHausdorff.dyadic_not_weightAtMostContinuum_containsBetaNat h2
private theorem clause889 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DyadicSpace X) ∨ (TopologyByExample.WeightAtMostContinuum X) ∨ (TopologyByExample.ContainsBetaNat X) :=
  (Classical.em (TopologyByExample.DyadicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeightAtMostContinuum X)).elim Or.inl (fun h1 ↦ Or.inr (@rule889 X t h0 h1)))) Or.inl
private theorem satisfies889 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨87, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause889 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule890 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [TopologyByExample.RadialSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_radial_metrizable
private theorem clause890 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DyadicSpace X) ∨ ¬(TopologyByExample.RadialSpace X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologyByExample.DyadicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RadialSpace X)).elim (fun h1 ↦ Or.inr (@rule890 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies890 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨87, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause890 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule891 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
    TopologyByExample.CompactHausdorff.dyadic_scattered_countable
private theorem clause891 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DyadicSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (Countable X) :=
  (Classical.em (TopologyByExample.DyadicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule891 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies891 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨87, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause891 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule892 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T322 _ _ inferInstance hn inferInstance)
private theorem clause892 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DyadicSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (TopologyByExample.DyadicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule892 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies892 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨87, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause892 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule893 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T167 _ _ hn inferInstance h2)
private theorem clause893 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DyadicSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em (TopologyByExample.DyadicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule893 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies893 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨87, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause893 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule894 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_weightAtMostContinuum_separable
private theorem clause894 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.DyadicSpace X) ∨ ¬(TopologyByExample.WeightAtMostContinuum X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (TopologyByExample.DyadicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeightAtMostContinuum X)).elim (fun h1 ↦ Or.inr (@rule894 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies894 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨87, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause894 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule895 (X : Type u) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.eberleinCompact_ccc_metrizable h2
private theorem clause895 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EberleinCompactSpace X) ∨ ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologyByExample.EberleinCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h1 ↦ Or.inr (@rule895 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies895 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨88, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause895 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule896 (X : Type u) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] :
    TopologyByExample.CorsonCompactSpace X :=
    TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact
private theorem clause896 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EberleinCompactSpace X) ∨ (TopologyByExample.CorsonCompactSpace X) :=
  (Classical.em (TopologyByExample.EberleinCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule896 X t h0)) Or.inl
private theorem satisfies896 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨88, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause896 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule897 (X : Type u) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] (h2 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T307 _ _ inferInstance h2 hn)
private theorem clause897 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EberleinCompactSpace X) ∨ ¬(LocallyContractibleSpace (X)) ∨ (TopologyByExample.LocallyArcConnectedSpace X) :=
  (Classical.em (TopologyByExample.EberleinCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyContractibleSpace (X))).elim (fun h1 ↦ Or.inr (@rule897 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies897 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨88, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause897 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule898 (X : Type u) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T471 _ _ inferInstance h2 hn)
private theorem clause898 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EberleinCompactSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.EberleinCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule898 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies898 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨88, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause898 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule899 (X : Type u) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T155 _ _ hn inferInstance h2)
private theorem clause899 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EberleinCompactSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em (TopologyByExample.EberleinCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule899 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies899 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨88, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause899 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule900 (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.EuclideanEmbeddable.metrizable
private theorem clause900 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EuclideanEmbeddable X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologyByExample.EuclideanEmbeddable X)).elim (fun h0 ↦ Or.inr (@rule900 X t h0)) Or.inl
private theorem satisfies900 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨89, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause900 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule901 (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] :
    SecondCountableTopology X :=
    TopologyByExample.EuclideanEmbeddable.second_countable
private theorem clause901 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EuclideanEmbeddable X) ∨ (SecondCountableTopology X) :=
  (Classical.em (TopologyByExample.EuclideanEmbeddable X)).elim (fun h0 ↦ Or.inr (@rule901 X t h0)) Or.inl
private theorem satisfies901 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨89, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause901 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule902 (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T647 _ _ inferInstance h2 hn)
private theorem clause902 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EuclideanEmbeddable X) ∨ ¬(TopologyByExample.LocalModels.Variable false X) ∨ (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.EuclideanEmbeddable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h1 ↦ Or.inr (@rule902 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies902 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨89, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause902 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule903 (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T176 _ _ inferInstance h2 hn)
private theorem clause903 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EuclideanEmbeddable X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.EuclideanEmbeddable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule903 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies903 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨89, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause903 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule904 (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] [TopologyByExample.UltraparacompactSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T497 _ _ inferInstance hn inferInstance)
private theorem clause904 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EuclideanEmbeddable X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :=
  (Classical.em (TopologyByExample.EuclideanEmbeddable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule904 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies904 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨89, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause904 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule905 (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] [TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T338 _ _ inferInstance hn inferInstance)
private theorem clause905 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EuclideanEmbeddable X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (TopologyByExample.EuclideanEmbeddable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule905 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies905 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨89, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause905 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule906 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.HomogeneousSpace X] (h3 : ¬(TotallyDisconnectedSpace X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_countableDenseHomogeneous h3
private theorem clause906 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (TotallyDisconnectedSpace X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim Or.inl (fun h2 ↦ Or.inr (@rule906 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies906 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause906 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule907 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.HomogeneousSpace X] (h3 : ¬(TotallyDisconnectedSpace X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_admitsTopologicalGroupStructure h3
private theorem clause907 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (TotallyDisconnectedSpace X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim Or.inl (fun h2 ↦ Or.inr (@rule907 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies907 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause907 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule908 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.HomogeneousSpace X] (h3 : ¬(TotallyDisconnectedSpace X)) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_linearlyOrderable h3
private theorem clause908 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (TotallyDisconnectedSpace X) ∨ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim Or.inl (fun h2 ↦ Or.inr (@rule908 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies908 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause908 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule909 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.HomogeneousSpace X] (h3 : ¬(TotallyDisconnectedSpace X)) :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_locallyCompact h3
private theorem clause909 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (TotallyDisconnectedSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim Or.inl (fun h2 ↦ Or.inr (@rule909 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies909 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause909 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule910 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.HomogeneousSpace X] (h3 : ¬(TotallyDisconnectedSpace X)) :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_locallyConnected h3
private theorem clause910 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (TotallyDisconnectedSpace X) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim Or.inl (fun h2 ↦ Or.inr (@rule910 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies910 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause910 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule911 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.HomogeneousSpace X] (h3 : ¬(TotallyDisconnectedSpace X)) :
    ¬(CompactSpace X) :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_not_compact h3
private theorem clause911 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (TotallyDisconnectedSpace X) ∨ ¬(CompactSpace X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim Or.inl (fun h2 ↦ Or.inr (@rule911 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies911 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨43, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) (clause911 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule912 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_countableDimensional
private theorem clause912 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr (@rule912 X t h0)) Or.inl
private theorem satisfies912 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause912 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule913 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne
private theorem clause913 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ (TopologyByExample.DimAtMostOneSpace X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr (@rule913 X t h0)) Or.inl
private theorem satisfies913 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause913 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule914 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.EuclideanEmbeddable X :=
    TopologyByExample.EuclideanEmbeddable.of_real_line
private theorem clause914 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ (TopologyByExample.EuclideanEmbeddable X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr (@rule914 X t h0)) Or.inl
private theorem satisfies914 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause914 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule915 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.HasCountableDispersionSet X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet
private theorem clause915 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr (@rule915 X t h0)) Or.inl
private theorem satisfies915 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause915 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule916 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.embeddableInRealLine_metrizable
private theorem clause916 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr (@rule916 X t h0)) Or.inl
private theorem satisfies916 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause916 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule917 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    SecondCountableTopology X :=
    TopologyByExample.embeddableInRealLine_secondCountable
private theorem clause917 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ (SecondCountableTopology X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr (@rule917 X t h0)) Or.inl
private theorem satisfies917 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause917 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule918 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] (h2 : ¬(TopologyByExample.PunctiformSpace X)) :
    ¬(TopologyByExample.RigidSpace X) :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_not_punctiform_not_rigid h2
private theorem clause918 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ (TopologyByExample.PunctiformSpace X) ∨ ¬(TopologyByExample.RigidSpace X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PunctiformSpace X)).elim Or.inl (fun h1 ↦ Or.inr (@rule918 X t h0 h1)))) Or.inl
private theorem satisfies918 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause918 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule919 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T129 _ _ inferInstance inferInstance hn)
private theorem clause919 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ (TopologyByExample.StronglyZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule919 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies919 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause919 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule920 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional
private theorem clause920 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule920 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies920 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause920 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule921 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.PunctiformSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_punctiform_zeroDimensional
private theorem clause921 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.PunctiformSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h1 ↦ Or.inr (@rule921 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies921 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause921 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule922 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T378 _ _ inferInstance hn inferInstance)
private theorem clause922 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.RealVectorTopologySpace X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RealVectorTopologySpace X)).elim (fun h1 ↦ Or.inr (@rule922 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies922 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause922 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule923 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T773 _ _ inferInstance inferInstance hn)
private theorem clause923 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.StronglyZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule923 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies923 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause923 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule924 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TotallyDisconnectedSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_totallyPathDisconnected_totallyDisconnected
private theorem clause924 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TotallyDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule924 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies924 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause924 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule925 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_totallyPathDisconnected_zeroDimensional
private theorem clause925 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule925 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies925 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨90, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause925 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule926 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.CoverGames.Wins .compact .fin .current X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T387 _ _ inferInstance inferInstance hn)
private theorem clause926 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ ¬(TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .current X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h1 ↦ Or.inr (@rule926 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies926 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause926 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule927 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T093 _ _ inferInstance inferInstance hn)
private theorem clause927 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ ¬(TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h1 ↦ Or.inr (@rule927 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies927 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause927 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule928 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.arc
private theorem clause928 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr (@rule928 X t h0)) Or.inl
private theorem satisfies928 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause928 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule929 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] :
    T1Space X :=
    TopologyByExample.EmbeddedArcs.t1
private theorem clause929 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ (T1Space X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr (@rule929 X t h0)) Or.inl
private theorem satisfies929 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause929 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule930 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Alpha.Space .two X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T190 _ _ hn inferInstance inferInstance)
private theorem clause930 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.Alpha.Space .two X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule930 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies930 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause930 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule931 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T516 _ _ hn inferInstance inferInstance)
private theorem clause931 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.CozeroComplementedSpace X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule931 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies931 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause931 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule932 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T241 _ _ inferInstance hn inferInstance)
private theorem clause932 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.FiniteHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule932 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies932 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause932 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule933 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T272 _ _ inferInstance hn inferInstance)
private theorem clause933 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.FinitelyGeneratedHomologySpace X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule933 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies933 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause933 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule934 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T434 _ _ inferInstance hn inferInstance)
private theorem clause934 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.HereditarilyParacompactSpace X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule934 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies934 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause934 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule935 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.UltraparacompactSpace X] :
    CompactlyCoherentSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T533 _ _ inferInstance hn inferInstance)
private theorem clause935 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (CompactlyCoherentSpace X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule935 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies935 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause935 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule936 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.UltraparacompactSpace X] :
    LocallyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T556 _ _ inferInstance hn inferInstance)
private theorem clause936 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule936 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies936 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause936 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule937 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.UltraparacompactSpace X] :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T186 _ _ hn inferInstance inferInstance)
private theorem clause937 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule937 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies937 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause937 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule938 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T749 _ _ inferInstance hn inferInstance)
private theorem clause938 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule938 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies938 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause938 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule939 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.RadialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T543 _ _ inferInstance hn inferInstance)
private theorem clause939 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.RadialSpace X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule939 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies939 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause939 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule940 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.UltraparacompactSpace X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T331 _ _ inferInstance hn inferInstance)
private theorem clause940 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (CompletelyRegularSpace X ∧ T2Space X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule940 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies940 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause940 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule941 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T851 _ _ inferInstance hn inferInstance)
private theorem clause941 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.UltraconnectedSpace X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule941 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies941 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause941 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule942 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.UltraparacompactSpace X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T457 _ _ inferInstance inferInstance hn)
private theorem clause942 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Connected X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (IsEmpty X ∨ SimplyConnectedSpace X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Connected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule942 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies942 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨91, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause942 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule943 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] :
    CompletelyRegularSpace X :=
    TopologyByExample.EmbedsInWGroup.completelyRegular
private theorem clause943 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbedsInWGroup X) ∨ (CompletelyRegularSpace X) :=
  (Classical.em (TopologyByExample.EmbedsInWGroup X)).elim (fun h0 ↦ Or.inr (@rule943 X t h0)) Or.inl
private theorem satisfies943 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨92, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause943 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule944 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.EmbedsInWGroup.wSpace
private theorem clause944 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbedsInWGroup X) ∨ (TopologyByExample.WSpace X) :=
  (Classical.em (TopologyByExample.EmbedsInWGroup X)).elim (fun h0 ↦ Or.inr (@rule944 X t h0)) Or.inl
private theorem satisfies944 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨92, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause944 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule945 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] [TopologicalSpace.SeparableSpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.SatD.embedsInWGroup_separable_pseudoMetrizable
private theorem clause945 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbedsInWGroup X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ (TopologicalSpace.PseudoMetrizableSpace X) :=
  (Classical.em (TopologyByExample.EmbedsInWGroup X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr (@rule945 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies945 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨92, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause945 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule946 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T551 _ _ inferInstance inferInstance hn)
private theorem clause946 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbedsInWGroup X) ∨ ¬(TopologyByExample.Develop.Symmetrizable X) ∨ (TopologyByExample.RadialMore.WellBased X) :=
  (Classical.em (TopologyByExample.EmbedsInWGroup X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Symmetrizable X)).elim (fun h1 ↦ Or.inr (@rule946 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies946 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨92, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause946 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule947 (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    Subsingleton X :=
    inferInstance
private theorem clause947 (X : Type u) [t : TopologicalSpace X] : ¬(IsEmpty X) ∨ (Subsingleton X) :=
  (Classical.em (IsEmpty X)).elim (fun h0 ↦ Or.inr (@rule947 X t h0)) Or.inl
private theorem satisfies947 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨93, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause947 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule948 (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    TopologyByExample.uniquePathClass_of_isEmpty
private theorem clause948 (X : Type u) [t : TopologicalSpace X] : ¬(IsEmpty X) ∨ (IsEmpty X ∨ SimplyConnectedSpace X) :=
  (Classical.em (IsEmpty X)).elim (fun h0 ↦ Or.inr (@rule948 X t h0)) Or.inl
private theorem satisfies948 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨93, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause948 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule949 (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) :=
    TopologyByExample.LocalModels.charts_of_isEmpty
private theorem clause949 (X : Type u) [t : TopologicalSpace X] : ¬(IsEmpty X) ∨ (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :=
  (Classical.em (IsEmpty X)).elim (fun h0 ↦ Or.inr (@rule949 X t h0)) Or.inl
private theorem satisfies949 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨93, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause949 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule950 (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    TopologyByExample.LocalModels.Charts X ℝ :=
    TopologyByExample.LocalModels.charts_of_isEmpty
private theorem clause950 (X : Type u) [t : TopologicalSpace X] : ¬(IsEmpty X) ∨ (TopologyByExample.LocalModels.Charts X ℝ) :=
  (Classical.em (IsEmpty X)).elim (fun h0 ↦ Or.inr (@rule950 X t h0)) Or.inl
private theorem satisfies950 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨93, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause950 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule951 (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    TopologyByExample.LocalModels.Manifold false X :=
    TopologyByExample.LocalModels.manifold_of_isEmpty
private theorem clause951 (X : Type u) [t : TopologicalSpace X] : ¬(IsEmpty X) ∨ (TopologyByExample.LocalModels.Manifold false X) :=
  (Classical.em (IsEmpty X)).elim (fun h0 ↦ Or.inr (@rule951 X t h0)) Or.inl
private theorem satisfies951 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨93, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause951 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule952 (X : Type u) [TopologicalSpace X] [TopologyByExample.EulerCharacteristicZeroSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T090 _ _ inferInstance inferInstance hn)
private theorem clause952 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EulerCharacteristicZeroSpace X) ∨ ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) :=
  (Classical.em (TopologyByExample.EulerCharacteristicZeroSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule952 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies952 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨94, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause952 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule953 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [PreconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace
private theorem clause953 (X : Type u) [t : TopologicalSpace X] : ¬(ExtremallyDisconnected X) ∨ ¬(PreconnectedSpace X) ∨ (PreirreducibleSpace X) :=
  (Classical.em (ExtremallyDisconnected X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule953 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies953 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨95, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause953 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule954 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.extremallyDisconnected_basicallyDisconnected
private theorem clause954 (X : Type u) [t : TopologicalSpace X] : ¬(ExtremallyDisconnected X) ∨ (TopologyByExample.BasicallyDisconnectedSpace X) :=
  (Classical.em (ExtremallyDisconnected X)).elim (fun h0 ↦ Or.inr (@rule954 X t h0)) Or.inl
private theorem satisfies954 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨95, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause954 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule955 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] :
    TopologyByExample.FSpace X :=
    TopologyByExample.CompactHausdorff.extremallyDisconnected_fSpace
private theorem clause955 (X : Type u) [t : TopologicalSpace X] : ¬(ExtremallyDisconnected X) ∨ (TopologyByExample.FSpace X) :=
  (Classical.em (ExtremallyDisconnected X)).elim (fun h0 ↦ Or.inr (@rule955 X t h0)) Or.inl
private theorem satisfies955 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨95, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause955 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule956 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] (h2 : NormalSpace X ∧ T2Space X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T164 _ _ inferInstance h2 hn)
private theorem clause956 (X : Type u) [t : TopologicalSpace X] : ¬(ExtremallyDisconnected X) ∨ ¬(NormalSpace X ∧ T2Space X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (ExtremallyDisconnected X)).elim (fun h0 ↦ Or.inr ((Classical.em (NormalSpace X ∧ T2Space X)).elim (fun h1 ↦ Or.inr (@rule956 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies956 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨95, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause956 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule957 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [TopologyByExample.SemiregularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_extremallyDisconnected_of_semiregularSpace
private theorem clause957 (X : Type u) [t : TopologicalSpace X] : ¬(ExtremallyDisconnected X) ∨ ¬(TopologyByExample.SemiregularSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (ExtremallyDisconnected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SemiregularSpace X)).elim (fun h1 ↦ Or.inr (@rule957 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies957 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨95, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause957 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule958 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [TopologyByExample.ShrinkingSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T261 _ _ inferInstance inferInstance hn)
private theorem clause958 (X : Type u) [t : TopologicalSpace X] : ¬(ExtremallyDisconnected X) ∨ ¬(TopologyByExample.ShrinkingSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (ExtremallyDisconnected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ShrinkingSpace X)).elim (fun h1 ↦ Or.inr (@rule958 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies958 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨95, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause958 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule959 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected
private theorem clause959 (X : Type u) [t : TopologicalSpace X] : ¬(ExtremallyDisconnected X) ∨ ¬(T2Space X) ∨ (TopologyByExample.SequentiallyDiscreteSpace X) :=
  (Classical.em (ExtremallyDisconnected X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule959 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies959 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨95, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause959 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule960 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] :
    TotallySeparatedSpace X :=
    TopologyByExample.ExtremallyDisconnected.totallySeparatedSpace
private theorem clause960 (X : Type u) [t : TopologicalSpace X] : ¬(ExtremallyDisconnected X) ∨ ¬(T2Space X) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (ExtremallyDisconnected X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule960 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies960 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨95, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause960 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule961 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T435 _ _ hn inferInstance h2)
private theorem clause961 (X : Type u) [t : TopologicalSpace X] : ¬(ExtremallyDisconnected X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  (Classical.em (ExtremallyDisconnected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule961 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies961 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨95, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause961 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule962 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    LocallyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T397 _ _ inferInstance hn h2)
private theorem clause962 (X : Type u) [t : TopologicalSpace X] : ¬(ExtremallyDisconnected X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (ExtremallyDisconnected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule962 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies962 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨95, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause962 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule963 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [TopologyByExample.WeaklyInfiniteDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T110 _ _ inferInstance hn inferInstance)
private theorem clause963 (X : Type u) [t : TopologicalSpace X] : ¬(ExtremallyDisconnected X) ∨ ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (ExtremallyDisconnected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeaklyInfiniteDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule963 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies963 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨95, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause963 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule964 (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] [CompactSpace X] [T2Space X] (h4 : ¬(Finite X)) :
    TopologyByExample.ContainsBetaNat X :=
    TopologyByExample.CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat h4
private theorem clause964 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FSpace X) ∨ ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ (Finite X) ∨ (TopologyByExample.ContainsBetaNat X) :=
  (Classical.em (TopologyByExample.FSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (Finite X)).elim Or.inl (fun h3 ↦ Or.inr (@rule964 X t h0 h1 h2 h3)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies964 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨96, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause964 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule965 (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] [CompletelyRegularSpace X] [T2Space X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence
private theorem clause965 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FSpace X) ∨ ¬(CompletelyRegularSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
  (Classical.em (TopologyByExample.FSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompletelyRegularSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr (@rule965 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies965 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨96, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) (clause965 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule966 (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] [TopologyByExample.CozeroComplementedSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.fSpace_cozeroComplemented_basicallyDisconnected
private theorem clause966 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FSpace X) ∨ ¬(TopologyByExample.CozeroComplementedSpace X) ∨ (TopologyByExample.BasicallyDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.FSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CozeroComplementedSpace X)).elim (fun h1 ↦ Or.inr (@rule966 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies966 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨96, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause966 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule967 (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T717 _ _ inferInstance h2 hn)
private theorem clause967 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.SequentiallyDiscreteSpace X) :=
  (Classical.em (TopologyByExample.FSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule967 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies967 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨96, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause967 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule968 (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.SatH.stronglyConnected_of_fSpace
private theorem clause968 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FSpace X) ∨ ¬(TopologyByExample.PathPreconnectedSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (TopologyByExample.FSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule968 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies968 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨96, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause968 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule969 (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] (h2 : PerfectlyNormalSpace X ∧ T1Space X) :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T326 _ _ inferInstance hn h2)
private theorem clause969 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FSpace X) ∨ ¬(PerfectlyNormalSpace X ∧ T1Space X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (TopologyByExample.FSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PerfectlyNormalSpace X ∧ T1Space X)).elim (fun h1 ↦ Or.inr (@rule969 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies969 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨96, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause969 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule970 (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T747 _ _ inferInstance hn h2)
private theorem clause970 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FSpace X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (TopologyByExample.FSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule970 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies970 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨96, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause970 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule971 (X : Type u) [TopologicalSpace X] [Finite X] [TopologyByExample.BiconnectedSpace X] (h3 : ¬(ExtremallyDisconnected X)) :
    T0Space X :=
    TopologyByExample.FiniteT0.t0Space_of_finite_biconnected_not_ed h3
private theorem clause971 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (ExtremallyDisconnected X) ∨ (T0Space X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (ExtremallyDisconnected X)).elim Or.inl (fun h2 ↦ Or.inr (@rule971 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies971 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true), (⟨268, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause971 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule972 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_finiteRank_countableExtent h2
private theorem clause972 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace X) ∨ ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∨ (LindelofSpace X) :=
  (Classical.em (TopologyByExample.FiniteCantorBendixsonRankSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))).elim (fun h1 ↦ Or.inr (@rule972 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies972 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨97, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause972 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule973 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.countableDimensionalSpace_of_finiteCantorBendixsonRank
private theorem clause973 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (TopologyByExample.FiniteCantorBendixsonRankSpace X)).elim (fun h0 ↦ Or.inr (@rule973 X t h0)) Or.inl
private theorem satisfies973 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨97, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause973 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule974 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.scatteredSpace_of_finiteCantorBendixsonRankSpace
private theorem clause974 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace X) ∨ (TopologyByExample.ScatteredSpace X) :=
  (Classical.em (TopologyByExample.FiniteCantorBendixsonRankSpace X)).elim (fun h0 ↦ Or.inr (@rule974 X t h0)) Or.inl
private theorem satisfies974 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨97, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause974 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule975 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T177 _ _ inferInstance h2 hn)
private theorem clause975 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (TopologyByExample.FiniteCantorBendixsonRankSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule975 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies975 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨97, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause975 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule976 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T767 _ _ inferInstance h2 hn)
private theorem clause976 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.FiniteCantorBendixsonRankSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule976 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies976 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨97, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause976 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule977 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] [SeqCompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T501 _ _ inferInstance hn inferInstance)
private theorem clause977 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace X) ∨ ¬(SeqCompactSpace X) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (TopologyByExample.FiniteCantorBendixsonRankSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SeqCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule977 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies977 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨97, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause977 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule978 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.StronglyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T341 _ _ inferInstance hn h2)
private theorem clause978 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (TopologyByExample.FiniteCantorBendixsonRankSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule978 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies978 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨97, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause978 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule979 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteDimensionalSpace X] [SecondCountableTopology X] [RegularSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
private theorem clause979 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(RegularSpace X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (TopologyByExample.FiniteDimensionalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h2 ↦ Or.inr (@rule979 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies979 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨98, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause979 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule980 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteDimensionalSpace X] [T1Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_t1_finiteDimensional
private theorem clause980 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteDimensionalSpace X) ∨ ¬(T1Space X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (TopologyByExample.FiniteDimensionalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule980 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies980 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨98, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause980 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule981 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.finiteFundamentalGroup_finitelyGeneratedFundamentalGroup
private theorem clause981 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∨ (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X) :=
  (Classical.em (TopologyByExample.FiniteFundamentalGroupSpace X)).elim (fun h0 ↦ Or.inr (@rule981 X t h0)) Or.inl
private theorem satisfies981 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨99, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause981 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule982 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finiteHomeo_finitelyManyOrbits_finite
private theorem clause982 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∨ ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.FiniteHomeomorphismGroup X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FinitelyManyOrbitsSpace X)).elim (fun h1 ↦ Or.inr (@rule982 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies982 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨100, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause982 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule983 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.finiteHomeomorphismGroup_countableHomeomorphismGroup
private theorem clause983 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∨ (TopologyByExample.CountableHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.FiniteHomeomorphismGroup X)).elim (fun h0 ↦ Or.inr (@rule983 X t h0)) Or.inl
private theorem satisfies983 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨100, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause983 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule984 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.finiteHomeomorphismGroup_torsionHomeomorphismGroup
private theorem clause984 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∨ (TopologyByExample.TorsionHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.FiniteHomeomorphismGroup X)).elim (fun h0 ↦ Or.inr (@rule984 X t h0)) Or.inl
private theorem satisfies984 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨100, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause984 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule985 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] [T1Space X] [TopologyByExample.OpenOrbitsSpace X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.finiteHomeo_t1_openOrbits_discrete
private theorem clause985 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.OpenOrbitsSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.FiniteHomeomorphismGroup X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h2 ↦ Or.inr (@rule985 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies985 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨100, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause985 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule986 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.finiteHomeomorphismGroup_compactOpenHomeoGroup
private theorem clause986 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (TopologyByExample.FiniteHomeomorphismGroup X)).elim (fun h0 ↦ Or.inr (@rule986 X t h0)) Or.inl
private theorem satisfies986 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨100, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause986 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule987 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] [TopologyByExample.PartitionTopologySpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T762 _ _ inferInstance hn inferInstance)
private theorem clause987 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∨ ¬(TopologyByExample.PartitionTopologySpace X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :=
  (Classical.em (TopologyByExample.FiniteHomeomorphismGroup X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PartitionTopologySpace X)).elim (fun h1 ↦ Or.inr (@rule987 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies987 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨100, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause987 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule988 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] [TopologyByExample.PartitionTopologySpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T108 _ _ hn inferInstance inferInstance)
private theorem clause988 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∨ ¬(TopologyByExample.PartitionTopologySpace X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.FiniteHomeomorphismGroup X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PartitionTopologySpace X)).elim (fun h1 ↦ Or.inr (@rule988 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies988 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨100, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause988 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule989 (X : Type u) [TopologicalSpace X] [Finite X] :
    AlexandrovDiscrete X :=
    Finite.toAlexandrovDiscrete
private theorem clause989 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (AlexandrovDiscrete X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule989 X t h0)) Or.inl
private theorem satisfies989 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause989 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule990 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.AnticompactSpace.of_finite
private theorem clause990 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (TopologyByExample.AnticompactSpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule990 X t h0)) Or.inl
private theorem satisfies990 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause990 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule991 (X : Type u) [TopologicalSpace X] [Finite X] :
    BaireSpace X :=
    TopologyByExample.SizeTwoGapResolutions.baireSpace_of_finite
private theorem clause991 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (BaireSpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule991 X t h0)) Or.inl
private theorem satisfies991 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause991 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule992 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.finite_compactOpenHomeoGroup
private theorem clause992 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule992 X t h0)) Or.inl
private theorem satisfies992 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause992 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule993 (X : Type u) [TopologicalSpace X] [Finite X] :
    CompactSpace X :=
    Finite.compactSpace
private theorem clause993 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (CompactSpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule993 X t h0)) Or.inl
private theorem satisfies993 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause993 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule994 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.CountableEndomorphisms X :=
    TopologyByExample.countableEndomorphisms_of_finite
private theorem clause994 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (TopologyByExample.CountableEndomorphisms X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule994 X t h0)) Or.inl
private theorem satisfies994 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause994 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule995 (X : Type u) [TopologicalSpace X] [Finite X] :
    Countable X :=
    inferInstance
private theorem clause995 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (Countable X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule995 X t h0)) Or.inl
private theorem satisfies995 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause995 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule996 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.FSpace X :=
    TopologyByExample.finite_fSpace
private theorem clause996 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (TopologyByExample.FSpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule996 X t h0)) Or.inl
private theorem satisfies996 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause996 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule997 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.finite_finiteHomeomorphismGroup
private theorem clause997 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (TopologyByExample.FiniteHomeomorphismGroup X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule997 X t h0)) Or.inl
private theorem satisfies997 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause997 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule998 (X : Type u) [TopologicalSpace X] [Finite X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologyByExample.FiniteOpens.of_finite
private theorem clause998 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (Finite (TopologicalSpace.Opens X)) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule998 X t h0)) Or.inl
private theorem satisfies998 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause998 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule999 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.finite_finitelyManyOrbits
private theorem clause999 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule999 X t h0)) Or.inl
private theorem satisfies999 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause999 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1000 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.finite_hereditarilyParacompactSpace
private theorem clause1000 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (TopologyByExample.HereditarilyParacompactSpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule1000 X t h0)) Or.inl
private theorem satisfies1000 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1000 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1001 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.LocallyFiniteSpace.of_finite
private theorem clause1001 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (TopologyByExample.LocallyFiniteSpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule1001 X t h0)) Or.inl
private theorem satisfies1001 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1001 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1002 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologicalSpace.NoetherianSpace X :=
    inferInstance
private theorem clause1002 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (TopologicalSpace.NoetherianSpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule1002 X t h0)) Or.inl
private theorem satisfies1002 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1002 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1003 (X : Type u) [TopologicalSpace X] [Finite X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.finite_not_hasNontrivialConvergentSequence
private theorem clause1003 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule1003 X t h0)) Or.inl
private theorem satisfies1003 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause1003 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1004 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.ScottTopologySpace X :=
    TopologyByExample.finite_scottTopologySpace
private theorem clause1004 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (TopologyByExample.ScottTopologySpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule1004 X t h0)) Or.inl
private theorem satisfies1004 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1004 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1005 (X : Type u) [TopologicalSpace X] [Finite X] :
    SecondCountableTopology X :=
    inferInstance
private theorem clause1005 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (SecondCountableTopology X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule1005 X t h0)) Or.inl
private theorem satisfies1005 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1005 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1006 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.TorontoSpace.of_finite
private theorem clause1006 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (TopologyByExample.TorontoSpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule1006 X t h0)) Or.inl
private theorem satisfies1006 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1006 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1007 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.finite_wellFilteredSpace
private theorem clause1007 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ (TopologyByExample.WellFilteredSpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr (@rule1007 X t h0)) Or.inl
private theorem satisfies1007 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1007 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1008 (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] [TopologyByExample.BiconnectedSpace X] (h4 : ¬(ExtremallyDisconnected X)) :
    TopologyByExample.HasDispersionPoint X :=
    TopologyByExample.FiniteT0.hasDispersionPoint_of_finite_t0_biconnected_not_ed h4
private theorem clause1008 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ ¬(T0Space X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (ExtremallyDisconnected X) ∨ (TopologyByExample.HasDispersionPoint X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (ExtremallyDisconnected X)).elim Or.inl (fun h3 ↦ Or.inr (@rule1008 X t h0 h1 h2 h3)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1008 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true), (⟨121, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1008 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1009 (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] [TopologyByExample.BiconnectedSpace X] (h4 : ¬(ExtremallyDisconnected X)) :
    TopologyByExample.SemiregularSpace X :=
    TopologyByExample.FiniteT0.semiregularSpace_of_finite_t0_biconnected_not_ed h4
private theorem clause1009 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ ¬(T0Space X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (ExtremallyDisconnected X) ∨ (TopologyByExample.SemiregularSpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (ExtremallyDisconnected X)).elim Or.inl (fun h3 ↦ Or.inr (@rule1009 X t h0 h1 h2 h3)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1009 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true), (⟨230, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1009 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1010 (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] [TopologyByExample.HomogeneousSpace X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.finite_t0_homogeneous_discrete
private theorem clause1010 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ ¬(T0Space X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h2 ↦ Or.inr (@rule1010 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1010 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1010 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1011 (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X :=
    TopologyByExample.finiteCantorBendixsonRankSpace_of_finite_of_t0Space
private theorem clause1011 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ ¬(T0Space X) ∨ (TopologyByExample.FiniteCantorBendixsonRankSpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule1011 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1011 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1011 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1012 (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] :
    TopologyByExample.ScatteredSpace X :=
    inferInstance
private theorem clause1012 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ ¬(T0Space X) ∨ (TopologyByExample.ScatteredSpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule1012 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1012 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1012 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1013 (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_finite_of_t0Space
private theorem clause1013 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ ¬(T0Space X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule1013 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1013 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1013 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1014 (X : Type u) [TopologicalSpace X] [Finite X] [T1Space X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.CompactHausdorff.finite_t1_linearlyOrderable
private theorem clause1014 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ ¬(T1Space X) ∨ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule1014 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1014 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1014 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1015 (X : Type u) [TopologicalSpace X] [Finite X] [T2Space X] :
    TopologyByExample.DyadicSpace X :=
    TopologyByExample.CompactHausdorff.finite_t2_dyadic
private theorem clause1015 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ ¬(T2Space X) ∨ (TopologyByExample.DyadicSpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule1015 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1015 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1015 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1016 (X : Type u) [TopologicalSpace X] [Finite X] [T2Space X] :
    TopologyByExample.EberleinCompactSpace X :=
    TopologyByExample.CompactHausdorff.finite_t2_eberleinCompact
private theorem clause1016 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ ¬(T2Space X) ∨ (TopologyByExample.EberleinCompactSpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule1016 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1016 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1016 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1017 (X : Type u) [TopologicalSpace X] [Finite X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.finitelyGeneratedHomologySpace
private theorem clause1017 (X : Type u) [t : TopologicalSpace X] : ¬(Finite X) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.FinitelyGeneratedHomologySpace X) :=
  (Classical.em (Finite X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1017 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1017 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1017 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1018 (X : Type u) [TopologicalSpace X] [TopologyByExample.FinitelyGeneratedHomologySpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.SatH.openComponents_of_finitelyGeneratedHomology
private theorem clause1018 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FinitelyGeneratedHomologySpace X) ∨ (TopologyByExample.LocalHomotopy.OpenComponents (X)) :=
  (Classical.em (TopologyByExample.FinitelyGeneratedHomologySpace X)).elim (fun h0 ↦ Or.inr (@rule1018 X t h0)) Or.inl
private theorem satisfies1018 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨103, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1018 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1019 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.FiniteOpens.alexandrovDiscrete h1
private theorem clause1019 (X : Type u) [t : TopologicalSpace X] : ¬(Finite (TopologicalSpace.Opens X)) ∨ (AlexandrovDiscrete X) :=
  (Classical.em (Finite (TopologicalSpace.Opens X))).elim (fun h0 ↦ Or.inr (@rule1019 X t h0)) Or.inl
private theorem satisfies1019 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨104, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1019 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1020 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    TopologyByExample.ArtinianSpace X :=
    TopologyByExample.FiniteOpens.artinian h1
private theorem clause1020 (X : Type u) [t : TopologicalSpace X] : ¬(Finite (TopologicalSpace.Opens X)) ∨ (TopologyByExample.ArtinianSpace X) :=
  (Classical.em (Finite (TopologicalSpace.Opens X))).elim (fun h0 ↦ Or.inr (@rule1020 X t h0)) Or.inl
private theorem satisfies1020 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨104, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1020 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1021 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    BaireSpace X :=
    TopologyByExample.FiniteOpens.baireSpace h1
private theorem clause1021 (X : Type u) [t : TopologicalSpace X] : ¬(Finite (TopologicalSpace.Opens X)) ∨ (BaireSpace X) :=
  (Classical.em (Finite (TopologicalSpace.Opens X))).elim (fun h0 ↦ Or.inr (@rule1021 X t h0)) Or.inl
private theorem satisfies1021 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨104, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1021 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1022 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.FiniteOpens.noetherian h1
private theorem clause1022 (X : Type u) [t : TopologicalSpace X] : ¬(Finite (TopologicalSpace.Opens X)) ∨ (TopologicalSpace.NoetherianSpace X) :=
  (Classical.em (Finite (TopologicalSpace.Opens X))).elim (fun h0 ↦ Or.inr (@rule1022 X t h0)) Or.inl
private theorem satisfies1022 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨104, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1022 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1023 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    SecondCountableTopology X :=
    TopologyByExample.FiniteOpens.secondCountable h1
private theorem clause1023 (X : Type u) [t : TopologicalSpace X] : ¬(Finite (TopologicalSpace.Opens X)) ∨ (SecondCountableTopology X) :=
  (Classical.em (Finite (TopologicalSpace.Opens X))).elim (fun h0 ↦ Or.inr (@rule1023 X t h0)) Or.inl
private theorem satisfies1023 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨104, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1023 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1024 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) [T0Space X] :
    Finite X :=
    TopologyByExample.FiniteOpens.finite h1
private theorem clause1024 (X : Type u) [t : TopologicalSpace X] : ¬(Finite (TopologicalSpace.Opens X)) ∨ ¬(T0Space X) ∨ (Finite X) :=
  (Classical.em (Finite (TopologicalSpace.Opens X))).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule1024 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1024 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨104, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1024 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1025 (X : Type u) [TopologicalSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.RigidSpace X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finitelyManyOrbits_rigid_finite
private theorem clause1025 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∨ ¬(TopologyByExample.RigidSpace X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.FinitelyManyOrbitsSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RigidSpace X)).elim (fun h1 ↦ Or.inr (@rule1025 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1025 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨105, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1025 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1026 (X : Type u) [TopologicalSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.RigidSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T834 _ _ inferInstance hn inferInstance)
private theorem clause1026 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∨ ¬(TopologyByExample.RigidSpace X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :=
  (Classical.em (TopologyByExample.FinitelyManyOrbitsSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RigidSpace X)).elim (fun h1 ↦ Or.inr (@rule1026 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1026 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨105, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1026 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1027 (X : Type u) [TopologicalSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.RigidSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T407 _ _ hn inferInstance inferInstance)
private theorem clause1027 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∨ ¬(TopologyByExample.RigidSpace X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.FinitelyManyOrbitsSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RigidSpace X)).elim (fun h1 ↦ Or.inr (@rule1027 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1027 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨105, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1027 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1028 (X : Type u) [TopologicalSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.RigidSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T565 _ _ inferInstance inferInstance hn)
private theorem clause1028 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∨ ¬(TopologyByExample.RigidSpace X) ∨ (TopologyByExample.StronglyZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.FinitelyManyOrbitsSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RigidSpace X)).elim (fun h1 ↦ Or.inr (@rule1028 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1028 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨105, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1028 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1029 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [FirstCountableTopology X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    by obtain ⟨g, hg⟩ := (inferInstance : TopologyByExample.AdmitsTopologicalGroupStructure X).out; exact TopologyByExample.pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable (G := X)
private theorem clause1029 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(FirstCountableTopology X) ∨ (TopologicalSpace.PseudoMetrizableSpace X) :=
  (Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h0 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h1 ↦ Or.inr (@rule1029 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1029 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨4, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1029 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1030 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] (h2 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.firstCountable_cardAtMostContinuum_weightAtMostContinuum h2
private theorem clause1030 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(Cardinal.mk X ≤ Cardinal.continuum) ∨ (TopologyByExample.WeightAtMostContinuum X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (Cardinal.mk X ≤ Cardinal.continuum)).elim (fun h1 ↦ Or.inr (@rule1030 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1030 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1030 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1031 (X : Type u) [TopologicalSpace X] [T2Space X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.HarvestedImplications.cardinal_le_continuum_of_ccc_firstCountable h2
private theorem clause1031 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ ¬(FirstCountableTopology X) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h1 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h2 ↦ Or.inr (@rule1031 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1031 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1031 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1032 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.CoherentSpace X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.DSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CoherentFirstLocal.locallyCompactSpace_of_dSpace
private theorem clause1032 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(TopologyByExample.CoherentSpace X) ∨ ¬(TopologyByExample.CoreCompactSpace X) ∨ ¬(TopologyByExample.DSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoherentSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CoreCompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DSpace X)).elim (fun h3 ↦ Or.inr (@rule1032 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1032 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1032 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1033 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.CompactTests.Hemicompact X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.CompactTests.first_hemi
private theorem clause1033 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(TopologyByExample.CompactTests.Hemicompact X) ∨ (WeaklyLocallyCompactSpace X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.Hemicompact X)).elim (fun h1 ↦ Or.inr (@rule1033 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1033 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1033 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1034 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.Alpha.firstCountable
private theorem clause1034 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ (TopologyByExample.Alpha.Space .one X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule1034 X t h0)) Or.inl
private theorem satisfies1034 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1034 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1035 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.CountablePiCharacter.of_first
private theorem clause1035 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ (TopologyByExample.CountablePiCharacter X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule1035 X t h0)) Or.inl
private theorem satisfies1035 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1035 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1036 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    FrechetUrysohnSpace X :=
    inferInstance
private theorem clause1036 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ (FrechetUrysohnSpace X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule1036 X t h0)) Or.inl
private theorem satisfies1036 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1036 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1037 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.WSpace.of_first
private theorem clause1037 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ (TopologyByExample.WSpace X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule1037 X t h0)) Or.inl
private theorem satisfies1037 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1037 X))
private theorem chunk0 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 692 ≤ i.val) (hhi : i.val < 820) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 756 then if h1 : i.val < 724 then if h2 : i.val < 708 then if h3 : i.val < 700 then if h4 : i.val < 696 then if h5 : i.val < 694 then if h6 : i.val < 693 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨692, of_decide_eq_true rfl⟩).symm (satisfies692 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨693, of_decide_eq_true rfl⟩).symm (satisfies693 X) else if h6 : i.val < 695 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨694, of_decide_eq_true rfl⟩).symm (satisfies694 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨695, of_decide_eq_true rfl⟩).symm (satisfies695 X) else if h5 : i.val < 698 then if h6 : i.val < 697 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨696, of_decide_eq_true rfl⟩).symm (satisfies696 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨697, of_decide_eq_true rfl⟩).symm (satisfies697 X) else if h6 : i.val < 699 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨698, of_decide_eq_true rfl⟩).symm (satisfies698 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨699, of_decide_eq_true rfl⟩).symm (satisfies699 X) else if h4 : i.val < 704 then if h5 : i.val < 702 then if h6 : i.val < 701 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨700, of_decide_eq_true rfl⟩).symm (satisfies700 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨701, of_decide_eq_true rfl⟩).symm (satisfies701 X) else if h6 : i.val < 703 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨702, of_decide_eq_true rfl⟩).symm (satisfies702 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨703, of_decide_eq_true rfl⟩).symm (satisfies703 X) else if h5 : i.val < 706 then if h6 : i.val < 705 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨704, of_decide_eq_true rfl⟩).symm (satisfies704 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨705, of_decide_eq_true rfl⟩).symm (satisfies705 X) else if h6 : i.val < 707 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨706, of_decide_eq_true rfl⟩).symm (satisfies706 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨707, of_decide_eq_true rfl⟩).symm (satisfies707 X) else if h3 : i.val < 716 then if h4 : i.val < 712 then if h5 : i.val < 710 then if h6 : i.val < 709 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨708, of_decide_eq_true rfl⟩).symm (satisfies708 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨709, of_decide_eq_true rfl⟩).symm (satisfies709 X) else if h6 : i.val < 711 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨710, of_decide_eq_true rfl⟩).symm (satisfies710 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨711, of_decide_eq_true rfl⟩).symm (satisfies711 X) else if h5 : i.val < 714 then if h6 : i.val < 713 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨712, of_decide_eq_true rfl⟩).symm (satisfies712 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨713, of_decide_eq_true rfl⟩).symm (satisfies713 X) else if h6 : i.val < 715 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨714, of_decide_eq_true rfl⟩).symm (satisfies714 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨715, of_decide_eq_true rfl⟩).symm (satisfies715 X) else if h4 : i.val < 720 then if h5 : i.val < 718 then if h6 : i.val < 717 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨716, of_decide_eq_true rfl⟩).symm (satisfies716 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨717, of_decide_eq_true rfl⟩).symm (satisfies717 X) else if h6 : i.val < 719 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨718, of_decide_eq_true rfl⟩).symm (satisfies718 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨719, of_decide_eq_true rfl⟩).symm (satisfies719 X) else if h5 : i.val < 722 then if h6 : i.val < 721 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨720, of_decide_eq_true rfl⟩).symm (satisfies720 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨721, of_decide_eq_true rfl⟩).symm (satisfies721 X) else if h6 : i.val < 723 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨722, of_decide_eq_true rfl⟩).symm (satisfies722 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨723, of_decide_eq_true rfl⟩).symm (satisfies723 X) else if h2 : i.val < 740 then if h3 : i.val < 732 then if h4 : i.val < 728 then if h5 : i.val < 726 then if h6 : i.val < 725 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨724, of_decide_eq_true rfl⟩).symm (satisfies724 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨725, of_decide_eq_true rfl⟩).symm (satisfies725 X) else if h6 : i.val < 727 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨726, of_decide_eq_true rfl⟩).symm (satisfies726 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨727, of_decide_eq_true rfl⟩).symm (satisfies727 X) else if h5 : i.val < 730 then if h6 : i.val < 729 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨728, of_decide_eq_true rfl⟩).symm (satisfies728 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨729, of_decide_eq_true rfl⟩).symm (satisfies729 X) else if h6 : i.val < 731 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨730, of_decide_eq_true rfl⟩).symm (satisfies730 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨731, of_decide_eq_true rfl⟩).symm (satisfies731 X) else if h4 : i.val < 736 then if h5 : i.val < 734 then if h6 : i.val < 733 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨732, of_decide_eq_true rfl⟩).symm (satisfies732 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨733, of_decide_eq_true rfl⟩).symm (satisfies733 X) else if h6 : i.val < 735 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨734, of_decide_eq_true rfl⟩).symm (satisfies734 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨735, of_decide_eq_true rfl⟩).symm (satisfies735 X) else if h5 : i.val < 738 then if h6 : i.val < 737 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨736, of_decide_eq_true rfl⟩).symm (satisfies736 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨737, of_decide_eq_true rfl⟩).symm (satisfies737 X) else if h6 : i.val < 739 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨738, of_decide_eq_true rfl⟩).symm (satisfies738 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨739, of_decide_eq_true rfl⟩).symm (satisfies739 X) else if h3 : i.val < 748 then if h4 : i.val < 744 then if h5 : i.val < 742 then if h6 : i.val < 741 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨740, of_decide_eq_true rfl⟩).symm (satisfies740 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨741, of_decide_eq_true rfl⟩).symm (satisfies741 X) else if h6 : i.val < 743 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨742, of_decide_eq_true rfl⟩).symm (satisfies742 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨743, of_decide_eq_true rfl⟩).symm (satisfies743 X) else if h5 : i.val < 746 then if h6 : i.val < 745 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨744, of_decide_eq_true rfl⟩).symm (satisfies744 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨745, of_decide_eq_true rfl⟩).symm (satisfies745 X) else if h6 : i.val < 747 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨746, of_decide_eq_true rfl⟩).symm (satisfies746 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨747, of_decide_eq_true rfl⟩).symm (satisfies747 X) else if h4 : i.val < 752 then if h5 : i.val < 750 then if h6 : i.val < 749 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨748, of_decide_eq_true rfl⟩).symm (satisfies748 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨749, of_decide_eq_true rfl⟩).symm (satisfies749 X) else if h6 : i.val < 751 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨750, of_decide_eq_true rfl⟩).symm (satisfies750 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨751, of_decide_eq_true rfl⟩).symm (satisfies751 X) else if h5 : i.val < 754 then if h6 : i.val < 753 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨752, of_decide_eq_true rfl⟩).symm (satisfies752 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨753, of_decide_eq_true rfl⟩).symm (satisfies753 X) else if h6 : i.val < 755 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨754, of_decide_eq_true rfl⟩).symm (satisfies754 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨755, of_decide_eq_true rfl⟩).symm (satisfies755 X) else if h1 : i.val < 788 then if h2 : i.val < 772 then if h3 : i.val < 764 then if h4 : i.val < 760 then if h5 : i.val < 758 then if h6 : i.val < 757 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨756, of_decide_eq_true rfl⟩).symm (satisfies756 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨757, of_decide_eq_true rfl⟩).symm (satisfies757 X) else if h6 : i.val < 759 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨758, of_decide_eq_true rfl⟩).symm (satisfies758 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨759, of_decide_eq_true rfl⟩).symm (satisfies759 X) else if h5 : i.val < 762 then if h6 : i.val < 761 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨760, of_decide_eq_true rfl⟩).symm (satisfies760 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨761, of_decide_eq_true rfl⟩).symm (satisfies761 X) else if h6 : i.val < 763 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨762, of_decide_eq_true rfl⟩).symm (satisfies762 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨763, of_decide_eq_true rfl⟩).symm (satisfies763 X) else if h4 : i.val < 768 then if h5 : i.val < 766 then if h6 : i.val < 765 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨764, of_decide_eq_true rfl⟩).symm (satisfies764 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨765, of_decide_eq_true rfl⟩).symm (satisfies765 X) else if h6 : i.val < 767 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨766, of_decide_eq_true rfl⟩).symm (satisfies766 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨767, of_decide_eq_true rfl⟩).symm (satisfies767 X) else if h5 : i.val < 770 then if h6 : i.val < 769 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨768, of_decide_eq_true rfl⟩).symm (satisfies768 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨769, of_decide_eq_true rfl⟩).symm (satisfies769 X) else if h6 : i.val < 771 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨770, of_decide_eq_true rfl⟩).symm (satisfies770 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨771, of_decide_eq_true rfl⟩).symm (satisfies771 X) else if h3 : i.val < 780 then if h4 : i.val < 776 then if h5 : i.val < 774 then if h6 : i.val < 773 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨772, of_decide_eq_true rfl⟩).symm (satisfies772 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨773, of_decide_eq_true rfl⟩).symm (satisfies773 X) else if h6 : i.val < 775 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨774, of_decide_eq_true rfl⟩).symm (satisfies774 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨775, of_decide_eq_true rfl⟩).symm (satisfies775 X) else if h5 : i.val < 778 then if h6 : i.val < 777 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨776, of_decide_eq_true rfl⟩).symm (satisfies776 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨777, of_decide_eq_true rfl⟩).symm (satisfies777 X) else if h6 : i.val < 779 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨778, of_decide_eq_true rfl⟩).symm (satisfies778 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨779, of_decide_eq_true rfl⟩).symm (satisfies779 X) else if h4 : i.val < 784 then if h5 : i.val < 782 then if h6 : i.val < 781 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨780, of_decide_eq_true rfl⟩).symm (satisfies780 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨781, of_decide_eq_true rfl⟩).symm (satisfies781 X) else if h6 : i.val < 783 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨782, of_decide_eq_true rfl⟩).symm (satisfies782 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨783, of_decide_eq_true rfl⟩).symm (satisfies783 X) else if h5 : i.val < 786 then if h6 : i.val < 785 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨784, of_decide_eq_true rfl⟩).symm (satisfies784 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨785, of_decide_eq_true rfl⟩).symm (satisfies785 X) else if h6 : i.val < 787 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨786, of_decide_eq_true rfl⟩).symm (satisfies786 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨787, of_decide_eq_true rfl⟩).symm (satisfies787 X) else if h2 : i.val < 804 then if h3 : i.val < 796 then if h4 : i.val < 792 then if h5 : i.val < 790 then if h6 : i.val < 789 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨788, of_decide_eq_true rfl⟩).symm (satisfies788 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨789, of_decide_eq_true rfl⟩).symm (satisfies789 X) else if h6 : i.val < 791 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨790, of_decide_eq_true rfl⟩).symm (satisfies790 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨791, of_decide_eq_true rfl⟩).symm (satisfies791 X) else if h5 : i.val < 794 then if h6 : i.val < 793 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨792, of_decide_eq_true rfl⟩).symm (satisfies792 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨793, of_decide_eq_true rfl⟩).symm (satisfies793 X) else if h6 : i.val < 795 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨794, of_decide_eq_true rfl⟩).symm (satisfies794 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨795, of_decide_eq_true rfl⟩).symm (satisfies795 X) else if h4 : i.val < 800 then if h5 : i.val < 798 then if h6 : i.val < 797 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨796, of_decide_eq_true rfl⟩).symm (satisfies796 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨797, of_decide_eq_true rfl⟩).symm (satisfies797 X) else if h6 : i.val < 799 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨798, of_decide_eq_true rfl⟩).symm (satisfies798 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨799, of_decide_eq_true rfl⟩).symm (satisfies799 X) else if h5 : i.val < 802 then if h6 : i.val < 801 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨800, of_decide_eq_true rfl⟩).symm (satisfies800 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨801, of_decide_eq_true rfl⟩).symm (satisfies801 X) else if h6 : i.val < 803 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨802, of_decide_eq_true rfl⟩).symm (satisfies802 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨803, of_decide_eq_true rfl⟩).symm (satisfies803 X) else if h3 : i.val < 812 then if h4 : i.val < 808 then if h5 : i.val < 806 then if h6 : i.val < 805 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨804, of_decide_eq_true rfl⟩).symm (satisfies804 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨805, of_decide_eq_true rfl⟩).symm (satisfies805 X) else if h6 : i.val < 807 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨806, of_decide_eq_true rfl⟩).symm (satisfies806 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨807, of_decide_eq_true rfl⟩).symm (satisfies807 X) else if h5 : i.val < 810 then if h6 : i.val < 809 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨808, of_decide_eq_true rfl⟩).symm (satisfies808 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨809, of_decide_eq_true rfl⟩).symm (satisfies809 X) else if h6 : i.val < 811 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨810, of_decide_eq_true rfl⟩).symm (satisfies810 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨811, of_decide_eq_true rfl⟩).symm (satisfies811 X) else if h4 : i.val < 816 then if h5 : i.val < 814 then if h6 : i.val < 813 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨812, of_decide_eq_true rfl⟩).symm (satisfies812 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨813, of_decide_eq_true rfl⟩).symm (satisfies813 X) else if h6 : i.val < 815 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨814, of_decide_eq_true rfl⟩).symm (satisfies814 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨815, of_decide_eq_true rfl⟩).symm (satisfies815 X) else if h5 : i.val < 818 then if h6 : i.val < 817 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨816, of_decide_eq_true rfl⟩).symm (satisfies816 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨817, of_decide_eq_true rfl⟩).symm (satisfies817 X) else if h6 : i.val < 819 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨818, of_decide_eq_true rfl⟩).symm (satisfies818 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨819, of_decide_eq_true rfl⟩).symm (satisfies819 X)
private theorem chunk1 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 820 ≤ i.val) (hhi : i.val < 948) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 884 then if h1 : i.val < 852 then if h2 : i.val < 836 then if h3 : i.val < 828 then if h4 : i.val < 824 then if h5 : i.val < 822 then if h6 : i.val < 821 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨820, of_decide_eq_true rfl⟩).symm (satisfies820 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨821, of_decide_eq_true rfl⟩).symm (satisfies821 X) else if h6 : i.val < 823 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨822, of_decide_eq_true rfl⟩).symm (satisfies822 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨823, of_decide_eq_true rfl⟩).symm (satisfies823 X) else if h5 : i.val < 826 then if h6 : i.val < 825 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨824, of_decide_eq_true rfl⟩).symm (satisfies824 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨825, of_decide_eq_true rfl⟩).symm (satisfies825 X) else if h6 : i.val < 827 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨826, of_decide_eq_true rfl⟩).symm (satisfies826 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨827, of_decide_eq_true rfl⟩).symm (satisfies827 X) else if h4 : i.val < 832 then if h5 : i.val < 830 then if h6 : i.val < 829 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨828, of_decide_eq_true rfl⟩).symm (satisfies828 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨829, of_decide_eq_true rfl⟩).symm (satisfies829 X) else if h6 : i.val < 831 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨830, of_decide_eq_true rfl⟩).symm (satisfies830 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨831, of_decide_eq_true rfl⟩).symm (satisfies831 X) else if h5 : i.val < 834 then if h6 : i.val < 833 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨832, of_decide_eq_true rfl⟩).symm (satisfies832 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨833, of_decide_eq_true rfl⟩).symm (satisfies833 X) else if h6 : i.val < 835 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨834, of_decide_eq_true rfl⟩).symm (satisfies834 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨835, of_decide_eq_true rfl⟩).symm (satisfies835 X) else if h3 : i.val < 844 then if h4 : i.val < 840 then if h5 : i.val < 838 then if h6 : i.val < 837 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨836, of_decide_eq_true rfl⟩).symm (satisfies836 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨837, of_decide_eq_true rfl⟩).symm (satisfies837 X) else if h6 : i.val < 839 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨838, of_decide_eq_true rfl⟩).symm (satisfies838 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨839, of_decide_eq_true rfl⟩).symm (satisfies839 X) else if h5 : i.val < 842 then if h6 : i.val < 841 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨840, of_decide_eq_true rfl⟩).symm (satisfies840 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨841, of_decide_eq_true rfl⟩).symm (satisfies841 X) else if h6 : i.val < 843 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨842, of_decide_eq_true rfl⟩).symm (satisfies842 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨843, of_decide_eq_true rfl⟩).symm (satisfies843 X) else if h4 : i.val < 848 then if h5 : i.val < 846 then if h6 : i.val < 845 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨844, of_decide_eq_true rfl⟩).symm (satisfies844 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨845, of_decide_eq_true rfl⟩).symm (satisfies845 X) else if h6 : i.val < 847 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨846, of_decide_eq_true rfl⟩).symm (satisfies846 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨847, of_decide_eq_true rfl⟩).symm (satisfies847 X) else if h5 : i.val < 850 then if h6 : i.val < 849 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨848, of_decide_eq_true rfl⟩).symm (satisfies848 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨849, of_decide_eq_true rfl⟩).symm (satisfies849 X) else if h6 : i.val < 851 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨850, of_decide_eq_true rfl⟩).symm (satisfies850 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨851, of_decide_eq_true rfl⟩).symm (satisfies851 X) else if h2 : i.val < 868 then if h3 : i.val < 860 then if h4 : i.val < 856 then if h5 : i.val < 854 then if h6 : i.val < 853 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨852, of_decide_eq_true rfl⟩).symm (satisfies852 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨853, of_decide_eq_true rfl⟩).symm (satisfies853 X) else if h6 : i.val < 855 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨854, of_decide_eq_true rfl⟩).symm (satisfies854 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨855, of_decide_eq_true rfl⟩).symm (satisfies855 X) else if h5 : i.val < 858 then if h6 : i.val < 857 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨856, of_decide_eq_true rfl⟩).symm (satisfies856 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨857, of_decide_eq_true rfl⟩).symm (satisfies857 X) else if h6 : i.val < 859 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨858, of_decide_eq_true rfl⟩).symm (satisfies858 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨859, of_decide_eq_true rfl⟩).symm (satisfies859 X) else if h4 : i.val < 864 then if h5 : i.val < 862 then if h6 : i.val < 861 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨860, of_decide_eq_true rfl⟩).symm (satisfies860 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨861, of_decide_eq_true rfl⟩).symm (satisfies861 X) else if h6 : i.val < 863 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨862, of_decide_eq_true rfl⟩).symm (satisfies862 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨863, of_decide_eq_true rfl⟩).symm (satisfies863 X) else if h5 : i.val < 866 then if h6 : i.val < 865 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨864, of_decide_eq_true rfl⟩).symm (satisfies864 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨865, of_decide_eq_true rfl⟩).symm (satisfies865 X) else if h6 : i.val < 867 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨866, of_decide_eq_true rfl⟩).symm (satisfies866 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨867, of_decide_eq_true rfl⟩).symm (satisfies867 X) else if h3 : i.val < 876 then if h4 : i.val < 872 then if h5 : i.val < 870 then if h6 : i.val < 869 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨868, of_decide_eq_true rfl⟩).symm (satisfies868 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨869, of_decide_eq_true rfl⟩).symm (satisfies869 X) else if h6 : i.val < 871 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨870, of_decide_eq_true rfl⟩).symm (satisfies870 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨871, of_decide_eq_true rfl⟩).symm (satisfies871 X) else if h5 : i.val < 874 then if h6 : i.val < 873 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨872, of_decide_eq_true rfl⟩).symm (satisfies872 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨873, of_decide_eq_true rfl⟩).symm (satisfies873 X) else if h6 : i.val < 875 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨874, of_decide_eq_true rfl⟩).symm (satisfies874 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨875, of_decide_eq_true rfl⟩).symm (satisfies875 X) else if h4 : i.val < 880 then if h5 : i.val < 878 then if h6 : i.val < 877 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨876, of_decide_eq_true rfl⟩).symm (satisfies876 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨877, of_decide_eq_true rfl⟩).symm (satisfies877 X) else if h6 : i.val < 879 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨878, of_decide_eq_true rfl⟩).symm (satisfies878 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨879, of_decide_eq_true rfl⟩).symm (satisfies879 X) else if h5 : i.val < 882 then if h6 : i.val < 881 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨880, of_decide_eq_true rfl⟩).symm (satisfies880 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨881, of_decide_eq_true rfl⟩).symm (satisfies881 X) else if h6 : i.val < 883 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨882, of_decide_eq_true rfl⟩).symm (satisfies882 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨883, of_decide_eq_true rfl⟩).symm (satisfies883 X) else if h1 : i.val < 916 then if h2 : i.val < 900 then if h3 : i.val < 892 then if h4 : i.val < 888 then if h5 : i.val < 886 then if h6 : i.val < 885 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨884, of_decide_eq_true rfl⟩).symm (satisfies884 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨885, of_decide_eq_true rfl⟩).symm (satisfies885 X) else if h6 : i.val < 887 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨886, of_decide_eq_true rfl⟩).symm (satisfies886 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨887, of_decide_eq_true rfl⟩).symm (satisfies887 X) else if h5 : i.val < 890 then if h6 : i.val < 889 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨888, of_decide_eq_true rfl⟩).symm (satisfies888 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨889, of_decide_eq_true rfl⟩).symm (satisfies889 X) else if h6 : i.val < 891 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨890, of_decide_eq_true rfl⟩).symm (satisfies890 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨891, of_decide_eq_true rfl⟩).symm (satisfies891 X) else if h4 : i.val < 896 then if h5 : i.val < 894 then if h6 : i.val < 893 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨892, of_decide_eq_true rfl⟩).symm (satisfies892 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨893, of_decide_eq_true rfl⟩).symm (satisfies893 X) else if h6 : i.val < 895 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨894, of_decide_eq_true rfl⟩).symm (satisfies894 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨895, of_decide_eq_true rfl⟩).symm (satisfies895 X) else if h5 : i.val < 898 then if h6 : i.val < 897 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨896, of_decide_eq_true rfl⟩).symm (satisfies896 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨897, of_decide_eq_true rfl⟩).symm (satisfies897 X) else if h6 : i.val < 899 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨898, of_decide_eq_true rfl⟩).symm (satisfies898 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨899, of_decide_eq_true rfl⟩).symm (satisfies899 X) else if h3 : i.val < 908 then if h4 : i.val < 904 then if h5 : i.val < 902 then if h6 : i.val < 901 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨900, of_decide_eq_true rfl⟩).symm (satisfies900 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨901, of_decide_eq_true rfl⟩).symm (satisfies901 X) else if h6 : i.val < 903 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨902, of_decide_eq_true rfl⟩).symm (satisfies902 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨903, of_decide_eq_true rfl⟩).symm (satisfies903 X) else if h5 : i.val < 906 then if h6 : i.val < 905 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨904, of_decide_eq_true rfl⟩).symm (satisfies904 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨905, of_decide_eq_true rfl⟩).symm (satisfies905 X) else if h6 : i.val < 907 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨906, of_decide_eq_true rfl⟩).symm (satisfies906 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨907, of_decide_eq_true rfl⟩).symm (satisfies907 X) else if h4 : i.val < 912 then if h5 : i.val < 910 then if h6 : i.val < 909 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨908, of_decide_eq_true rfl⟩).symm (satisfies908 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨909, of_decide_eq_true rfl⟩).symm (satisfies909 X) else if h6 : i.val < 911 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨910, of_decide_eq_true rfl⟩).symm (satisfies910 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨911, of_decide_eq_true rfl⟩).symm (satisfies911 X) else if h5 : i.val < 914 then if h6 : i.val < 913 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨912, of_decide_eq_true rfl⟩).symm (satisfies912 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨913, of_decide_eq_true rfl⟩).symm (satisfies913 X) else if h6 : i.val < 915 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨914, of_decide_eq_true rfl⟩).symm (satisfies914 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨915, of_decide_eq_true rfl⟩).symm (satisfies915 X) else if h2 : i.val < 932 then if h3 : i.val < 924 then if h4 : i.val < 920 then if h5 : i.val < 918 then if h6 : i.val < 917 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨916, of_decide_eq_true rfl⟩).symm (satisfies916 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨917, of_decide_eq_true rfl⟩).symm (satisfies917 X) else if h6 : i.val < 919 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨918, of_decide_eq_true rfl⟩).symm (satisfies918 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨919, of_decide_eq_true rfl⟩).symm (satisfies919 X) else if h5 : i.val < 922 then if h6 : i.val < 921 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨920, of_decide_eq_true rfl⟩).symm (satisfies920 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨921, of_decide_eq_true rfl⟩).symm (satisfies921 X) else if h6 : i.val < 923 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨922, of_decide_eq_true rfl⟩).symm (satisfies922 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨923, of_decide_eq_true rfl⟩).symm (satisfies923 X) else if h4 : i.val < 928 then if h5 : i.val < 926 then if h6 : i.val < 925 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨924, of_decide_eq_true rfl⟩).symm (satisfies924 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨925, of_decide_eq_true rfl⟩).symm (satisfies925 X) else if h6 : i.val < 927 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨926, of_decide_eq_true rfl⟩).symm (satisfies926 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨927, of_decide_eq_true rfl⟩).symm (satisfies927 X) else if h5 : i.val < 930 then if h6 : i.val < 929 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨928, of_decide_eq_true rfl⟩).symm (satisfies928 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨929, of_decide_eq_true rfl⟩).symm (satisfies929 X) else if h6 : i.val < 931 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨930, of_decide_eq_true rfl⟩).symm (satisfies930 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨931, of_decide_eq_true rfl⟩).symm (satisfies931 X) else if h3 : i.val < 940 then if h4 : i.val < 936 then if h5 : i.val < 934 then if h6 : i.val < 933 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨932, of_decide_eq_true rfl⟩).symm (satisfies932 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨933, of_decide_eq_true rfl⟩).symm (satisfies933 X) else if h6 : i.val < 935 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨934, of_decide_eq_true rfl⟩).symm (satisfies934 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨935, of_decide_eq_true rfl⟩).symm (satisfies935 X) else if h5 : i.val < 938 then if h6 : i.val < 937 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨936, of_decide_eq_true rfl⟩).symm (satisfies936 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨937, of_decide_eq_true rfl⟩).symm (satisfies937 X) else if h6 : i.val < 939 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨938, of_decide_eq_true rfl⟩).symm (satisfies938 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨939, of_decide_eq_true rfl⟩).symm (satisfies939 X) else if h4 : i.val < 944 then if h5 : i.val < 942 then if h6 : i.val < 941 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨940, of_decide_eq_true rfl⟩).symm (satisfies940 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨941, of_decide_eq_true rfl⟩).symm (satisfies941 X) else if h6 : i.val < 943 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨942, of_decide_eq_true rfl⟩).symm (satisfies942 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨943, of_decide_eq_true rfl⟩).symm (satisfies943 X) else if h5 : i.val < 946 then if h6 : i.val < 945 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨944, of_decide_eq_true rfl⟩).symm (satisfies944 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨945, of_decide_eq_true rfl⟩).symm (satisfies945 X) else if h6 : i.val < 947 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨946, of_decide_eq_true rfl⟩).symm (satisfies946 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨947, of_decide_eq_true rfl⟩).symm (satisfies947 X)
private theorem chunk2 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 948 ≤ i.val) (hhi : i.val < 1038) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 993 then if h1 : i.val < 970 then if h2 : i.val < 959 then if h3 : i.val < 953 then if h4 : i.val < 950 then if h5 : i.val < 949 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) hlo) : i = ⟨948, of_decide_eq_true rfl⟩).symm (satisfies948 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨949, of_decide_eq_true rfl⟩).symm (satisfies949 X) else if h5 : i.val < 951 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨950, of_decide_eq_true rfl⟩).symm (satisfies950 X) else if h6 : i.val < 952 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨951, of_decide_eq_true rfl⟩).symm (satisfies951 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨952, of_decide_eq_true rfl⟩).symm (satisfies952 X) else if h4 : i.val < 956 then if h5 : i.val < 954 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨953, of_decide_eq_true rfl⟩).symm (satisfies953 X) else if h6 : i.val < 955 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨954, of_decide_eq_true rfl⟩).symm (satisfies954 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨955, of_decide_eq_true rfl⟩).symm (satisfies955 X) else if h5 : i.val < 957 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨956, of_decide_eq_true rfl⟩).symm (satisfies956 X) else if h6 : i.val < 958 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨957, of_decide_eq_true rfl⟩).symm (satisfies957 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨958, of_decide_eq_true rfl⟩).symm (satisfies958 X) else if h3 : i.val < 964 then if h4 : i.val < 961 then if h5 : i.val < 960 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨959, of_decide_eq_true rfl⟩).symm (satisfies959 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨960, of_decide_eq_true rfl⟩).symm (satisfies960 X) else if h5 : i.val < 962 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨961, of_decide_eq_true rfl⟩).symm (satisfies961 X) else if h6 : i.val < 963 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨962, of_decide_eq_true rfl⟩).symm (satisfies962 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨963, of_decide_eq_true rfl⟩).symm (satisfies963 X) else if h4 : i.val < 967 then if h5 : i.val < 965 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨964, of_decide_eq_true rfl⟩).symm (satisfies964 X) else if h6 : i.val < 966 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨965, of_decide_eq_true rfl⟩).symm (satisfies965 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨966, of_decide_eq_true rfl⟩).symm (satisfies966 X) else if h5 : i.val < 968 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨967, of_decide_eq_true rfl⟩).symm (satisfies967 X) else if h6 : i.val < 969 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨968, of_decide_eq_true rfl⟩).symm (satisfies968 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨969, of_decide_eq_true rfl⟩).symm (satisfies969 X) else if h2 : i.val < 981 then if h3 : i.val < 975 then if h4 : i.val < 972 then if h5 : i.val < 971 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨970, of_decide_eq_true rfl⟩).symm (satisfies970 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨971, of_decide_eq_true rfl⟩).symm (satisfies971 X) else if h5 : i.val < 973 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨972, of_decide_eq_true rfl⟩).symm (satisfies972 X) else if h6 : i.val < 974 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨973, of_decide_eq_true rfl⟩).symm (satisfies973 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨974, of_decide_eq_true rfl⟩).symm (satisfies974 X) else if h4 : i.val < 978 then if h5 : i.val < 976 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨975, of_decide_eq_true rfl⟩).symm (satisfies975 X) else if h6 : i.val < 977 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨976, of_decide_eq_true rfl⟩).symm (satisfies976 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨977, of_decide_eq_true rfl⟩).symm (satisfies977 X) else if h5 : i.val < 979 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨978, of_decide_eq_true rfl⟩).symm (satisfies978 X) else if h6 : i.val < 980 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨979, of_decide_eq_true rfl⟩).symm (satisfies979 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨980, of_decide_eq_true rfl⟩).symm (satisfies980 X) else if h3 : i.val < 987 then if h4 : i.val < 984 then if h5 : i.val < 982 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨981, of_decide_eq_true rfl⟩).symm (satisfies981 X) else if h6 : i.val < 983 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨982, of_decide_eq_true rfl⟩).symm (satisfies982 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨983, of_decide_eq_true rfl⟩).symm (satisfies983 X) else if h5 : i.val < 985 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨984, of_decide_eq_true rfl⟩).symm (satisfies984 X) else if h6 : i.val < 986 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨985, of_decide_eq_true rfl⟩).symm (satisfies985 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨986, of_decide_eq_true rfl⟩).symm (satisfies986 X) else if h4 : i.val < 990 then if h5 : i.val < 988 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨987, of_decide_eq_true rfl⟩).symm (satisfies987 X) else if h6 : i.val < 989 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨988, of_decide_eq_true rfl⟩).symm (satisfies988 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨989, of_decide_eq_true rfl⟩).symm (satisfies989 X) else if h5 : i.val < 991 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨990, of_decide_eq_true rfl⟩).symm (satisfies990 X) else if h6 : i.val < 992 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨991, of_decide_eq_true rfl⟩).symm (satisfies991 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨992, of_decide_eq_true rfl⟩).symm (satisfies992 X) else if h1 : i.val < 1015 then if h2 : i.val < 1004 then if h3 : i.val < 998 then if h4 : i.val < 995 then if h5 : i.val < 994 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h0)) : i = ⟨993, of_decide_eq_true rfl⟩).symm (satisfies993 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨994, of_decide_eq_true rfl⟩).symm (satisfies994 X) else if h5 : i.val < 996 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨995, of_decide_eq_true rfl⟩).symm (satisfies995 X) else if h6 : i.val < 997 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨996, of_decide_eq_true rfl⟩).symm (satisfies996 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨997, of_decide_eq_true rfl⟩).symm (satisfies997 X) else if h4 : i.val < 1001 then if h5 : i.val < 999 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨998, of_decide_eq_true rfl⟩).symm (satisfies998 X) else if h6 : i.val < 1000 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨999, of_decide_eq_true rfl⟩).symm (satisfies999 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1000, of_decide_eq_true rfl⟩).symm (satisfies1000 X) else if h5 : i.val < 1002 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1001, of_decide_eq_true rfl⟩).symm (satisfies1001 X) else if h6 : i.val < 1003 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1002, of_decide_eq_true rfl⟩).symm (satisfies1002 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1003, of_decide_eq_true rfl⟩).symm (satisfies1003 X) else if h3 : i.val < 1009 then if h4 : i.val < 1006 then if h5 : i.val < 1005 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨1004, of_decide_eq_true rfl⟩).symm (satisfies1004 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨1005, of_decide_eq_true rfl⟩).symm (satisfies1005 X) else if h5 : i.val < 1007 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1006, of_decide_eq_true rfl⟩).symm (satisfies1006 X) else if h6 : i.val < 1008 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1007, of_decide_eq_true rfl⟩).symm (satisfies1007 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1008, of_decide_eq_true rfl⟩).symm (satisfies1008 X) else if h4 : i.val < 1012 then if h5 : i.val < 1010 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1009, of_decide_eq_true rfl⟩).symm (satisfies1009 X) else if h6 : i.val < 1011 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1010, of_decide_eq_true rfl⟩).symm (satisfies1010 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1011, of_decide_eq_true rfl⟩).symm (satisfies1011 X) else if h5 : i.val < 1013 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1012, of_decide_eq_true rfl⟩).symm (satisfies1012 X) else if h6 : i.val < 1014 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1013, of_decide_eq_true rfl⟩).symm (satisfies1013 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1014, of_decide_eq_true rfl⟩).symm (satisfies1014 X) else if h2 : i.val < 1026 then if h3 : i.val < 1020 then if h4 : i.val < 1017 then if h5 : i.val < 1016 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨1015, of_decide_eq_true rfl⟩).symm (satisfies1015 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨1016, of_decide_eq_true rfl⟩).symm (satisfies1016 X) else if h5 : i.val < 1018 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1017, of_decide_eq_true rfl⟩).symm (satisfies1017 X) else if h6 : i.val < 1019 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1018, of_decide_eq_true rfl⟩).symm (satisfies1018 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1019, of_decide_eq_true rfl⟩).symm (satisfies1019 X) else if h4 : i.val < 1023 then if h5 : i.val < 1021 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1020, of_decide_eq_true rfl⟩).symm (satisfies1020 X) else if h6 : i.val < 1022 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1021, of_decide_eq_true rfl⟩).symm (satisfies1021 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1022, of_decide_eq_true rfl⟩).symm (satisfies1022 X) else if h5 : i.val < 1024 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1023, of_decide_eq_true rfl⟩).symm (satisfies1023 X) else if h6 : i.val < 1025 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1024, of_decide_eq_true rfl⟩).symm (satisfies1024 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1025, of_decide_eq_true rfl⟩).symm (satisfies1025 X) else if h3 : i.val < 1032 then if h4 : i.val < 1029 then if h5 : i.val < 1027 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨1026, of_decide_eq_true rfl⟩).symm (satisfies1026 X) else if h6 : i.val < 1028 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1027, of_decide_eq_true rfl⟩).symm (satisfies1027 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1028, of_decide_eq_true rfl⟩).symm (satisfies1028 X) else if h5 : i.val < 1030 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1029, of_decide_eq_true rfl⟩).symm (satisfies1029 X) else if h6 : i.val < 1031 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1030, of_decide_eq_true rfl⟩).symm (satisfies1030 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1031, of_decide_eq_true rfl⟩).symm (satisfies1031 X) else if h4 : i.val < 1035 then if h5 : i.val < 1033 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1032, of_decide_eq_true rfl⟩).symm (satisfies1032 X) else if h6 : i.val < 1034 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1033, of_decide_eq_true rfl⟩).symm (satisfies1033 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1034, of_decide_eq_true rfl⟩).symm (satisfies1034 X) else if h5 : i.val < 1036 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1035, of_decide_eq_true rfl⟩).symm (satisfies1035 X) else if h6 : i.val < 1037 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1036, of_decide_eq_true rfl⟩).symm (satisfies1036 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨1037, of_decide_eq_true rfl⟩).symm (satisfies1037 X)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Clause satisfaction for canonical clauses in `[692, 1038)`. -/
theorem satisfies_shard (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 692 ≤ i.val) (hhi : i.val < 1038) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 820 then chunk0 X i hlo h0 else if h1 : i.val < 948 then chunk1 X i (Nat.not_lt.mp h0) h1 else chunk2 X i (Nat.not_lt.mp h1) hhi
end TopologyByExample.Generated.StudyTheory.Shard02
