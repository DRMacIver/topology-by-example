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
import TopologyByExample.Cardinals.Qualitative
import TopologyByExample.Cardinals.StandardQualitative
import TopologyByExample.ForbiddenTriples.Cardinals
import TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
import TopologyByExample.ForbiddenTriples.Separation
import TopologyByExample.Theorems.AbelianOpenOrbits
import TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.AnticompactCoherent
import TopologyByExample.Theorems.ArcConnectedObstructions
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcScattered
import TopologyByExample.Theorems.BelowMeasurable
import TopologyByExample.Theorems.BiconnectedObstructions
import TopologyByExample.Theorems.BiconnectedSmallNormal
import TopologyByExample.Theorems.BiconnectedStrong
import TopologyByExample.Theorems.BiconnectedT0
import TopologyByExample.Theorems.BiconnectedWellFiltered
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWHopf
import TopologyByExample.Theorems.CardinalityAlephOne
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.ClopenExamples
import TopologyByExample.Theorems.ClopenFixedOrbit
import TopologyByExample.Theorems.ClosedDiscreteContinuum
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactGroupCcc
import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactOrbitCounts
import TopologyByExample.Theorems.CompactScatteredAndT1Biconnected
import TopologyByExample.Theorems.CompactStrongTransitivity
import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompatibleGroupSeparation
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CountableSpreadGDelta
import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CuratedHundredResolutions
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.DieudonneRealcompact
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryFrontierTheorems
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.EmbeddedArcs
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.FiniteDimensionalSobriety
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.GeneralTopologyDefinitions
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HemicompactKOmega
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.LocalArcCardinality
import TopologyByExample.Theorems.LocalCountabilityObstructions
import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LocalOrder
import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.LocallyCompactGroup
import TopologyByExample.Theorems.LocallyPseudometrizableBaire
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.OpenOrbitDomain
import TopologyByExample.Theorems.OpenProblemTheorems
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.PSpaceAnticompact
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.PowerContinuum
import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SampleTrivialResolutions
import TopologyByExample.Theorems.ScatteredStudyObstructions
import TopologyByExample.Theorems.SeparableCompression
import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SizeThreeGapResolutions
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SmallCardinalities
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.StronglyConnectedCovering
import TopologyByExample.Theorems.StronglyConnectedHomology
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.TriageBatch6Theorems
import TopologyByExample.Theorems.TriageBatch9Theorems
import TopologyByExample.Theorems.TripleCuts
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Shared study theory proof shard 00 (clauses 0..345)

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
namespace TopologyByExample.Generated.StudyTheory.Shard00
universe u
open Set Filter Topology Cardinal
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule0 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .two X) :
    TopologyByExample.CoverGames.Wins .point .fin .history X :=
    TopologyByExample.CoverGames.Wins.history h1
private theorem clause0 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .fin .two X) ∨ (TopologyByExample.CoverGames.Wins .point .fin .history X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .fin .two X)).elim (fun h0 ↦ Or.inr (@rule0 X t h0)) Or.inl
private theorem satisfies0 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨0, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause0 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .two X) (h2 : TopologyByExample.LocalModels.Fixed false X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T292 _ _ h1 h2 hn)
private theorem clause1 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .fin .two X) ∨ ¬(TopologyByExample.LocalModels.Fixed false X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .fin .two X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h1 ↦ Or.inr (@rule1 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨0, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .two X) [PerfectlyNormalSpace X] :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T143 _ _ h1 inferInstance hn)
private theorem clause2 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .fin .two X) ∨ ¬(PerfectlyNormalSpace X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .fin .two X)).elim (fun h0 ↦ Or.inr ((Classical.em (PerfectlyNormalSpace X)).elim (fun h1 ↦ Or.inr (@rule2 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨0, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule3 (X : Type u) [TopologicalSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.HomeoGroups.hasIsolatedPoint_of_abelian_openOrbits_hfpp
private theorem clause3 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ ¬(TopologyByExample.OpenOrbitsSpace X) ∨ ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∨ (TopologyByExample.HasIsolatedPoint X) :=
  (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)).elim (fun h2 ↦ Or.inr (@rule3 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies3 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨2, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause3 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule4 (X : Type u) [TopologicalSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [TopologyByExample.OpenOrbitsSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.discrete_of_abelian_openOrbits_totallyDisconnected
private theorem clause4 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ ¬(TopologyByExample.OpenOrbitsSpace X) ∨ ¬(TotallyDisconnectedSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h2 ↦ Or.inr (@rule4 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies4 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨2, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause4 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T074 _ _ inferInstance hn inferInstance)
private theorem clause5 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∨ (TopologyByExample.LocalHomotopy.LocalSimple (X)) :=
  (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyTwoHomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule5 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies5 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨2, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause5 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule6 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.CoverGames.Wins .point .fin .two X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T612 _ _ hn inferInstance inferInstance)
private theorem clause6 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AcyclicSpace X) ∨ ¬(TopologyByExample.CountableSetsClosed X) ∨ (TopologyByExample.CoverGames.Wins .point .fin .two X) :=
  (Classical.em (TopologyByExample.AcyclicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h1 ↦ Or.inr (@rule6 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies6 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨3, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause6 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule7 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T242 _ _ inferInstance inferInstance hn)
private theorem clause7 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AcyclicSpace X) ∨ ¬(TopologyByExample.CountableSetsClosed X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty X) :=
  (Classical.em (TopologyByExample.AcyclicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h1 ↦ Or.inr (@rule7 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies7 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨3, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause7 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule8 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T159 _ _ inferInstance inferInstance hn)
private theorem clause8 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AcyclicSpace X) ∨ ¬(TopologyByExample.CountableSetsClosed X) ∨ (TopologyByExample.LocalHomotopy.LCOne (X)) :=
  (Classical.em (TopologyByExample.AcyclicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h1 ↦ Or.inr (@rule8 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies8 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨3, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause8 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule9 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] [TopologyByExample.CountableSetsClosed X] :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T271 _ _ inferInstance inferInstance hn)
private theorem clause9 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AcyclicSpace X) ∨ ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.AcyclicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h1 ↦ Or.inr (@rule9 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies9 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨3, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause9 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule10 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] [TopologyByExample.CountableSetsClosed X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T410 _ _ inferInstance inferInstance hn)
private theorem clause10 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AcyclicSpace X) ∨ ¬(TopologyByExample.CountableSetsClosed X) ∨ (¬ IsMeagre (Set.univ : Set X)) :=
  (Classical.em (TopologyByExample.AcyclicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h1 ↦ Or.inr (@rule10 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies10 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨3, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause10 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule11 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.CWComplexes.acyclic_connected
private theorem clause11 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AcyclicSpace X) ∨ (PreconnectedSpace X) :=
  (Classical.em (TopologyByExample.AcyclicSpace X)).elim (fun h0 ↦ Or.inr (@rule11 X t h0)) Or.inl
private theorem satisfies11 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨3, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause11 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule12 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    TopologyByExample.CWComplexes.acyclic_finitelyGeneratedHomology
private theorem clause12 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AcyclicSpace X) ∨ (TopologyByExample.FinitelyGeneratedHomologySpace X) :=
  (Classical.em (TopologyByExample.AcyclicSpace X)).elim (fun h0 ↦ Or.inr (@rule12 X t h0)) Or.inl
private theorem satisfies12 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨3, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause12 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule13 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    TopologyByExample.RationallyAcyclicSpace X :=
    TopologyByExample.CWComplexes.acyclic_rationallyAcyclic
private theorem clause13 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AcyclicSpace X) ∨ (TopologyByExample.RationallyAcyclicSpace X) :=
  (Classical.em (TopologyByExample.AcyclicSpace X)).elim (fun h0 ↦ Or.inr (@rule13 X t h0)) Or.inl
private theorem satisfies13 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨3, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause13 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule14 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.CWComplexes.acyclic_torsionFreeHomology
private theorem clause14 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AcyclicSpace X) ∨ (TopologyByExample.TorsionFreeHomologySpace X) :=
  (Classical.em (TopologyByExample.AcyclicSpace X)).elim (fun h0 ↦ Or.inr (@rule14 X t h0)) Or.inl
private theorem satisfies14 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨3, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause14 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule15 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.CWComplexes.acyclic_trivialFirstHomology
private theorem clause15 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AcyclicSpace X) ∨ (TopologyByExample.TrivialFirstHomologySpace X) :=
  (Classical.em (TopologyByExample.AcyclicSpace X)).elim (fun h0 ↦ Or.inr (@rule15 X t h0)) Or.inl
private theorem satisfies15 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨3, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause15 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule16 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.asphericalSpace_of_acyclic_simplyConnected
private theorem clause16 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AcyclicSpace X) ∨ ¬(SimplyConnectedSpace X) ∨ (TopologyByExample.AsphericalSpace X) :=
  (Classical.em (TopologyByExample.AcyclicSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SimplyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule16 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies16 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨3, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause16 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule17 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.admitsGroup_hfpp_subsingleton
private theorem clause17 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)).elim (fun h1 ↦ Or.inr (@rule17 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies17 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨4, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause17 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule18 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegularSpace_of_admitsGroup
private theorem clause18 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ (CompletelyRegularSpace X) :=
  (Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h0 ↦ Or.inr (@rule18 X t h0)) Or.inl
private theorem satisfies18 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨4, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause18 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule19 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure
private theorem clause19 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ (TopologyByExample.AdmitsHSpaceStructure X) :=
  (Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h0 ↦ Or.inr (@rule19 X t h0)) Or.inl
private theorem satisfies19 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨4, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause19 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule20 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [SigmaCompactSpace X] [WeaklyLocallyCompactSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    by obtain ⟨g, hg⟩ := (inferInstance : TopologyByExample.AdmitsTopologicalGroupStructure X).out; exact fun S hSo hSdisj => TopologyByExample.countable_pairwiseDisjoint_open_of_sigmaCompact_locallyCompact_group S hSo hSdisj
private theorem clause20 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(SigmaCompactSpace X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  (Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h0 ↦ Or.inr ((Classical.em (SigmaCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h2 ↦ Or.inr (@rule20 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies20 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨4, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause20 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule21 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [WeaklyLocallyCompactSpace X] :
    ParacompactSpace X :=
    by obtain ⟨g, hg⟩ := (inferInstance : TopologyByExample.AdmitsTopologicalGroupStructure X).out; exact TopologyByExample.paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup (G := X)
private theorem clause21 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (ParacompactSpace X) :=
  (Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h0 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule21 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies21 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨4, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause21 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule22 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [AlexandrovDiscrete X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T150 _ _ inferInstance inferInstance hn)
private theorem clause22 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(AlexandrovDiscrete X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h0 ↦ Or.inr ((Classical.em (AlexandrovDiscrete X)).elim (fun h1 ↦ Or.inr (@rule22 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies22 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨4, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause22 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule23 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    ZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T619 _ _ inferInstance inferInstance hn)
private theorem clause23 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule23 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies23 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨4, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause23 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule24 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [Countable X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T302 _ _ inferInstance inferInstance hn)
private theorem clause24 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(Countable X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h0 ↦ Or.inr ((Classical.em (Countable X)).elim (fun h1 ↦ Or.inr (@rule24 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies24 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨4, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause24 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule25 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.FixedPointProperty X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_fixedPointProperty_subsingleton
private theorem clause25 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(TopologyByExample.FixedPointProperty X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FixedPointProperty X)).elim (fun h1 ↦ Or.inr (@rule25 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies25 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨4, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause25 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule26 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.admitsTopologicalGroupStructure_abelianFundamentalGroup
private theorem clause26 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ (TopologyByExample.AbelianFundamentalGroupSpace X) :=
  (Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h0 ↦ Or.inr (@rule26 X t h0)) Or.inl
private theorem satisfies26 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨4, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause26 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule27 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
private theorem clause27 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ (TopologyByExample.BihomogeneousSpace X) :=
  (Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h0 ↦ Or.inr (@rule27 X t h0)) Or.inl
private theorem satisfies27 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨4, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause27 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule28 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.StronglyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T464 _ _ inferInstance h2 hn)
private theorem clause28 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (TopologyByExample.StronglyParacompactSpace X) :=
  (Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h1 ↦ Or.inr (@rule28 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies28 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨4, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause28 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule29 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.WSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    TopologyByExample.EmbedsInWGroup.self
private theorem clause29 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(TopologyByExample.WSpace X) ∨ (TopologyByExample.EmbedsInWGroup X) :=
  (Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WSpace X)).elim (fun h1 ↦ Or.inr (@rule29 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies29 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨4, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause29 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule30 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Aleph.regularHausdorff h1
private theorem clause30 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∨ (RegularSpace X ∧ T2Space X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X)).elim (fun h0 ↦ Or.inr (@rule30 X t h0)) Or.inl
private theorem satisfies30 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨5, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause30 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule31 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.Networks.Aleph.network h1
private theorem clause31 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∨ (TopologyByExample.SigmaLocallyFiniteKNetwork X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X)).elim (fun h0 ↦ Or.inr (@rule31 X t h0)) Or.inl
private theorem satisfies31 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨5, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause31 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule32 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) (h2 : TopologyByExample.CompactTests.KOmega true X) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T765 _ _ h1 hn h2)
private theorem clause32 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (Cardinal.mk X < 2 ^ Cardinal.continuum) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule32 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies32 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨5, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause32 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule33 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T810 _ _ h1 hn h2)
private theorem clause33 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule33 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies33 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨5, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause33 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule34 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) (h2 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T284 _ _ h1 hn h2)
private theorem clause34 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .fin .sequence X)).elim (fun h1 ↦ Or.inr (@rule34 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies34 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨5, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause34 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule35 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T499 _ _ h1 h2 hn)
private theorem clause35 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule35 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies35 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨5, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause35 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule36 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) (h2 : TopologyByExample.CoverGames.Wins .compact .fin .history X) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T117 _ _ h1 hn h2)
private theorem clause36 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∨ ¬(TopologyByExample.CoverGames.Wins .compact .fin .history X) ∨ (Cardinal.mk X < 2 ^ Cardinal.continuum) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .history X)).elim (fun h1 ↦ Or.inr (@rule36 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies36 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨5, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause36 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule37 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T649 _ _ h1 hn h2)
private theorem clause37 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule37 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies37 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨5, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause37 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule38 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) [TopologyByExample.CechCompleteSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T651 _ _ h1 inferInstance hn)
private theorem clause38 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ∨ ¬(TopologyByExample.CechCompleteSpace X) ∨ (TopologyByExample.EmbedsInWGroup X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CechCompleteSpace X)).elim (fun h1 ↦ Or.inr (@rule38 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies38 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨6, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause38 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule39 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) [TopologyByExample.CoreCompactSpace X] :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T106 _ _ h1 inferInstance hn)
private theorem clause39 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ∨ ¬(TopologyByExample.CoreCompactSpace X) ∨ (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoreCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule39 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies39 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨6, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause39 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule40 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.Networks.AlephZero.network h1
private theorem clause40 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ∨ (TopologyByExample.CountableKNetwork X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X)).elim (fun h0 ↦ Or.inr (@rule40 X t h0)) Or.inl
private theorem satisfies40 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨6, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause40 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule41 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.AlephZero.regularHausdorff h1
private theorem clause41 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ∨ (RegularSpace X ∧ T2Space X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X)).elim (fun h0 ↦ Or.inr (@rule41 X t h0)) Or.inl
private theorem satisfies41 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨6, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause41 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule42 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) (h2 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T344 _ _ h1 h2 hn)
private theorem clause42 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ∨ ¬(LocallyContractibleSpace (X)) ∨ (TopologyByExample.LocallyArcConnectedSpace X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyContractibleSpace (X))).elim (fun h1 ↦ Or.inr (@rule42 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies42 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨6, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause42 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule43 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) (h2 : TopologyByExample.LocalModels.Fixed true X) :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T760 _ _ h1 h2 hn)
private theorem clause43 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ∨ ¬(TopologyByExample.LocalModels.Fixed true X) ∨ (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h1 ↦ Or.inr (@rule43 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies43 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨6, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause43 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule44 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T505 _ _ h1 inferInstance hn)
private theorem clause44 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.StronglyZeroDimensionalSpace X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule44 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies44 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨6, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause44 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule45 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [TopologyByExample.DieudonneCompleteSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T328 _ _ inferInstance inferInstance hn)
private theorem clause45 (X : Type u) [t : TopologicalSpace X] : ¬(AlexandrovDiscrete X) ∨ ¬(TopologyByExample.DieudonneCompleteSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (AlexandrovDiscrete X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.DieudonneCompleteSpace X)).elim (fun h1 ↦ Or.inr (@rule45 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies45 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨7, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause45 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule46 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.BSpace X :=
    TopologyByExample.bSpace_of_alexandrovDiscrete
private theorem clause46 (X : Type u) [t : TopologicalSpace X] : ¬(AlexandrovDiscrete X) ∨ (TopologyByExample.BSpace X) :=
  (Classical.em (AlexandrovDiscrete X)).elim (fun h0 ↦ Or.inr (@rule46 X t h0)) Or.inl
private theorem satisfies46 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨7, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause46 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule47 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    FirstCountableTopology X :=
    inferInstance
private theorem clause47 (X : Type u) [t : TopologicalSpace X] : ¬(AlexandrovDiscrete X) ∨ (FirstCountableTopology X) :=
  (Classical.em (AlexandrovDiscrete X)).elim (fun h0 ↦ Or.inr (@rule47 X t h0)) Or.inl
private theorem satisfies47 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨7, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause47 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule48 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyCompactSpace X :=
    inferInstance
private theorem clause48 (X : Type u) [t : TopologicalSpace X] : ¬(AlexandrovDiscrete X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (AlexandrovDiscrete X)).elim (fun h0 ↦ Or.inr (@rule48 X t h0)) Or.inl
private theorem satisfies48 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨7, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause48 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule49 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyPathConnectedSpace X :=
    inferInstance
private theorem clause49 (X : Type u) [t : TopologicalSpace X] : ¬(AlexandrovDiscrete X) ∨ (LocallyPathConnectedSpace X) :=
  (Classical.em (AlexandrovDiscrete X)).elim (fun h0 ↦ Or.inr (@rule49 X t h0)) Or.inl
private theorem satisfies49 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨7, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause49 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule50 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.PSpace X :=
    TopologyByExample.alexandrov_pSpace
private theorem clause50 (X : Type u) [t : TopologicalSpace X] : ¬(AlexandrovDiscrete X) ∨ (TopologyByExample.PSpace X) :=
  (Classical.em (AlexandrovDiscrete X)).elim (fun h0 ↦ Or.inr (@rule50 X t h0)) Or.inl
private theorem satisfies50 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨7, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause50 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule51 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] (h2 : TopologyByExample.CoverGames.CountableSubcover .compact X) :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T642 _ _ inferInstance h2 hn)
private theorem clause51 (X : Type u) [t : TopologicalSpace X] : ¬(AlexandrovDiscrete X) ∨ ¬(TopologyByExample.CoverGames.CountableSubcover .compact X) ∨ (TopologyByExample.CoverGames.Wins .point .fin .current X) :=
  (Classical.em (AlexandrovDiscrete X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.CountableSubcover .compact X)).elim (fun h1 ↦ Or.inr (@rule51 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies51 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨7, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause51 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule52 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [R0Space X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.PartitionTopologySpace.of_alexandrov_r0
private theorem clause52 (X : Type u) [t : TopologicalSpace X] : ¬(AlexandrovDiscrete X) ∨ ¬(R0Space X) ∨ (TopologyByExample.PartitionTopologySpace X) :=
  (Classical.em (AlexandrovDiscrete X)).elim (fun h0 ↦ Or.inr ((Classical.em (R0Space X)).elim (fun h1 ↦ Or.inr (@rule52 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies52 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause52 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule53 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [R0Space X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensional_of_alexandrov_r0
private theorem clause53 (X : Type u) [t : TopologicalSpace X] : ¬(AlexandrovDiscrete X) ∨ ¬(R0Space X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (AlexandrovDiscrete X)).elim (fun h0 ↦ Or.inr ((Classical.em (R0Space X)).elim (fun h1 ↦ Or.inr (@rule53 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies53 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause53 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule54 (X : Type u) [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X] :
    TopologyByExample.TDSpace X :=
    TopologyByExample.tdSpace_of_alexandrovDiscrete
private theorem clause54 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(AlexandrovDiscrete X) ∨ (TopologyByExample.TDSpace X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (AlexandrovDiscrete X)).elim (fun h1 ↦ Or.inr (@rule54 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies54 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause54 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule55 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance
private theorem clause55 (X : Type u) [t : TopologicalSpace X] : ¬(AlexandrovDiscrete X) ∨ ¬(T1Space X) ∨ (DiscreteTopology X) :=
  (Classical.em (AlexandrovDiscrete X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule55 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies55 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨7, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause55 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule56 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T489 _ _ inferInstance hn h2)
private theorem clause56 (X : Type u) [t : TopologicalSpace X] : ¬(AlexandrovDiscrete X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.PseudocompactSpace X) :=
  (Classical.em (AlexandrovDiscrete X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule56 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies56 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨7, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause56 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule57 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T758 _ _ inferInstance inferInstance hn)
private theorem clause57 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule57 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies57 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause57 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule58 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Countable X :=
    TopologyByExample.AlmostDiscreteSpace.countable h2
private theorem clause58 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (Countable X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h1 ↦ Or.inr (@rule58 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies58 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause58 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule59 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.mk_le_continuum_of_almostDiscrete h2
private theorem clause59 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum)).elim (fun h1 ↦ Or.inr (@rule59 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies59 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause59 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule60 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [HereditarilyLindelofSpace X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T476 _ _ inferInstance inferInstance hn)
private theorem clause60 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(HereditarilyLindelofSpace X) ∨ (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (HereditarilyLindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule60 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies60 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause60 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule61 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [PreirreducibleSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T508 _ _ inferInstance inferInstance hn)
private theorem clause61 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(PreirreducibleSpace X) ∨ (TopologyByExample.LocalHomotopy.LocalContractible (X)) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr (@rule61 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies61 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause61 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule62 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.AlmostDiscreteSpace.completelyNormalSpace
private theorem clause62 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ (CompletelyNormalSpace X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr (@rule62 X t h0)) Or.inl
private theorem satisfies62 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause62 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule63 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.DoorSpace X :=
    TopologyByExample.DoorSpace.of_almostDiscrete
private theorem clause63 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ (TopologyByExample.DoorSpace X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr (@rule63 X t h0)) Or.inl
private theorem satisfies63 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause63 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule64 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.finite_orbits_of_almostDiscrete
private theorem clause64 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr (@rule64 X t h0)) Or.inl
private theorem satisfies64 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause64 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule65 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.SizeTwoGapResolutions.hereditarilyParacompactSpace_of_almostDiscrete
private theorem clause65 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ (TopologyByExample.HereditarilyParacompactSpace X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr (@rule65 X t h0)) Or.inl
private theorem satisfies65 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause65 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule66 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.almostDiscrete_hfpp
private theorem clause66 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr (@rule66 X t h0)) Or.inl
private theorem satisfies66 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause66 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule67 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    ¬(DiscreteTopology X) :=
    TopologyByExample.AlmostDiscreteSpace.not_discreteTopology
private theorem clause67 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(DiscreteTopology X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr (@rule67 X t h0)) Or.inl
private theorem satisfies67 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause67 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule68 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    ¬(TopologyByExample.OpenOrbitsSpace X) :=
    TopologyByExample.almostDiscrete_not_openOrbits
private theorem clause68 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(TopologyByExample.OpenOrbitsSpace X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr (@rule68 X t h0)) Or.inl
private theorem satisfies68 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause68 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule69 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.SampleTrivialResolutions.scattered_of_almostDiscrete
private theorem clause69 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ (TopologyByExample.ScatteredSpace X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr (@rule69 X t h0)) Or.inl
private theorem satisfies69 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause69 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule70 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_almost
private theorem clause70 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ (TopologyByExample.LocalHomotopy.SemiSimple (X)) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr (@rule70 X t h0)) Or.inl
private theorem satisfies70 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause70 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule71 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.almost_discrete
private theorem clause71 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ (TopologyByExample.StronglyChoquetSpace X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr (@rule71 X t h0)) Or.inl
private theorem satisfies71 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause71 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule72 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ¬(TopologyByExample.SemiregularSpace X)) :
    ExtremallyDisconnected X :=
    TopologyByExample.extremallyDisconnected_of_almostDiscreteSpace_of_not_semiregularSpace h2
private theorem clause72 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ (TopologyByExample.SemiregularSpace X) ∨ (ExtremallyDisconnected X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SemiregularSpace X)).elim Or.inl (fun h1 ↦ Or.inr (@rule72 X t h0 h1)))) Or.inl
private theorem satisfies72 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true), (⟨95, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause72 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule73 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [R0Space X] :
    ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T199 _ _ inferInstance hn inferInstance)
private theorem clause73 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(R0Space X) ∨ ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (R0Space X)).elim (fun h1 ↦ Or.inr (@rule73 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies73 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause73 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule74 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [R0Space X] :
    ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T365 _ _ inferInstance inferInstance hn)
private theorem clause74 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(R0Space X) ∨ ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (R0Space X)).elim (fun h1 ↦ Or.inr (@rule74 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies74 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause74 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule75 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T800 _ _ inferInstance hn inferInstance)
private theorem clause75 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule75 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies75 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause75 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule76 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.RadialMore.SigmaConnected X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T548 _ _ inferInstance hn inferInstance)
private theorem clause76 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(TopologyByExample.RadialMore.SigmaConnected X) ∨ (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RadialMore.SigmaConnected X)).elim (fun h1 ↦ Or.inr (@rule76 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies76 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause76 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule77 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T306 _ _ inferInstance hn inferInstance)
private theorem clause77 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(TopologyByExample.Develop.Symmetrizable X) ∨ (TopologyByExample.MonotonicallyNormalSpace X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Symmetrizable X)).elim (fun h1 ↦ Or.inr (@rule77 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies77 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause77 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule78 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T702 _ _ inferInstance hn inferInstance)
private theorem clause78 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(TopologyByExample.Develop.Symmetrizable X) ∨ ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Symmetrizable X)).elim (fun h1 ↦ Or.inr (@rule78 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies78 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause78 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule79 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    PerfectlyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T053 _ _ inferInstance hn inferInstance)
private theorem clause79 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(TopologyByExample.Develop.Symmetrizable X) ∨ (PerfectlyNormalSpace X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Symmetrizable X)).elim (fun h1 ↦ Or.inr (@rule79 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies79 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause79 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule80 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.RadialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T701 _ _ inferInstance hn inferInstance)
private theorem clause80 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(TopologyByExample.Develop.Symmetrizable X) ∨ (TopologyByExample.RadialSpace X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Symmetrizable X)).elim (fun h1 ↦ Or.inr (@rule80 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies80 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause80 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule81 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.SubmetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T325 _ _ inferInstance hn inferInstance)
private theorem clause81 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(TopologyByExample.Develop.Symmetrizable X) ∨ (TopologyByExample.SubmetrizableSpace X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Symmetrizable X)).elim (fun h1 ↦ Or.inr (@rule81 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies81 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause81 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule82 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.WSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T113 _ _ inferInstance inferInstance hn)
private theorem clause82 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(TopologyByExample.Develop.Symmetrizable X) ∨ (TopologyByExample.WSpace X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Symmetrizable X)).elim (fun h1 ↦ Or.inr (@rule82 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies82 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause82 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule83 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [T1Space X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_almostDiscrete_t1
private theorem clause83 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(T1Space X) ∨ (TopologyByExample.StronglyKCSpace X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule83 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies83 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause83 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule84 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [T1Space X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensional_of_almostDiscrete
private theorem clause84 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ ¬(T1Space X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule84 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies84 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨8, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause84 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule85 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .half X) :
    TopologyByExample.Alpha.Space .two X :=
    TopologyByExample.Alpha.half_two h1
private theorem clause85 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Alpha.Space .half X) ∨ (TopologyByExample.Alpha.Space .two X) :=
  (Classical.em (TopologyByExample.Alpha.Space .half X)).elim (fun h0 ↦ Or.inr (@rule85 X t h0)) Or.inl
private theorem satisfies85 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨9, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause85 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule86 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .one X) :
    TopologyByExample.Alpha.Space .half X :=
    TopologyByExample.Alpha.one_half h1
private theorem clause86 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Alpha.Space .one X) ∨ (TopologyByExample.Alpha.Space .half X) :=
  (Classical.em (TopologyByExample.Alpha.Space .one X)).elim (fun h0 ↦ Or.inr (@rule86 X t h0)) Or.inl
private theorem satisfies86 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨10, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause86 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule87 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .two X) :
    TopologyByExample.Alpha.Space .three X :=
    TopologyByExample.Alpha.two_three h1
private theorem clause87 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Alpha.Space .two X) ∨ (TopologyByExample.Alpha.Space .three X) :=
  (Classical.em (TopologyByExample.Alpha.Space .two X)).elim (fun h0 ↦ Or.inr (@rule87 X t h0)) Or.inl
private theorem satisfies87 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨11, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause87 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule88 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .three X) :
    TopologyByExample.Alpha.Space .four X :=
    TopologyByExample.Alpha.three_four h1
private theorem clause88 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Alpha.Space .three X) ∨ (TopologyByExample.Alpha.Space .four X) :=
  (Classical.em (TopologyByExample.Alpha.Space .three X)).elim (fun h0 ↦ Or.inr (@rule88 X t h0)) Or.inl
private theorem satisfies88 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨12, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause88 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule89 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.ArcConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SizeThreeGapResolutions.discreteTopology_of_anticompact_arcConnected
private theorem clause89 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.ArcConnectedSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ArcConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule89 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies89 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause89 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule90 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.ArcConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.anticompact_arcConnected_subsingleton
private theorem clause90 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.ArcConnectedSpace X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ArcConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule90 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies90 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause90 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule91 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [CompactSpace X] :
    Finite X :=
    TopologyByExample.AnticompactSpace.finite
private theorem clause91 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(CompactSpace X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr (@rule91 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies91 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause91 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule92 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.CountableKNetwork.of_anticompact
private theorem clause92 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.CountableNetwork X) ∨ (TopologyByExample.CountableKNetwork X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableNetwork X)).elim (fun h1 ↦ Or.inr (@rule92 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies92 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause92 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule93 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : ∀ x : X, IsGδ ({x} : Set X)) :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T604 _ _ inferInstance h2 hn)
private theorem clause93 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(∀ x : X, IsGδ ({x} : Set X)) ∨ (TopologyByExample.CompactTests.KOneHausdorff X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ x : X, IsGδ ({x} : Set X))).elim (fun h1 ↦ Or.inr (@rule93 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies93 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause93 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule94 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.coherentSpace_of_anticompactSpace
private theorem clause94 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ (TopologyByExample.CoherentSpace X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr (@rule94 X t h0)) Or.inl
private theorem satisfies94 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause94 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule95 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.not_hasNontrivialConvergentSequence_of_anticompactSpace
private theorem clause95 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr (@rule95 X t h0)) Or.inl
private theorem satisfies95 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause95 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule96 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.anticompact_wellFilteredSpace
private theorem clause96 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ (TopologyByExample.WellFilteredSpace X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr (@rule96 X t h0)) Or.inl
private theorem satisfies96 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause96 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule97 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T413 _ _ inferInstance hn h2)
private theorem clause97 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (Cardinal.mk X < 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h1 ↦ Or.inr (@rule97 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies97 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause97 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule98 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CountableSpread X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T427 _ _ inferInstance hn h2)
private theorem clause98 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (TopologyByExample.CountableSpread X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h1 ↦ Or.inr (@rule98 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies98 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause98 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule99 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CountablyTightSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T405 _ _ inferInstance hn h2)
private theorem clause99 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (TopologyByExample.CountablyTightSpace X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h1 ↦ Or.inr (@rule99 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies99 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause99 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule100 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    ¬(Cardinal.mk X = Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T440 _ _ inferInstance hn h2)
private theorem clause100 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(Cardinal.mk X = Cardinal.continuum) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h1 ↦ Or.inr (@rule100 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies100 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause100 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule101 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologicalSpace.SeparableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T429 _ _ inferInstance h2 hn)
private theorem clause101 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h1 ↦ Or.inr (@rule101 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies101 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause101 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule102 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T458 _ _ inferInstance h2 hn)
private theorem clause102 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (TopologyByExample.SigmaLocallyFiniteKNetwork X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h1 ↦ Or.inr (@rule102 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies102 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause102 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule103 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.WeightAtMostContinuum X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T559 _ _ inferInstance h2 hn)
private theorem clause103 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (TopologyByExample.WeightAtMostContinuum X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h1 ↦ Or.inr (@rule103 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies103 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause103 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule104 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_3 _ _ inferInstance h2 hn)
private theorem clause104 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .compact .one .sequence X) ∨ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .compact .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule104 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies104 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause104 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule105 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.CompactTests.KTwoHausdorff X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T595 _ _ inferInstance hn inferInstance)
private theorem clause105 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.CompactTests.KTwoHausdorff X) ∨ (TopologyByExample.CompactTests.KOneHausdorff X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KTwoHausdorff X)).elim (fun h1 ↦ Or.inr (@rule105 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies105 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause105 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule106 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SizeThreeGapResolutions.discreteTopology_of_anticompact_locallyArcConnected
private theorem clause106 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.LocallyArcConnectedSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyArcConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule106 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies106 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause106 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule107 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T425 _ _ inferInstance hn inferInstance)
private theorem clause107 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.LocallyHausdorffSpace X) ∨ (TopologyByExample.CompactTests.KOneHausdorff X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule107 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies107 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause107 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule108 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T459 _ _ inferInstance inferInstance hn)
private theorem clause108 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.LocallyPseudoMetrizableSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyPseudoMetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule108 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies108 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause108 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule109 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    HereditarilyLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T628 _ _ inferInstance hn h2)
private theorem clause109 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .compact .one .current X) ∨ (HereditarilyLindelofSpace X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .compact .one .current X)).elim (fun h1 ↦ Or.inr (@rule109 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies109 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause109 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule110 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologicalSpace.SeparableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T513 _ _ inferInstance h2 hn)
private theorem clause110 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .compact .one .current X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .compact .one .current X)).elim (fun h1 ↦ Or.inr (@rule110 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies110 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause110 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule111 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_1 _ _ inferInstance h2 hn)
private theorem clause111 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .fin .sequence X)).elim (fun h1 ↦ Or.inr (@rule111 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies111 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause111 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule112 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_2 _ _ inferInstance h2 hn)
private theorem clause112 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.CoverGames.Wins .compact .one .sequence X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule112 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies112 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause112 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule113 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SeqCompactSpace X] :
    Finite X :=
    TopologyByExample.finite_of_anticompactSpace_of_seqCompactSpace
private theorem clause113 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(SeqCompactSpace X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SeqCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule113 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies113 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause113 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule114 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T838 _ _ inferInstance hn inferInstance)
private theorem clause114 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.CompactTests.KOneHausdorff X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule114 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies114 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause114 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule115 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SigmaCompactSpace X] :
    Countable X :=
    TopologyByExample.AnticompactSpace.countable
private theorem clause115 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(SigmaCompactSpace X) ∨ (Countable X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SigmaCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule115 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies115 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause115 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule116 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.of_anticompact
private theorem clause116 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ (TopologyByExample.SigmaLocallyFiniteKNetwork X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h1 ↦ Or.inr (@rule116 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies116 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause116 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule117 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kcSpace_of_anticompactSpace_of_t1Space
private theorem clause117 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(T1Space X) ∨ (TopologyByExample.KCSpace X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule117 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies117 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause117 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule118 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.KCSquare X :=
    TopologyByExample.kcSquare_of_t1Space_of_anticompactSpace
private theorem clause118 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.AnticompactSpace X) ∨ (TopologyByExample.KCSquare X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h1 ↦ Or.inr (@rule118 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies118 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause118 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule119 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace
private theorem clause119 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(T1Space X) ∨ (TopologyByExample.SequentiallyDiscreteSpace X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule119 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies119 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause119 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule120 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] [WeaklyLocallyCompactSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_anticompactSpace_of_t1Space_of_weaklyLocallyCompactSpace
private theorem clause120 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(T1Space X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h2 ↦ Or.inr (@rule120 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies120 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause120 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule121 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T708 _ _ inferInstance hn h2)
private theorem clause121 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule121 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies121 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause121 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule122 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [WeaklyLocallyCompactSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
private theorem clause122 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (AlexandrovDiscrete X) :=
  (Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule122 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies122 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨14, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause122 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule123 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T806 _ _ hn inferInstance inferInstance)
private theorem clause123 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArcConnectedSpace X) ∨ ¬(TopologyByExample.CountableSetsClosed X) ∨ (TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.ArcConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h1 ↦ Or.inr (@rule123 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies123 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨15, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause123 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule124 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.CountableSetsClosed X] :
    IndiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T237 _ _ inferInstance inferInstance hn)
private theorem clause124 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArcConnectedSpace X) ∨ ¬(TopologyByExample.CountableSetsClosed X) ∨ (IndiscreteTopology X) :=
  (Classical.em (TopologyByExample.ArcConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h1 ↦ Or.inr (@rule124 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies124 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨15, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause124 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule125 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    inferInstance
private theorem clause125 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArcConnectedSpace X) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (TopologyByExample.ArcConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule125 X t h0)) Or.inl
private theorem satisfies125 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨15, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause125 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule126 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_arcConnectedSpace_of_cardinalityLessThanContinuum h2
private theorem clause126 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArcConnectedSpace X) ∨ ¬(Cardinal.mk X < Cardinal.continuum) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.ArcConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Cardinal.mk X < Cardinal.continuum)).elim (fun h1 ↦ Or.inr (@rule126 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies126 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨15, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause126 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule127 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.LocallyCountableSpace X] :
    Subsingleton X :=
    TopologyByExample.SatI.subsingleton_of_locallyCountable
private theorem clause127 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArcConnectedSpace X) ∨ ¬(TopologyByExample.LocallyCountableSpace X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.ArcConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyCountableSpace X)).elim (fun h1 ↦ Or.inr (@rule127 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies127 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨15, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause127 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule128 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    Subsingleton X :=
    TopologyByExample.arcConnected_not_hasNontrivialConvergentSequence_subsingleton h2
private theorem clause128 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArcConnectedSpace X) ∨ (TopologyByExample.HasNontrivialConvergentSequence X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.ArcConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasNontrivialConvergentSequence X)).elim Or.inl (fun h1 ↦ Or.inr (@rule128 X t h0 h1)))) Or.inl
private theorem satisfies128 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨15, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause128 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule129 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .sequence X) [TopologyByExample.WeakHausdorffSpace X] :
    Subsingleton X :=
    TopologyByExample.SatI.subsingleton_of_rothberger h2
private theorem clause129 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArcConnectedSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) ∨ ¬(TopologyByExample.WeakHausdorffSpace X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.ArcConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .sequence X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.WeakHausdorffSpace X)).elim (fun h2 ↦ Or.inr (@rule129 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies129 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨15, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause129 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule130 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_arcConnectedSpace_of_scatteredSpace
private theorem clause130 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArcConnectedSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.ArcConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule130 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies130 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨15, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause130 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule131 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [T2Space X] :
    TopologyByExample.EmbeddedArcs.Connected X :=
    TopologyByExample.EmbeddedArcs.of_arc
private theorem clause131 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArcConnectedSpace X) ∨ ¬(T2Space X) ∨ (TopologyByExample.EmbeddedArcs.Connected X) :=
  (Classical.em (TopologyByExample.ArcConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule131 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies131 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨15, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause131 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule132 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T656 _ _ inferInstance hn inferInstance)
private theorem clause132 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArcConnectedSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.LocalHomotopy.LocalSimple (X)) :=
  (Classical.em (TopologyByExample.ArcConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule132 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies132 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨15, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause132 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule133 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
private theorem clause133 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(FirstCountableTopology X) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h2 ↦ Or.inr (@rule133 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies133 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause133 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule134 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    Finite X :=
    TopologyByExample.ArtinianSpace.finite_of_almostDiscrete
private theorem clause134 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArtinianSpace X) ∨ ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.ArtinianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule134 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies134 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨16, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause134 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule135 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T510 _ _ inferInstance inferInstance hn)
private theorem clause135 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArtinianSpace X) ∨ ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.ArtinianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HereditarilyCollectionwiseNormalSpace X)).elim (fun h1 ↦ Or.inr (@rule135 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies135 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨16, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause135 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule136 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.ArtinianSpace.alexandrov
private theorem clause136 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArtinianSpace X) ∨ (AlexandrovDiscrete X) :=
  (Classical.em (TopologyByExample.ArtinianSpace X)).elim (fun h0 ↦ Or.inr (@rule136 X t h0)) Or.inl
private theorem satisfies136 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨16, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause136 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule137 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.ArtinianSpace.hereditarilySeparable
private theorem clause137 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArtinianSpace X) ∨ (TopologyByExample.HereditarilySeparableSpace X) :=
  (Classical.em (TopologyByExample.ArtinianSpace X)).elim (fun h0 ↦ Or.inr (@rule137 X t h0)) Or.inl
private theorem satisfies137 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨16, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause137 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule138 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.ArtinianSpace.limitPointCompact
private theorem clause138 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArtinianSpace X) ∨ (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  (Classical.em (TopologyByExample.ArtinianSpace X)).elim (fun h0 ↦ Or.inr (@rule138 X t h0)) Or.inl
private theorem satisfies138 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨16, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause138 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule139 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T348 _ _ inferInstance h2 hn)
private theorem clause139 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArtinianSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.ArtinianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h1 ↦ Or.inr (@rule139 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies139 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨16, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause139 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule140 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [T0Space X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.ArtinianSpace.scattered
private theorem clause140 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArtinianSpace X) ∨ ¬(T0Space X) ∨ (TopologyByExample.ScatteredSpace X) :=
  (Classical.em (TopologyByExample.ArtinianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule140 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies140 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨16, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause140 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule141 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [T1Space X] :
    Finite X :=
    TopologyByExample.ArtinianSpace.finite
private theorem clause141 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArtinianSpace X) ∨ ¬(T1Space X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.ArtinianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule141 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies141 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨16, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause141 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule142 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T853 _ _ inferInstance hn inferInstance)
private theorem clause142 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ArtinianSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.ArtinianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule142 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies142 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨16, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause142 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule143 (X : Type u) [TopologicalSpace X] (h1 : 4 ≤ Cardinal.mk X) :
    3 ≤ Cardinal.mk X :=
    TopologyByExample.SmallCardinalities.three_of_four h1
private theorem clause143 (X : Type u) [t : TopologicalSpace X] : ¬(4 ≤ Cardinal.mk X) ∨ (3 ≤ Cardinal.mk X) :=
  (Classical.em (4 ≤ Cardinal.mk X)).elim (fun h0 ↦ Or.inr (@rule143 X t h0)) Or.inl
private theorem satisfies143 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨18, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause143 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule144 (X : Type u) [TopologicalSpace X] (h1 : 3 ≤ Cardinal.mk X) :
    ¬(Subsingleton X) :=
    TopologyByExample.SmallCardinalities.not_subsingleton h1
private theorem clause144 (X : Type u) [t : TopologicalSpace X] : ¬(3 ≤ Cardinal.mk X) ∨ ¬(Subsingleton X) :=
  (Classical.em (3 ≤ Cardinal.mk X)).elim (fun h0 ↦ Or.inr (@rule144 X t h0)) Or.inl
private theorem satisfies144 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨19, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause144 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule145 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    TopologyByExample.ltPowerContinuum_of_le_continuum h1
private theorem clause145 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X ≤ Cardinal.continuum) ∨ (Cardinal.mk X < 2 ^ Cardinal.continuum) :=
  (Classical.em (Cardinal.mk X ≤ Cardinal.continuum)).elim (fun h0 ↦ Or.inr (@rule145 X t h0)) Or.inl
private theorem satisfies145 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨30, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause145 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule146 (X : Type u) [TopologicalSpace X] [TopologyByExample.BSpace X] :
    TopologyByExample.CSpace X :=
    TopologyByExample.cSpace_of_bSpace
private theorem clause146 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BSpace X) ∨ (TopologyByExample.CSpace X) :=
  (Classical.em (TopologyByExample.BSpace X)).elim (fun h0 ↦ Or.inr (@rule146 X t h0)) Or.inl
private theorem satisfies146 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨20, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause146 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule147 (X : Type u) [TopologicalSpace X] [TopologyByExample.BSpace X] :
    PrespectralSpace X :=
    TopologyByExample.prespectralSpace_of_bSpace
private theorem clause147 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BSpace X) ∨ (PrespectralSpace X) :=
  (Classical.em (TopologyByExample.BSpace X)).elim (fun h0 ↦ Or.inr (@rule147 X t h0)) Or.inl
private theorem satisfies147 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨20, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause147 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule148 (X : Type u) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDimensionalSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.separable_of_baire_preirreducible_countableDimensional
private theorem clause148 (X : Type u) [t : TopologicalSpace X] : ¬(BaireSpace X) ∨ ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.CountableDimensionalSpace X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (BaireSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDimensionalSpace X)).elim (fun h2 ↦ Or.inr (@rule148 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies148 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause148 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule149 (X : Type u) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDimensionalSpace X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.contractible_of_baire_preirreducible_countableDimensional
private theorem clause149 (X : Type u) [t : TopologicalSpace X] : ¬(BaireSpace X) ∨ ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.CountableDimensionalSpace X) ∨ (ContractibleSpace X) ∨ ¬(Nonempty X) :=
  (Classical.em (BaireSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (ContractibleSpace X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h4 ↦ False.elim (h3 (@rule149 X t h0 h1 h2 h4))) id)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies149 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause149 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule150 (X : Type u) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDimensionalSpace X] [T0Space X] [Nonempty X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.homeomorphismFixedPoint_of_baire_preirreducible_t0_countableDimensional
private theorem clause150 (X : Type u) [t : TopologicalSpace X] : ¬(BaireSpace X) ∨ ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.CountableDimensionalSpace X) ∨ ¬(T0Space X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty X) ∨ ¬(Nonempty X) :=
  (Classical.em (BaireSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)).elim Or.inl (fun h4 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h5 ↦ False.elim (h4 (@rule150 X t h0 h1 h2 h3 h5))) id)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies150 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause150 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule151 (X : Type u) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDimensionalSpace X] [T1Space X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_baire_preirreducible_t1_countableDimensional
private theorem clause151 (X : Type u) [t : TopologicalSpace X] : ¬(BaireSpace X) ∨ ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.CountableDimensionalSpace X) ∨ ¬(T1Space X) ∨ (Subsingleton X) :=
  (Classical.em (BaireSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h3 ↦ Or.inr (@rule151 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies151 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause151 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule152 (X : Type u) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDimensionalSpace X] [TopologyByExample.TDSpace X] [Nonempty X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.isolated_of_baire_preirreducible_td_countableDimensional
private theorem clause152 (X : Type u) [t : TopologicalSpace X] : ¬(BaireSpace X) ∨ ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.CountableDimensionalSpace X) ∨ ¬(TopologyByExample.TDSpace X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ ¬(Nonempty X) :=
  (Classical.em (BaireSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TDSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h4 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h5 ↦ False.elim (h4 (@rule152 X t h0 h1 h2 h3 h5))) id)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies152 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause152 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule153 (X : Type u) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_baire_of_preirreducible_of_gdeltaPoints h3
private theorem clause153 (X : Type u) [t : TopologicalSpace X] : ¬(BaireSpace X) ∨ ¬(PreirreducibleSpace X) ∨ ¬(∀ x : X, IsGδ ({x} : Set X)) ∨ (Subsingleton X) :=
  (Classical.em (BaireSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (∀ x : X, IsGδ ({x} : Set X))).elim (fun h2 ↦ Or.inr (@rule153 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies153 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause153 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule154 (X : Type u) [TopologicalSpace X] [T1Space X] [BaireSpace X] [TopologyByExample.LocallyCountableSpace X] [Nonempty X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.isolated_of_baire_locallyCountable
private theorem clause154 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(BaireSpace X) ∨ ¬(TopologyByExample.LocallyCountableSpace X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ ¬(Nonempty X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyCountableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h4 ↦ False.elim (h3 (@rule154 X t h0 h1 h2 h4))) id)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies154 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause154 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule155 (X : Type u) [TopologicalSpace X] [BaireSpace X] [Nonempty X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    TopologyByExample.not_isMeagre_univ_of_baireSpace
private theorem clause155 (X : Type u) [t : TopologicalSpace X] : ¬(BaireSpace X) ∨ (¬ IsMeagre (Set.univ : Set X)) ∨ ¬(Nonempty X) :=
  (Classical.em (BaireSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (¬ IsMeagre (Set.univ : Set X))).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h2 ↦ False.elim (h1 (@rule155 X t h0 h2))) id)))) Or.inl
private theorem satisfies155 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨21, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause155 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule156 (X : Type u) [TopologicalSpace X] [BaireSpace X] (h2 : ¬(¬ IsMeagre (Set.univ : Set X))) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_baireSpace_of_isMeagre_univ (not_not.mp h2)
private theorem clause156 (X : Type u) [t : TopologicalSpace X] : ¬(BaireSpace X) ∨ (¬ IsMeagre (Set.univ : Set X)) ∨ (Subsingleton X) :=
  (Classical.em (BaireSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (¬ IsMeagre (Set.univ : Set X))).elim Or.inl (fun h1 ↦ Or.inr (@rule156 X t h0 h1)))) Or.inl
private theorem satisfies156 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨21, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause156 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule157 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : CompletelyNormalSpace X ∧ T2Space X) :
    TopologyByExample.ConnectedQuasicomponents X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T480 _ _ inferInstance h2 hn)
private theorem clause157 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(CompletelyNormalSpace X ∧ T2Space X) ∨ (TopologyByExample.ConnectedQuasicomponents X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompletelyNormalSpace X ∧ T2Space X)).elim (fun h1 ↦ Or.inr (@rule157 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies157 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause157 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule158 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : CompletelyNormalSpace X ∧ T2Space X) :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T316 _ _ inferInstance h2 hn)
private theorem clause158 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(CompletelyNormalSpace X ∧ T2Space X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompletelyNormalSpace X ∧ T2Space X)).elim (fun h1 ↦ Or.inr (@rule158 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies158 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause158 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule159 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [CompletelyRegularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.SatC.zeroDimensional_of_basicallyDisconnected
private theorem clause159 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(CompletelyRegularSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompletelyRegularSpace X)).elim (fun h1 ↦ Or.inr (@rule159 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies159 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause159 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule160 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [PreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.SatH.stronglyConnected_of_basicallyDisconnected
private theorem clause160 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(PreconnectedSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule160 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies160 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause160 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule161 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T785 _ _ inferInstance h2 hn)
private theorem clause161 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule161 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies161 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause161 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule162 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T784 _ _ inferInstance h2 hn)
private theorem clause162 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ∨ (TopologyByExample.LocallyPseudoMetrizableSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule162 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies162 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause162 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule163 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.DowkerSpace (X)) :
    ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T518 _ _ inferInstance h2 hn)
private theorem clause163 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(TopologyByExample.DowkerSpace (X)) ∨ ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.DowkerSpace (X))).elim (fun h1 ↦ Or.inr (@rule163 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies163 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause163 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule164 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.DowkerSpace (X)) :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T062 _ _ inferInstance h2 hn)
private theorem clause164 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(TopologyByExample.DowkerSpace (X)) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.DowkerSpace (X))).elim (fun h1 ↦ Or.inr (@rule164 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies164 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause164 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule165 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    TopologyByExample.ConnectedQuasicomponents X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T078 _ _ inferInstance hn h2)
private theorem clause165 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(TopologyByExample.FullyT4Space X ∧ T1Space X) ∨ (TopologyByExample.ConnectedQuasicomponents X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FullyT4Space X ∧ T1Space X)).elim (fun h1 ↦ Or.inr (@rule165 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies165 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause165 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule166 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T475 _ _ inferInstance hn h2)
private theorem clause166 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(TopologyByExample.FullyT4Space X ∧ T1Space X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FullyT4Space X ∧ T1Space X)).elim (fun h1 ↦ Or.inr (@rule166 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies166 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause166 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule167 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T627 _ _ inferInstance h2 hn)
private theorem clause167 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(TopologyByExample.FullyT4Space X ∧ T1Space X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FullyT4Space X ∧ T1Space X)).elim (fun h1 ↦ Or.inr (@rule167 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies167 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause167 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule168 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [TopologyByExample.HereditarilyRealcompactSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T866 _ _ inferInstance hn inferInstance)
private theorem clause168 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(TopologyByExample.HereditarilyRealcompactSpace X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HereditarilyRealcompactSpace X)).elim (fun h1 ↦ Or.inr (@rule168 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies168 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause168 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule169 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [TopologyByExample.HereditarilyRealcompactSpace X] :
    ZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T591 _ _ inferInstance inferInstance hn)
private theorem clause169 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(TopologyByExample.HereditarilyRealcompactSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HereditarilyRealcompactSpace X)).elim (fun h1 ↦ Or.inr (@rule169 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies169 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause169 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule170 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.basicallyDisconnected_cozeroComplemented
private theorem clause170 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ (TopologyByExample.CozeroComplementedSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule170 X t h0)) Or.inl
private theorem satisfies170 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause170 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule171 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f2_1 _ _ inferInstance hn)
private theorem clause171 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ (TopologyByExample.StronglyZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule171 X t h0)) Or.inl
private theorem satisfies171 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause171 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule172 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.ZeroSetFSpace X :=
    TopologyByExample.basicallyDisconnected_zeroSetF
private theorem clause172 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ (TopologyByExample.ZeroSetFSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule172 X t h0)) Or.inl
private theorem satisfies172 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause172 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule173 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T105 _ _ inferInstance hn h2)
private theorem clause173 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule173 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies173 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause173 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule174 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.DimAtMostOneSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T250 _ _ inferInstance hn h2)
private theorem clause174 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.DimAtMostOneSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule174 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies174 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause174 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule175 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TotallyDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T812 _ _ inferInstance h2 hn)
private theorem clause175 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TotallyDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule175 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies175 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause175 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule176 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T057 _ _ inferInstance h2 hn)
private theorem clause176 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule176 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies176 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause176 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule177 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : NormalSpace X ∧ T2Space X) :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T872 _ _ inferInstance hn h2)
private theorem clause177 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(NormalSpace X ∧ T2Space X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (NormalSpace X ∧ T2Space X)).elim (fun h1 ↦ Or.inr (@rule177 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies177 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause177 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule178 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : NormalSpace X ∧ T2Space X) :
    TopologyByExample.PunctiformSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T632 _ _ inferInstance h2 hn)
private theorem clause178 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(NormalSpace X ∧ T2Space X) ∨ (TopologyByExample.PunctiformSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (NormalSpace X ∧ T2Space X)).elim (fun h1 ↦ Or.inr (@rule178 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies178 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause178 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule179 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T371 _ _ inferInstance hn inferInstance)
private theorem clause179 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(PerfectlyNormalSpace X) ∨ (TopologyByExample.ConnectedQuasicomponents X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PerfectlyNormalSpace X)).elim (fun h1 ↦ Or.inr (@rule179 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies179 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause179 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule180 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [TopologyByExample.RealcompactSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T473 _ _ inferInstance hn inferInstance)
private theorem clause180 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(TopologyByExample.RealcompactSpace X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RealcompactSpace X)).elim (fun h1 ↦ Or.inr (@rule180 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies180 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause180 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule181 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [TopologyByExample.RealcompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T309 _ _ inferInstance inferInstance hn)
private theorem clause181 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∨ ¬(TopologyByExample.RealcompactSpace X) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (TopologyByExample.BasicallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RealcompactSpace X)).elim (fun h1 ↦ Or.inr (@rule181 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies181 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨22, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause181 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule182 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.ArcConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.BiconnectedSpace.subsingleton_of_arcConnectedSpace
private theorem clause182 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.ArcConnectedSpace X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ArcConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule182 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies182 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause182 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule183 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [ContractibleSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T319 _ _ inferInstance inferInstance hn)
private theorem clause183 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(ContractibleSpace X) ∨ (TopologyByExample.StronglyZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ContractibleSpace X)).elim (fun h1 ↦ Or.inr (@rule183 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies183 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause183 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule184 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.HasCutPoint X] :
    TopologyByExample.HasDispersionPoint X :=
    TopologyByExample.BiconnectedSpace.hasDispersionPoint_of_hasCutPoint
private theorem clause184 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.HasDispersionPoint X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h1 ↦ Or.inr (@rule184 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies184 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause184 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule185 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T746 _ _ inferInstance inferInstance hn)
private theorem clause185 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule185 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies185 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause185 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule186 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance
private theorem clause186 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ (PreconnectedSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule186 X t h0)) Or.inl
private theorem satisfies186 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause186 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule187 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.BiconnectedSpace.wellFilteredSpace
private theorem clause187 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.WellFilteredSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule187 X t h0)) Or.inl
private theorem satisfies187 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause187 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule188 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T201 _ _ hn inferInstance h2)
private theorem clause188 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule188 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies188 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause188 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule189 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.Alpha.Space .four X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T188 _ _ hn inferInstance h2)
private theorem clause189 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.Alpha.Space .four X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule189 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies189 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause189 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule190 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T253 _ _ inferInstance hn h2)
private theorem clause190 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (Cardinal.mk X < 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule190 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies190 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause190 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule191 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T668 _ _ inferInstance hn h2)
private theorem clause191 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule191 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies191 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause191 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule192 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T270 _ _ inferInstance hn h2)
private theorem clause192 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule192 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies192 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause192 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule193 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T408 _ _ inferInstance hn h2)
private theorem clause193 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule193 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies193 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause193 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule194 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T238 _ _ inferInstance hn h2)
private theorem clause194 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule194 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies194 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause194 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule195 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CountableHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T222 _ _ inferInstance hn h2)
private theorem clause195 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.CountableHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule195 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies195 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause195 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule196 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T234 _ _ inferInstance hn h2)
private theorem clause196 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.FiniteDimensionalSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule196 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies196 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause196 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule197 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ∀ x : X, IsGδ ({x} : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T449 _ _ inferInstance hn h2)
private theorem clause197 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (∀ x : X, IsGδ ({x} : Set X)) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule197 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies197 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause197 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule198 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.GDeltaSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T817 _ _ inferInstance hn h2)
private theorem clause198 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.GDeltaSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule198 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies198 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause198 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule199 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T763 _ _ inferInstance hn h2)
private theorem clause199 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule199 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies199 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause199 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule200 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    LocallyContractibleSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T778 _ _ inferInstance h2 hn)
private theorem clause200 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (LocallyContractibleSpace (X)) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule200 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies200 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause200 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule201 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T754 _ _ inferInstance h2 hn)
private theorem clause201 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.LocalHomotopy.LocalContractible (X)) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule201 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies201 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause201 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule202 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocallyOrderableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T462 _ _ inferInstance h2 hn)
private theorem clause202 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.LocallyOrderableSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule202 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies202 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause202 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule203 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T739 _ _ inferInstance h2 hn)
private theorem clause203 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.LocalHomotopy.LocalSimple (X)) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule203 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies203 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause203 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule204 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T671 _ _ inferInstance hn h2)
private theorem clause204 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule204 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies204 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause204 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule205 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ¬(Cardinal.mk X = Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T275 _ _ inferInstance hn h2)
private theorem clause205 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(Cardinal.mk X = Cardinal.continuum) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule205 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies205 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause205 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule206 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.SeparableCompression X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T790 _ _ inferInstance h2 hn)
private theorem clause206 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.SeparableCompression X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule206 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies206 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause206 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule207 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T718 _ _ inferInstance h2 hn)
private theorem clause207 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.SequentiallyDiscreteSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule207 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies207 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause207 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule208 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.StronglyKCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T431 _ _ inferInstance h2 hn)
private theorem clause208 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.StronglyKCSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule208 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies208 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause208 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule209 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.TorontoSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T211 _ _ inferInstance h2 hn)
private theorem clause209 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.TorontoSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule209 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies209 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause209 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule210 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T203 _ _ inferInstance h2 hn)
private theorem clause210 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.TorsionHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule210 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies210 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause210 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule211 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T297 _ _ inferInstance h2 hn)
private theorem clause211 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (WeaklyLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule211 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies211 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause211 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule212 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.BiconnectedSpace.discreteTopology_of_locallyArcConnectedSpace
private theorem clause212 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocallyArcConnectedSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyArcConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule212 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies212 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause212 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule213 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [LocallyConnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace
private theorem clause213 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(LocallyConnectedSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule213 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies213 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause213 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule214 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable true X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T712 _ _ inferInstance hn h2)
private theorem clause214 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Variable true X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Variable true X)).elim (fun h1 ↦ Or.inr (@rule214 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies214 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause214 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule215 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable true X) :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T711 _ _ inferInstance h2 hn)
private theorem clause215 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Variable true X) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Variable true X)).elim (fun h1 ↦ Or.inr (@rule215 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies215 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause215 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule216 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T675 _ _ inferInstance hn h2)
private theorem clause216 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Variable false X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h1 ↦ Or.inr (@rule216 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies216 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause216 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule217 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.CountablePiWeight X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T683 _ _ inferInstance hn h2)
private theorem clause217 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Variable false X) ∨ (TopologyByExample.CountablePiWeight X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h1 ↦ Or.inr (@rule217 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies217 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause217 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule218 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    ¬(4 ≤ Cardinal.mk X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T216 _ _ hn inferInstance h2)
private theorem clause218 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Variable false X) ∨ ¬(4 ≤ Cardinal.mk X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h1 ↦ Or.inr (@rule218 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies218 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause218 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule219 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T822 _ _ inferInstance hn h2)
private theorem clause219 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Variable false X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h1 ↦ Or.inr (@rule219 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies219 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause219 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule220 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T729 _ _ inferInstance h2 hn)
private theorem clause220 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Variable false X) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h1 ↦ Or.inr (@rule220 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies220 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause220 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule221 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T759 _ _ inferInstance h2 hn)
private theorem clause221 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Variable false X) ∨ (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h1 ↦ Or.inr (@rule221 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies221 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause221 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule222 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T674 _ _ inferInstance h2 hn)
private theorem clause222 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Variable false X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h1 ↦ Or.inr (@rule222 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies222 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause222 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule223 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T740 _ _ inferInstance h2 hn)
private theorem clause223 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Variable false X) ∨ (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h1 ↦ Or.inr (@rule223 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies223 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause223 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule224 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.CoverGames.SigmaRelative X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T874 _ _ inferInstance h2 hn)
private theorem clause224 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Variable false X) ∨ (TopologyByExample.CoverGames.SigmaRelative X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h1 ↦ Or.inr (@rule224 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies224 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause224 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule225 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Fixed false X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T782 _ _ inferInstance hn h2)
private theorem clause225 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Fixed false X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h1 ↦ Or.inr (@rule225 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies225 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause225 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule226 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Fixed false X) :
    Finite (TopologicalSpace.Opens X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T861 _ _ inferInstance hn h2)
private theorem clause226 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Fixed false X) ∨ (Finite (TopologicalSpace.Opens X)) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h1 ↦ Or.inr (@rule226 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies226 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause226 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule227 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Fixed false X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T829 _ _ inferInstance hn h2)
private theorem clause227 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Fixed false X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h1 ↦ Or.inr (@rule227 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies227 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause227 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule228 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Fixed false X) :
    TopologyByExample.CompactTests.KOmega false X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T864 _ _ inferInstance hn h2)
private theorem clause228 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Fixed false X) ∨ (TopologyByExample.CompactTests.KOmega false X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h1 ↦ Or.inr (@rule228 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies228 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause228 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule229 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Fixed false X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T781 _ _ inferInstance h2 hn)
private theorem clause229 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Fixed false X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h1 ↦ Or.inr (@rule229 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies229 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause229 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule230 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(TopologyByExample.HasDispersionPoint X)) [TopologyByExample.ScatteredSpace X] :
    Finite X :=
    TopologyByExample.finite_of_biconnectedSpace_of_not_hasDispersionPoint_of_scatteredSpace h2
private theorem clause230 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h2 ↦ Or.inr (@rule230 X t h0 h1 h2)) Or.inl)))) Or.inl
private theorem satisfies230 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨222, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause230 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule231 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(TopologyByExample.HasDispersionPoint X)) [TopologyByExample.ScatteredSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_biconnectedSpace_of_not_hasDispersionPoint_of_scatteredSpace h2
private theorem clause231 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h2 ↦ Or.inr (@rule231 X t h0 h1 h2)) Or.inl)))) Or.inl
private theorem satisfies231 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨222, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause231 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule232 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(QuasiSober X)) :
    ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T532 _ _ inferInstance h2 hn)
private theorem clause232 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ (QuasiSober X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (QuasiSober X)).elim Or.inl (fun h1 ↦ Or.inr (@rule232 X t h0 h1)))) Or.inl
private theorem satisfies232 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true), (⟨293, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause232 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule233 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(T0Space X)) :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_biconnected_not_t0 h2
private theorem clause233 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ (T0Space X) ∨ (CompletelyNormalSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim Or.inl (fun h1 ↦ Or.inr (@rule233 X t h0 h1)))) Or.inl
private theorem satisfies233 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause233 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule234 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(T0Space X)) :
    Finite X :=
    TopologyByExample.BiconnectedSpace.finite_of_not_t0 h2
private theorem clause234 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ (T0Space X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim Or.inl (fun h1 ↦ Or.inr (@rule234 X t h0 h1)))) Or.inl
private theorem satisfies234 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause234 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule235 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(T0Space X)) :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T710 _ _ inferInstance hn h2)
private theorem clause235 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ (T0Space X) ∨ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim Or.inl (fun h1 ↦ Or.inr (@rule235 X t h0 h1)))) Or.inl
private theorem satisfies235 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨192, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause235 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule236 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_of_biconnectedSpace
private theorem clause236 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.PathPreconnectedSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule236 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies236 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause236 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule237 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_biconnectedSpace_of_scatteredSpace
private theorem clause237 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule237 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies237 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause237 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule238 (X : Type u) [TopologicalSpace X] [T2Space X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.PolishSpaces.biconnected_t2_punctiform
private theorem clause238 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.PunctiformSpace X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule238 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies238 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause238 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule239 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [T2Space X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.BiconnectedSpace.totallyPathDisconnectedSpace
private theorem clause239 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(T2Space X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule239 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies239 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause239 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule240 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [T2Space X] [LocallyConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.BiconnectedSpace.subsingleton_of_locallyConnectedSpace
private theorem clause240 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(T2Space X) ∨ ¬(LocallyConnectedSpace X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h2 ↦ Or.inr (@rule240 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies240 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause240 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule241 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T661 _ _ inferInstance hn h2)
private theorem clause241 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule241 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies241 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause241 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule242 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T665 _ _ inferInstance hn h2)
private theorem clause242 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (Countable X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule242 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies242 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause242 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule243 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T748 _ _ inferInstance hn h2)
private theorem clause243 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule243 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies243 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause243 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule244 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T709 _ _ inferInstance hn h2)
private theorem clause244 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule244 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies244 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause244 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule245 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T662 _ _ inferInstance hn h2)
private theorem clause245 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (TopologyByExample.StronglyLocallyHomogeneousSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule245 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies245 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause245 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule246 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T820 _ _ inferInstance hn h2)
private theorem clause246 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (TopologyByExample.StronglyZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule246 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies246 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause246 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule247 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.ZeroSetFSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T660 _ _ inferInstance h2 hn)
private theorem clause247 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (TopologyByExample.ZeroSetFSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule247 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies247 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause247 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule248 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T056 _ _ inferInstance hn inferInstance)
private theorem clause248 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.UltraconnectedSpace X) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule248 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies248 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause248 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule249 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.UltrametrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T726 _ _ inferInstance hn inferInstance)
private theorem clause249 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.UltrametrizableSpace X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltrametrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule249 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies249 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause249 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule250 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_biconnectedSpace_of_uniqueSequentialLimitsSpace
private theorem clause250 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.UniqueSequentialLimitsSpace X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniqueSequentialLimitsSpace X)).elim (fun h1 ↦ Or.inr (@rule250 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies250 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause250 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule251 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.WeaklyLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T540 _ _ inferInstance h2 hn)
private theorem clause251 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.WeaklyLindelofSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule251 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies251 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause251 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule252 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ZeroSetFSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T622 _ _ inferInstance h2 hn)
private theorem clause252 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.ZeroSetFSpace X) :=
  (Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule252 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies252 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨24, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause252 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule253 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.bihomogeneous_abelian_torsion
private theorem clause253 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BihomogeneousSpace X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.TorsionHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.BihomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h1 ↦ Or.inr (@rule253 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies253 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause253 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule254 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
private theorem clause254 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.BihomogeneousSpace X) ∨ (TopologyByExample.HomogeneousSpace X) :=
  (Classical.em (TopologyByExample.BihomogeneousSpace X)).elim (fun h0 ↦ Or.inr (@rule254 X t h0)) Or.inl
private theorem satisfies254 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨25, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause254 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule255 (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] [PrespectralSpace X] :
    TopologyByExample.BSpace X :=
    TopologyByExample.bSpace_of_cSpace_of_prespectral_noT0
private theorem clause255 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CSpace X) ∨ ¬(PrespectralSpace X) ∨ (TopologyByExample.BSpace X) :=
  (Classical.em (TopologyByExample.CSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PrespectralSpace X)).elim (fun h1 ↦ Or.inr (@rule255 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies255 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨26, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause255 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule256 (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.ScottTopologySpace X :=
    TopologyByExample.scottTopologySpace_of_cSpace_of_dSpace
private theorem clause256 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CSpace X) ∨ ¬(TopologyByExample.DSpace X) ∨ (TopologyByExample.ScottTopologySpace X) :=
  (Classical.em (TopologyByExample.CSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.DSpace X)).elim (fun h1 ↦ Or.inr (@rule256 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies256 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause256 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule257 (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_cSpace_of_dSpace
private theorem clause257 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CSpace X) ∨ ¬(TopologyByExample.DSpace X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (TopologyByExample.CSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.DSpace X)).elim (fun h1 ↦ Or.inr (@rule257 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies257 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause257 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule258 (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.SatF.basicallyDisconnected_of_cSpace
private theorem clause258 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CSpace X) ∨ (TopologyByExample.BasicallyDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.CSpace X)).elim (fun h0 ↦ Or.inr (@rule258 X t h0)) Or.inl
private theorem satisfies258 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨26, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause258 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule259 (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_cSpace
private theorem clause259 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.CSpace X)).elim (fun h0 ↦ Or.inr (@rule259 X t h0)) Or.inl
private theorem satisfies259 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨26, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause259 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule260 (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.SatF.locallyConnectedSpace_of_cSpace
private theorem clause260 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CSpace X) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (TopologyByExample.CSpace X)).elim (fun h0 ↦ Or.inr (@rule260 X t h0)) Or.inl
private theorem satisfies260 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨26, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause260 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule261 (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.SatM.openPathComponents_of_cSpace
private theorem clause261 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CSpace X) ∨ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :=
  (Classical.em (TopologyByExample.CSpace X)).elim (fun h0 ↦ Or.inr (@rule261 X t h0)) Or.inl
private theorem satisfies261 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨26, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause261 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule262 (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] [T1Space X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T160 _ _ inferInstance inferInstance hn)
private theorem clause262 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CSpace X) ∨ ¬(T1Space X) ∨ (TopologyByExample.VanDouwenDSpace (X)) :=
  (Classical.em (TopologyByExample.CSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule262 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies262 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨26, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause262 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule263 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = 2 ^ Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_2 _ h1 hn)
private theorem clause263 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) ∨ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
  (Classical.em (Cardinal.mk X = 2 ^ Cardinal.continuum)).elim (fun h0 ↦ Or.inr (@rule263 X t h0)) Or.inl
private theorem satisfies263 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨27, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause263 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule264 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = 2 ^ Cardinal.continuum) :
    ¬(Cardinal.mk X < 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_3 _ h1 hn)
private theorem clause264 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) ∨ ¬(Cardinal.mk X < 2 ^ Cardinal.continuum) :=
  (Classical.em (Cardinal.mk X = 2 ^ Cardinal.continuum)).elim (fun h0 ↦ Or.inr (@rule264 X t h0)) Or.inl
private theorem satisfies264 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨27, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause264 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule265 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CardinalityAlephOne.atMostContinuum h1
private theorem clause265 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X = Cardinal.aleph 1) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (Cardinal.mk X = Cardinal.aleph 1)).elim (fun h0 ↦ Or.inr (@rule265 X t h0)) Or.inl
private theorem satisfies265 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨28, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause265 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule266 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) :
    ¬(Countable X) :=
    TopologyByExample.CardinalityAlephOne.not_countable h1
private theorem clause266 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X = Cardinal.aleph 1) ∨ ¬(Countable X) :=
  (Classical.em (Cardinal.mk X = Cardinal.aleph 1)).elim (fun h0 ↦ Or.inr (@rule266 X t h0)) Or.inl
private theorem satisfies266 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨28, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause266 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule267 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) [TotallyDisconnectedSpace X] :
    ¬(TopologyByExample.LocalModels.Manifold true X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T663 _ _ h1 hn inferInstance)
private theorem clause267 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X = Cardinal.aleph 1) ∨ ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) :=
  (Classical.em (Cardinal.mk X = Cardinal.aleph 1)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule267 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies267 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨28, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause267 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule268 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :
    TopologyByExample.BelowMeasurable X :=
    TopologyByExample.BelowMeasurable.two_continuum h1
private theorem clause268 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∨ (TopologyByExample.BelowMeasurable X) :=
  (Classical.em (Cardinal.mk X ≤ 2 ^ Cardinal.continuum)).elim (fun h0 ↦ Or.inr (@rule268 X t h0)) Or.inl
private theorem satisfies268 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨29, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause268 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule269 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) :
    Cardinal.mk X = 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_1 _ h1 h2 hn)
private theorem clause269 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∨ (Cardinal.mk X < 2 ^ Cardinal.continuum) ∨ (Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (Cardinal.mk X ≤ 2 ^ Cardinal.continuum)).elim (fun h0 ↦ Or.inr ((Classical.em (Cardinal.mk X < 2 ^ Cardinal.continuum)).elim Or.inl (fun h1 ↦ Or.inr (@rule269 X t h0 h1)))) Or.inl
private theorem satisfies269 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨29, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true), (⟨27, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause269 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule270 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) :
    Cardinal.mk X = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.power_eq_of_le_not_lt h1 h2
private theorem clause270 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∨ (Cardinal.mk X < 2 ^ Cardinal.continuum) ∨ (Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (Cardinal.mk X ≤ 2 ^ Cardinal.continuum)).elim (fun h0 ↦ Or.inr ((Classical.em (Cardinal.mk X < 2 ^ Cardinal.continuum)).elim Or.inl (fun h1 ↦ Or.inr (@rule270 X t h0 h1)))) Or.inl
private theorem satisfies270 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨29, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true), (⟨27, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause270 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule271 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_le_two_to_c h1
private theorem clause271 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X ≤ Cardinal.continuum) ∨ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
  (Classical.em (Cardinal.mk X ≤ Cardinal.continuum)).elim (fun h0 ↦ Or.inr (@rule271 X t h0)) Or.inl
private theorem satisfies271 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨30, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause271 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule272 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum :=
    TopologyByExample.SmallDensity.of_card h1
private theorem clause272 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X ≤ Cardinal.continuum) ∨ (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :=
  (Classical.em (Cardinal.mk X ≤ Cardinal.continuum)).elim (fun h0 ↦ Or.inr (@rule272 X t h0)) Or.inl
private theorem satisfies272 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨30, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause272 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule273 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    Cardinal.mk X = Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2
private theorem clause273 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X ≤ Cardinal.continuum) ∨ (Cardinal.mk X < Cardinal.continuum) ∨ (Cardinal.mk X = Cardinal.continuum) :=
  (Classical.em (Cardinal.mk X ≤ Cardinal.continuum)).elim (fun h0 ↦ Or.inr ((Classical.em (Cardinal.mk X < Cardinal.continuum)).elim Or.inl (fun h1 ↦ Or.inr (@rule273 X t h0 h1)))) Or.inl
private theorem satisfies273 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨30, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause273 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule274 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityContinuum_atMost h1
private theorem clause274 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X = Cardinal.continuum) ∨ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
  (Classical.em (Cardinal.mk X = Cardinal.continuum)).elim (fun h0 ↦ Or.inr (@rule274 X t h0)) Or.inl
private theorem satisfies274 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨31, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause274 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule275 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityContinuum_le h1
private theorem clause275 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X = Cardinal.continuum) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (Cardinal.mk X = Cardinal.continuum)).elim (fun h0 ↦ Or.inr (@rule275 X t h0)) Or.inl
private theorem satisfies275 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨31, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause275 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule276 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    ¬(Cardinal.mk X < Cardinal.continuum) :=
    TopologyByExample.cardinalityContinuum_not_less h1
private theorem clause276 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X = Cardinal.continuum) ∨ ¬(Cardinal.mk X < Cardinal.continuum) :=
  (Classical.em (Cardinal.mk X = Cardinal.continuum)).elim (fun h0 ↦ Or.inr (@rule276 X t h0)) Or.inl
private theorem satisfies276 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨31, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause276 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule277 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < 2 ^ Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_4 _ h1 hn)
private theorem clause277 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X < 2 ^ Cardinal.continuum) ∨ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
  (Classical.em (Cardinal.mk X < 2 ^ Cardinal.continuum)).elim (fun h0 ↦ Or.inr (@rule277 X t h0)) Or.inl
private theorem satisfies277 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨32, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause277 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule278 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityLessThanContinuum_atMost h1
private theorem clause278 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X < Cardinal.continuum) ∨ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
  (Classical.em (Cardinal.mk X < Cardinal.continuum)).elim (fun h0 ↦ Or.inr (@rule278 X t h0)) Or.inl
private theorem satisfies278 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨33, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause278 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule279 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityLessThanContinuum_le h1
private theorem clause279 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X < Cardinal.continuum) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (Cardinal.mk X < Cardinal.continuum)).elim (fun h0 ↦ Or.inr (@rule279 X t h0)) Or.inl
private theorem satisfies279 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨33, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause279 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule280 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    TopologyByExample.SizeTwoGapResolutions.not_closedDiscreteContinuum_of_cardinalityLessThanContinuum h1
private theorem clause280 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X < Cardinal.continuum) ∨ ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
  (Classical.em (Cardinal.mk X < Cardinal.continuum)).elim (fun h0 ↦ Or.inr (@rule280 X t h0)) Or.inl
private theorem satisfies280 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨33, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause280 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule281 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TotallyDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T286 _ _ h1 h2 hn)
private theorem clause281 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X < Cardinal.continuum) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TotallyDisconnectedSpace X) :=
  (Classical.em (Cardinal.mk X < Cardinal.continuum)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule281 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies281 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨33, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause281 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule282 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.FSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T606 _ _ h1 hn h2)
private theorem clause282 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X < Cardinal.continuum) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.FSpace X) :=
  (Classical.em (Cardinal.mk X < Cardinal.continuum)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule282 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies282 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨33, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause282 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule283 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T451 _ _ h1 hn h2)
private theorem clause283 (X : Type u) [t : TopologicalSpace X] : ¬(Cardinal.mk X < Cardinal.continuum) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.PseudocompactSpace X) :=
  (Classical.em (Cardinal.mk X < Cardinal.continuum)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule283 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies283 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨33, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause283 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule284 (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.SatM.countableSpread_of_ccc_hereditarilyCollectionwiseNormal h1
private theorem clause284 (X : Type u) [t : TopologicalSpace X] : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace X) ∨ (TopologyByExample.CountableSpread X) :=
  (Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HereditarilyCollectionwiseNormalSpace X)).elim (fun h1 ↦ Or.inr (@rule284 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies284 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨57, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause284 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule285 (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [TopologyByExample.HereditarilyParacompactSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.SatG.ccc_hereditarilyParacompact_countableSpread h1
private theorem clause285 (X : Type u) [t : TopologicalSpace X] : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ ¬(TopologyByExample.HereditarilyParacompactSpace X) ∨ (TopologyByExample.CountableSpread X) :=
  (Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HereditarilyParacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule285 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies285 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨57, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause285 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule286 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.RigidSpace X] [TopologicalSpace.SeparableSpace X] :
    Subsingleton X :=
    TopologyByExample.cdh_rigid_separable_subsingleton
private theorem clause286 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ ¬(TopologyByExample.RigidSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RigidSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h2 ↦ Or.inr (@rule286 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies286 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨58, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause286 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule287 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [TopologyByExample.CountableKNetwork X] :
    IsGδ (Set.diagonal X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T787 _ _ inferInstance inferInstance hn)
private theorem clause287 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CechCompleteSpace X) ∨ ¬(TopologyByExample.CountableKNetwork X) ∨ (IsGδ (Set.diagonal X)) :=
  (Classical.em (TopologyByExample.CechCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableKNetwork X)).elim (fun h1 ↦ Or.inr (@rule287 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies287 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨34, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause287 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule288 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [TopologyByExample.CountableKNetwork X] :
    TopologyByExample.Develop.Semi X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T648 _ _ inferInstance inferInstance hn)
private theorem clause288 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CechCompleteSpace X) ∨ ¬(TopologyByExample.CountableKNetwork X) ∨ (TopologyByExample.Develop.Semi X) :=
  (Classical.em (TopologyByExample.CechCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableKNetwork X)).elim (fun h1 ↦ Or.inr (@rule288 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies288 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨34, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause288 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule289 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [TopologyByExample.CountableNetwork X] :
    IsGδ (Set.diagonal X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T343 _ _ inferInstance inferInstance hn)
private theorem clause289 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CechCompleteSpace X) ∨ ¬(TopologyByExample.CountableNetwork X) ∨ (IsGδ (Set.diagonal X)) :=
  (Classical.em (TopologyByExample.CechCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableNetwork X)).elim (fun h1 ↦ Or.inr (@rule289 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies289 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨34, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause289 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule290 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T154 _ _ inferInstance inferInstance hn)
private theorem clause290 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CechCompleteSpace X) ∨ ¬(TopologyByExample.CountableNetwork X) ∨ (TopologyByExample.MonotonicallyNormalSpace X) :=
  (Classical.em (TopologyByExample.CechCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableNetwork X)).elim (fun h1 ↦ Or.inr (@rule290 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies290 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨34, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause290 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule291 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.Develop.Symmetrizable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T504 _ _ inferInstance inferInstance hn)
private theorem clause291 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CechCompleteSpace X) ∨ ¬(TopologyByExample.CountableNetwork X) ∨ (TopologyByExample.Develop.Symmetrizable X) :=
  (Classical.em (TopologyByExample.CechCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableNetwork X)).elim (fun h1 ↦ Or.inr (@rule291 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies291 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨34, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause291 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule292 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.SatA.cech_hemicompact_weaklyLocallyCompact
private theorem clause292 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CechCompleteSpace X) ∨ ¬(TopologyByExample.CompactTests.Hemicompact X) ∨ (WeaklyLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.CechCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.Hemicompact X)).elim (fun h1 ↦ Or.inr (@rule292 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies292 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨34, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause292 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule293 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.cech
private theorem clause293 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CechCompleteSpace X) ∨ (TopologyByExample.StronglyChoquetSpace X) :=
  (Classical.em (TopologyByExample.CechCompleteSpace X)).elim (fun h0 ↦ Or.inr (@rule293 X t h0)) Or.inl
private theorem satisfies293 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨34, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause293 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule294 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    TopologyByExample.tychonoff_of_cech
private theorem clause294 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CechCompleteSpace X) ∨ (CompletelyRegularSpace X ∧ T2Space X) :=
  (Classical.em (TopologyByExample.CechCompleteSpace X)).elim (fun h0 ↦ Or.inr (@rule294 X t h0)) Or.inl
private theorem satisfies294 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨34, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause294 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule295 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.EmbedsInWGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T876 _ _ inferInstance hn h2)
private theorem clause295 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CechCompleteSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (TopologyByExample.EmbedsInWGroup X) :=
  (Classical.em (TopologyByExample.CechCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule295 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies295 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨34, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause295 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule296 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T877 _ _ inferInstance hn h2)
private theorem clause296 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CechCompleteSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (TopologyByExample.FiniteDimensionalSpace X) :=
  (Classical.em (TopologyByExample.CechCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule296 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies296 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨34, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause296 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule297 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [ParacompactSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizable_of_cech_paracompact_submetrizable
private theorem clause297 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CechCompleteSpace X) ∨ ¬(ParacompactSpace X) ∨ ¬(TopologyByExample.SubmetrizableSpace X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologyByExample.CechCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ParacompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.SubmetrizableSpace X)).elim (fun h2 ↦ Or.inr (@rule297 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies297 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨34, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause297 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule298 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_cech_perfectlyNormal
private theorem clause298 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CechCompleteSpace X) ∨ ¬(PerfectlyNormalSpace X) ∨ (FirstCountableTopology X) :=
  (Classical.em (TopologyByExample.CechCompleteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PerfectlyNormalSpace X)).elim (fun h1 ↦ Or.inr (@rule298 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies298 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨34, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause298 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule299 (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) :
    CompactlyGeneratedSpace X :=
    TopologyByExample.compactlyGenerated_of_cgwh h1
private theorem clause299 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∨ (CompactlyGeneratedSpace X) :=
  (Classical.em (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)).elim (fun h0 ↦ Or.inr (@rule299 X t h0)) Or.inl
private theorem satisfies299 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨35, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause299 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule300 (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) :
    TopologyByExample.WeakHausdorffSpace X :=
    TopologyByExample.weakHausdorff_of_cgwh h1
private theorem clause300 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∨ (TopologyByExample.WeakHausdorffSpace X) :=
  (Classical.em (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)).elim (fun h0 ↦ Or.inr (@rule300 X t h0)) Or.inl
private theorem satisfies300 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨35, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause300 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule301 (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologicalSpace.NoetherianSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T418 _ _ hn h1 inferInstance)
private theorem clause301 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∨ ¬(TopologicalSpace.NoetherianSpace X) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h1 ↦ Or.inr (@rule301 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies301 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨35, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause301 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule302 (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T091 _ _ h1 hn inferInstance)
private theorem clause302 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∨ ¬(TopologicalSpace.NoetherianSpace X) ∨ (TopologyByExample.CountableHomeomorphismGroup X) :=
  (Classical.em (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h1 ↦ Or.inr (@rule302 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies302 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨35, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause302 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule303 (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.DoorSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T289 _ _ h1 hn inferInstance)
private theorem clause303 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∨ ¬(TopologicalSpace.NoetherianSpace X) ∨ (TopologyByExample.DoorSpace X) :=
  (Classical.em (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h1 ↦ Or.inr (@rule303 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies303 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨35, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause303 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule304 (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T437 _ _ h1 hn inferInstance)
private theorem clause304 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∨ ¬(TopologicalSpace.NoetherianSpace X) ∨ (TopologyByExample.FinitelyGeneratedHomologySpace X) :=
  (Classical.em (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h1 ↦ Or.inr (@rule304 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies304 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨35, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause304 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule305 (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T148 _ _ h1 hn inferInstance)
private theorem clause305 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∨ ¬(TopologicalSpace.NoetherianSpace X) ∨ (TopologyByExample.LocallyArcConnectedSpace X) :=
  (Classical.em (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h1 ↦ Or.inr (@rule305 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies305 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨35, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause305 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule306 (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T509 _ _ h1 hn inferInstance)
private theorem clause306 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∨ ¬(TopologicalSpace.NoetherianSpace X) ∨ (TopologyByExample.LocalHomotopy.LocalSimple (X)) :=
  (Classical.em (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h1 ↦ Or.inr (@rule306 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies306 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨35, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause306 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule307 (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T076 _ _ h1 inferInstance hn)
private theorem clause307 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∨ ¬(TopologicalSpace.NoetherianSpace X) ∨ (TopologyByExample.TorsionHomeomorphismGroup X) :=
  (Classical.em (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h1 ↦ Or.inr (@rule307 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies307 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨35, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause307 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule308 (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T227 _ _ h1 inferInstance hn)
private theorem clause308 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∨ ¬(TopologicalSpace.NoetherianSpace X) ∨ (TopologyByExample.RadialMore.WellBased X) :=
  (Classical.em (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h1 ↦ Or.inr (@rule308 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies308 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨35, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause308 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule309 (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T474 _ _ h1 hn inferInstance)
private theorem clause309 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.FunctionallyHausdorffSpace X) :=
  (Classical.em (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule309 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies309 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨35, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause309 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule310 (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T846 _ _ h1 hn inferInstance)
private theorem clause310 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule310 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies310 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨35, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause310 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule311 (X : Type u) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.SizeTwoGapResolutions.hasClosedPoint_of_closedDiscreteContinuum h1
private theorem clause311 (X : Type u) [t : TopologicalSpace X] : ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ∨ (TopologyByExample.HasClosedPoint X) :=
  (Classical.em (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)).elim (fun h0 ↦ Or.inr (@rule311 X t h0)) Or.inl
private theorem satisfies311 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨36, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause311 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule312 (X : Type u) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.not_countableExtent_of_exists_closed_discrete_continuum_le h1
private theorem clause312 (X : Type u) [t : TopologicalSpace X] : ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ∨ ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  (Classical.em (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)).elim (fun h0 ↦ Or.inr (@rule312 X t h0)) Or.inl
private theorem satisfies312 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨36, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause312 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule313 (X : Type u) [TopologicalSpace X] [TopologyByExample.ClosedRetracts X] :
    T1Space X :=
    TopologyByExample.t1_of_closedRetracts
private theorem clause313 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ClosedRetracts X) ∨ (T1Space X) :=
  (Classical.em (TopologyByExample.ClosedRetracts X)).elim (fun h0 ↦ Or.inr (@rule313 X t h0)) Or.inl
private theorem satisfies313 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨37, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause313 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule314 (X : Type u) [TopologicalSpace X] [TopologyByExample.ClosedRetracts X] [TopologyByExample.UltraparacompactSpace X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T492 _ _ inferInstance hn inferInstance)
private theorem clause314 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ClosedRetracts X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (CompletelyRegularSpace X ∧ T2Space X) :=
  (Classical.em (TopologyByExample.ClosedRetracts X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule314 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies314 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨37, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause314 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule315 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseHausdorffSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_collectionwiseHausdorff h2
private theorem clause315 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CollectionwiseHausdorffSpace X) ∨ ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  (Classical.em (TopologyByExample.CollectionwiseHausdorffSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h1 ↦ Or.inr (@rule315 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies315 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨39, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause315 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule316 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] [TopologyByExample.Develop.Developable X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.SatK.sigmaLocallyFiniteBase_of_developable
private theorem clause316 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CollectionwiseNormalSpace X) ∨ ¬(TopologyByExample.Develop.Developable X) ∨ (TopologyByExample.SigmaLocallyFiniteBase X) :=
  (Classical.em (TopologyByExample.CollectionwiseNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Developable X)).elim (fun h1 ↦ Or.inr (@rule316 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies316 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨40, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause316 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule317 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] [ExtremallyDisconnected X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T134 _ _ inferInstance inferInstance hn)
private theorem clause317 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CollectionwiseNormalSpace X) ∨ ¬(ExtremallyDisconnected X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.CollectionwiseNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ExtremallyDisconnected X)).elim (fun h1 ↦ Or.inr (@rule317 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies317 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨40, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause317 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule318 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    TopologyByExample.collectionwiseHausdorff_of_collectionwise
private theorem clause318 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CollectionwiseNormalSpace X) ∨ (TopologyByExample.CollectionwiseHausdorffSpace X) :=
  (Classical.em (TopologyByExample.CollectionwiseNormalSpace X)).elim (fun h0 ↦ Or.inr (@rule318 X t h0)) Or.inl
private theorem satisfies318 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause318 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule319 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] :
    NormalSpace X :=
    inferInstance
private theorem clause319 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CollectionwiseNormalSpace X) ∨ (NormalSpace X) :=
  (Classical.em (TopologyByExample.CollectionwiseNormalSpace X)).elim (fun h0 ↦ Or.inr (@rule319 X t h0)) Or.inl
private theorem satisfies319 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨40, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause319 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule320 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] [T1Space X] [TopologyByExample.Develop.Developable X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizable_of_collectionwise_developable
private theorem clause320 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CollectionwiseNormalSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.Develop.Developable X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologyByExample.CollectionwiseNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Developable X)).elim (fun h2 ↦ Or.inr (@rule320 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies320 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨40, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause320 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule321 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.compact_admitsGroup_implies_ccc
private theorem clause321 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h1 ↦ Or.inr (@rule321 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies321 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause321 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule322 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_compactSpace_of_scatteredSpace
private theorem clause322 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h2 ↦ Or.inr (@rule322 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies322 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause322 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule323 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [T2Space X] :
    TopologyByExample.RadialMore.SigmaConnected X :=
    TopologyByExample.RadialMore.compact
private theorem clause323 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(T2Space X) ∨ (TopologyByExample.RadialMore.SigmaConnected X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr (@rule323 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies323 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause323 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule324 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_of_compact
private theorem clause324 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∨ (TopologyByExample.StronglyTwoHomogeneousSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyLocallyHomogeneousSpace X)).elim (fun h3 ↦ Or.inr (@rule324 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies324 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause324 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule325 (X : Type u) [TopologicalSpace X] [CompactSpace X] [Countable X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_compactSpace_of_countable
private theorem clause325 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(Countable X) ∨ (SeqCompactSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Countable X)).elim (fun h1 ↦ Or.inr (@rule325 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies325 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause325 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule326 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TotallyDisconnectedSpace X :=
    TopologyByExample.PolishSpaces.compact_embeddableInRealLine_cdh_totallyDisconnected
private theorem clause326 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ (TotallyDisconnectedSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h2 ↦ Or.inr (@rule326 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies326 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause326 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule327 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.compact_embeddableInRealLine_cdh_zeroDimensional
private theorem clause327 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h2 ↦ Or.inr (@rule327 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies327 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause327 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule328 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.PolishSpaces.compact_embeddableInRealLine_linearlyOrderable
private theorem clause328 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.EmbeddableInRealLine X) ∨ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h1 ↦ Or.inr (@rule328 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies328 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause328 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule329 (X : Type u) [TopologicalSpace X] [CompactSpace X] [FirstCountableTopology X] [T1Space X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.OpenProblemTheorems.gryzlov_compact_firstCountable_t1_card_le_continuum
private theorem clause329 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(FirstCountableTopology X) ∨ ¬(T1Space X) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr (@rule329 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies329 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause329 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule330 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.CountableNetwork X] :
    SecondCountableTopology X :=
    TopologyByExample.Cardinals.Standard.secondCountable_of_compact
private theorem clause330 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.CountableNetwork X) ∨ (SecondCountableTopology X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableNetwork X)).elim (fun h2 ↦ Or.inr (@rule330 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies330 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause330 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule331 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.RealcompactSpace.of_compactSpace
private theorem clause331 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ (TopologyByExample.RealcompactSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule331 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies331 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause331 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule332 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] [TopologyByExample.HomogeneousSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.HomeoGroups.preconnectedSpace_of_compact_homogeneous_homeomorphismFixedPointProperty
private theorem clause332 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (PreconnectedSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h2 ↦ Or.inr (@rule332 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies332 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause332 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule333 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.HomogeneousSpace X] :
    ¬(TopologyByExample.HasCutPoint X) :=
    TopologyByExample.ForbiddenTriples.noCutPoint_of_compact_homogeneous
private theorem clause333 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule333 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies333 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause333 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule334 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem clause334 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ (CountablyCompactSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr (@rule334 X t h0)) Or.inl
private theorem satisfies334 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause334 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule335 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    TopologyByExample.CompactTests.KOmega false X :=
    TopologyByExample.CompactTests.compact_omega
private theorem clause335 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ (TopologyByExample.CompactTests.KOmega false X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr (@rule335 X t h0)) Or.inl
private theorem satisfies335 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause335 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule336 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    inferInstance
private theorem clause336 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ (TopologyByExample.LocallyRelativelyCompactSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr (@rule336 X t h0)) Or.inl
private theorem satisfies336 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause336 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule337 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ∀ s : Set X, s.Countable → IsCompact (closure s) :=
    fun _ _ ↦ isClosed_closure.isCompact
private theorem clause337 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ (∀ s : Set X, s.Countable → IsCompact (closure s)) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr (@rule337 X t h0)) Or.inl
private theorem satisfies337 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause337 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule338 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
private theorem clause338 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ (ParacompactSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr (@rule338 X t h0)) Or.inl
private theorem satisfies338 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause338 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule339 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
    inferInstance
private theorem clause339 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr (@rule339 X t h0)) Or.inl
private theorem satisfies339 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause339 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule340 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem clause340 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ (WeaklyLocallyCompactSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr (@rule340 X t h0)) Or.inl
private theorem satisfies340 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause340 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule341 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T205 _ _ inferInstance hn inferInstance)
private theorem clause341 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.CompactTests.KOneHausdorff X) ∨ (TopologyByExample.ConnectedQuasicomponents X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOneHausdorff X)).elim (fun h1 ↦ Or.inr (@rule341 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies341 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause341 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule342 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.SemiHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T448 _ _ inferInstance inferInstance hn)
private theorem clause342 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.CompactTests.KOneHausdorff X) ∨ (TopologyByExample.SemiHausdorffSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOneHausdorff X)).elim (fun h1 ↦ Or.inr (@rule342 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies342 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause342 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule343 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.StronglyChoquetSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T099 _ _ inferInstance inferInstance hn)
private theorem clause343 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.CompactTests.KOneHausdorff X) ∨ (TopologyByExample.StronglyChoquetSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOneHausdorff X)).elim (fun h1 ↦ Or.inr (@rule343 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies343 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause343 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule344 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.ClosedRetracts X :=
    TopologyByExample.compact_kc_closedRetracts
private theorem clause344 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.KCSpace X) ∨ (TopologyByExample.ClosedRetracts X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSpace X)).elim (fun h1 ↦ Or.inr (@rule344 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies344 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause344 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule345 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.KCSquare X] :
    T2Space X :=
    TopologyByExample.t2Space_of_compactSpace_of_kcSquare
private theorem clause345 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.KCSquare X) ∨ (T2Space X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSquare X)).elim (fun h1 ↦ Or.inr (@rule345 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies345 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause345 X))
private theorem chunk0 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 0 ≤ i.val) (hhi : i.val < 128) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 64 then if h1 : i.val < 32 then if h2 : i.val < 16 then if h3 : i.val < 8 then if h4 : i.val < 4 then if h5 : i.val < 2 then if h6 : i.val < 1 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨0, of_decide_eq_true rfl⟩).symm (satisfies0 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1, of_decide_eq_true rfl⟩).symm (satisfies1 X) else if h6 : i.val < 3 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2, of_decide_eq_true rfl⟩).symm (satisfies2 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨3, of_decide_eq_true rfl⟩).symm (satisfies3 X) else if h5 : i.val < 6 then if h6 : i.val < 5 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨4, of_decide_eq_true rfl⟩).symm (satisfies4 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨5, of_decide_eq_true rfl⟩).symm (satisfies5 X) else if h6 : i.val < 7 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨6, of_decide_eq_true rfl⟩).symm (satisfies6 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨7, of_decide_eq_true rfl⟩).symm (satisfies7 X) else if h4 : i.val < 12 then if h5 : i.val < 10 then if h6 : i.val < 9 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨8, of_decide_eq_true rfl⟩).symm (satisfies8 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨9, of_decide_eq_true rfl⟩).symm (satisfies9 X) else if h6 : i.val < 11 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨10, of_decide_eq_true rfl⟩).symm (satisfies10 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨11, of_decide_eq_true rfl⟩).symm (satisfies11 X) else if h5 : i.val < 14 then if h6 : i.val < 13 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨12, of_decide_eq_true rfl⟩).symm (satisfies12 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨13, of_decide_eq_true rfl⟩).symm (satisfies13 X) else if h6 : i.val < 15 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨14, of_decide_eq_true rfl⟩).symm (satisfies14 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨15, of_decide_eq_true rfl⟩).symm (satisfies15 X) else if h3 : i.val < 24 then if h4 : i.val < 20 then if h5 : i.val < 18 then if h6 : i.val < 17 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨16, of_decide_eq_true rfl⟩).symm (satisfies16 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨17, of_decide_eq_true rfl⟩).symm (satisfies17 X) else if h6 : i.val < 19 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨18, of_decide_eq_true rfl⟩).symm (satisfies18 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨19, of_decide_eq_true rfl⟩).symm (satisfies19 X) else if h5 : i.val < 22 then if h6 : i.val < 21 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨20, of_decide_eq_true rfl⟩).symm (satisfies20 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨21, of_decide_eq_true rfl⟩).symm (satisfies21 X) else if h6 : i.val < 23 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨22, of_decide_eq_true rfl⟩).symm (satisfies22 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨23, of_decide_eq_true rfl⟩).symm (satisfies23 X) else if h4 : i.val < 28 then if h5 : i.val < 26 then if h6 : i.val < 25 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨24, of_decide_eq_true rfl⟩).symm (satisfies24 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨25, of_decide_eq_true rfl⟩).symm (satisfies25 X) else if h6 : i.val < 27 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨26, of_decide_eq_true rfl⟩).symm (satisfies26 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨27, of_decide_eq_true rfl⟩).symm (satisfies27 X) else if h5 : i.val < 30 then if h6 : i.val < 29 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨28, of_decide_eq_true rfl⟩).symm (satisfies28 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨29, of_decide_eq_true rfl⟩).symm (satisfies29 X) else if h6 : i.val < 31 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨30, of_decide_eq_true rfl⟩).symm (satisfies30 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨31, of_decide_eq_true rfl⟩).symm (satisfies31 X) else if h2 : i.val < 48 then if h3 : i.val < 40 then if h4 : i.val < 36 then if h5 : i.val < 34 then if h6 : i.val < 33 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨32, of_decide_eq_true rfl⟩).symm (satisfies32 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨33, of_decide_eq_true rfl⟩).symm (satisfies33 X) else if h6 : i.val < 35 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨34, of_decide_eq_true rfl⟩).symm (satisfies34 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨35, of_decide_eq_true rfl⟩).symm (satisfies35 X) else if h5 : i.val < 38 then if h6 : i.val < 37 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨36, of_decide_eq_true rfl⟩).symm (satisfies36 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨37, of_decide_eq_true rfl⟩).symm (satisfies37 X) else if h6 : i.val < 39 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨38, of_decide_eq_true rfl⟩).symm (satisfies38 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨39, of_decide_eq_true rfl⟩).symm (satisfies39 X) else if h4 : i.val < 44 then if h5 : i.val < 42 then if h6 : i.val < 41 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨40, of_decide_eq_true rfl⟩).symm (satisfies40 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨41, of_decide_eq_true rfl⟩).symm (satisfies41 X) else if h6 : i.val < 43 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨42, of_decide_eq_true rfl⟩).symm (satisfies42 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨43, of_decide_eq_true rfl⟩).symm (satisfies43 X) else if h5 : i.val < 46 then if h6 : i.val < 45 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨44, of_decide_eq_true rfl⟩).symm (satisfies44 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨45, of_decide_eq_true rfl⟩).symm (satisfies45 X) else if h6 : i.val < 47 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨46, of_decide_eq_true rfl⟩).symm (satisfies46 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨47, of_decide_eq_true rfl⟩).symm (satisfies47 X) else if h3 : i.val < 56 then if h4 : i.val < 52 then if h5 : i.val < 50 then if h6 : i.val < 49 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨48, of_decide_eq_true rfl⟩).symm (satisfies48 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨49, of_decide_eq_true rfl⟩).symm (satisfies49 X) else if h6 : i.val < 51 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨50, of_decide_eq_true rfl⟩).symm (satisfies50 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨51, of_decide_eq_true rfl⟩).symm (satisfies51 X) else if h5 : i.val < 54 then if h6 : i.val < 53 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨52, of_decide_eq_true rfl⟩).symm (satisfies52 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨53, of_decide_eq_true rfl⟩).symm (satisfies53 X) else if h6 : i.val < 55 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨54, of_decide_eq_true rfl⟩).symm (satisfies54 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨55, of_decide_eq_true rfl⟩).symm (satisfies55 X) else if h4 : i.val < 60 then if h5 : i.val < 58 then if h6 : i.val < 57 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨56, of_decide_eq_true rfl⟩).symm (satisfies56 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨57, of_decide_eq_true rfl⟩).symm (satisfies57 X) else if h6 : i.val < 59 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨58, of_decide_eq_true rfl⟩).symm (satisfies58 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨59, of_decide_eq_true rfl⟩).symm (satisfies59 X) else if h5 : i.val < 62 then if h6 : i.val < 61 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨60, of_decide_eq_true rfl⟩).symm (satisfies60 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨61, of_decide_eq_true rfl⟩).symm (satisfies61 X) else if h6 : i.val < 63 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨62, of_decide_eq_true rfl⟩).symm (satisfies62 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨63, of_decide_eq_true rfl⟩).symm (satisfies63 X) else if h1 : i.val < 96 then if h2 : i.val < 80 then if h3 : i.val < 72 then if h4 : i.val < 68 then if h5 : i.val < 66 then if h6 : i.val < 65 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨64, of_decide_eq_true rfl⟩).symm (satisfies64 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨65, of_decide_eq_true rfl⟩).symm (satisfies65 X) else if h6 : i.val < 67 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨66, of_decide_eq_true rfl⟩).symm (satisfies66 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨67, of_decide_eq_true rfl⟩).symm (satisfies67 X) else if h5 : i.val < 70 then if h6 : i.val < 69 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨68, of_decide_eq_true rfl⟩).symm (satisfies68 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨69, of_decide_eq_true rfl⟩).symm (satisfies69 X) else if h6 : i.val < 71 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨70, of_decide_eq_true rfl⟩).symm (satisfies70 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨71, of_decide_eq_true rfl⟩).symm (satisfies71 X) else if h4 : i.val < 76 then if h5 : i.val < 74 then if h6 : i.val < 73 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨72, of_decide_eq_true rfl⟩).symm (satisfies72 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨73, of_decide_eq_true rfl⟩).symm (satisfies73 X) else if h6 : i.val < 75 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨74, of_decide_eq_true rfl⟩).symm (satisfies74 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨75, of_decide_eq_true rfl⟩).symm (satisfies75 X) else if h5 : i.val < 78 then if h6 : i.val < 77 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨76, of_decide_eq_true rfl⟩).symm (satisfies76 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨77, of_decide_eq_true rfl⟩).symm (satisfies77 X) else if h6 : i.val < 79 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨78, of_decide_eq_true rfl⟩).symm (satisfies78 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨79, of_decide_eq_true rfl⟩).symm (satisfies79 X) else if h3 : i.val < 88 then if h4 : i.val < 84 then if h5 : i.val < 82 then if h6 : i.val < 81 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨80, of_decide_eq_true rfl⟩).symm (satisfies80 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨81, of_decide_eq_true rfl⟩).symm (satisfies81 X) else if h6 : i.val < 83 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨82, of_decide_eq_true rfl⟩).symm (satisfies82 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨83, of_decide_eq_true rfl⟩).symm (satisfies83 X) else if h5 : i.val < 86 then if h6 : i.val < 85 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨84, of_decide_eq_true rfl⟩).symm (satisfies84 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨85, of_decide_eq_true rfl⟩).symm (satisfies85 X) else if h6 : i.val < 87 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨86, of_decide_eq_true rfl⟩).symm (satisfies86 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨87, of_decide_eq_true rfl⟩).symm (satisfies87 X) else if h4 : i.val < 92 then if h5 : i.val < 90 then if h6 : i.val < 89 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨88, of_decide_eq_true rfl⟩).symm (satisfies88 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨89, of_decide_eq_true rfl⟩).symm (satisfies89 X) else if h6 : i.val < 91 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨90, of_decide_eq_true rfl⟩).symm (satisfies90 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨91, of_decide_eq_true rfl⟩).symm (satisfies91 X) else if h5 : i.val < 94 then if h6 : i.val < 93 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨92, of_decide_eq_true rfl⟩).symm (satisfies92 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨93, of_decide_eq_true rfl⟩).symm (satisfies93 X) else if h6 : i.val < 95 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨94, of_decide_eq_true rfl⟩).symm (satisfies94 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨95, of_decide_eq_true rfl⟩).symm (satisfies95 X) else if h2 : i.val < 112 then if h3 : i.val < 104 then if h4 : i.val < 100 then if h5 : i.val < 98 then if h6 : i.val < 97 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨96, of_decide_eq_true rfl⟩).symm (satisfies96 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨97, of_decide_eq_true rfl⟩).symm (satisfies97 X) else if h6 : i.val < 99 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨98, of_decide_eq_true rfl⟩).symm (satisfies98 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨99, of_decide_eq_true rfl⟩).symm (satisfies99 X) else if h5 : i.val < 102 then if h6 : i.val < 101 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨100, of_decide_eq_true rfl⟩).symm (satisfies100 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨101, of_decide_eq_true rfl⟩).symm (satisfies101 X) else if h6 : i.val < 103 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨102, of_decide_eq_true rfl⟩).symm (satisfies102 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨103, of_decide_eq_true rfl⟩).symm (satisfies103 X) else if h4 : i.val < 108 then if h5 : i.val < 106 then if h6 : i.val < 105 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨104, of_decide_eq_true rfl⟩).symm (satisfies104 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨105, of_decide_eq_true rfl⟩).symm (satisfies105 X) else if h6 : i.val < 107 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨106, of_decide_eq_true rfl⟩).symm (satisfies106 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨107, of_decide_eq_true rfl⟩).symm (satisfies107 X) else if h5 : i.val < 110 then if h6 : i.val < 109 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨108, of_decide_eq_true rfl⟩).symm (satisfies108 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨109, of_decide_eq_true rfl⟩).symm (satisfies109 X) else if h6 : i.val < 111 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨110, of_decide_eq_true rfl⟩).symm (satisfies110 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨111, of_decide_eq_true rfl⟩).symm (satisfies111 X) else if h3 : i.val < 120 then if h4 : i.val < 116 then if h5 : i.val < 114 then if h6 : i.val < 113 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨112, of_decide_eq_true rfl⟩).symm (satisfies112 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨113, of_decide_eq_true rfl⟩).symm (satisfies113 X) else if h6 : i.val < 115 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨114, of_decide_eq_true rfl⟩).symm (satisfies114 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨115, of_decide_eq_true rfl⟩).symm (satisfies115 X) else if h5 : i.val < 118 then if h6 : i.val < 117 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨116, of_decide_eq_true rfl⟩).symm (satisfies116 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨117, of_decide_eq_true rfl⟩).symm (satisfies117 X) else if h6 : i.val < 119 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨118, of_decide_eq_true rfl⟩).symm (satisfies118 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨119, of_decide_eq_true rfl⟩).symm (satisfies119 X) else if h4 : i.val < 124 then if h5 : i.val < 122 then if h6 : i.val < 121 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨120, of_decide_eq_true rfl⟩).symm (satisfies120 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨121, of_decide_eq_true rfl⟩).symm (satisfies121 X) else if h6 : i.val < 123 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨122, of_decide_eq_true rfl⟩).symm (satisfies122 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨123, of_decide_eq_true rfl⟩).symm (satisfies123 X) else if h5 : i.val < 126 then if h6 : i.val < 125 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨124, of_decide_eq_true rfl⟩).symm (satisfies124 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨125, of_decide_eq_true rfl⟩).symm (satisfies125 X) else if h6 : i.val < 127 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨126, of_decide_eq_true rfl⟩).symm (satisfies126 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨127, of_decide_eq_true rfl⟩).symm (satisfies127 X)
private theorem chunk1 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 128 ≤ i.val) (hhi : i.val < 256) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 192 then if h1 : i.val < 160 then if h2 : i.val < 144 then if h3 : i.val < 136 then if h4 : i.val < 132 then if h5 : i.val < 130 then if h6 : i.val < 129 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨128, of_decide_eq_true rfl⟩).symm (satisfies128 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨129, of_decide_eq_true rfl⟩).symm (satisfies129 X) else if h6 : i.val < 131 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨130, of_decide_eq_true rfl⟩).symm (satisfies130 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨131, of_decide_eq_true rfl⟩).symm (satisfies131 X) else if h5 : i.val < 134 then if h6 : i.val < 133 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨132, of_decide_eq_true rfl⟩).symm (satisfies132 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨133, of_decide_eq_true rfl⟩).symm (satisfies133 X) else if h6 : i.val < 135 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨134, of_decide_eq_true rfl⟩).symm (satisfies134 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨135, of_decide_eq_true rfl⟩).symm (satisfies135 X) else if h4 : i.val < 140 then if h5 : i.val < 138 then if h6 : i.val < 137 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨136, of_decide_eq_true rfl⟩).symm (satisfies136 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨137, of_decide_eq_true rfl⟩).symm (satisfies137 X) else if h6 : i.val < 139 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨138, of_decide_eq_true rfl⟩).symm (satisfies138 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨139, of_decide_eq_true rfl⟩).symm (satisfies139 X) else if h5 : i.val < 142 then if h6 : i.val < 141 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨140, of_decide_eq_true rfl⟩).symm (satisfies140 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨141, of_decide_eq_true rfl⟩).symm (satisfies141 X) else if h6 : i.val < 143 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨142, of_decide_eq_true rfl⟩).symm (satisfies142 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨143, of_decide_eq_true rfl⟩).symm (satisfies143 X) else if h3 : i.val < 152 then if h4 : i.val < 148 then if h5 : i.val < 146 then if h6 : i.val < 145 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨144, of_decide_eq_true rfl⟩).symm (satisfies144 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨145, of_decide_eq_true rfl⟩).symm (satisfies145 X) else if h6 : i.val < 147 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨146, of_decide_eq_true rfl⟩).symm (satisfies146 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨147, of_decide_eq_true rfl⟩).symm (satisfies147 X) else if h5 : i.val < 150 then if h6 : i.val < 149 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨148, of_decide_eq_true rfl⟩).symm (satisfies148 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨149, of_decide_eq_true rfl⟩).symm (satisfies149 X) else if h6 : i.val < 151 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨150, of_decide_eq_true rfl⟩).symm (satisfies150 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨151, of_decide_eq_true rfl⟩).symm (satisfies151 X) else if h4 : i.val < 156 then if h5 : i.val < 154 then if h6 : i.val < 153 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨152, of_decide_eq_true rfl⟩).symm (satisfies152 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨153, of_decide_eq_true rfl⟩).symm (satisfies153 X) else if h6 : i.val < 155 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨154, of_decide_eq_true rfl⟩).symm (satisfies154 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨155, of_decide_eq_true rfl⟩).symm (satisfies155 X) else if h5 : i.val < 158 then if h6 : i.val < 157 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨156, of_decide_eq_true rfl⟩).symm (satisfies156 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨157, of_decide_eq_true rfl⟩).symm (satisfies157 X) else if h6 : i.val < 159 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨158, of_decide_eq_true rfl⟩).symm (satisfies158 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨159, of_decide_eq_true rfl⟩).symm (satisfies159 X) else if h2 : i.val < 176 then if h3 : i.val < 168 then if h4 : i.val < 164 then if h5 : i.val < 162 then if h6 : i.val < 161 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨160, of_decide_eq_true rfl⟩).symm (satisfies160 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨161, of_decide_eq_true rfl⟩).symm (satisfies161 X) else if h6 : i.val < 163 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨162, of_decide_eq_true rfl⟩).symm (satisfies162 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨163, of_decide_eq_true rfl⟩).symm (satisfies163 X) else if h5 : i.val < 166 then if h6 : i.val < 165 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨164, of_decide_eq_true rfl⟩).symm (satisfies164 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨165, of_decide_eq_true rfl⟩).symm (satisfies165 X) else if h6 : i.val < 167 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨166, of_decide_eq_true rfl⟩).symm (satisfies166 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨167, of_decide_eq_true rfl⟩).symm (satisfies167 X) else if h4 : i.val < 172 then if h5 : i.val < 170 then if h6 : i.val < 169 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨168, of_decide_eq_true rfl⟩).symm (satisfies168 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨169, of_decide_eq_true rfl⟩).symm (satisfies169 X) else if h6 : i.val < 171 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨170, of_decide_eq_true rfl⟩).symm (satisfies170 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨171, of_decide_eq_true rfl⟩).symm (satisfies171 X) else if h5 : i.val < 174 then if h6 : i.val < 173 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨172, of_decide_eq_true rfl⟩).symm (satisfies172 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨173, of_decide_eq_true rfl⟩).symm (satisfies173 X) else if h6 : i.val < 175 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨174, of_decide_eq_true rfl⟩).symm (satisfies174 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨175, of_decide_eq_true rfl⟩).symm (satisfies175 X) else if h3 : i.val < 184 then if h4 : i.val < 180 then if h5 : i.val < 178 then if h6 : i.val < 177 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨176, of_decide_eq_true rfl⟩).symm (satisfies176 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨177, of_decide_eq_true rfl⟩).symm (satisfies177 X) else if h6 : i.val < 179 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨178, of_decide_eq_true rfl⟩).symm (satisfies178 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨179, of_decide_eq_true rfl⟩).symm (satisfies179 X) else if h5 : i.val < 182 then if h6 : i.val < 181 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨180, of_decide_eq_true rfl⟩).symm (satisfies180 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨181, of_decide_eq_true rfl⟩).symm (satisfies181 X) else if h6 : i.val < 183 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨182, of_decide_eq_true rfl⟩).symm (satisfies182 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨183, of_decide_eq_true rfl⟩).symm (satisfies183 X) else if h4 : i.val < 188 then if h5 : i.val < 186 then if h6 : i.val < 185 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨184, of_decide_eq_true rfl⟩).symm (satisfies184 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨185, of_decide_eq_true rfl⟩).symm (satisfies185 X) else if h6 : i.val < 187 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨186, of_decide_eq_true rfl⟩).symm (satisfies186 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨187, of_decide_eq_true rfl⟩).symm (satisfies187 X) else if h5 : i.val < 190 then if h6 : i.val < 189 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨188, of_decide_eq_true rfl⟩).symm (satisfies188 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨189, of_decide_eq_true rfl⟩).symm (satisfies189 X) else if h6 : i.val < 191 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨190, of_decide_eq_true rfl⟩).symm (satisfies190 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨191, of_decide_eq_true rfl⟩).symm (satisfies191 X) else if h1 : i.val < 224 then if h2 : i.val < 208 then if h3 : i.val < 200 then if h4 : i.val < 196 then if h5 : i.val < 194 then if h6 : i.val < 193 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨192, of_decide_eq_true rfl⟩).symm (satisfies192 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨193, of_decide_eq_true rfl⟩).symm (satisfies193 X) else if h6 : i.val < 195 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨194, of_decide_eq_true rfl⟩).symm (satisfies194 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨195, of_decide_eq_true rfl⟩).symm (satisfies195 X) else if h5 : i.val < 198 then if h6 : i.val < 197 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨196, of_decide_eq_true rfl⟩).symm (satisfies196 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨197, of_decide_eq_true rfl⟩).symm (satisfies197 X) else if h6 : i.val < 199 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨198, of_decide_eq_true rfl⟩).symm (satisfies198 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨199, of_decide_eq_true rfl⟩).symm (satisfies199 X) else if h4 : i.val < 204 then if h5 : i.val < 202 then if h6 : i.val < 201 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨200, of_decide_eq_true rfl⟩).symm (satisfies200 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨201, of_decide_eq_true rfl⟩).symm (satisfies201 X) else if h6 : i.val < 203 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨202, of_decide_eq_true rfl⟩).symm (satisfies202 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨203, of_decide_eq_true rfl⟩).symm (satisfies203 X) else if h5 : i.val < 206 then if h6 : i.val < 205 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨204, of_decide_eq_true rfl⟩).symm (satisfies204 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨205, of_decide_eq_true rfl⟩).symm (satisfies205 X) else if h6 : i.val < 207 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨206, of_decide_eq_true rfl⟩).symm (satisfies206 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨207, of_decide_eq_true rfl⟩).symm (satisfies207 X) else if h3 : i.val < 216 then if h4 : i.val < 212 then if h5 : i.val < 210 then if h6 : i.val < 209 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨208, of_decide_eq_true rfl⟩).symm (satisfies208 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨209, of_decide_eq_true rfl⟩).symm (satisfies209 X) else if h6 : i.val < 211 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨210, of_decide_eq_true rfl⟩).symm (satisfies210 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨211, of_decide_eq_true rfl⟩).symm (satisfies211 X) else if h5 : i.val < 214 then if h6 : i.val < 213 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨212, of_decide_eq_true rfl⟩).symm (satisfies212 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨213, of_decide_eq_true rfl⟩).symm (satisfies213 X) else if h6 : i.val < 215 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨214, of_decide_eq_true rfl⟩).symm (satisfies214 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨215, of_decide_eq_true rfl⟩).symm (satisfies215 X) else if h4 : i.val < 220 then if h5 : i.val < 218 then if h6 : i.val < 217 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨216, of_decide_eq_true rfl⟩).symm (satisfies216 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨217, of_decide_eq_true rfl⟩).symm (satisfies217 X) else if h6 : i.val < 219 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨218, of_decide_eq_true rfl⟩).symm (satisfies218 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨219, of_decide_eq_true rfl⟩).symm (satisfies219 X) else if h5 : i.val < 222 then if h6 : i.val < 221 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨220, of_decide_eq_true rfl⟩).symm (satisfies220 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨221, of_decide_eq_true rfl⟩).symm (satisfies221 X) else if h6 : i.val < 223 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨222, of_decide_eq_true rfl⟩).symm (satisfies222 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨223, of_decide_eq_true rfl⟩).symm (satisfies223 X) else if h2 : i.val < 240 then if h3 : i.val < 232 then if h4 : i.val < 228 then if h5 : i.val < 226 then if h6 : i.val < 225 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨224, of_decide_eq_true rfl⟩).symm (satisfies224 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨225, of_decide_eq_true rfl⟩).symm (satisfies225 X) else if h6 : i.val < 227 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨226, of_decide_eq_true rfl⟩).symm (satisfies226 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨227, of_decide_eq_true rfl⟩).symm (satisfies227 X) else if h5 : i.val < 230 then if h6 : i.val < 229 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨228, of_decide_eq_true rfl⟩).symm (satisfies228 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨229, of_decide_eq_true rfl⟩).symm (satisfies229 X) else if h6 : i.val < 231 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨230, of_decide_eq_true rfl⟩).symm (satisfies230 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨231, of_decide_eq_true rfl⟩).symm (satisfies231 X) else if h4 : i.val < 236 then if h5 : i.val < 234 then if h6 : i.val < 233 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨232, of_decide_eq_true rfl⟩).symm (satisfies232 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨233, of_decide_eq_true rfl⟩).symm (satisfies233 X) else if h6 : i.val < 235 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨234, of_decide_eq_true rfl⟩).symm (satisfies234 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨235, of_decide_eq_true rfl⟩).symm (satisfies235 X) else if h5 : i.val < 238 then if h6 : i.val < 237 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨236, of_decide_eq_true rfl⟩).symm (satisfies236 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨237, of_decide_eq_true rfl⟩).symm (satisfies237 X) else if h6 : i.val < 239 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨238, of_decide_eq_true rfl⟩).symm (satisfies238 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨239, of_decide_eq_true rfl⟩).symm (satisfies239 X) else if h3 : i.val < 248 then if h4 : i.val < 244 then if h5 : i.val < 242 then if h6 : i.val < 241 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨240, of_decide_eq_true rfl⟩).symm (satisfies240 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨241, of_decide_eq_true rfl⟩).symm (satisfies241 X) else if h6 : i.val < 243 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨242, of_decide_eq_true rfl⟩).symm (satisfies242 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨243, of_decide_eq_true rfl⟩).symm (satisfies243 X) else if h5 : i.val < 246 then if h6 : i.val < 245 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨244, of_decide_eq_true rfl⟩).symm (satisfies244 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨245, of_decide_eq_true rfl⟩).symm (satisfies245 X) else if h6 : i.val < 247 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨246, of_decide_eq_true rfl⟩).symm (satisfies246 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨247, of_decide_eq_true rfl⟩).symm (satisfies247 X) else if h4 : i.val < 252 then if h5 : i.val < 250 then if h6 : i.val < 249 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨248, of_decide_eq_true rfl⟩).symm (satisfies248 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨249, of_decide_eq_true rfl⟩).symm (satisfies249 X) else if h6 : i.val < 251 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨250, of_decide_eq_true rfl⟩).symm (satisfies250 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨251, of_decide_eq_true rfl⟩).symm (satisfies251 X) else if h5 : i.val < 254 then if h6 : i.val < 253 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨252, of_decide_eq_true rfl⟩).symm (satisfies252 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨253, of_decide_eq_true rfl⟩).symm (satisfies253 X) else if h6 : i.val < 255 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨254, of_decide_eq_true rfl⟩).symm (satisfies254 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨255, of_decide_eq_true rfl⟩).symm (satisfies255 X)
private theorem chunk2 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 256 ≤ i.val) (hhi : i.val < 346) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 301 then if h1 : i.val < 278 then if h2 : i.val < 267 then if h3 : i.val < 261 then if h4 : i.val < 258 then if h5 : i.val < 257 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) hlo) : i = ⟨256, of_decide_eq_true rfl⟩).symm (satisfies256 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨257, of_decide_eq_true rfl⟩).symm (satisfies257 X) else if h5 : i.val < 259 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨258, of_decide_eq_true rfl⟩).symm (satisfies258 X) else if h6 : i.val < 260 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨259, of_decide_eq_true rfl⟩).symm (satisfies259 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨260, of_decide_eq_true rfl⟩).symm (satisfies260 X) else if h4 : i.val < 264 then if h5 : i.val < 262 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨261, of_decide_eq_true rfl⟩).symm (satisfies261 X) else if h6 : i.val < 263 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨262, of_decide_eq_true rfl⟩).symm (satisfies262 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨263, of_decide_eq_true rfl⟩).symm (satisfies263 X) else if h5 : i.val < 265 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨264, of_decide_eq_true rfl⟩).symm (satisfies264 X) else if h6 : i.val < 266 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨265, of_decide_eq_true rfl⟩).symm (satisfies265 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨266, of_decide_eq_true rfl⟩).symm (satisfies266 X) else if h3 : i.val < 272 then if h4 : i.val < 269 then if h5 : i.val < 268 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨267, of_decide_eq_true rfl⟩).symm (satisfies267 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨268, of_decide_eq_true rfl⟩).symm (satisfies268 X) else if h5 : i.val < 270 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨269, of_decide_eq_true rfl⟩).symm (satisfies269 X) else if h6 : i.val < 271 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨270, of_decide_eq_true rfl⟩).symm (satisfies270 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨271, of_decide_eq_true rfl⟩).symm (satisfies271 X) else if h4 : i.val < 275 then if h5 : i.val < 273 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨272, of_decide_eq_true rfl⟩).symm (satisfies272 X) else if h6 : i.val < 274 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨273, of_decide_eq_true rfl⟩).symm (satisfies273 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨274, of_decide_eq_true rfl⟩).symm (satisfies274 X) else if h5 : i.val < 276 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨275, of_decide_eq_true rfl⟩).symm (satisfies275 X) else if h6 : i.val < 277 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨276, of_decide_eq_true rfl⟩).symm (satisfies276 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨277, of_decide_eq_true rfl⟩).symm (satisfies277 X) else if h2 : i.val < 289 then if h3 : i.val < 283 then if h4 : i.val < 280 then if h5 : i.val < 279 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨278, of_decide_eq_true rfl⟩).symm (satisfies278 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨279, of_decide_eq_true rfl⟩).symm (satisfies279 X) else if h5 : i.val < 281 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨280, of_decide_eq_true rfl⟩).symm (satisfies280 X) else if h6 : i.val < 282 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨281, of_decide_eq_true rfl⟩).symm (satisfies281 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨282, of_decide_eq_true rfl⟩).symm (satisfies282 X) else if h4 : i.val < 286 then if h5 : i.val < 284 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨283, of_decide_eq_true rfl⟩).symm (satisfies283 X) else if h6 : i.val < 285 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨284, of_decide_eq_true rfl⟩).symm (satisfies284 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨285, of_decide_eq_true rfl⟩).symm (satisfies285 X) else if h5 : i.val < 287 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨286, of_decide_eq_true rfl⟩).symm (satisfies286 X) else if h6 : i.val < 288 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨287, of_decide_eq_true rfl⟩).symm (satisfies287 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨288, of_decide_eq_true rfl⟩).symm (satisfies288 X) else if h3 : i.val < 295 then if h4 : i.val < 292 then if h5 : i.val < 290 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨289, of_decide_eq_true rfl⟩).symm (satisfies289 X) else if h6 : i.val < 291 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨290, of_decide_eq_true rfl⟩).symm (satisfies290 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨291, of_decide_eq_true rfl⟩).symm (satisfies291 X) else if h5 : i.val < 293 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨292, of_decide_eq_true rfl⟩).symm (satisfies292 X) else if h6 : i.val < 294 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨293, of_decide_eq_true rfl⟩).symm (satisfies293 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨294, of_decide_eq_true rfl⟩).symm (satisfies294 X) else if h4 : i.val < 298 then if h5 : i.val < 296 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨295, of_decide_eq_true rfl⟩).symm (satisfies295 X) else if h6 : i.val < 297 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨296, of_decide_eq_true rfl⟩).symm (satisfies296 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨297, of_decide_eq_true rfl⟩).symm (satisfies297 X) else if h5 : i.val < 299 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨298, of_decide_eq_true rfl⟩).symm (satisfies298 X) else if h6 : i.val < 300 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨299, of_decide_eq_true rfl⟩).symm (satisfies299 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨300, of_decide_eq_true rfl⟩).symm (satisfies300 X) else if h1 : i.val < 323 then if h2 : i.val < 312 then if h3 : i.val < 306 then if h4 : i.val < 303 then if h5 : i.val < 302 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h0)) : i = ⟨301, of_decide_eq_true rfl⟩).symm (satisfies301 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨302, of_decide_eq_true rfl⟩).symm (satisfies302 X) else if h5 : i.val < 304 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨303, of_decide_eq_true rfl⟩).symm (satisfies303 X) else if h6 : i.val < 305 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨304, of_decide_eq_true rfl⟩).symm (satisfies304 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨305, of_decide_eq_true rfl⟩).symm (satisfies305 X) else if h4 : i.val < 309 then if h5 : i.val < 307 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨306, of_decide_eq_true rfl⟩).symm (satisfies306 X) else if h6 : i.val < 308 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨307, of_decide_eq_true rfl⟩).symm (satisfies307 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨308, of_decide_eq_true rfl⟩).symm (satisfies308 X) else if h5 : i.val < 310 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨309, of_decide_eq_true rfl⟩).symm (satisfies309 X) else if h6 : i.val < 311 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨310, of_decide_eq_true rfl⟩).symm (satisfies310 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨311, of_decide_eq_true rfl⟩).symm (satisfies311 X) else if h3 : i.val < 317 then if h4 : i.val < 314 then if h5 : i.val < 313 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨312, of_decide_eq_true rfl⟩).symm (satisfies312 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨313, of_decide_eq_true rfl⟩).symm (satisfies313 X) else if h5 : i.val < 315 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨314, of_decide_eq_true rfl⟩).symm (satisfies314 X) else if h6 : i.val < 316 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨315, of_decide_eq_true rfl⟩).symm (satisfies315 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨316, of_decide_eq_true rfl⟩).symm (satisfies316 X) else if h4 : i.val < 320 then if h5 : i.val < 318 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨317, of_decide_eq_true rfl⟩).symm (satisfies317 X) else if h6 : i.val < 319 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨318, of_decide_eq_true rfl⟩).symm (satisfies318 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨319, of_decide_eq_true rfl⟩).symm (satisfies319 X) else if h5 : i.val < 321 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨320, of_decide_eq_true rfl⟩).symm (satisfies320 X) else if h6 : i.val < 322 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨321, of_decide_eq_true rfl⟩).symm (satisfies321 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨322, of_decide_eq_true rfl⟩).symm (satisfies322 X) else if h2 : i.val < 334 then if h3 : i.val < 328 then if h4 : i.val < 325 then if h5 : i.val < 324 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨323, of_decide_eq_true rfl⟩).symm (satisfies323 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨324, of_decide_eq_true rfl⟩).symm (satisfies324 X) else if h5 : i.val < 326 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨325, of_decide_eq_true rfl⟩).symm (satisfies325 X) else if h6 : i.val < 327 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨326, of_decide_eq_true rfl⟩).symm (satisfies326 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨327, of_decide_eq_true rfl⟩).symm (satisfies327 X) else if h4 : i.val < 331 then if h5 : i.val < 329 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨328, of_decide_eq_true rfl⟩).symm (satisfies328 X) else if h6 : i.val < 330 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨329, of_decide_eq_true rfl⟩).symm (satisfies329 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨330, of_decide_eq_true rfl⟩).symm (satisfies330 X) else if h5 : i.val < 332 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨331, of_decide_eq_true rfl⟩).symm (satisfies331 X) else if h6 : i.val < 333 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨332, of_decide_eq_true rfl⟩).symm (satisfies332 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨333, of_decide_eq_true rfl⟩).symm (satisfies333 X) else if h3 : i.val < 340 then if h4 : i.val < 337 then if h5 : i.val < 335 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨334, of_decide_eq_true rfl⟩).symm (satisfies334 X) else if h6 : i.val < 336 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨335, of_decide_eq_true rfl⟩).symm (satisfies335 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨336, of_decide_eq_true rfl⟩).symm (satisfies336 X) else if h5 : i.val < 338 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨337, of_decide_eq_true rfl⟩).symm (satisfies337 X) else if h6 : i.val < 339 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨338, of_decide_eq_true rfl⟩).symm (satisfies338 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨339, of_decide_eq_true rfl⟩).symm (satisfies339 X) else if h4 : i.val < 343 then if h5 : i.val < 341 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨340, of_decide_eq_true rfl⟩).symm (satisfies340 X) else if h6 : i.val < 342 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨341, of_decide_eq_true rfl⟩).symm (satisfies341 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨342, of_decide_eq_true rfl⟩).symm (satisfies342 X) else if h5 : i.val < 344 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨343, of_decide_eq_true rfl⟩).symm (satisfies343 X) else if h6 : i.val < 345 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨344, of_decide_eq_true rfl⟩).symm (satisfies344 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨345, of_decide_eq_true rfl⟩).symm (satisfies345 X)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Clause satisfaction for canonical clauses in `[0, 346)`. -/
theorem satisfies_shard (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 0 ≤ i.val) (hhi : i.val < 346) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 128 then chunk0 X i hlo h0 else if h1 : i.val < 256 then chunk1 X i (Nat.not_lt.mp h0) h1 else chunk2 X i (Nat.not_lt.mp h1) hhi
end TopologyByExample.Generated.StudyTheory.Shard00
