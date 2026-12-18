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
import TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.ForbiddenTriples.GamesCompact
import TopologyByExample.ForbiddenTriples.GamesFinite
import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
import TopologyByExample.ForbiddenTriples.LocalChains
import TopologyByExample.ForbiddenTriples.Orbits
import TopologyByExample.ForbiddenTriples.Separation
import TopologyByExample.ForbiddenTriples.SeparationExhaustion
import TopologyByExample.ForbiddenTriples.SeparationSequences
import TopologyByExample.ForbiddenTriples.SeparationTransitive
import TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.BanachCategory
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CdhLocalConnectedness
import TopologyByExample.Theorems.ChaberCountablyCompact
import TopologyByExample.Theorems.ChainFullNormality
import TopologyByExample.Theorems.ClopenComposition
import TopologyByExample.Theorems.ClopenHSpace
import TopologyByExample.Theorems.ClosedDiscreteContinuum
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableClopens
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CountablyCompactRegular
import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.CuratedPruningPass2
import TopologyByExample.Theorems.CuratedPruningPass3
import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.DieudonneRealcompact
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.EmbeddedArcs
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.FewerThanContinuum
import TopologyByExample.Theorems.FirstLocalOrder
import TopologyByExample.Theorems.FullNormalCountableParacompact
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.FullParacompact
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.GeneralTopologyDefinitions
import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HereditarilyConnectedDispersion
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomogeneousNoetherian
import TopologyByExample.Theorems.HyperconnectedDimension
import TopologyByExample.Theorems.HyperconnectedDispersion
import TopologyByExample.Theorems.HyperconnectedSobriety
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.InseparableActions
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.KOmegaSeparation
import TopologyByExample.Theorems.LindelofCharacterBound
import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
import TopologyByExample.Theorems.LocalArcBasics
import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.LocallyPseudometrizableBaire
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.NoetherianParacompact
import TopologyByExample.Theorems.OpenProblemTheorems
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.OrderScott
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishGroupDispersion
import TopologyByExample.Theorems.PolishHomogeneousDispersion
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesOrderDim
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SampleTrivialResolutions
import TopologyByExample.Theorems.SemimetrizableProperties
import TopologyByExample.Theorems.SeparatedActions
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SmallCardinalities
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SmallPropertySets
import TopologyByExample.Theorems.SmallTranslations
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.TightnessNetworkBounds
import TopologyByExample.Theorems.TriageBatch2Theorems
import TopologyByExample.Theorems.TriageBatch3Theorems
import TopologyByExample.Theorems.TriageBatch6Theorems
import TopologyByExample.Theorems.TriageBatch7Theorems
import TopologyByExample.Theorems.TripleCW
import TopologyByExample.Theorems.UltranormalAndRealcompact
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WellFilteredKC

/-!
# Shared study theory proof shard 03 (clauses 1038..1383)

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
namespace TopologyByExample.Generated.StudyTheory.Shard03
universe u
open Set Filter Topology Cardinal
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1038 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.RadialMore.Weak X :=
    TopologyByExample.RadialMore.weak_first
private theorem clause1038 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ (TopologyByExample.RadialMore.Weak X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule1038 X t h0)) Or.inl
private theorem satisfies1038 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1038 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1039 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.RadialMore.WellBased X :=
    TopologyByExample.RadialMore.first
private theorem clause1039 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ (TopologyByExample.RadialMore.WellBased X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr (@rule1039 X t h0)) Or.inl
private theorem satisfies1039 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1039 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1040 (X : Type u) [TopologicalSpace X] [T2Space X] [FirstCountableTopology X] [LindelofSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof
private theorem clause1040 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(FirstCountableTopology X) ∨ ¬(LindelofSpace X) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h2 ↦ Or.inr (@rule1040 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1040 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1040 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1041 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [LocallyConnectedSpace X] [T1Space X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_firstCountable_locallyConnected_t1_biconnected
private theorem clause1041 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(LocallyConnectedSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (Subsingleton X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h3 ↦ Or.inr (@rule1041 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1041 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1041 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1042 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov h2
private theorem clause1042 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ (TopologyByExample.HasNontrivialConvergentSequence X) ∨ (AlexandrovDiscrete X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasNontrivialConvergentSequence X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1042 X t h0 h1)))) Or.inl
private theorem satisfies1042 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨7, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1042 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1043 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_anticompact h2
private theorem clause1043 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ (TopologyByExample.HasNontrivialConvergentSequence X) ∨ (TopologyByExample.AnticompactSpace X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasNontrivialConvergentSequence X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1043 X t h0 h1)))) Or.inl
private theorem satisfies1043 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨14, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1043 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1044 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.PSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_pSpace_alexandrovDiscrete
private theorem clause1044 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(TopologyByExample.PSpace X) ∨ (AlexandrovDiscrete X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PSpace X)).elim (fun h1 ↦ Or.inr (@rule1044 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1044 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1044 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1045 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.PSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.firstCountable_pSpace_locallyCompactSpace
private theorem clause1045 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(TopologyByExample.PSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PSpace X)).elim (fun h1 ↦ Or.inr (@rule1045 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1045 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1045 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1046 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [RegularSpace X] (h3 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.ForbiddenTriples.weaklyLocallyCompact_of_kMenger _ h3
private theorem clause1046 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(RegularSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X) ∨ (WeaklyLocallyCompactSpace X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .sequence X)).elim (fun h2 ↦ Or.inr (@rule1046 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1046 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1046 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1047 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T0Space X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.firstCountable_t0_admitsGroup_metrizable
private theorem clause1047 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(T0Space X) ∨ ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h2 ↦ Or.inr (@rule1047 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1047 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1047 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1048 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_firstCountable
private theorem clause1048 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(T1Space X) ∨ (∀ x : X, IsGδ ({x} : Set X)) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule1048 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1048 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1048 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1049 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoherentSpace X] [FirstCountableTopology X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5145.kcSpace_of_t1_wellFiltered_coherent_firstCountable
private theorem clause1049 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.WellFilteredSpace X) ∨ ¬(TopologyByExample.CoherentSpace X) ∨ ¬(FirstCountableTopology X) ∨ (TopologyByExample.KCSpace X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WellFilteredSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CoherentSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h3 ↦ Or.inr (@rule1049 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1049 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1049 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1050 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T2Space X] [CountablyCompactSpace X] :
    RegularSpace X :=
    TopologyByExample.regularSpace_of_firstCountableTopology_of_countablyCompactSpace
private theorem clause1050 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(CountablyCompactSpace X) ∨ (RegularSpace X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (CountablyCompactSpace X)).elim (fun h2 ↦ Or.inr (@rule1050 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1050 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1050 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1051 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T2Space X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_firstCountable_slh_torsion
private theorem clause1051 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyLocallyHomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule1051 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1051 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1051 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1052 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TotallySeparatedSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_admitsTopologicalGroupStructure_firstCountable_totallySeparated_torsion
private theorem clause1052 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(TotallySeparatedSpace X) ∨ ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule1052 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1052 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1052 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1053 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    T2Space X :=
    TopologyByExample.t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace
private theorem clause1053 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(TopologyByExample.UniqueSequentialLimitsSpace X) ∨ (T2Space X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniqueSequentialLimitsSpace X)).elim (fun h1 ↦ Or.inr (@rule1053 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1053 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1053 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1054 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T419 _ _ hn inferInstance inferInstance)
private theorem clause1054 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(TopologyByExample.WeakHausdorffSpace X) ∨ (TopologyByExample.ClosedRetracts X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeakHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule1054 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1054 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1054 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1055 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.CompactTests.KThree X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T578 _ _ inferInstance hn inferInstance)
private theorem clause1055 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(TopologyByExample.WeakHausdorffSpace X) ∨ (TopologyByExample.CompactTests.KThree X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeakHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule1055 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1055 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1055 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1056 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.SemiHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T258 _ _ inferInstance hn inferInstance)
private theorem clause1056 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(TopologyByExample.WeakHausdorffSpace X) ∨ (TopologyByExample.SemiHausdorffSpace X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeakHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule1056 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1056 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1056 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1057 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.SoberSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T097 _ _ inferInstance hn inferInstance)
private theorem clause1057 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(TopologyByExample.WeakHausdorffSpace X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeakHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule1057 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1057 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1057 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1058 (X : Type u) [TopologicalSpace X] [T0Space X] [FirstCountableTopology X] [TopologyByExample.WellFilteredSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.OpenProblemTheorems.soberSpace_of_firstCountable_of_wellFiltered
private theorem clause1058 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(FirstCountableTopology X) ∨ ¬(TopologyByExample.WellFilteredSpace X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.WellFilteredSpace X)).elim (fun h2 ↦ Or.inr (@rule1058 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1058 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1058 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1059 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [ZeroDimensionalSpace X] [T1Space X] [Nonempty X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.admitsHSpace_of_firstCountable_zeroDimensional
private theorem clause1059 (X : Type u) [t : TopologicalSpace X] : ¬(FirstCountableTopology X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(T1Space X) ∨ (TopologyByExample.AdmitsHSpaceStructure X) ∨ ¬(Nonempty X) :=
  (Classical.em (FirstCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsHSpaceStructure X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h4 ↦ False.elim (h3 (@rule1059 X t h0 h1 h2 h4))) id)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1059 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨106, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause1059 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1060 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] [TopologyByExample.EmbeddableInRealLine X] :
    CompactSpace X :=
    TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact
private theorem clause1060 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FixedPointProperty X) ∨ ¬(TopologyByExample.EmbeddableInRealLine X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.FixedPointProperty X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h1 ↦ Or.inr (@rule1060 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1060 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨107, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1060 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1061 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    PreconnectedSpace X :=
    TopologyByExample.PolishSpaces.fixedPointProperty_preconnected
private theorem clause1061 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FixedPointProperty X) ∨ (PreconnectedSpace X) :=
  (Classical.em (TopologyByExample.FixedPointProperty X)).elim (fun h0 ↦ Or.inr (@rule1061 X t h0)) Or.inl
private theorem satisfies1061 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨107, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1061 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1062 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.HomeoGroups.fixedPointProperty_hfpp
private theorem clause1062 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FixedPointProperty X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty X) :=
  (Classical.em (TopologyByExample.FixedPointProperty X)).elim (fun h0 ↦ Or.inr (@rule1062 X t h0)) Or.inl
private theorem satisfies1062 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨107, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1062 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1063 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    T0Space X :=
    TopologyByExample.fixedPointProperty_t0Space
private theorem clause1063 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FixedPointProperty X) ∨ (T0Space X) :=
  (Classical.em (TopologyByExample.FixedPointProperty X)).elim (fun h0 ↦ Or.inr (@rule1063 X t h0)) Or.inl
private theorem satisfies1063 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨107, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1063 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1064 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T860 _ _ inferInstance h2 hn)
private theorem clause1064 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FixedPointProperty X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.PseudocompactSpace X) :=
  (Classical.em (TopologyByExample.FixedPointProperty X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule1064 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1064 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨107, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1064 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1065 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.StronglyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T600 _ _ inferInstance h2 hn)
private theorem clause1065 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FixedPointProperty X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (TopologyByExample.FixedPointProperty X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule1065 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1065 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨107, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1065 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1066 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T445 _ _ inferInstance hn h2)
private theorem clause1066 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FixedPointProperty X) ∨ ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (TopologyByExample.FixedPointProperty X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h1 ↦ Or.inr (@rule1066 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1066 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨107, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1066 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1067 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T685 _ _ hn inferInstance h2)
private theorem clause1067 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FixedPointProperty X) ∨ ¬(TopologyByExample.LocalModels.Manifold false X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.FixedPointProperty X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold false X)).elim (fun h1 ↦ Or.inr (@rule1067 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1067 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨107, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1067 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1068 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T003 _ _ hn inferInstance h2)
private theorem clause1068 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FixedPointProperty X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.FixedPointProperty X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule1068 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1068 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨107, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1068 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1069 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T843 _ _ inferInstance hn h2)
private theorem clause1069 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FixedPointProperty X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (TopologyByExample.PseudocompactSpace X) :=
  (Classical.em (TopologyByExample.FixedPointProperty X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule1069 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1069 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨107, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1069 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1070 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
private theorem clause1070 (X : Type u) [t : TopologicalSpace X] : ¬(FrechetUrysohnSpace X) ∨ (TopologyByExample.RadialSpace X) :=
  (Classical.em (FrechetUrysohnSpace X)).elim (fun h0 ↦ Or.inr (@rule1070 X t h0)) Or.inl
private theorem satisfies1070 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨108, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1070 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1071 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance
private theorem clause1071 (X : Type u) [t : TopologicalSpace X] : ¬(FrechetUrysohnSpace X) ∨ (SequentialSpace X) :=
  (Classical.em (FrechetUrysohnSpace X)).elim (fun h0 ↦ Or.inr (@rule1071 X t h0)) Or.inl
private theorem satisfies1071 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨108, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1071 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1072 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] [TopologyByExample.KCSquare X] :
    TopologyByExample.CompactTests.KThree X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T368 _ _ inferInstance hn inferInstance)
private theorem clause1072 (X : Type u) [t : TopologicalSpace X] : ¬(FrechetUrysohnSpace X) ∨ ¬(TopologyByExample.KCSquare X) ∨ (TopologyByExample.CompactTests.KThree X) :=
  (Classical.em (FrechetUrysohnSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSquare X)).elim (fun h1 ↦ Or.inr (@rule1072 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1072 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨108, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1072 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1073 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] [TopologyByExample.Develop.Symmetrizable X] [T2Space X] :
    TopologyByExample.Develop.Semi X :=
    TopologyByExample.SatD.frechet_t2_symmetrizable_semi
private theorem clause1073 (X : Type u) [t : TopologicalSpace X] : ¬(FrechetUrysohnSpace X) ∨ ¬(TopologyByExample.Develop.Symmetrizable X) ∨ ¬(T2Space X) ∨ (TopologyByExample.Develop.Semi X) :=
  (Classical.em (FrechetUrysohnSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Symmetrizable X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr (@rule1073 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1073 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨108, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1073 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1074 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_fullyNormalSpace h1
private theorem clause1074 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FullyT4Space X ∧ T1Space X) ∨ (TopologyByExample.FullyT4Space X) :=
  (Classical.em (TopologyByExample.FullyT4Space X ∧ T1Space X)).elim (fun h0 ↦ Or.inr (@rule1074 X t h0)) Or.inl
private theorem satisfies1074 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨109, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1074 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1075 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    T1Space X :=
    TopologyByExample.t1Space_of_fullyNormalSpace h1
private theorem clause1075 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FullyT4Space X ∧ T1Space X) ∨ (T1Space X) :=
  (Classical.em (TopologyByExample.FullyT4Space X ∧ T1Space X)).elim (fun h0 ↦ Or.inr (@rule1075 X t h0)) Or.inl
private theorem satisfies1075 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨109, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1075 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1076 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T732 _ _ h1 hn inferInstance)
private theorem clause1076 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FullyT4Space X ∧ T1Space X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (TopologyByExample.FullyT4Space X ∧ T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1076 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1076 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨109, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1076 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1077 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.FullyT4Space.countablyParacompactSpace
private theorem clause1077 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FullyT4Space X) ∨ (TopologyByExample.CountablyParacompactSpace X) :=
  (Classical.em (TopologyByExample.FullyT4Space X)).elim (fun h0 ↦ Or.inr (@rule1077 X t h0)) Or.inl
private theorem satisfies1077 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨110, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1077 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1078 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    NormalSpace X :=
    inferInstance
private theorem clause1078 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FullyT4Space X) ∨ (NormalSpace X) :=
  (Classical.em (TopologyByExample.FullyT4Space X)).elim (fun h0 ↦ Or.inr (@rule1078 X t h0)) Or.inl
private theorem satisfies1078 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨110, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1078 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1079 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    ParacompactSpace X :=
    TopologyByExample.FullyT4Space.paracompactSpace
private theorem clause1079 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FullyT4Space X) ∨ (ParacompactSpace X) :=
  (Classical.em (TopologyByExample.FullyT4Space X)).elim (fun h0 ↦ Or.inr (@rule1079 X t h0)) Or.inl
private theorem satisfies1079 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨110, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1079 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1080 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    TopologyByExample.strongCollectionwise_of_fullyT4
private theorem clause1080 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FullyT4Space X) ∨ (TopologyByExample.StronglyCollectionwiseNormalSpace X) :=
  (Classical.em (TopologyByExample.FullyT4Space X)).elim (fun h0 ↦ Or.inr (@rule1080 X t h0)) Or.inl
private theorem satisfies1080 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨110, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1080 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1081 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] [R0Space X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.SatC.dieudonneComplete_of_fullyT4_r0
private theorem clause1081 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FullyT4Space X) ∨ ¬(R0Space X) ∨ (TopologyByExample.DieudonneCompleteSpace X) :=
  (Classical.em (TopologyByExample.FullyT4Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (R0Space X)).elim (fun h1 ↦ Or.inr (@rule1081 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1081 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨110, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1081 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1082 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T152 _ _ inferInstance inferInstance hn)
private theorem clause1082 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FullyT4Space X) ∨ ¬(TopologyByExample.StronglyConnectedSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.FullyT4Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1082 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1082 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨110, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1082 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1083 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] [T1Space X] :
    TopologyByExample.FullyT4Space X ∧ T1Space X :=
    TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space
private theorem clause1083 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FullyT4Space X) ∨ ¬(T1Space X) ∨ (TopologyByExample.FullyT4Space X ∧ T1Space X) :=
  (Classical.em (TopologyByExample.FullyT4Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule1083 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1083 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨110, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1083 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1084 (X : Type u) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TotallySeparatedSpace X :=
    TopologyByExample.totallySeparatedSpace_of_mk_lt_continuum h2
private theorem clause1084 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FunctionallyHausdorffSpace X) ∨ ¬(Cardinal.mk X < Cardinal.continuum) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (TopologyByExample.FunctionallyHausdorffSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Cardinal.mk X < Cardinal.continuum)).elim (fun h1 ↦ Or.inr (@rule1084 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1084 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨111, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1084 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1085 (X : Type u) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] [TopologyByExample.FSpace X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f1_1 _ _ inferInstance inferInstance hn)
private theorem clause1085 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FunctionallyHausdorffSpace X) ∨ ¬(TopologyByExample.FSpace X) ∨ (TopologyByExample.SequentiallyDiscreteSpace X) :=
  (Classical.em (TopologyByExample.FunctionallyHausdorffSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FSpace X)).elim (fun h1 ↦ Or.inr (@rule1085 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1085 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨111, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1085 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1086 (X : Type u) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
private theorem clause1086 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.FunctionallyHausdorffSpace X) ∨ (T25Space X) :=
  (Classical.em (TopologyByExample.FunctionallyHausdorffSpace X)).elim (fun h0 ↦ Or.inr (@rule1086 X t h0)) Or.inl
private theorem satisfies1086 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨111, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1086 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1087 (X : Type u) [TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_gdeltaDiagonal h1
private theorem clause1087 (X : Type u) [t : TopologicalSpace X] : ¬(IsGδ (Set.diagonal X)) ∨ (∀ x : X, IsGδ ({x} : Set X)) :=
  (Classical.em (IsGδ (Set.diagonal X))).elim (fun h0 ↦ Or.inr (@rule1087 X t h0)) Or.inl
private theorem satisfies1087 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨112, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1087 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1088 (X : Type u) [TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) [CompactlyGeneratedSpace X] :
    SequentialSpace X :=
    TopologyByExample.SatG.sequentialSpace_of_compactlyGenerated_gdelta_diagonal h1
private theorem clause1088 (X : Type u) [t : TopologicalSpace X] : ¬(IsGδ (Set.diagonal X)) ∨ ¬(CompactlyGeneratedSpace X) ∨ (SequentialSpace X) :=
  (Classical.em (IsGδ (Set.diagonal X))).elim (fun h0 ↦ Or.inr ((Classical.em (CompactlyGeneratedSpace X)).elim (fun h1 ↦ Or.inr (@rule1088 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1088 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨112, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1088 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1089 (X : Type u) [TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) [T2Space X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.SatG.stronglyKC_of_gdelta_diagonal h1
private theorem clause1089 (X : Type u) [t : TopologicalSpace X] : ¬(IsGδ (Set.diagonal X)) ∨ ¬(T2Space X) ∨ (TopologyByExample.StronglyKCSpace X) :=
  (Classical.em (IsGδ (Set.diagonal X))).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule1089 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1089 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨112, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1089 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1090 (X : Type u) [TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.KCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T279 _ _ h1 hn inferInstance)
private theorem clause1090 (X : Type u) [t : TopologicalSpace X] : ¬(IsGδ (Set.diagonal X)) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.KCSpace X) :=
  (Classical.em (IsGδ (Set.diagonal X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1090 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1090 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨112, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1090 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1091 (X : Type u) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) :
    T1Space X :=
    TopologyByExample.t1Space_of_gdeltaPoints h1
private theorem clause1091 (X : Type u) [t : TopologicalSpace X] : ¬(∀ x : X, IsGδ ({x} : Set X)) ∨ (T1Space X) :=
  (Classical.em (∀ x : X, IsGδ ({x} : Set X))).elim (fun h0 ↦ Or.inr (@rule1091 X t h0)) Or.inl
private theorem satisfies1091 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨113, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1091 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1092 (X : Type u) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T686 _ _ h1 h2 hn)
private theorem clause1092 (X : Type u) [t : TopologicalSpace X] : ¬(∀ x : X, IsGδ ({x} : Set X)) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .history X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (∀ x : X, IsGδ ({x} : Set X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .history X)).elim (fun h1 ↦ Or.inr (@rule1092 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1092 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨113, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1092 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1093 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    TopologyByExample.GDeltaSpace.countablyMetacompact
private theorem clause1093 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.GDeltaSpace X) ∨ (TopologyByExample.CountablyMetacompactSpace X) :=
  (Classical.em (TopologyByExample.GDeltaSpace X)).elim (fun h0 ↦ Or.inr (@rule1093 X t h0)) Or.inl
private theorem satisfies1093 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨114, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1093 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1094 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] :
    R0Space X :=
    TopologyByExample.GDeltaSpace.r0
private theorem clause1094 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.GDeltaSpace X) ∨ (R0Space X) :=
  (Classical.em (TopologyByExample.GDeltaSpace X)).elim (fun h0 ↦ Or.inr (@rule1094 X t h0)) Or.inl
private theorem satisfies1094 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨114, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1094 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1095 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CountableSpread X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T122 _ _ hn inferInstance h2)
private theorem clause1095 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.GDeltaSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (TopologyByExample.CountableSpread X) :=
  (Classical.em (TopologyByExample.GDeltaSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h1 ↦ Or.inr (@rule1095 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1095 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨114, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1095 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1096 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.MetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T283 _ _ inferInstance h2 hn)
private theorem clause1096 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.GDeltaSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (TopologyByExample.MetacompactSpace X) :=
  (Classical.em (TopologyByExample.GDeltaSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h1 ↦ Or.inr (@rule1096 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1096 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨114, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1096 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1097 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) :
    TopologyByExample.MetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T770 _ _ inferInstance h2 hn)
private theorem clause1097 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.GDeltaSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .compact .one .sequence X) ∨ (TopologyByExample.MetacompactSpace X) :=
  (Classical.em (TopologyByExample.GDeltaSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .compact .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule1097 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1097 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨114, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1097 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1098 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] [LindelofSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.GDeltaSpace.hereditarilyLindelof
private theorem clause1098 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.GDeltaSpace X) ∨ ¬(LindelofSpace X) ∨ (HereditarilyLindelofSpace X) :=
  (Classical.em (TopologyByExample.GDeltaSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule1098 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1098 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨114, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1098 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1099 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.GDeltaSpace.partition
private theorem clause1099 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.GDeltaSpace X) ∨ ¬(TopologyByExample.PSpace X) ∨ (TopologyByExample.PartitionTopologySpace X) :=
  (Classical.em (TopologyByExample.GDeltaSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PSpace X)).elim (fun h1 ↦ Or.inr (@rule1099 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1099 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨114, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1099 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1100 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.GDeltaSpace.points
private theorem clause1100 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.GDeltaSpace X) ∨ ¬(T1Space X) ∨ (∀ x : X, IsGδ ({x} : Set X)) :=
  (Classical.em (TopologyByExample.GDeltaSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule1100 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1100 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨114, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1100 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1101 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] [TopologyByExample.UltraparacompactSpace X] :
    CompletelyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T574 _ _ hn inferInstance inferInstance)
private theorem clause1101 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.GDeltaSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (CompletelyNormalSpace X) :=
  (Classical.em (TopologyByExample.GDeltaSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1101 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1101 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨114, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1101 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1102 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    TopologyByExample.SatV2.monotonicallyNormal_of_generalizedOrdered
private theorem clause1102 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.GeneralizedOrderedSpace X) ∨ (TopologyByExample.MonotonicallyNormalSpace X) :=
  (Classical.em (TopologyByExample.GeneralizedOrderedSpace X)).elim (fun h0 ↦ Or.inr (@rule1102 X t h0)) Or.inl
private theorem satisfies1102 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨115, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1102 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1103 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    T2Space X :=
    TopologyByExample.t2_of_go
private theorem clause1103 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.GeneralizedOrderedSpace X) ∨ (T2Space X) :=
  (Classical.em (TopologyByExample.GeneralizedOrderedSpace X)).elim (fun h0 ↦ Or.inr (@rule1103 X t h0)) Or.inl
private theorem satisfies1103 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨115, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1103 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1104 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    ParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T126 _ _ inferInstance h2 hn)
private theorem clause1104 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.GeneralizedOrderedSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (ParacompactSpace X) :=
  (Classical.em (TopologyByExample.GeneralizedOrderedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h1 ↦ Or.inr (@rule1104 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1104 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨115, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1104 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1105 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [T2Space X] [BaireSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [TopologyByExample.HasCountableDispersionSet X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.PolishSpaces.group_baire_nowhereLocallyCompact_cds_punctiform
private theorem clause1105 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(T2Space X) ∨ ¬(BaireSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ ¬(TopologyByExample.HasCountableDispersionSet X) ∨ (TopologyByExample.PunctiformSpace X) :=
  (Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HasCountableDispersionSet X)).elim (fun h4 ↦ Or.inr (@rule1105 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1105 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨4, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause1105 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1106 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    TopologyByExample.StronglyChoquetSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T720 _ _ inferInstance inferInstance hn)
private theorem clause1106 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasCofiniteTopology X) ∨ ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∨ (TopologyByExample.StronglyChoquetSpace X) :=
  (Classical.em (TopologyByExample.HasCofiniteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)).elim (fun h1 ↦ Or.inr (@rule1106 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1106 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨118, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1106 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1107 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.HasCofiniteTopology.homogeneous
private theorem clause1107 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasCofiniteTopology X) ∨ (TopologyByExample.HomogeneousSpace X) :=
  (Classical.em (TopologyByExample.HasCofiniteTopology X)).elim (fun h0 ↦ Or.inr (@rule1107 X t h0)) Or.inl
private theorem satisfies1107 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨118, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1107 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1108 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.HasCofiniteTopology.noetherian
private theorem clause1108 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasCofiniteTopology X) ∨ (TopologicalSpace.NoetherianSpace X) :=
  (Classical.em (TopologyByExample.HasCofiniteTopology X)).elim (fun h0 ↦ Or.inr (@rule1108 X t h0)) Or.inl
private theorem satisfies1108 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨118, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1108 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1109 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    T1Space X :=
    TopologyByExample.HasCofiniteTopology.t1
private theorem clause1109 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasCofiniteTopology X) ∨ (T1Space X) :=
  (Classical.em (TopologyByExample.HasCofiniteTopology X)).elim (fun h0 ↦ Or.inr (@rule1109 X t h0)) Or.inl
private theorem satisfies1109 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨118, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1109 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1110 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.HasCofiniteTopology.toronto
private theorem clause1110 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasCofiniteTopology X) ∨ (TopologyByExample.TorontoSpace X) :=
  (Classical.em (TopologyByExample.HasCofiniteTopology X)).elim (fun h0 ↦ Or.inr (@rule1110 X t h0)) Or.inl
private theorem satisfies1110 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨118, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1110 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1111 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.WSpace.cofinite
private theorem clause1111 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasCofiniteTopology X) ∨ (TopologyByExample.WSpace X) :=
  (Classical.em (TopologyByExample.HasCofiniteTopology X)).elim (fun h0 ↦ Or.inr (@rule1111 X t h0)) Or.inl
private theorem satisfies1111 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨118, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1111 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1112 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] (h2 : ¬(Countable X)) :
    TopologyByExample.StronglyChoquetSpace X :=
    @TopologyByExample.StronglyChoquetSpace.cofinite X _ ⟨h2⟩ inferInstance
private theorem clause1112 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasCofiniteTopology X) ∨ (Countable X) ∨ (TopologyByExample.StronglyChoquetSpace X) :=
  (Classical.em (TopologyByExample.HasCofiniteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (Countable X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1112 X t h0 h1)))) Or.inl
private theorem satisfies1112 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨118, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1112 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1113 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] (h2 : ¬(Finite X)) :
    PreirreducibleSpace X :=
    TopologyByExample.HasCofiniteTopology.hyperconnected h2
private theorem clause1113 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasCofiniteTopology X) ∨ (Finite X) ∨ (PreirreducibleSpace X) :=
  (Classical.em (TopologyByExample.HasCofiniteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (Finite X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1113 X t h0 h1)))) Or.inl
private theorem satisfies1113 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨118, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1113 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1114 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] (h2 : ¬(TopologyByExample.StronglyChoquetSpace X)) :
    ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T721 _ _ inferInstance hn h2)
private theorem clause1114 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasCofiniteTopology X) ∨ (TopologyByExample.StronglyChoquetSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :=
  (Classical.em (TopologyByExample.HasCofiniteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyChoquetSpace X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1114 X t h0 h1)))) Or.inl
private theorem satisfies1114 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨118, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true), (⟨195, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1114 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1115 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.CSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T314 _ _ hn inferInstance inferInstance)
private theorem clause1115 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasCofiniteTopology X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.CSpace X) :=
  (Classical.em (TopologyByExample.HasCofiniteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1115 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1115 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨118, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1115 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1116 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T818 _ _ hn inferInstance inferInstance)
private theorem clause1116 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasCofiniteTopology X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.Develop.Developable X) :=
  (Classical.em (TopologyByExample.HasCofiniteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1116 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1116 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨118, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1116 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1117 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] :
    3 ≤ Cardinal.mk X :=
    TopologyByExample.SmallCardinalities.three_of_hasCutPoint
private theorem clause1117 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasCutPoint X) ∨ (3 ≤ Cardinal.mk X) :=
  (Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h0 ↦ Or.inr (@rule1117 X t h0)) Or.inl
private theorem satisfies1117 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨120, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1117 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1118 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] :
    PreconnectedSpace X :=
    inferInstance
private theorem clause1118 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasCutPoint X) ∨ (PreconnectedSpace X) :=
  (Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h0 ↦ Or.inr (@rule1118 X t h0)) Or.inl
private theorem satisfies1118 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨120, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1118 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1119 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] (h2 : LocallyContractibleSpace (X)) :
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T386 _ _ inferInstance h2 hn)
private theorem clause1119 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasCutPoint X) ∨ ¬(LocallyContractibleSpace (X)) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyContractibleSpace (X))).elim (fun h1 ↦ Or.inr (@rule1119 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1119 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨120, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1119 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1120 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] (h2 : PerfectlyNormalSpace X ∧ T1Space X) :
    ¬(TopologyByExample.FSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T092 _ _ hn inferInstance h2)
private theorem clause1120 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasCutPoint X) ∨ ¬(PerfectlyNormalSpace X ∧ T1Space X) ∨ ¬(TopologyByExample.FSpace X) :=
  (Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (PerfectlyNormalSpace X ∧ T1Space X)).elim (fun h1 ↦ Or.inr (@rule1120 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1120 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨120, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1120 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1121 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] [TopologicalSpace.PseudoMetrizableSpace X] :
    ¬(TopologyByExample.FSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T223 _ _ hn inferInstance inferInstance)
private theorem clause1121 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasCutPoint X) ∨ ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ ¬(TopologyByExample.FSpace X) :=
  (Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1121 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1121 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨120, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1121 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1122 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.HasCountableDispersionSet X :=
    TopologyByExample.PolishSpaces.hasDispersionPoint_hasCountableDispersionSet
private theorem clause1122 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr (@rule1122 X t h0)) Or.inl
private theorem satisfies1122 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1122 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1123 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.hasDispersionPoint_wellFilteredSpace
private theorem clause1123 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ (TopologyByExample.WellFilteredSpace X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr (@rule1123 X t h0)) Or.inl
private theorem satisfies1123 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1123 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1124 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.Alpha.Space .two X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T066 _ _ hn inferInstance h2)
private theorem clause1124 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.Alpha.Space .two X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1124 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1124 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1124 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1125 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T107 _ _ hn inferInstance h2)
private theorem clause1125 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1125 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1125 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1125 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1126 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CompactOpenHomeoGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T086 _ _ hn inferInstance h2)
private theorem clause1126 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1126 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1126 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1126 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1127 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CountableSpread X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T586 _ _ hn inferInstance h2)
private theorem clause1127 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.CountableSpread X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1127 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1127 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1127 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1128 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    CountablyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T173 _ _ hn inferInstance h2)
private theorem clause1128 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (CountablyCompactSpace X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1128 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1128 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1128 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1129 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.DimAtMostOneSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T114 _ _ hn inferInstance h2)
private theorem clause1129 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.DimAtMostOneSpace X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1129 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1129 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1129 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1130 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.EmbeddedArcs.Connected X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T821 _ _ hn inferInstance h2)
private theorem clause1130 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.EmbeddedArcs.Connected X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1130 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1130 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1130 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1131 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.FixedPointProperty X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T280 _ _ hn inferInstance h2)
private theorem clause1131 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.FixedPointProperty X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1131 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1131 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1131 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1132 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T745 _ _ inferInstance h2 hn)
private theorem clause1132 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.LocalHomotopy.LCOne (X)) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1132 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1132 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1132 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1133 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T736 _ _ inferInstance h2 hn)
private theorem clause1133 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.LocalHomotopy.LocalSimple (X)) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1133 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1133 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1133 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1134 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ¬(TopologyByExample.ContainsBetaNat X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T070 _ _ hn inferInstance h2)
private theorem clause1134 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.ContainsBetaNat X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1134 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1134 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1134 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1135 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T807 _ _ inferInstance h2 hn)
private theorem clause1135 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (¬ IsMeagre (Set.univ : Set X)) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1135 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1135 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1135 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1136 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : LocallyContractibleSpace (X)) :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T248 _ _ inferInstance h2 hn)
private theorem clause1136 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(LocallyContractibleSpace (X)) ∨ (¬ IsMeagre (Set.univ : Set X)) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyContractibleSpace (X))).elim (fun h1 ↦ Or.inr (@rule1136 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1136 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1136 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1137 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T744 _ _ inferInstance hn inferInstance)
private theorem clause1137 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∨ (TopologyByExample.LocalHomotopy.LCOne (X)) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyTwoHomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule1137 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1137 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1137 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1138 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T735 _ _ inferInstance hn inferInstance)
private theorem clause1138 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∨ (TopologyByExample.LocalHomotopy.LocalSimple (X)) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyTwoHomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule1138 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1138 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1138 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1139 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] [TopologyByExample.HomogeneousSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.HasFocalPoint.indiscrete_of_homogeneous
private theorem clause1139 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasFocalPoint X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (IndiscreteTopology X) :=
  (Classical.em (TopologyByExample.HasFocalPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule1139 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1139 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨122, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1139 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1140 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    CompactSpace X :=
    TopologyByExample.HasFocalPoint.compact
private theorem clause1140 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasFocalPoint X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.HasFocalPoint X)).elim (fun h0 ↦ Or.inr (@rule1140 X t h0)) Or.inl
private theorem satisfies1140 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨122, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1140 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1141 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    ContractibleSpace X :=
    TopologyByExample.HasFocalPoint.contractible
private theorem clause1141 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasFocalPoint X) ∨ (ContractibleSpace X) :=
  (Classical.em (TopologyByExample.HasFocalPoint X)).elim (fun h0 ↦ Or.inr (@rule1141 X t h0)) Or.inl
private theorem satisfies1141 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨122, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1141 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1142 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.HasFocalPoint.ultraconnected
private theorem clause1142 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasFocalPoint X) ∨ (TopologyByExample.UltraconnectedSpace X) :=
  (Classical.em (TopologyByExample.HasFocalPoint X)).elim (fun h0 ↦ Or.inr (@rule1142 X t h0)) Or.inl
private theorem satisfies1142 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨122, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1142 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1143 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    LocallyContractibleSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T777 _ _ inferInstance h2 hn)
private theorem clause1143 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasFocalPoint X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (LocallyContractibleSpace (X)) :=
  (Classical.em (TopologyByExample.HasFocalPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1143 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1143 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨122, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1143 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1144 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T811 _ _ inferInstance h2 hn)
private theorem clause1144 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasFocalPoint X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.LocalHomotopy.LocalSimple (X)) :=
  (Classical.em (TopologyByExample.HasFocalPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1144 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1144 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨122, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1144 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1145 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] [TopologyByExample.ProximalSpace X] :
    LocallyContractibleSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T139 _ _ inferInstance hn inferInstance)
private theorem clause1145 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasFocalPoint X) ∨ ¬(TopologyByExample.ProximalSpace X) ∨ (LocallyContractibleSpace (X)) :=
  (Classical.em (TopologyByExample.HasFocalPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ProximalSpace X)).elim (fun h1 ↦ Or.inr (@rule1145 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1145 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨122, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1145 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1146 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [TopologyByExample.HomogeneousSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.HasGenericPoint.indiscrete_of_homogeneous
private theorem clause1146 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasGenericPoint X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (IndiscreteTopology X) :=
  (Classical.em (TopologyByExample.HasGenericPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule1146 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1146 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨123, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1146 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1147 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    ContractibleSpace X :=
    TopologyByExample.HasGenericPoint.contractible
private theorem clause1147 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasGenericPoint X) ∨ (ContractibleSpace X) :=
  (Classical.em (TopologyByExample.HasGenericPoint X)).elim (fun h0 ↦ Or.inr (@rule1147 X t h0)) Or.inl
private theorem satisfies1147 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨123, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1147 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1148 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    PreirreducibleSpace X :=
    TopologyByExample.HasGenericPoint.hyperconnected
private theorem clause1148 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasGenericPoint X) ∨ (PreirreducibleSpace X) :=
  (Classical.em (TopologyByExample.HasGenericPoint X)).elim (fun h0 ↦ Or.inr (@rule1148 X t h0)) Or.inl
private theorem satisfies1148 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨123, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1148 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1149 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.HasGenericPoint.locally_path_connected
private theorem clause1149 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasGenericPoint X) ∨ (LocallyPathConnectedSpace X) :=
  (Classical.em (TopologyByExample.HasGenericPoint X)).elim (fun h0 ↦ Or.inr (@rule1149 X t h0)) Or.inl
private theorem satisfies1149 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨123, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1149 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1150 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.HasGenericPoint.separable
private theorem clause1150 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasGenericPoint X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (TopologyByExample.HasGenericPoint X)).elim (fun h0 ↦ Or.inr (@rule1150 X t h0)) Or.inl
private theorem satisfies1150 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨123, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1150 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1151 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.generic
private theorem clause1151 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasGenericPoint X) ∨ (TopologyByExample.StronglyChoquetSpace X) :=
  (Classical.em (TopologyByExample.HasGenericPoint X)).elim (fun h0 ↦ Or.inr (@rule1151 X t h0)) Or.inl
private theorem satisfies1151 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨123, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1151 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1152 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] (h2 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T342 _ _ inferInstance hn h2)
private theorem clause1152 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasGenericPoint X) ∨ ¬(∀ s : Set X, s.Countable → IsCompact (closure s)) ∨ (TopologyByExample.CoverGames.CountableSubcover .compact X) :=
  (Classical.em (TopologyByExample.HasGenericPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ s : Set X, s.Countable → IsCompact (closure s))).elim (fun h1 ↦ Or.inr (@rule1152 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1152 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨123, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1152 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1153 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] (h2 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T646 _ _ inferInstance h2 hn)
private theorem clause1153 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasGenericPoint X) ∨ ¬(∀ s : Set X, s.Countable → IsCompact (closure s)) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (TopologyByExample.HasGenericPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ s : Set X, s.Countable → IsCompact (closure s))).elim (fun h1 ↦ Or.inr (@rule1153 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1153 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨123, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1153 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1154 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T857 _ _ inferInstance hn inferInstance)
private theorem clause1154 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasGenericPoint X) ∨ ¬(TopologyByExample.OpenOrbitsSpace X) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (TopologyByExample.HasGenericPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h1 ↦ Or.inr (@rule1154 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1154 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨123, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1154 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1155 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [R0Space X] :
    IndiscreteTopology X :=
    TopologyByExample.HasGenericPoint.indiscrete
private theorem clause1155 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasGenericPoint X) ∨ ¬(R0Space X) ∨ (IndiscreteTopology X) :=
  (Classical.em (TopologyByExample.HasGenericPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (R0Space X)).elim (fun h1 ↦ Or.inr (@rule1155 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1155 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨123, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1155 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1156 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T178 _ _ inferInstance hn inferInstance)
private theorem clause1156 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasGenericPoint X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteBase X) ∨ (TopologyByExample.CoverGames.CountableSubcover .compact X) :=
  (Classical.em (TopologyByExample.HasGenericPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteBase X)).elim (fun h1 ↦ Or.inr (@rule1156 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1156 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨123, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1156 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1157 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T502 _ _ inferInstance hn inferInstance)
private theorem clause1157 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasGenericPoint X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.UltraconnectedSpace X) :=
  (Classical.em (TopologyByExample.HasGenericPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1157 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1157 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨123, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1157 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1158 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasIsolatedPoint X] :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
    TopologyByExample.PolishSpaces.hasIsolatedPoint_not_nowhereLocallyCompact
private theorem clause1158 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasIsolatedPoint X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h0 ↦ Or.inr (@rule1158 X t h0)) Or.inl
private theorem satisfies1158 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨124, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause1158 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1159 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasIsolatedPoint X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T547 _ _ inferInstance hn inferInstance)
private theorem clause1159 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasIsolatedPoint X) ∨ ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .history X) :=
  (Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule1159 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1159 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨124, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1159 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1160 (X : Type u) [TopologicalSpace X] [T2Space X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    TopologyByExample.locallyArcConnectedSpace_of_t2_locallyPathConnected
private theorem clause1160 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(LocallyPathConnectedSpace X) ∨ (TopologyByExample.LocallyArcConnectedSpace X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyPathConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1160 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1160 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1160 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1161 (X : Type u) [TopologicalSpace X] [T2Space X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnectedSpace_of_t2_pathPreconnected
private theorem clause1161 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(TopologyByExample.PathPreconnectedSpace X) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1161 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1161 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1161 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1162 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    TopologyByExample.CoverGames.Wins .compact .one .current X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k1_1 _ _ inferInstance hn)
private theorem clause1162 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.Hemicompact X) ∨ (TopologyByExample.CoverGames.Wins .compact .one .current X) :=
  (Classical.em (TopologyByExample.CompactTests.Hemicompact X)).elim (fun h0 ↦ Or.inr (@rule1162 X t h0)) Or.inl
private theorem satisfies1162 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨126, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1162 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1163 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    SigmaCompactSpace X :=
    TopologyByExample.CompactTests.hemi_sigma
private theorem clause1163 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.Hemicompact X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.Hemicompact X)).elim (fun h0 ↦ Or.inr (@rule1163 X t h0)) Or.inl
private theorem satisfies1163 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨126, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1163 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1164 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.CountableKNetwork.of_hemicompact_submetrizable
private theorem clause1164 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.Hemicompact X) ∨ ¬(TopologyByExample.SubmetrizableSpace X) ∨ (TopologyByExample.CountableKNetwork X) :=
  (Classical.em (TopologyByExample.CompactTests.Hemicompact X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SubmetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1164 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1164 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨126, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1164 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1165 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T298 _ _ inferInstance hn inferInstance)
private theorem clause1165 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.Hemicompact X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.Hemicompact X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1165 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1165 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨126, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1165 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1166 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] [PreirreducibleSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T346 _ _ inferInstance inferInstance hn)
private theorem clause1166 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace X) ∨ ¬(PreirreducibleSpace X) ∨ (TopologyByExample.LocalHomotopy.LocalContractible (X)) :=
  (Classical.em (TopologyByExample.HereditarilyCollectionwiseNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr (@rule1166 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1166 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨127, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1166 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1167 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    TopologyByExample.collectionwise_of_hereditary
private theorem clause1167 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace X) ∨ (TopologyByExample.CollectionwiseNormalSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyCollectionwiseNormalSpace X)).elim (fun h0 ↦ Or.inr (@rule1167 X t h0)) Or.inl
private theorem satisfies1167 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨127, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1167 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1168 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormal_of_hereditaryCollectionwise
private theorem clause1168 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace X) ∨ (CompletelyNormalSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyCollectionwiseNormalSpace X)).elim (fun h0 ↦ Or.inr (@rule1168 X t h0)) Or.inl
private theorem satisfies1168 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨127, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1168 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1169 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] [TopologyByExample.BiconnectedSpace X] :
    Finite X :=
    TopologyByExample.finite_of_hereditarilyConnected_biconnected
private theorem clause1169 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1169 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1169 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨128, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1169 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1170 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] [TopologyByExample.FullyT4Space X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_hereditarilyConnectedSpace_of_fullyT4Space
private theorem clause1170 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ ¬(TopologyByExample.FullyT4Space X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FullyT4Space X)).elim (fun h1 ↦ Or.inr (@rule1170 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1170 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨128, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1170 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1171 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.completelyNormalSpace
private theorem clause1171 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ (CompletelyNormalSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule1171 X t h0)) Or.inl
private theorem satisfies1171 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨128, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1171 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1172 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilyConnected
private theorem clause1172 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ (TopologyByExample.CountableSpread X) :=
  (Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule1172 X t h0)) Or.inl
private theorem satisfies1172 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨128, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1172 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1173 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.SatV3.hereditarilyCollectionwiseNormalSpace_of_hereditarilyConnected
private theorem clause1173 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule1173 X t h0)) Or.inl
private theorem satisfies1173 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨128, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1173 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1174 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.preirreducibleSpace
private theorem clause1174 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ (PreirreducibleSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule1174 X t h0)) Or.inl
private theorem satisfies1174 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨128, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1174 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1175 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a8_3 _ _ inferInstance hn)
private theorem clause1175 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ (TopologyByExample.LocalHomotopy.LocalContractible (X)) :=
  (Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule1175 X t h0)) Or.inl
private theorem satisfies1175 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨128, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1175 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1176 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.locallyPathConnectedSpace
private theorem clause1176 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ (LocallyPathConnectedSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule1176 X t h0)) Or.inl
private theorem satisfies1176 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨128, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1176 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1177 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    ¬(TopologyByExample.HasCutPoint X) :=
    TopologyByExample.HereditarilyConnectedSpace.not_hasCutPoint
private theorem clause1177 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) :=
  (Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule1177 X t h0)) Or.inl
private theorem satisfies1177 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨128, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause1177 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1178 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.ultraconnectedSpace
private theorem clause1178 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ (TopologyByExample.UltraconnectedSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule1178 X t h0)) Or.inl
private theorem satisfies1178 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨128, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1178 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1179 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] (h2 : ¬(IsEmpty X)) :
    ContractibleSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a8_1 _ _ inferInstance h2 hn)
private theorem clause1179 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ (IsEmpty X) ∨ (ContractibleSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1179 X t h0 h1)))) Or.inl
private theorem satisfies1179 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨128, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1179 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1180 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] (h2 : ¬(IsEmpty X)) :
    TopologyByExample.AdmitsHSpaceStructure X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a8_2 _ _ inferInstance h2 hn)
private theorem clause1180 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ (IsEmpty X) ∨ (TopologyByExample.AdmitsHSpaceStructure X) :=
  (Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1180 X t h0 h1)))) Or.inl
private theorem satisfies1180 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨128, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1180 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1181 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] (h2 : ¬(TopologicalSpace.SeparableSpace X)) :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.chain h2
private theorem clause1181 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ (TopologicalSpace.SeparableSpace X) ∨ (TopologyByExample.StronglyChoquetSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1181 X t h0 h1)))) Or.inl
private theorem satisfies1181 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨128, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1181 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1182 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T672 _ _ hn inferInstance inferInstance)
private theorem clause1182 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ ¬(SimplyConnectedSpace X) ∨ (TopologyByExample.AdmitsHSpaceStructure X) :=
  (Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SimplyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1182 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1182 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨128, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1182 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1183 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_hereditarilyLindelofSpace
private theorem clause1183 (X : Type u) [t : TopologicalSpace X] : ¬(HereditarilyLindelofSpace X) ∨ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  (Classical.em (HereditarilyLindelofSpace X)).elim (fun h0 ↦ Or.inr (@rule1183 X t h0)) Or.inl
private theorem satisfies1183 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨129, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1183 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1184 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilyLindelof
private theorem clause1184 (X : Type u) [t : TopologicalSpace X] : ¬(HereditarilyLindelofSpace X) ∨ (TopologyByExample.CountableSpread X) :=
  (Classical.em (HereditarilyLindelofSpace X)).elim (fun h0 ↦ Or.inr (@rule1184 X t h0)) Or.inl
private theorem satisfies1184 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨129, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1184 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1185 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    LindelofSpace X :=
    inferInstance
private theorem clause1185 (X : Type u) [t : TopologicalSpace X] : ¬(HereditarilyLindelofSpace X) ∨ (LindelofSpace X) :=
  (Classical.em (HereditarilyLindelofSpace X)).elim (fun h0 ↦ Or.inr (@rule1185 X t h0)) Or.inl
private theorem satisfies1185 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨129, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1185 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1186 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.GDeltaSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T311 _ _ hn inferInstance h2)
private theorem clause1186 (X : Type u) [t : TopologicalSpace X] : ¬(HereditarilyLindelofSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.GDeltaSpace X) :=
  (Classical.em (HereditarilyLindelofSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1186 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1186 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨129, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1186 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1187 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) [HereditarilyLindelofSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SatN.anticompactSpace_of_hereditarilyLindelofSpace h1
private theorem clause1187 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.HasNontrivialConvergentSequence X) ∨ ¬(HereditarilyLindelofSpace X) ∨ (TopologyByExample.AnticompactSpace X) :=
  (Classical.em (TopologyByExample.HasNontrivialConvergentSequence X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (HereditarilyLindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule1187 X t h0 h1)) Or.inl))
private theorem satisfies1187 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨125, of_decide_eq_true rfl⟩, true), (⟨129, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1187 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1188 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T103 _ _ inferInstance hn inferInstance)
private theorem clause1188 (X : Type u) [t : TopologicalSpace X] : ¬(HereditarilyLindelofSpace X) ∨ ¬(TopologyByExample.OrdinalTopologySpace X) ∨ (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :=
  (Classical.em (HereditarilyLindelofSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.OrdinalTopologySpace X)).elim (fun h1 ↦ Or.inr (@rule1188 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1188 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨129, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1188 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1189 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
private theorem clause1189 (X : Type u) [t : TopologicalSpace X] : ¬(HereditarilyLindelofSpace X) ∨ ¬(RegularSpace X) ∨ (TopologyByExample.HereditarilyParacompactSpace X) :=
  (Classical.em (HereditarilyLindelofSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr (@rule1189 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1189 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨129, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1189 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1190 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
    TopologyByExample.ScatteredSpace.countable
private theorem clause1190 (X : Type u) [t : TopologicalSpace X] : ¬(HereditarilyLindelofSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (Countable X) :=
  (Classical.em (HereditarilyLindelofSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule1190 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1190 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨129, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1190 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1191 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] (h2 : CompletelyRegularSpace X ∧ T2Space X) :
    TopologyByExample.HereditarilyRealcompactSpace X :=
    TopologyByExample.hereditarilyRealcompact_of_lindelof h2
private theorem clause1191 (X : Type u) [t : TopologicalSpace X] : ¬(HereditarilyLindelofSpace X) ∨ ¬(CompletelyRegularSpace X ∧ T2Space X) ∨ (TopologyByExample.HereditarilyRealcompactSpace X) :=
  (Classical.em (HereditarilyLindelofSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompletelyRegularSpace X ∧ T2Space X)).elim (fun h1 ↦ Or.inr (@rule1191 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1191 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨129, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1191 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1192 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [NormalSpace X] [T1Space X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompact_ccc_normal_t1_perfectlyNormal h2
private theorem clause1192 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyParacompactSpace X) ∨ ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ ¬(NormalSpace X) ∨ ¬(T1Space X) ∨ (PerfectlyNormalSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyParacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h1 ↦ Or.inr ((Classical.em (NormalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h3 ↦ Or.inr (@rule1192 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1192 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨130, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1192 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1193 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [PreirreducibleSpace X] :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.noetherianSpace_of_hereditarilyParacompactSpace_of_preirreducibleSpace
private theorem clause1193 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyParacompactSpace X) ∨ ¬(PreirreducibleSpace X) ∨ (TopologicalSpace.NoetherianSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyParacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr (@rule1193 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1193 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨130, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1193 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1194 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact
private theorem clause1194 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyParacompactSpace X) ∨ (ParacompactSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyParacompactSpace X)).elim (fun h0 ↦ Or.inr (@rule1194 X t h0)) Or.inl
private theorem satisfies1194 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨130, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1194 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1195 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [T2Space X] :
    CompletelyNormalSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompact_t2_completelyNormal
private theorem clause1195 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyParacompactSpace X) ∨ ¬(T2Space X) ∨ (CompletelyNormalSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyParacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule1195 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1195 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨130, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1195 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1196 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [T2Space X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwise_of_hereditarilyParacompact
private theorem clause1196 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyParacompactSpace X) ∨ ¬(T2Space X) ∨ (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyParacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule1196 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1196 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨130, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1196 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1197 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyRealcompactSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompact_of_hereditary
private theorem clause1197 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyRealcompactSpace X) ∨ (TopologyByExample.RealcompactSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyRealcompactSpace X)).elim (fun h0 ↦ Or.inr (@rule1197 X t h0)) Or.inl
private theorem satisfies1197 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨131, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1197 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1198 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyRealcompactSpace X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.SatC.stronglyKC_of_hereditarilyRealcompact
private theorem clause1198 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyRealcompactSpace X) ∨ (TopologyByExample.StronglyKCSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyRealcompactSpace X)).elim (fun h0 ↦ Or.inr (@rule1198 X t h0)) Or.inl
private theorem satisfies1198 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨131, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1198 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1199 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyRealcompactSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T127 _ _ hn inferInstance h2)
private theorem clause1199 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilyRealcompactSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em (TopologyByExample.HereditarilyRealcompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule1199 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1199 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨131, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1199 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1200 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.SizeTwoGapResolutions.countableExtent_of_hereditarilySeparable
private theorem clause1200 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilySeparableSpace X) ∨ (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  (Classical.em (TopologyByExample.HereditarilySeparableSpace X)).elim (fun h0 ↦ Or.inr (@rule1200 X t h0)) Or.inl
private theorem satisfies1200 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨132, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1200 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1201 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilySeparable
private theorem clause1201 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilySeparableSpace X) ∨ (TopologyByExample.CountableSpread X) :=
  (Classical.em (TopologyByExample.HereditarilySeparableSpace X)).elim (fun h0 ↦ Or.inr (@rule1201 X t h0)) Or.inl
private theorem satisfies1201 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨132, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1201 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1202 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight
private theorem clause1202 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilySeparableSpace X) ∨ (TopologyByExample.CountablyTightSpace X) :=
  (Classical.em (TopologyByExample.HereditarilySeparableSpace X)).elim (fun h0 ↦ Or.inr (@rule1202 X t h0)) Or.inl
private theorem satisfies1202 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨132, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1202 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1203 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
private theorem clause1203 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilySeparableSpace X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (TopologyByExample.HereditarilySeparableSpace X)).elim (fun h0 ↦ Or.inr (@rule1203 X t h0)) Or.inl
private theorem satisfies1203 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨132, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1203 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1204 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    LindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T715 _ _ inferInstance hn h2)
private theorem clause1204 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HereditarilySeparableSpace X) ∨ ¬(TopologyByExample.VanDouwenDSpace (X)) ∨ (LindelofSpace X) :=
  (Classical.em (TopologyByExample.HereditarilySeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.VanDouwenDSpace (X))).elim (fun h1 ↦ Or.inr (@rule1204 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1204 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨132, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1204 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1205 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] [TopologyByExample.HasCofiniteTopology X] :
    ¬(Nontrivial X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.s11_1 _ _ inferInstance inferInstance hn)
private theorem clause1205 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∨ ¬(TopologyByExample.HasCofiniteTopology X) ∨ ¬(Nontrivial X) :=
  (Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasCofiniteTopology X)).elim (fun h1 ↦ Or.inr (@rule1205 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1205 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨133, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1205 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1206 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    TopologyByExample.UniquelyHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.homogeneous_abelian_uniquelyHomogeneous
private theorem clause1206 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.UniquelyHomogeneousSpace X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h1 ↦ Or.inr (@rule1206 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1206 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1206 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1207 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    TopologyByExample.UniquelyHomogeneousSpace X :=
    TopologyByExample.SampleTrivialResolutions.uniquelyHomogeneous_of_homogeneous_abelianHomeo
private theorem clause1207 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.UniquelyHomogeneousSpace X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h1 ↦ Or.inr (@rule1207 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1207 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1207 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1208 (X : Type u) [TopologicalSpace X] [T2Space X] [RegularSpace X] [SecondCountableTopology X] [BaireSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasCountableDispersionSet X] (h7 : ¬(TopologyByExample.PunctiformSpace X)) :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.locallyConnected_of_homogeneous_cds_not_punctiform h7
private theorem clause1208 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(RegularSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(BaireSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.HasCountableDispersionSet X) ∨ (TopologyByExample.PunctiformSpace X) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.HasCountableDispersionSet X)).elim (fun h5 ↦ Or.inr ((Classical.em (TopologyByExample.PunctiformSpace X)).elim Or.inl (fun h6 ↦ Or.inr (@rule1208 X t h0 h1 h2 h3 h4 h5 h6)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1208 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) h)) (clause1208 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1209 (X : Type u) [TopologicalSpace X] [T2Space X] [SecondCountableTopology X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.HomogeneousSpace X] [RegularSpace X] [BaireSpace X] (h7 : ¬(TopologyByExample.PunctiformSpace X)) :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.homogeneous_cdh_not_punctiform_locallyConnected h7
private theorem clause1209 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(SecondCountableTopology X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(RegularSpace X) ∨ ¬(BaireSpace X) ∨ (TopologyByExample.PunctiformSpace X) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h4 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h5 ↦ Or.inr ((Classical.em (TopologyByExample.PunctiformSpace X)).elim Or.inl (fun h6 ↦ Or.inr (@rule1209 X t h0 h1 h2 h3 h4 h5 h6)))) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1209 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) h)) (clause1209 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1210 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Countable X :=
    TopologyByExample.HomeoGroups.homogeneous_countableHomeo_countable
private theorem clause1210 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ (Countable X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h1 ↦ Or.inr (@rule1210 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1210 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1210 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1211 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.homogeneous_finiteHomeo_finite
private theorem clause1211 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FiniteHomeomorphismGroup X)).elim (fun h1 ↦ Or.inr (@rule1211 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1211 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1211 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1212 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasClosedPoint X] :
    T1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s7_1 _ _ inferInstance inferInstance hn)
private theorem clause1212 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.HasClosedPoint X) ∨ (T1Space X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasClosedPoint X)).elim (fun h1 ↦ Or.inr (@rule1212 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1212 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1212 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1213 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasCutPoint X] :
    TopologyByExample.CutPointSpace X :=
    TopologyByExample.HasCutPoint.cutPointSpace
private theorem clause1213 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.HasCutPoint X) ∨ (TopologyByExample.CutPointSpace X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasCutPoint X)).elim (fun h1 ↦ Or.inr (@rule1213 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1213 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1213 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1214 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasDispersionPoint X] [T1Space X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.homogeneous_hasDispersionPoint_t1_subsingleton
private theorem clause1214 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(T1Space X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr (@rule1214 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1214 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1214 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1215 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasIsolatedPoint X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.homogeneous_hasIsolatedPoint_discrete
private theorem clause1215 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.HasIsolatedPoint X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h1 ↦ Or.inr (@rule1215 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1215 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1215 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1216 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    T0Space X :=
    TopologyByExample.HomeoGroups.t0_of_homogeneous_hfpp
private theorem clause1216 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∨ (T0Space X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)).elim (fun h1 ↦ Or.inr (@rule1216 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1216 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1216 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1217 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.homogeneous_finitelyManyOrbits
private theorem clause1217 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr (@rule1217 X t h0)) Or.inl
private theorem satisfies1217 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1217 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1218 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
    TopologyByExample.HomeoGroups.homogeneous_openOrbits
private theorem clause1218 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ (TopologyByExample.OpenOrbitsSpace X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr (@rule1218 X t h0)) Or.inl
private theorem satisfies1218 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1218 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1219 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologicalSpace.NoetherianSpace X] :
    ExtremallyDisconnected X :=
    TopologyByExample.homogeneous_noetherian_extremallyDisconnected
private theorem clause1219 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.NoetherianSpace X) ∨ (ExtremallyDisconnected X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h1 ↦ Or.inr (@rule1219 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1219 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1219 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1220 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] (h2 : ¬(T0Space X)) [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_homogeneous_not_t0_countableHomeo h2
private theorem clause1220 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ (T0Space X) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h2 ↦ Or.inr (@rule1220 X t h0 h1 h2)) Or.inl)))) Or.inl
private theorem satisfies1220 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1220 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1221 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] (h2 : ¬(WeaklyLocallyCompactSpace X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
    TopologyByExample.homogeneous_not_weaklyLocallyCompact_nowhereLocallyCompact h2
private theorem clause1221 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ (WeaklyLocallyCompactSpace X) ∨ (TopologyByExample.NowhereLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1221 X t h0 h1)))) Or.inl
private theorem satisfies1221 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1221 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1222 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.RigidSpace X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.homogeneous_rigid_subsingleton
private theorem clause1222 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.RigidSpace X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RigidSpace X)).elim (fun h1 ↦ Or.inr (@rule1222 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1222 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1222 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1223 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.ScatteredSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.homogeneous_scattered_discrete
private theorem clause1223 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule1223 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1223 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1223 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1224 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] (h2 : ¬ IsMeagre (Set.univ : Set X)) :
    BaireSpace X :=
    TopologyByExample.homogeneous_not_isMeagre_univ_baireSpace h2
private theorem clause1224 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(¬ IsMeagre (Set.univ : Set X)) ∨ (BaireSpace X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (¬ IsMeagre (Set.univ : Set X))).elim (fun h1 ↦ Or.inr (@rule1224 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1224 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1224 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1225 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [SigmaCompactSpace X] [T2Space X] [BaireSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.homogeneous_sigmaCompact_t2_baire_locallyCompact
private theorem clause1225 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(SigmaCompactSpace X) ∨ ¬(T2Space X) ∨ ¬(BaireSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SigmaCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h3 ↦ Or.inr (@rule1225 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1225 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1225 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1226 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_totallySeparated_countableHomeo
private theorem clause1226 (X : Type u) [t : TopologicalSpace X] : ¬(TotallySeparatedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (TotallySeparatedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h2 ↦ Or.inr (@rule1226 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1226 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨279, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1226 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1227 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.stronglyTwoHomogeneous_of_totallySeparated
private theorem clause1227 (X : Type u) [t : TopologicalSpace X] : ¬(TotallySeparatedSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ (TopologyByExample.StronglyTwoHomogeneousSpace X) :=
  (Classical.em (TotallySeparatedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule1227 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1227 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨279, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1227 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1228 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    T1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_2 _ _ inferInstance h2 hn)
private theorem clause1228 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.VanDouwenDSpace (X)) ∨ (T1Space X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.VanDouwenDSpace (X))).elim (fun h1 ↦ Or.inr (@rule1228 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1228 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1228 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1229 (X : Type u) [TopologicalSpace X] [T2Space X] [ZeroDimensionalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [Nonempty X] :
    ¬(TopologyByExample.CompactOpenHomeoGroup X) :=
    TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_homogeneous_zeroDimensional
private theorem clause1229 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ ¬(TopologyByExample.CompactOpenHomeoGroup X) ∨ ¬(Nonempty X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.CompactOpenHomeoGroup X)).elim (fun h4 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h5 ↦ False.elim ((@rule1229 X t h0 h1 h2 h3 h5) h4)) id)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1229 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause1229 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1230 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [CompletelyNormalSpace X] :
    TopologyByExample.HereditarilyConnectedSpace X :=
    TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace
private theorem clause1230 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(CompletelyNormalSpace X) ∨ (TopologyByExample.HereditarilyConnectedSpace X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompletelyNormalSpace X)).elim (fun h1 ↦ Or.inr (@rule1230 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1230 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1230 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1231 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasCountableDispersionSet X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.separable_of_preirreducible_hasCountableDispersionSet ‹_›
private theorem clause1231 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.HasCountableDispersionSet X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasCountableDispersionSet X)).elim (fun h1 ↦ Or.inr (@rule1231 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1231 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1231 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1232 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.HasGenericPoint X :=
    TopologyByExample.HasGenericPoint.of_isolated
private theorem clause1232 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.HasGenericPoint X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h1 ↦ Or.inr (@rule1232 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1232 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1232 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1233 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_preirreducibleSpace
private theorem clause1233 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr (@rule1233 X t h0)) Or.inl
private theorem satisfies1233 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1233 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1234 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    ExtremallyDisconnected X :=
    TopologyByExample.extremallyDisconnected_of_preirreducibleSpace
private theorem clause1234 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ (ExtremallyDisconnected X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr (@rule1234 X t h0)) Or.inl
private theorem satisfies1234 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1234 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1235 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    inferInstance
private theorem clause1235 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr (@rule1235 X t h0)) Or.inl
private theorem satisfies1235 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1235 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1236 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    BaireSpace X :=
    TopologyByExample.SpecializationContractions.hyperconnected_isolated_baire
private theorem clause1236 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.HasIsolatedPoint X) ∨ (BaireSpace X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h1 ↦ Or.inr (@rule1236 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1236 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1236 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1237 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    ContractibleSpace X :=
    TopologyByExample.SpecializationContractions.hyperconnected_isolated_contractible
private theorem clause1237 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.HasIsolatedPoint X) ∨ (ContractibleSpace X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h1 ↦ Or.inr (@rule1237 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1237 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1237 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1238 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_preirreducibleSpace_of_hasIsolatedPoint
private theorem clause1238 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.HasIsolatedPoint X) ∨ (LocallyPathConnectedSpace X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h1 ↦ Or.inr (@rule1238 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1238 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1238 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1239 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathPreconnectedSpace_of_preirreducibleSpace_of_hasIsolatedPoint
private theorem clause1239 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h1 ↦ Or.inr (@rule1239 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1239 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1239 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1240 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.separableSpace_of_preirreducibleSpace_of_hasIsolatedPoint
private theorem clause1240 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.HasIsolatedPoint X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h1 ↦ Or.inr (@rule1240 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1240 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1240 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1241 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T823 _ _ inferInstance h2 hn)
private theorem clause1241 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.LocalHomotopy.LocalContractible (X)) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1241 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1241 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1241 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1242 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_preirreducibleSpace_of_locallyRelativelyCompactSpace
private theorem clause1242 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.LocallyRelativelyCompactSpace X) ∨ (CompactSpace X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyRelativelyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1242 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1242 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1242 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1243 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] (h2 : ¬(TopologyByExample.HasFocalPoint X)) [TopologyByExample.HasClosedPoint X] :
    ¬(TopologyByExample.PseudonormalSpace X) :=
    TopologyByExample.PseudonormalSpace.not_of_hyperconnected h2
private theorem clause1243 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ (TopologyByExample.HasFocalPoint X) ∨ ¬(TopologyByExample.HasClosedPoint X) ∨ ¬(TopologyByExample.PseudonormalSpace X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasFocalPoint X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasClosedPoint X)).elim (fun h2 ↦ Or.inr (@rule1243 X t h0 h1 h2)) Or.inl)))) Or.inl
private theorem satisfies1243 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) (clause1243 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1244 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [RegularSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_preirreducibleSpace_of_regularSpace
private theorem clause1244 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(RegularSpace X) ∨ (IndiscreteTopology X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr (@rule1244 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1244 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1244 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1245 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] (h2 : ¬ IsMeagre (Set.univ : Set X)) :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_preirreducible_not_meagre h2
private theorem clause1245 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(¬ IsMeagre (Set.univ : Set X)) ∨ (BaireSpace X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (¬ IsMeagre (Set.univ : Set X))).elim (fun h1 ↦ Or.inr (@rule1245 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1245 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1245 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1246 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T654 _ _ inferInstance hn h2)
private theorem clause1246 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h1 ↦ Or.inr (@rule1246 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1246 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1246 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1247 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.SemiregularSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_preirreducibleSpace_of_semiregularSpace
private theorem clause1247 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.SemiregularSpace X) ∨ (IndiscreteTopology X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SemiregularSpace X)).elim (fun h1 ↦ Or.inr (@rule1247 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1247 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1247 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1248 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [T1Space X] [TopologyByExample.FiniteDimensionalSpace X] :
    Finite X :=
    TopologyByExample.finite_of_preirreducible_t1_finiteDimensional
private theorem clause1248 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.FiniteDimensionalSpace X) ∨ (Finite X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.FiniteDimensionalSpace X)).elim (fun h2 ↦ Or.inr (@rule1248 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1248 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1248 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1249 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [T1Space X] [TopologyByExample.SoberSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_hyperconnected_t1_sober
private theorem clause1249 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.SoberSpace X) ∨ (Subsingleton X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.SoberSpace X)).elim (fun h2 ↦ Or.inr (@rule1249 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1249 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1249 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1250 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [T2Space X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_preirreducibleSpace_of_t2Space
private theorem clause1250 (X : Type u) [t : TopologicalSpace X] : ¬(PreirreducibleSpace X) ∨ ¬(T2Space X) ∨ (Subsingleton X) :=
  (Classical.em (PreirreducibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule1250 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1250 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨135, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1250 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1251 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [TopologyByExample.ArcConnectedSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    TopologyByExample.ArcExampleCoverage.indiscrete_local_general
private theorem clause1251 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ ¬(TopologyByExample.ArcConnectedSpace X) ∨ (TopologyByExample.LocallyArcConnectedSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ArcConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1251 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1251 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1251 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1252 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PreconnectedSpace X :=
    TopologyByExample.IndiscreteTopology.preconnectedSpace
private theorem clause1252 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (PreconnectedSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule1252 X t h0)) Or.inl
private theorem satisfies1252 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1252 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1253 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    CompactSpace X :=
    inferInstance
private theorem clause1253 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (CompactSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule1253 X t h0)) Or.inl
private theorem satisfies1253 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1253 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1254 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologyByExample.FiniteOpens.of_indiscrete
private theorem clause1254 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (Finite (TopologicalSpace.Opens X)) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule1254 X t h0)) Or.inl
private theorem satisfies1254 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1254 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1255 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_indiscreteTopology
private theorem clause1255 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (PreirreducibleSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule1255 X t h0)) Or.inl
private theorem satisfies1255 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1255 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1256 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    LocallyPathConnectedSpace X :=
    inferInstance
private theorem clause1256 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (LocallyPathConnectedSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule1256 X t h0)) Or.inl
private theorem satisfies1256 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1256 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1257 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.indiscrete_noetherianSpace
private theorem clause1257 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (TopologicalSpace.NoetherianSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule1257 X t h0)) Or.inl
private theorem satisfies1257 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1257 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1258 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.PartitionTopologySpace.of_indiscrete
private theorem clause1258 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (TopologyByExample.PartitionTopologySpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule1258 X t h0)) Or.inl
private theorem satisfies1258 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1258 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1259 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.PathPreconnectedSpace X :=
    inferInstance
private theorem clause1259 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule1259 X t h0)) Or.inl
private theorem satisfies1259 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1259 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1260 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    SecondCountableTopology X :=
    inferInstance
private theorem clause1260 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (SecondCountableTopology X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule1260 X t h0)) Or.inl
private theorem satisfies1260 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1260 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1261 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    SeqCompactSpace X :=
    inferInstance
private theorem clause1261 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (SeqCompactSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule1261 X t h0)) Or.inl
private theorem satisfies1261 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1261 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1262 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.indiscrete_stronglyTwoHomogeneous
private theorem clause1262 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (TopologyByExample.StronglyTwoHomogeneousSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule1262 X t h0)) Or.inl
private theorem satisfies1262 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1262 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1263 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.indiscrete_stronglyLocallyHomogeneous
private theorem clause1263 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (TopologyByExample.StronglyLocallyHomogeneousSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule1263 X t h0)) Or.inl
private theorem satisfies1263 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1263 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1264 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.TorontoSpace.of_indiscrete
private theorem clause1264 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (TopologyByExample.TorontoSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule1264 X t h0)) Or.inl
private theorem satisfies1264 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1264 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1265 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.UltraconnectedSpace X :=
    inferInstance
private theorem clause1265 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (TopologyByExample.UltraconnectedSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule1265 X t h0)) Or.inl
private theorem satisfies1265 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1265 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1266 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    ZeroDimensionalSpace X :=
    inferInstance
private theorem clause1266 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule1266 X t h0)) Or.inl
private theorem satisfies1266 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1266 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1267 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [TopologyByExample.LocallyArcConnectedSpace X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnectedSpace_of_indiscrete_of_locallyArcConnectedSpace
private theorem clause1267 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ ¬(TopologyByExample.LocallyArcConnectedSpace X) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyArcConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1267 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1267 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1267 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1268 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.indiscrete_nonempty_admitsTopologicalGroupStructure
private theorem clause1268 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(Nonempty X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h2 ↦ False.elim (h1 (@rule1268 X t h0 h2))) id)))) Or.inl
private theorem satisfies1268 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1268 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1269 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] (h2 : ¬(Subsingleton X)) :
    ¬(TopologyByExample.HasClosedPoint X) :=
    TopologyByExample.indiscrete_not_subsingleton_not_hasClosedPoint h2
private theorem clause1269 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (Subsingleton X) ∨ ¬(TopologyByExample.HasClosedPoint X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1269 X t h0 h1)))) Or.inl
private theorem satisfies1269 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1269 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1270 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.SmallPropertySets.arcConnected_of_indiscrete_not_card_lt_continuum h2
private theorem clause1270 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (Cardinal.mk X < Cardinal.continuum) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (Cardinal.mk X < Cardinal.continuum)).elim Or.inl (fun h1 ↦ Or.inr (@rule1270 X t h0 h1)))) Or.inl
private theorem satisfies1270 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1270 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1271 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    TopologyByExample.LocallyArcConnectedSpace X :=
    TopologyByExample.SmallPropertySets.locallyArcConnected_of_indiscrete_not_card_lt_continuum h2
private theorem clause1271 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (Cardinal.mk X < Cardinal.continuum) ∨ (TopologyByExample.LocallyArcConnectedSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (Cardinal.mk X < Cardinal.continuum)).elim Or.inl (fun h1 ↦ Or.inr (@rule1271 X t h0 h1)))) Or.inl
private theorem satisfies1271 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨154, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1271 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1272 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.IndiscreteTopology.perfectlyNormalSpace
private theorem clause1272 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ (PerfectlyNormalSpace X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr (@rule1272 X t h0)) Or.inl
private theorem satisfies1272 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1272 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1273 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [T0Space X] :
    Subsingleton X :=
    subsingleton_iff_indiscreteTopology.2 inferInstance
private theorem clause1273 (X : Type u) [t : TopologicalSpace X] : ¬(IndiscreteTopology X) ∨ ¬(T0Space X) ∨ (Subsingleton X) :=
  (Classical.em (IndiscreteTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule1273 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1273 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨136, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1273 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1274 (X : Type u) [TopologicalSpace X] (h1 : ¬(Finite X)) :
    4 ≤ Cardinal.mk X :=
    TopologyByExample.SmallCardinalities.four_of_not_finite h1
private theorem clause1274 (X : Type u) [t : TopologicalSpace X] : (Finite X) ∨ (4 ≤ Cardinal.mk X) :=
  (Classical.em (Finite X)).elim Or.inl (fun h0 ↦ Or.inr (@rule1274 X t h0))
private theorem satisfies1274 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨101, of_decide_eq_true rfl⟩, true), (⟨18, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1274 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1275 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasIsolatedPoint X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    TopologyByExample.not_isMeagre_univ_of_hasIsolatedPoint
private theorem clause1275 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HasIsolatedPoint X) ∨ (¬ IsMeagre (Set.univ : Set X)) :=
  (Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h0 ↦ Or.inr (@rule1275 X t h0)) Or.inl
private theorem satisfies1275 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨124, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1275 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1276 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(TopologyByExample.CountablyParacompactSpace X) :=
    TopologyByExample.not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le h2
private theorem clause1276 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ∨ ¬(TopologyByExample.CountablyParacompactSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)).elim (fun h1 ↦ Or.inr (@rule1276 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1276 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1276 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1277 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(NormalSpace X) :=
    TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le h2
private theorem clause1277 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ∨ ¬(NormalSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)).elim (fun h1 ↦ Or.inr (@rule1277 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1277 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1277 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1278 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.CountableSubcover .compact X) :
    LindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k2_1 _ _ h1 hn)
private theorem clause1278 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.CountableSubcover .compact X) ∨ (LindelofSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.CountableSubcover .compact X)).elim (fun h0 ↦ Or.inr (@rule1278 X t h0)) Or.inl
private theorem satisfies1278 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨137, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1278 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1279 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.CountableSubcover .compact X) [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.FullyT4Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T558 _ _ hn h1 inferInstance)
private theorem clause1279 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.CountableSubcover .compact X) ∨ ¬(TopologyByExample.OrdinalTopologySpace X) ∨ (TopologyByExample.FullyT4Space X) :=
  (Classical.em (TopologyByExample.CoverGames.CountableSubcover .compact X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.OrdinalTopologySpace X)).elim (fun h1 ↦ Or.inr (@rule1279 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1279 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨137, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1279 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1280 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.CountableSubcover .compact X) [SeqCompactSpace X] :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T641 _ _ h1 hn inferInstance)
private theorem clause1280 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.CountableSubcover .compact X) ∨ ¬(SeqCompactSpace X) ∨ (TopologyByExample.CoverGames.Wins .point .fin .current X) :=
  (Classical.em (TopologyByExample.CoverGames.CountableSubcover .compact X)).elim (fun h0 ↦ Or.inr ((Classical.em (SeqCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1280 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1280 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨137, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1280 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1281 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    TopologyByExample.CoverGames.Wins.countable h1
private theorem clause1281 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X) ∨ (TopologyByExample.CoverGames.CountableSubcover .compact X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .sequence X)).elim (fun h0 ↦ Or.inr (@rule1281 X t h0)) Or.inl
private theorem satisfies1281 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨138, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1281 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1282 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k14_1 _ _ h1 hn)
private theorem clause1282 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X) ∨ (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .sequence X)).elim (fun h0 ↦ Or.inr (@rule1282 X t h0)) Or.inl
private theorem satisfies1282 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨138, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1282 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1283 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) (h2 : TopologyByExample.LocalModels.Fixed true X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T680 _ _ hn h1 h2)
private theorem clause1283 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X) ∨ ¬(TopologyByExample.LocalModels.Fixed true X) ∨ (TopologyByExample.CompactTests.Hemicompact X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h1 ↦ Or.inr (@rule1283 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1283 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨138, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1283 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1284 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T018 _ _ hn h1 inferInstance)
private theorem clause1284 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ (TopologyByExample.CompactTests.Hemicompact X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1284 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1284 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨138, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1284 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1285 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) (h2 : CompletelyRegularSpace X ∧ T2Space X) :
    NormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T644 _ _ h1 hn h2)
private theorem clause1285 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X) ∨ ¬(CompletelyRegularSpace X ∧ T2Space X) ∨ (NormalSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompletelyRegularSpace X ∧ T2Space X)).elim (fun h1 ↦ Or.inr (@rule1285 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1285 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨138, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1285 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1286 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) [ZeroDimensionalSpace X] :
    NormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T423 _ _ h1 hn inferInstance)
private theorem clause1286 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X) ∨ ¬(ZeroDimensionalSpace X) ∨ (NormalSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1286 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1286 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨138, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1286 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1287 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) :
    CompactlyCoherentSpace X :=
    TopologyByExample.CompactTests.omega_one h1
private theorem clause1287 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (CompactlyCoherentSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr (@rule1287 X t h0)) Or.inl
private theorem satisfies1287 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1287 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1288 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) :
    SigmaCompactSpace X :=
    TopologyByExample.SatV3.sigmaCompactSpace_of_kOmega h1
private theorem clause1288 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr (@rule1288 X t h0)) Or.inl
private theorem satisfies1288 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1288 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1289 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T699 _ _ hn h1 inferInstance)
private theorem clause1289 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.CompactTests.KOneHausdorff X) ∨ (TopologyByExample.ClosedRetracts X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOneHausdorff X)).elim (fun h1 ↦ Or.inr (@rule1289 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1289 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1289 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1290 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.CompactTests.KOmega true X :=
    TopologyByExample.CompactTests.omega_strong h1
private theorem clause1290 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.CompactTests.KOneHausdorff X) ∨ (TopologyByExample.CompactTests.KOmega true X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOneHausdorff X)).elim (fun h1 ↦ Or.inr (@rule1290 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1290 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1290 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1291 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T722 _ _ h1 inferInstance hn)
private theorem clause1291 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.CompactTests.KOneHausdorff X) ∨ (TopologyByExample.LocallyHausdorffSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOneHausdorff X)).elim (fun h1 ↦ Or.inr (@rule1291 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1291 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1291 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1292 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] :
    QuasiSober X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T204 _ _ h1 inferInstance hn)
private theorem clause1292 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.CompactTests.KOneHausdorff X) ∨ (QuasiSober X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOneHausdorff X)).elim (fun h1 ↦ Or.inr (@rule1292 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1292 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1292 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1293 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.SemiHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T756 _ _ h1 inferInstance hn)
private theorem clause1293 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.CompactTests.KOneHausdorff X) ∨ (TopologyByExample.SemiHausdorffSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOneHausdorff X)).elim (fun h1 ↦ Or.inr (@rule1293 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1293 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1293 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1294 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T801 _ _ hn h1 inferInstance)
private theorem clause1294 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.KCSquare X) ∨ (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSquare X)).elim (fun h1 ↦ Or.inr (@rule1294 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1294 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1294 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1295 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T725 _ _ hn h1 inferInstance)
private theorem clause1295 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.KCSquare X) ∨ (TopologyByExample.ClosedRetracts X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSquare X)).elim (fun h1 ↦ Or.inr (@rule1295 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1295 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1295 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1296 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T816 _ _ hn h1 inferInstance)
private theorem clause1296 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.KCSquare X) ∨ (TopologyByExample.FunctionallyHausdorffSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSquare X)).elim (fun h1 ↦ Or.inr (@rule1296 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1296 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1296 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1297 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    TopologyByExample.CompactTests.KThree X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T202 _ _ h1 hn inferInstance)
private theorem clause1297 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.KCSquare X) ∨ (TopologyByExample.CompactTests.KThree X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSquare X)).elim (fun h1 ↦ Or.inr (@rule1297 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1297 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1297 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1298 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    ParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T768 _ _ h1 inferInstance hn)
private theorem clause1298 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.KCSquare X) ∨ (ParacompactSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSquare X)).elim (fun h1 ↦ Or.inr (@rule1298 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1298 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1298 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1299 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    QuasiSober X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T077 _ _ h1 inferInstance hn)
private theorem clause1299 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.KCSquare X) ∨ (QuasiSober X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSquare X)).elim (fun h1 ↦ Or.inr (@rule1299 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1299 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1299 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1300 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    TopologyByExample.SemiregularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T054 _ _ h1 inferInstance hn)
private theorem clause1300 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.KCSquare X) ∨ (TopologyByExample.SemiregularSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSquare X)).elim (fun h1 ↦ Or.inr (@rule1300 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1300 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1300 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1301 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    TopologyByExample.ShrinkingSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T764 _ _ h1 inferInstance hn)
private theorem clause1301 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.KCSquare X) ∨ (TopologyByExample.ShrinkingSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSquare X)).elim (fun h1 ↦ Or.inr (@rule1301 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1301 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1301 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1302 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.LocallyCountableSpace X] :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T572 _ _ hn h1 inferInstance)
private theorem clause1302 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.LocallyCountableSpace X) ∨ (Cardinal.mk X < 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyCountableSpace X)).elim (fun h1 ↦ Or.inr (@rule1302 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1302 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1302 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1303 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.LocallyCountableSpace X] :
    ¬(Cardinal.mk X = Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T498 _ _ hn h1 inferInstance)
private theorem clause1303 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.LocallyCountableSpace X) ∨ ¬(Cardinal.mk X = Cardinal.continuum) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyCountableSpace X)).elim (fun h1 ↦ Or.inr (@rule1303 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1303 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1303 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1304 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.LocallyFiniteSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T257 _ _ hn h1 inferInstance)
private theorem clause1304 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.LocallyFiniteSpace X) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyFiniteSpace X)).elim (fun h1 ↦ Or.inr (@rule1304 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1304 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1304 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1305 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.CountablePiWeight X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T256 _ _ hn h1 inferInstance)
private theorem clause1305 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.LocallyFiniteSpace X) ∨ (TopologyByExample.CountablePiWeight X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyFiniteSpace X)).elim (fun h1 ↦ Or.inr (@rule1305 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1305 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1305 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1306 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.CountableSpread X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T179 _ _ hn h1 inferInstance)
private theorem clause1306 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.LocallyFiniteSpace X) ∨ (TopologyByExample.CountableSpread X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyFiniteSpace X)).elim (fun h1 ↦ Or.inr (@rule1306 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1306 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1306 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1307 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.LocallyFiniteSpace X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T824 _ _ h1 inferInstance hn)
private theorem clause1307 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.LocallyFiniteSpace X) ∨ (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyFiniteSpace X)).elim (fun h1 ↦ Or.inr (@rule1307 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1307 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1307 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1308 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    BaireSpace X :=
    TopologyByExample.SatK.baireSpace_of_kOmega h1
private theorem clause1308 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.LocallyPseudoMetrizableSpace X) ∨ (BaireSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyPseudoMetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1308 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1308 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1308 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1309 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T463 _ _ hn h1 inferInstance)
private theorem clause1309 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ (TopologyByExample.HereditarilySeparableSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1309 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1309 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1309 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1310 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [RegularSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T260 _ _ h1 hn inferInstance)
private theorem clause1310 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(RegularSpace X) ∨ (TopologyByExample.PseudonormalSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr (@rule1310 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1310 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1310 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1311 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [RegularSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T723 _ _ h1 inferInstance hn)
private theorem clause1311 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(RegularSpace X) ∨ (TopologyByExample.StronglyParacompactSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr (@rule1311 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1311 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1311 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1312 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.CountablePiWeight X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T417 _ _ hn h1 inferInstance)
private theorem clause1312 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteBase X) ∨ (TopologyByExample.CountablePiWeight X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteBase X)).elim (fun h1 ↦ Or.inr (@rule1312 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1312 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1312 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1313 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T120 _ _ h1 hn inferInstance)
private theorem clause1313 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TopologyByExample.SubmetrizableSpace X) ∨ (TopologyByExample.PseudonormalSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SubmetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1313 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1313 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1313 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1314 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [T1Space X] :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CompactTests.omega_hemi h1
private theorem clause1314 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(T1Space X) ∨ (TopologyByExample.CompactTests.Hemicompact X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule1314 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1314 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1314 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1315 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [T2Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T310 _ _ hn h1 inferInstance)
private theorem clause1315 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(T2Space X) ∨ (TopologyByExample.FunctionallyHausdorffSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule1315 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1315 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1315 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1316 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TotallySeparatedSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T769 _ _ h1 hn inferInstance)
private theorem clause1316 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.PseudonormalSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1316 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1316 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1316 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1317 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TotallySeparatedSpace X] :
    TopologyByExample.SubparacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T527 _ _ h1 hn inferInstance)
private theorem clause1317 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.SubparacompactSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1317 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1317 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1317 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1318 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [ZeroDimensionalSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T645 _ _ h1 hn inferInstance)
private theorem clause1318 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.StronglyParacompactSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1318 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1318 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1318 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1319 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [ZeroDimensionalSpace X] :
    TopologyByExample.SubparacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T073 _ _ h1 hn inferInstance)
private theorem clause1319 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.SubparacompactSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1319 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1319 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1319 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1320 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T055 _ _ h1 hn inferInstance)
private theorem clause1320 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1320 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1320 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1320 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1321 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [ZeroDimensionalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T406 _ _ h1 hn inferInstance)
private theorem clause1321 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega false X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.WeaklyInfiniteDimensionalSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1321 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1321 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨139, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1321 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1322 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CompactTests.KOmega false X :=
    TopologyByExample.CompactTests.omega_weaken h1
private theorem clause1322 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.CompactTests.KOmega false X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr (@rule1322 X t h0)) Or.inl
private theorem satisfies1322 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1322 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1323 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    TopologyByExample.CompactTests.omega_k1h h1
private theorem clause1323 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.CompactTests.KOneHausdorff X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr (@rule1323 X t h0)) Or.inl
private theorem satisfies1323 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1323 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1324 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.omega_three h1
private theorem clause1324 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.CompactTests.KThree X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr (@rule1324 X t h0)) Or.inl
private theorem satisfies1324 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1324 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1325 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    NormalSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f20_1 _ _ h1 hn)
private theorem clause1325 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (NormalSpace X ∧ T2Space X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr (@rule1325 X t h0)) Or.inl
private theorem satisfies1325 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1325 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1326 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    NormalSpace X :=
    TopologyByExample.SatA.omega_normal h1
private theorem clause1326 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (NormalSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr (@rule1326 X t h0)) Or.inl
private theorem satisfies1326 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1326 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1327 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    T2Space X :=
    TopologyByExample.SatA.omega_t2 h1
private theorem clause1327 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (T2Space X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr (@rule1327 X t h0)) Or.inl
private theorem satisfies1327 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1327 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1328 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [LocallyPathConnectedSpace X] :
    TopologyByExample.EmbeddedArcs.Local X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T263 _ _ h1 hn inferInstance)
private theorem clause1328 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(LocallyPathConnectedSpace X) ∨ (TopologyByExample.EmbeddedArcs.Local X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyPathConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1328 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1328 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1328 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1329 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T871 _ _ hn h1 inferInstance)
private theorem clause1329 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.LocallyPseudoMetrizableSpace X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyPseudoMetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1329 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1329 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1329 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1330 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T698 _ _ hn h1 h2)
private theorem clause1330 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (Countable X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule1330 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1330 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1330 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1331 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T102 _ _ hn h1 h2)
private theorem clause1331 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (TopologyByExample.FiniteDimensionalSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule1331 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1331 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1331 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1332 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T128 _ _ hn h1 h2)
private theorem clause1332 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (TopologyByExample.HereditarilyParacompactSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule1332 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1332 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1332 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1333 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T794 _ _ h1 h2 hn)
private theorem clause1333 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule1333 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1333 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1333 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1334 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologicalSpace.MetrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T855 _ _ hn h1 inferInstance)
private theorem clause1334 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1334 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1334 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1334 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1335 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T738 _ _ h1 hn inferInstance)
private theorem clause1335 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologicalSpace.NoetherianSpace X) ∨ (TopologyByExample.LocalHomotopy.LocalSimple (X)) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h1 ↦ Or.inr (@rule1335 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1335 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1335 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1336 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : ¬(TotallySeparatedSpace X)) :
    ¬(TopologyByExample.DoorSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T142 _ _ hn h1 h2)
private theorem clause1336 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TotallySeparatedSpace X) ∨ ¬(TopologyByExample.DoorSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1336 X t h0 h1)))) Or.inl
private theorem satisfies1336 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true), (⟨85, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1336 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1337 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T805 _ _ h1 h2 hn)
private theorem clause1337 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule1337 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1337 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1337 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1338 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.PseudocompactSpace X] :
    ∀ s : Set X, s.Countable → IsCompact (closure s) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T175 _ _ h1 hn inferInstance)
private theorem clause1338 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.PseudocompactSpace X) ∨ (∀ s : Set X, s.Countable → IsCompact (closure s)) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PseudocompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1338 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1338 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1338 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1339 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T667 _ _ h1 h2 hn)
private theorem clause1339 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule1339 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1339 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1339 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1340 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T411 _ _ hn h1 inferInstance)
private theorem clause1340 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.DimAtMostOneSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule1340 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1340 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1340 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1341 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T774 _ _ h1 inferInstance hn)
private theorem clause1341 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.StronglyZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule1341 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1341 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1341 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1342 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologicalSpace.SeparableSpace X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T240 _ _ hn h1 inferInstance)
private theorem clause1342 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr (@rule1342 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1342 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1342 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1343 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [SeqCompactSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T862 _ _ hn h1 inferInstance)
private theorem clause1343 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(SeqCompactSpace X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (SeqCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1343 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1343 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1343 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1344 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [SeqCompactSpace X] :
    TopologyByExample.CoreCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T560 _ _ hn h1 inferInstance)
private theorem clause1344 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(SeqCompactSpace X) ∨ (TopologyByExample.CoreCompactSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (SeqCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1344 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1344 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1344 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1345 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T610 _ _ hn h1 inferInstance)
private theorem clause1345 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h1 ↦ Or.inr (@rule1345 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1345 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1345 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1346 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T290 _ _ h1 hn inferInstance)
private theorem clause1346 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ (SequentialSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h1 ↦ Or.inr (@rule1346 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1346 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1346 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1347 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.WeightAtMostContinuum X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T400 _ _ h1 inferInstance hn)
private theorem clause1347 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ (TopologyByExample.WeightAtMostContinuum X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h1 ↦ Or.inr (@rule1347 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1347 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1347 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1348 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T813 _ _ hn h1 h2)
private theorem clause1348 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h1 ↦ Or.inr (@rule1348 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1348 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1348 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1349 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [SimplyConnectedSpace X] :
    TopologyByExample.EmbeddedArcs.Connected X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T323 _ _ hn h1 inferInstance)
private theorem clause1349 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(SimplyConnectedSpace X) ∨ (TopologyByExample.EmbeddedArcs.Connected X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (SimplyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1349 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1349 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1349 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1350 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T657 _ _ h1 h2 hn)
private theorem clause1350 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .history X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .history X)).elim (fun h1 ↦ Or.inr (@rule1350 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1350 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1350 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1351 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.StronglyZeroDimensionalSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T570 _ _ hn h1 inferInstance)
private theorem clause1351 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.StronglyZeroDimensionalSpace X) ∨ (TopologyByExample.DimAtMostOneSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1351 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1351 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1351 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1352 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TotallySeparatedSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T398 _ _ hn h1 inferInstance)
private theorem clause1352 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.FiniteDimensionalSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1352 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1352 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1352 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1353 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T847 _ _ h1 hn inferInstance)
private theorem clause1353 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1353 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1353 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1353 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1354 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T815 _ _ h1 hn inferInstance)
private theorem clause1354 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1354 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1354 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1354 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1355 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.ZeroSetFSpace X] :
    TopologyByExample.Alpha.Space .four X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T064 _ _ hn h1 inferInstance)
private theorem clause1355 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.ZeroSetFSpace X) ∨ (TopologyByExample.Alpha.Space .four X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ZeroSetFSpace X)).elim (fun h1 ↦ Or.inr (@rule1355 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1355 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1355 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1356 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.ZeroSetFSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T305 _ _ h1 hn inferInstance)
private theorem clause1356 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(TopologyByExample.ZeroSetFSpace X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ZeroSetFSpace X)).elim (fun h1 ↦ Or.inr (@rule1356 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1356 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨140, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1356 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1357 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.finite h1
private theorem clause1357 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .one .sequence X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .one .sequence X)).elim (fun h0 ↦ Or.inr (@rule1357 X t h0)) Or.inl
private theorem satisfies1357 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨141, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1357 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1358 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) [TopologyByExample.Develop.Moore X] :
    LocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T345 _ _ h1 hn inferInstance)
private theorem clause1358 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .one .sequence X) ∨ ¬(TopologyByExample.Develop.Moore X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .one .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Moore X)).elim (fun h1 ↦ Or.inr (@rule1358 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1358 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨141, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1358 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1359 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) [ZeroDimensionalSpace X] :
    TopologyByExample.MetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T624 _ _ h1 hn inferInstance)
private theorem clause1359 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .one .sequence X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.MetacompactSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .one .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1359 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1359 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨141, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1359 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1360 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) [ZeroDimensionalSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T447 _ _ h1 hn inferInstance)
private theorem clause1360 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .one .sequence X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.StronglyCollectionwiseNormalSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .one .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1360 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1360 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨141, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1360 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1361 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.CompactTests.KTwoHausdorff X :=
    TopologyByExample.CompactTests.k1h_k2h
private theorem clause1361 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOneHausdorff X) ∨ (TopologyByExample.CompactTests.KTwoHausdorff X) :=
  (Classical.em (TopologyByExample.CompactTests.KOneHausdorff X)).elim (fun h0 ↦ Or.inr (@rule1361 X t h0)) Or.inl
private theorem satisfies1361 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨142, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1361 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1362 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.CompactTests.k1h_kc
private theorem clause1362 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOneHausdorff X) ∨ (TopologyByExample.KCSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOneHausdorff X)).elim (fun h0 ↦ Or.inr (@rule1362 X t h0)) Or.inl
private theorem satisfies1362 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨142, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1362 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1363 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.KCSquare X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r7_1 _ _ inferInstance hn)
private theorem clause1363 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOneHausdorff X) ∨ (TopologyByExample.KCSquare X) :=
  (Classical.em (TopologyByExample.CompactTests.KOneHausdorff X)).elim (fun h0 ↦ Or.inr (@rule1363 X t h0)) Or.inl
private theorem satisfies1363 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨142, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1363 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1364 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] [CompactlyCoherentSpace X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f18_1 _ _ inferInstance inferInstance hn)
private theorem clause1364 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOneHausdorff X) ∨ ¬(CompactlyCoherentSpace X) ∨ (TopologyByExample.ClosedRetracts X) :=
  (Classical.em (TopologyByExample.CompactTests.KOneHausdorff X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactlyCoherentSpace X)).elim (fun h1 ↦ Or.inr (@rule1364 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1364 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨142, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1364 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1365 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] [WeaklyLocallyCompactSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f17_1 _ _ inferInstance inferInstance hn)
private theorem clause1365 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KOneHausdorff X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (TopologyByExample.LocallyHausdorffSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KOneHausdorff X)).elim (fun h0 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1365 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1365 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨142, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1365 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1366 (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    DiscreteTopology X :=
    TopologyByExample.CompactTests.anticompact_discrete
private theorem clause1366 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyCoherentSpace X) ∨ ¬(TopologyByExample.AnticompactSpace X) ∨ ¬(T1Space X) ∨ (DiscreteTopology X) :=
  (Classical.em (CompactlyCoherentSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AnticompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr (@rule1366 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1366 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨143, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1366 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1367 (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    TopologyByExample.CompactTests.KOmega false X :=
    TopologyByExample.CompactTests.one_hemi_omega
private theorem clause1367 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyCoherentSpace X) ∨ ¬(TopologyByExample.CompactTests.Hemicompact X) ∨ (TopologyByExample.CompactTests.KOmega false X) :=
  (Classical.em (CompactlyCoherentSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.Hemicompact X)).elim (fun h1 ↦ Or.inr (@rule1367 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1367 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨143, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1367 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1368 (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.one_three
private theorem clause1368 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyCoherentSpace X) ∨ ¬(TopologyByExample.CompactTests.KOneHausdorff X) ∨ (TopologyByExample.CompactTests.KThree X) :=
  (Classical.em (CompactlyCoherentSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOneHausdorff X)).elim (fun h1 ↦ Or.inr (@rule1368 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1368 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨143, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1368 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1369 (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.KCSquare X] :
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T206 _ _ hn inferInstance inferInstance)
private theorem clause1369 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyCoherentSpace X) ∨ ¬(TopologyByExample.KCSquare X) ∨ (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) :=
  (Classical.em (CompactlyCoherentSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSquare X)).elim (fun h1 ↦ Or.inr (@rule1369 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1369 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨143, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1369 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1370 (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.SubmetrizableSpace X] :
    SequentialSpace X :=
    TopologyByExample.CompactTests.one_submetric_seq
private theorem clause1370 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyCoherentSpace X) ∨ ¬(TopologyByExample.SubmetrizableSpace X) ∨ (SequentialSpace X) :=
  (Classical.em (CompactlyCoherentSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SubmetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1370 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1370 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨143, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1370 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1371 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KTwoHausdorff X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.CompactTests.k2h_us
private theorem clause1371 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KTwoHausdorff X) ∨ (TopologyByExample.UniqueSequentialLimitsSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KTwoHausdorff X)).elim (fun h0 ↦ Or.inr (@rule1371 X t h0)) Or.inl
private theorem satisfies1371 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨144, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1371 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1372 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KTwoHausdorff X] [CompactlyGeneratedSpace X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f19_1 _ _ inferInstance inferInstance hn)
private theorem clause1372 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KTwoHausdorff X) ∨ ¬(CompactlyGeneratedSpace X) ∨ (TopologyByExample.ClosedRetracts X) :=
  (Classical.em (TopologyByExample.CompactTests.KTwoHausdorff X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactlyGeneratedSpace X)).elim (fun h1 ↦ Or.inr (@rule1372 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1372 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨144, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1372 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1373 (X : Type u) [TopologicalSpace X] [CompactlyGeneratedSpace X] :
    CompactlyCoherentSpace X :=
    TopologyByExample.CompactTests.two_one
private theorem clause1373 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyGeneratedSpace X) ∨ (CompactlyCoherentSpace X) :=
  (Classical.em (CompactlyGeneratedSpace X)).elim (fun h0 ↦ Or.inr (@rule1373 X t h0)) Or.inl
private theorem satisfies1373 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨145, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1373 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1374 (X : Type u) [TopologicalSpace X] [CompactlyGeneratedSpace X] [TopologyByExample.KCSquare X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T050 _ _ hn inferInstance inferInstance)
private theorem clause1374 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyGeneratedSpace X) ∨ ¬(TopologyByExample.KCSquare X) ∨ (TopologyByExample.ClosedRetracts X) :=
  (Classical.em (CompactlyGeneratedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSquare X)).elim (fun h1 ↦ Or.inr (@rule1374 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1374 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨145, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1374 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1375 (X : Type u) [TopologicalSpace X] [CompactlyGeneratedSpace X] [TopologyByExample.StronglyKCSpace X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T200 _ _ hn inferInstance inferInstance)
private theorem clause1375 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyGeneratedSpace X) ∨ ¬(TopologyByExample.StronglyKCSpace X) ∨ (TopologyByExample.ClosedRetracts X) :=
  (Classical.em (CompactlyGeneratedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyKCSpace X)).elim (fun h1 ↦ Or.inr (@rule1375 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1375 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨145, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1375 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1376 (X : Type u) [TopologicalSpace X] [CompactlyGeneratedSpace X] [TopologyByExample.WeakHausdorffSpace X] :
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X :=
    TopologyByExample.cgwh_of_compactlyGenerated_weakHausdorff
private theorem clause1376 (X : Type u) [t : TopologicalSpace X] : ¬(CompactlyGeneratedSpace X) ∨ ¬(TopologyByExample.WeakHausdorffSpace X) ∨ (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) :=
  (Classical.em (CompactlyGeneratedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeakHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule1376 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1376 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨145, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1376 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1377 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KThree X] :
    CompactlyGeneratedSpace X :=
    TopologyByExample.CompactTests.three_two
private theorem clause1377 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CompactTests.KThree X) ∨ (CompactlyGeneratedSpace X) :=
  (Classical.em (TopologyByExample.CompactTests.KThree X)).elim (fun h0 ↦ Or.inr (@rule1377 X t h0)) Or.inl
private theorem satisfies1377 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨146, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1377 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1378 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] [PrespectralSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_kcSpace_of_prespectral
private theorem clause1378 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.KCSpace X) ∨ ¬(PrespectralSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.KCSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PrespectralSpace X)).elim (fun h1 ↦ Or.inr (@rule1378 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1378 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨147, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1378 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1379 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.coherentSpace_of_kcSpace
private theorem clause1379 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.KCSpace X) ∨ (TopologyByExample.CoherentSpace X) :=
  (Classical.em (TopologyByExample.KCSpace X)).elim (fun h0 ↦ Or.inr (@rule1379 X t h0)) Or.inl
private theorem satisfies1379 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨147, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1379 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1380 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace
private theorem clause1380 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.KCSpace X) ∨ (TopologyByExample.UniqueSequentialLimitsSpace X) :=
  (Classical.em (TopologyByExample.KCSpace X)).elim (fun h0 ↦ Or.inr (@rule1380 X t h0)) Or.inl
private theorem satisfies1380 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨147, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1380 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1381 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.wellFilteredSpace_of_kcSpace
private theorem clause1381 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.KCSpace X) ∨ (TopologyByExample.WellFilteredSpace X) :=
  (Classical.em (TopologyByExample.KCSpace X)).elim (fun h0 ↦ Or.inr (@rule1381 X t h0)) Or.inl
private theorem satisfies1381 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨147, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1381 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1382 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] [HereditarilyLindelofSpace X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_kc_hereditarilyLindelof
private theorem clause1382 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.KCSpace X) ∨ ¬(HereditarilyLindelofSpace X) ∨ (TopologyByExample.StronglyKCSpace X) :=
  (Classical.em (TopologyByExample.KCSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (HereditarilyLindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule1382 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1382 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨147, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1382 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1383 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.WeakHausdorffSpace X :=
    TopologyByExample.weakHausdorff_of_kc
private theorem clause1383 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.KCSpace X) ∨ (TopologyByExample.WeakHausdorffSpace X) :=
  (Classical.em (TopologyByExample.KCSpace X)).elim (fun h0 ↦ Or.inr (@rule1383 X t h0)) Or.inl
private theorem satisfies1383 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨147, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1383 X))
private theorem chunk0 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 1038 ≤ i.val) (hhi : i.val < 1166) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 1102 then if h1 : i.val < 1070 then if h2 : i.val < 1054 then if h3 : i.val < 1046 then if h4 : i.val < 1042 then if h5 : i.val < 1040 then if h6 : i.val < 1039 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨1038, of_decide_eq_true rfl⟩).symm (satisfies1038 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1039, of_decide_eq_true rfl⟩).symm (satisfies1039 X) else if h6 : i.val < 1041 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1040, of_decide_eq_true rfl⟩).symm (satisfies1040 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1041, of_decide_eq_true rfl⟩).symm (satisfies1041 X) else if h5 : i.val < 1044 then if h6 : i.val < 1043 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1042, of_decide_eq_true rfl⟩).symm (satisfies1042 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1043, of_decide_eq_true rfl⟩).symm (satisfies1043 X) else if h6 : i.val < 1045 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1044, of_decide_eq_true rfl⟩).symm (satisfies1044 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1045, of_decide_eq_true rfl⟩).symm (satisfies1045 X) else if h4 : i.val < 1050 then if h5 : i.val < 1048 then if h6 : i.val < 1047 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1046, of_decide_eq_true rfl⟩).symm (satisfies1046 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1047, of_decide_eq_true rfl⟩).symm (satisfies1047 X) else if h6 : i.val < 1049 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1048, of_decide_eq_true rfl⟩).symm (satisfies1048 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1049, of_decide_eq_true rfl⟩).symm (satisfies1049 X) else if h5 : i.val < 1052 then if h6 : i.val < 1051 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1050, of_decide_eq_true rfl⟩).symm (satisfies1050 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1051, of_decide_eq_true rfl⟩).symm (satisfies1051 X) else if h6 : i.val < 1053 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1052, of_decide_eq_true rfl⟩).symm (satisfies1052 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1053, of_decide_eq_true rfl⟩).symm (satisfies1053 X) else if h3 : i.val < 1062 then if h4 : i.val < 1058 then if h5 : i.val < 1056 then if h6 : i.val < 1055 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1054, of_decide_eq_true rfl⟩).symm (satisfies1054 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1055, of_decide_eq_true rfl⟩).symm (satisfies1055 X) else if h6 : i.val < 1057 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1056, of_decide_eq_true rfl⟩).symm (satisfies1056 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1057, of_decide_eq_true rfl⟩).symm (satisfies1057 X) else if h5 : i.val < 1060 then if h6 : i.val < 1059 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1058, of_decide_eq_true rfl⟩).symm (satisfies1058 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1059, of_decide_eq_true rfl⟩).symm (satisfies1059 X) else if h6 : i.val < 1061 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1060, of_decide_eq_true rfl⟩).symm (satisfies1060 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1061, of_decide_eq_true rfl⟩).symm (satisfies1061 X) else if h4 : i.val < 1066 then if h5 : i.val < 1064 then if h6 : i.val < 1063 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1062, of_decide_eq_true rfl⟩).symm (satisfies1062 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1063, of_decide_eq_true rfl⟩).symm (satisfies1063 X) else if h6 : i.val < 1065 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1064, of_decide_eq_true rfl⟩).symm (satisfies1064 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1065, of_decide_eq_true rfl⟩).symm (satisfies1065 X) else if h5 : i.val < 1068 then if h6 : i.val < 1067 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1066, of_decide_eq_true rfl⟩).symm (satisfies1066 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1067, of_decide_eq_true rfl⟩).symm (satisfies1067 X) else if h6 : i.val < 1069 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1068, of_decide_eq_true rfl⟩).symm (satisfies1068 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1069, of_decide_eq_true rfl⟩).symm (satisfies1069 X) else if h2 : i.val < 1086 then if h3 : i.val < 1078 then if h4 : i.val < 1074 then if h5 : i.val < 1072 then if h6 : i.val < 1071 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨1070, of_decide_eq_true rfl⟩).symm (satisfies1070 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1071, of_decide_eq_true rfl⟩).symm (satisfies1071 X) else if h6 : i.val < 1073 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1072, of_decide_eq_true rfl⟩).symm (satisfies1072 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1073, of_decide_eq_true rfl⟩).symm (satisfies1073 X) else if h5 : i.val < 1076 then if h6 : i.val < 1075 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1074, of_decide_eq_true rfl⟩).symm (satisfies1074 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1075, of_decide_eq_true rfl⟩).symm (satisfies1075 X) else if h6 : i.val < 1077 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1076, of_decide_eq_true rfl⟩).symm (satisfies1076 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1077, of_decide_eq_true rfl⟩).symm (satisfies1077 X) else if h4 : i.val < 1082 then if h5 : i.val < 1080 then if h6 : i.val < 1079 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1078, of_decide_eq_true rfl⟩).symm (satisfies1078 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1079, of_decide_eq_true rfl⟩).symm (satisfies1079 X) else if h6 : i.val < 1081 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1080, of_decide_eq_true rfl⟩).symm (satisfies1080 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1081, of_decide_eq_true rfl⟩).symm (satisfies1081 X) else if h5 : i.val < 1084 then if h6 : i.val < 1083 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1082, of_decide_eq_true rfl⟩).symm (satisfies1082 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1083, of_decide_eq_true rfl⟩).symm (satisfies1083 X) else if h6 : i.val < 1085 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1084, of_decide_eq_true rfl⟩).symm (satisfies1084 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1085, of_decide_eq_true rfl⟩).symm (satisfies1085 X) else if h3 : i.val < 1094 then if h4 : i.val < 1090 then if h5 : i.val < 1088 then if h6 : i.val < 1087 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1086, of_decide_eq_true rfl⟩).symm (satisfies1086 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1087, of_decide_eq_true rfl⟩).symm (satisfies1087 X) else if h6 : i.val < 1089 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1088, of_decide_eq_true rfl⟩).symm (satisfies1088 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1089, of_decide_eq_true rfl⟩).symm (satisfies1089 X) else if h5 : i.val < 1092 then if h6 : i.val < 1091 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1090, of_decide_eq_true rfl⟩).symm (satisfies1090 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1091, of_decide_eq_true rfl⟩).symm (satisfies1091 X) else if h6 : i.val < 1093 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1092, of_decide_eq_true rfl⟩).symm (satisfies1092 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1093, of_decide_eq_true rfl⟩).symm (satisfies1093 X) else if h4 : i.val < 1098 then if h5 : i.val < 1096 then if h6 : i.val < 1095 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1094, of_decide_eq_true rfl⟩).symm (satisfies1094 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1095, of_decide_eq_true rfl⟩).symm (satisfies1095 X) else if h6 : i.val < 1097 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1096, of_decide_eq_true rfl⟩).symm (satisfies1096 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1097, of_decide_eq_true rfl⟩).symm (satisfies1097 X) else if h5 : i.val < 1100 then if h6 : i.val < 1099 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1098, of_decide_eq_true rfl⟩).symm (satisfies1098 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1099, of_decide_eq_true rfl⟩).symm (satisfies1099 X) else if h6 : i.val < 1101 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1100, of_decide_eq_true rfl⟩).symm (satisfies1100 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨1101, of_decide_eq_true rfl⟩).symm (satisfies1101 X) else if h1 : i.val < 1134 then if h2 : i.val < 1118 then if h3 : i.val < 1110 then if h4 : i.val < 1106 then if h5 : i.val < 1104 then if h6 : i.val < 1103 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨1102, of_decide_eq_true rfl⟩).symm (satisfies1102 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1103, of_decide_eq_true rfl⟩).symm (satisfies1103 X) else if h6 : i.val < 1105 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1104, of_decide_eq_true rfl⟩).symm (satisfies1104 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1105, of_decide_eq_true rfl⟩).symm (satisfies1105 X) else if h5 : i.val < 1108 then if h6 : i.val < 1107 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1106, of_decide_eq_true rfl⟩).symm (satisfies1106 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1107, of_decide_eq_true rfl⟩).symm (satisfies1107 X) else if h6 : i.val < 1109 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1108, of_decide_eq_true rfl⟩).symm (satisfies1108 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1109, of_decide_eq_true rfl⟩).symm (satisfies1109 X) else if h4 : i.val < 1114 then if h5 : i.val < 1112 then if h6 : i.val < 1111 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1110, of_decide_eq_true rfl⟩).symm (satisfies1110 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1111, of_decide_eq_true rfl⟩).symm (satisfies1111 X) else if h6 : i.val < 1113 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1112, of_decide_eq_true rfl⟩).symm (satisfies1112 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1113, of_decide_eq_true rfl⟩).symm (satisfies1113 X) else if h5 : i.val < 1116 then if h6 : i.val < 1115 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1114, of_decide_eq_true rfl⟩).symm (satisfies1114 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1115, of_decide_eq_true rfl⟩).symm (satisfies1115 X) else if h6 : i.val < 1117 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1116, of_decide_eq_true rfl⟩).symm (satisfies1116 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1117, of_decide_eq_true rfl⟩).symm (satisfies1117 X) else if h3 : i.val < 1126 then if h4 : i.val < 1122 then if h5 : i.val < 1120 then if h6 : i.val < 1119 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1118, of_decide_eq_true rfl⟩).symm (satisfies1118 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1119, of_decide_eq_true rfl⟩).symm (satisfies1119 X) else if h6 : i.val < 1121 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1120, of_decide_eq_true rfl⟩).symm (satisfies1120 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1121, of_decide_eq_true rfl⟩).symm (satisfies1121 X) else if h5 : i.val < 1124 then if h6 : i.val < 1123 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1122, of_decide_eq_true rfl⟩).symm (satisfies1122 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1123, of_decide_eq_true rfl⟩).symm (satisfies1123 X) else if h6 : i.val < 1125 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1124, of_decide_eq_true rfl⟩).symm (satisfies1124 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1125, of_decide_eq_true rfl⟩).symm (satisfies1125 X) else if h4 : i.val < 1130 then if h5 : i.val < 1128 then if h6 : i.val < 1127 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1126, of_decide_eq_true rfl⟩).symm (satisfies1126 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1127, of_decide_eq_true rfl⟩).symm (satisfies1127 X) else if h6 : i.val < 1129 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1128, of_decide_eq_true rfl⟩).symm (satisfies1128 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1129, of_decide_eq_true rfl⟩).symm (satisfies1129 X) else if h5 : i.val < 1132 then if h6 : i.val < 1131 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1130, of_decide_eq_true rfl⟩).symm (satisfies1130 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1131, of_decide_eq_true rfl⟩).symm (satisfies1131 X) else if h6 : i.val < 1133 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1132, of_decide_eq_true rfl⟩).symm (satisfies1132 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1133, of_decide_eq_true rfl⟩).symm (satisfies1133 X) else if h2 : i.val < 1150 then if h3 : i.val < 1142 then if h4 : i.val < 1138 then if h5 : i.val < 1136 then if h6 : i.val < 1135 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨1134, of_decide_eq_true rfl⟩).symm (satisfies1134 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1135, of_decide_eq_true rfl⟩).symm (satisfies1135 X) else if h6 : i.val < 1137 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1136, of_decide_eq_true rfl⟩).symm (satisfies1136 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1137, of_decide_eq_true rfl⟩).symm (satisfies1137 X) else if h5 : i.val < 1140 then if h6 : i.val < 1139 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1138, of_decide_eq_true rfl⟩).symm (satisfies1138 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1139, of_decide_eq_true rfl⟩).symm (satisfies1139 X) else if h6 : i.val < 1141 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1140, of_decide_eq_true rfl⟩).symm (satisfies1140 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1141, of_decide_eq_true rfl⟩).symm (satisfies1141 X) else if h4 : i.val < 1146 then if h5 : i.val < 1144 then if h6 : i.val < 1143 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1142, of_decide_eq_true rfl⟩).symm (satisfies1142 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1143, of_decide_eq_true rfl⟩).symm (satisfies1143 X) else if h6 : i.val < 1145 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1144, of_decide_eq_true rfl⟩).symm (satisfies1144 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1145, of_decide_eq_true rfl⟩).symm (satisfies1145 X) else if h5 : i.val < 1148 then if h6 : i.val < 1147 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1146, of_decide_eq_true rfl⟩).symm (satisfies1146 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1147, of_decide_eq_true rfl⟩).symm (satisfies1147 X) else if h6 : i.val < 1149 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1148, of_decide_eq_true rfl⟩).symm (satisfies1148 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1149, of_decide_eq_true rfl⟩).symm (satisfies1149 X) else if h3 : i.val < 1158 then if h4 : i.val < 1154 then if h5 : i.val < 1152 then if h6 : i.val < 1151 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1150, of_decide_eq_true rfl⟩).symm (satisfies1150 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1151, of_decide_eq_true rfl⟩).symm (satisfies1151 X) else if h6 : i.val < 1153 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1152, of_decide_eq_true rfl⟩).symm (satisfies1152 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1153, of_decide_eq_true rfl⟩).symm (satisfies1153 X) else if h5 : i.val < 1156 then if h6 : i.val < 1155 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1154, of_decide_eq_true rfl⟩).symm (satisfies1154 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1155, of_decide_eq_true rfl⟩).symm (satisfies1155 X) else if h6 : i.val < 1157 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1156, of_decide_eq_true rfl⟩).symm (satisfies1156 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1157, of_decide_eq_true rfl⟩).symm (satisfies1157 X) else if h4 : i.val < 1162 then if h5 : i.val < 1160 then if h6 : i.val < 1159 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1158, of_decide_eq_true rfl⟩).symm (satisfies1158 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1159, of_decide_eq_true rfl⟩).symm (satisfies1159 X) else if h6 : i.val < 1161 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1160, of_decide_eq_true rfl⟩).symm (satisfies1160 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1161, of_decide_eq_true rfl⟩).symm (satisfies1161 X) else if h5 : i.val < 1164 then if h6 : i.val < 1163 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1162, of_decide_eq_true rfl⟩).symm (satisfies1162 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1163, of_decide_eq_true rfl⟩).symm (satisfies1163 X) else if h6 : i.val < 1165 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1164, of_decide_eq_true rfl⟩).symm (satisfies1164 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨1165, of_decide_eq_true rfl⟩).symm (satisfies1165 X)
private theorem chunk1 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 1166 ≤ i.val) (hhi : i.val < 1294) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 1230 then if h1 : i.val < 1198 then if h2 : i.val < 1182 then if h3 : i.val < 1174 then if h4 : i.val < 1170 then if h5 : i.val < 1168 then if h6 : i.val < 1167 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨1166, of_decide_eq_true rfl⟩).symm (satisfies1166 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1167, of_decide_eq_true rfl⟩).symm (satisfies1167 X) else if h6 : i.val < 1169 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1168, of_decide_eq_true rfl⟩).symm (satisfies1168 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1169, of_decide_eq_true rfl⟩).symm (satisfies1169 X) else if h5 : i.val < 1172 then if h6 : i.val < 1171 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1170, of_decide_eq_true rfl⟩).symm (satisfies1170 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1171, of_decide_eq_true rfl⟩).symm (satisfies1171 X) else if h6 : i.val < 1173 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1172, of_decide_eq_true rfl⟩).symm (satisfies1172 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1173, of_decide_eq_true rfl⟩).symm (satisfies1173 X) else if h4 : i.val < 1178 then if h5 : i.val < 1176 then if h6 : i.val < 1175 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1174, of_decide_eq_true rfl⟩).symm (satisfies1174 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1175, of_decide_eq_true rfl⟩).symm (satisfies1175 X) else if h6 : i.val < 1177 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1176, of_decide_eq_true rfl⟩).symm (satisfies1176 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1177, of_decide_eq_true rfl⟩).symm (satisfies1177 X) else if h5 : i.val < 1180 then if h6 : i.val < 1179 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1178, of_decide_eq_true rfl⟩).symm (satisfies1178 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1179, of_decide_eq_true rfl⟩).symm (satisfies1179 X) else if h6 : i.val < 1181 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1180, of_decide_eq_true rfl⟩).symm (satisfies1180 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1181, of_decide_eq_true rfl⟩).symm (satisfies1181 X) else if h3 : i.val < 1190 then if h4 : i.val < 1186 then if h5 : i.val < 1184 then if h6 : i.val < 1183 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1182, of_decide_eq_true rfl⟩).symm (satisfies1182 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1183, of_decide_eq_true rfl⟩).symm (satisfies1183 X) else if h6 : i.val < 1185 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1184, of_decide_eq_true rfl⟩).symm (satisfies1184 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1185, of_decide_eq_true rfl⟩).symm (satisfies1185 X) else if h5 : i.val < 1188 then if h6 : i.val < 1187 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1186, of_decide_eq_true rfl⟩).symm (satisfies1186 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1187, of_decide_eq_true rfl⟩).symm (satisfies1187 X) else if h6 : i.val < 1189 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1188, of_decide_eq_true rfl⟩).symm (satisfies1188 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1189, of_decide_eq_true rfl⟩).symm (satisfies1189 X) else if h4 : i.val < 1194 then if h5 : i.val < 1192 then if h6 : i.val < 1191 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1190, of_decide_eq_true rfl⟩).symm (satisfies1190 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1191, of_decide_eq_true rfl⟩).symm (satisfies1191 X) else if h6 : i.val < 1193 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1192, of_decide_eq_true rfl⟩).symm (satisfies1192 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1193, of_decide_eq_true rfl⟩).symm (satisfies1193 X) else if h5 : i.val < 1196 then if h6 : i.val < 1195 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1194, of_decide_eq_true rfl⟩).symm (satisfies1194 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1195, of_decide_eq_true rfl⟩).symm (satisfies1195 X) else if h6 : i.val < 1197 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1196, of_decide_eq_true rfl⟩).symm (satisfies1196 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1197, of_decide_eq_true rfl⟩).symm (satisfies1197 X) else if h2 : i.val < 1214 then if h3 : i.val < 1206 then if h4 : i.val < 1202 then if h5 : i.val < 1200 then if h6 : i.val < 1199 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨1198, of_decide_eq_true rfl⟩).symm (satisfies1198 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1199, of_decide_eq_true rfl⟩).symm (satisfies1199 X) else if h6 : i.val < 1201 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1200, of_decide_eq_true rfl⟩).symm (satisfies1200 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1201, of_decide_eq_true rfl⟩).symm (satisfies1201 X) else if h5 : i.val < 1204 then if h6 : i.val < 1203 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1202, of_decide_eq_true rfl⟩).symm (satisfies1202 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1203, of_decide_eq_true rfl⟩).symm (satisfies1203 X) else if h6 : i.val < 1205 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1204, of_decide_eq_true rfl⟩).symm (satisfies1204 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1205, of_decide_eq_true rfl⟩).symm (satisfies1205 X) else if h4 : i.val < 1210 then if h5 : i.val < 1208 then if h6 : i.val < 1207 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1206, of_decide_eq_true rfl⟩).symm (satisfies1206 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1207, of_decide_eq_true rfl⟩).symm (satisfies1207 X) else if h6 : i.val < 1209 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1208, of_decide_eq_true rfl⟩).symm (satisfies1208 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1209, of_decide_eq_true rfl⟩).symm (satisfies1209 X) else if h5 : i.val < 1212 then if h6 : i.val < 1211 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1210, of_decide_eq_true rfl⟩).symm (satisfies1210 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1211, of_decide_eq_true rfl⟩).symm (satisfies1211 X) else if h6 : i.val < 1213 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1212, of_decide_eq_true rfl⟩).symm (satisfies1212 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1213, of_decide_eq_true rfl⟩).symm (satisfies1213 X) else if h3 : i.val < 1222 then if h4 : i.val < 1218 then if h5 : i.val < 1216 then if h6 : i.val < 1215 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1214, of_decide_eq_true rfl⟩).symm (satisfies1214 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1215, of_decide_eq_true rfl⟩).symm (satisfies1215 X) else if h6 : i.val < 1217 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1216, of_decide_eq_true rfl⟩).symm (satisfies1216 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1217, of_decide_eq_true rfl⟩).symm (satisfies1217 X) else if h5 : i.val < 1220 then if h6 : i.val < 1219 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1218, of_decide_eq_true rfl⟩).symm (satisfies1218 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1219, of_decide_eq_true rfl⟩).symm (satisfies1219 X) else if h6 : i.val < 1221 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1220, of_decide_eq_true rfl⟩).symm (satisfies1220 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1221, of_decide_eq_true rfl⟩).symm (satisfies1221 X) else if h4 : i.val < 1226 then if h5 : i.val < 1224 then if h6 : i.val < 1223 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1222, of_decide_eq_true rfl⟩).symm (satisfies1222 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1223, of_decide_eq_true rfl⟩).symm (satisfies1223 X) else if h6 : i.val < 1225 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1224, of_decide_eq_true rfl⟩).symm (satisfies1224 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1225, of_decide_eq_true rfl⟩).symm (satisfies1225 X) else if h5 : i.val < 1228 then if h6 : i.val < 1227 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1226, of_decide_eq_true rfl⟩).symm (satisfies1226 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1227, of_decide_eq_true rfl⟩).symm (satisfies1227 X) else if h6 : i.val < 1229 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1228, of_decide_eq_true rfl⟩).symm (satisfies1228 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨1229, of_decide_eq_true rfl⟩).symm (satisfies1229 X) else if h1 : i.val < 1262 then if h2 : i.val < 1246 then if h3 : i.val < 1238 then if h4 : i.val < 1234 then if h5 : i.val < 1232 then if h6 : i.val < 1231 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨1230, of_decide_eq_true rfl⟩).symm (satisfies1230 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1231, of_decide_eq_true rfl⟩).symm (satisfies1231 X) else if h6 : i.val < 1233 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1232, of_decide_eq_true rfl⟩).symm (satisfies1232 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1233, of_decide_eq_true rfl⟩).symm (satisfies1233 X) else if h5 : i.val < 1236 then if h6 : i.val < 1235 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1234, of_decide_eq_true rfl⟩).symm (satisfies1234 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1235, of_decide_eq_true rfl⟩).symm (satisfies1235 X) else if h6 : i.val < 1237 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1236, of_decide_eq_true rfl⟩).symm (satisfies1236 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1237, of_decide_eq_true rfl⟩).symm (satisfies1237 X) else if h4 : i.val < 1242 then if h5 : i.val < 1240 then if h6 : i.val < 1239 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1238, of_decide_eq_true rfl⟩).symm (satisfies1238 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1239, of_decide_eq_true rfl⟩).symm (satisfies1239 X) else if h6 : i.val < 1241 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1240, of_decide_eq_true rfl⟩).symm (satisfies1240 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1241, of_decide_eq_true rfl⟩).symm (satisfies1241 X) else if h5 : i.val < 1244 then if h6 : i.val < 1243 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1242, of_decide_eq_true rfl⟩).symm (satisfies1242 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1243, of_decide_eq_true rfl⟩).symm (satisfies1243 X) else if h6 : i.val < 1245 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1244, of_decide_eq_true rfl⟩).symm (satisfies1244 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1245, of_decide_eq_true rfl⟩).symm (satisfies1245 X) else if h3 : i.val < 1254 then if h4 : i.val < 1250 then if h5 : i.val < 1248 then if h6 : i.val < 1247 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1246, of_decide_eq_true rfl⟩).symm (satisfies1246 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1247, of_decide_eq_true rfl⟩).symm (satisfies1247 X) else if h6 : i.val < 1249 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1248, of_decide_eq_true rfl⟩).symm (satisfies1248 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1249, of_decide_eq_true rfl⟩).symm (satisfies1249 X) else if h5 : i.val < 1252 then if h6 : i.val < 1251 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1250, of_decide_eq_true rfl⟩).symm (satisfies1250 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1251, of_decide_eq_true rfl⟩).symm (satisfies1251 X) else if h6 : i.val < 1253 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1252, of_decide_eq_true rfl⟩).symm (satisfies1252 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1253, of_decide_eq_true rfl⟩).symm (satisfies1253 X) else if h4 : i.val < 1258 then if h5 : i.val < 1256 then if h6 : i.val < 1255 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1254, of_decide_eq_true rfl⟩).symm (satisfies1254 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1255, of_decide_eq_true rfl⟩).symm (satisfies1255 X) else if h6 : i.val < 1257 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1256, of_decide_eq_true rfl⟩).symm (satisfies1256 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1257, of_decide_eq_true rfl⟩).symm (satisfies1257 X) else if h5 : i.val < 1260 then if h6 : i.val < 1259 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1258, of_decide_eq_true rfl⟩).symm (satisfies1258 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1259, of_decide_eq_true rfl⟩).symm (satisfies1259 X) else if h6 : i.val < 1261 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1260, of_decide_eq_true rfl⟩).symm (satisfies1260 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1261, of_decide_eq_true rfl⟩).symm (satisfies1261 X) else if h2 : i.val < 1278 then if h3 : i.val < 1270 then if h4 : i.val < 1266 then if h5 : i.val < 1264 then if h6 : i.val < 1263 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨1262, of_decide_eq_true rfl⟩).symm (satisfies1262 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1263, of_decide_eq_true rfl⟩).symm (satisfies1263 X) else if h6 : i.val < 1265 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1264, of_decide_eq_true rfl⟩).symm (satisfies1264 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1265, of_decide_eq_true rfl⟩).symm (satisfies1265 X) else if h5 : i.val < 1268 then if h6 : i.val < 1267 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1266, of_decide_eq_true rfl⟩).symm (satisfies1266 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1267, of_decide_eq_true rfl⟩).symm (satisfies1267 X) else if h6 : i.val < 1269 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1268, of_decide_eq_true rfl⟩).symm (satisfies1268 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1269, of_decide_eq_true rfl⟩).symm (satisfies1269 X) else if h4 : i.val < 1274 then if h5 : i.val < 1272 then if h6 : i.val < 1271 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1270, of_decide_eq_true rfl⟩).symm (satisfies1270 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1271, of_decide_eq_true rfl⟩).symm (satisfies1271 X) else if h6 : i.val < 1273 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1272, of_decide_eq_true rfl⟩).symm (satisfies1272 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1273, of_decide_eq_true rfl⟩).symm (satisfies1273 X) else if h5 : i.val < 1276 then if h6 : i.val < 1275 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1274, of_decide_eq_true rfl⟩).symm (satisfies1274 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1275, of_decide_eq_true rfl⟩).symm (satisfies1275 X) else if h6 : i.val < 1277 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1276, of_decide_eq_true rfl⟩).symm (satisfies1276 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1277, of_decide_eq_true rfl⟩).symm (satisfies1277 X) else if h3 : i.val < 1286 then if h4 : i.val < 1282 then if h5 : i.val < 1280 then if h6 : i.val < 1279 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1278, of_decide_eq_true rfl⟩).symm (satisfies1278 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1279, of_decide_eq_true rfl⟩).symm (satisfies1279 X) else if h6 : i.val < 1281 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1280, of_decide_eq_true rfl⟩).symm (satisfies1280 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1281, of_decide_eq_true rfl⟩).symm (satisfies1281 X) else if h5 : i.val < 1284 then if h6 : i.val < 1283 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1282, of_decide_eq_true rfl⟩).symm (satisfies1282 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1283, of_decide_eq_true rfl⟩).symm (satisfies1283 X) else if h6 : i.val < 1285 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1284, of_decide_eq_true rfl⟩).symm (satisfies1284 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1285, of_decide_eq_true rfl⟩).symm (satisfies1285 X) else if h4 : i.val < 1290 then if h5 : i.val < 1288 then if h6 : i.val < 1287 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1286, of_decide_eq_true rfl⟩).symm (satisfies1286 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1287, of_decide_eq_true rfl⟩).symm (satisfies1287 X) else if h6 : i.val < 1289 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1288, of_decide_eq_true rfl⟩).symm (satisfies1288 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1289, of_decide_eq_true rfl⟩).symm (satisfies1289 X) else if h5 : i.val < 1292 then if h6 : i.val < 1291 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1290, of_decide_eq_true rfl⟩).symm (satisfies1290 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1291, of_decide_eq_true rfl⟩).symm (satisfies1291 X) else if h6 : i.val < 1293 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1292, of_decide_eq_true rfl⟩).symm (satisfies1292 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨1293, of_decide_eq_true rfl⟩).symm (satisfies1293 X)
private theorem chunk2 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 1294 ≤ i.val) (hhi : i.val < 1384) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 1339 then if h1 : i.val < 1316 then if h2 : i.val < 1305 then if h3 : i.val < 1299 then if h4 : i.val < 1296 then if h5 : i.val < 1295 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) hlo) : i = ⟨1294, of_decide_eq_true rfl⟩).symm (satisfies1294 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨1295, of_decide_eq_true rfl⟩).symm (satisfies1295 X) else if h5 : i.val < 1297 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1296, of_decide_eq_true rfl⟩).symm (satisfies1296 X) else if h6 : i.val < 1298 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1297, of_decide_eq_true rfl⟩).symm (satisfies1297 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1298, of_decide_eq_true rfl⟩).symm (satisfies1298 X) else if h4 : i.val < 1302 then if h5 : i.val < 1300 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1299, of_decide_eq_true rfl⟩).symm (satisfies1299 X) else if h6 : i.val < 1301 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1300, of_decide_eq_true rfl⟩).symm (satisfies1300 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1301, of_decide_eq_true rfl⟩).symm (satisfies1301 X) else if h5 : i.val < 1303 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1302, of_decide_eq_true rfl⟩).symm (satisfies1302 X) else if h6 : i.val < 1304 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1303, of_decide_eq_true rfl⟩).symm (satisfies1303 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1304, of_decide_eq_true rfl⟩).symm (satisfies1304 X) else if h3 : i.val < 1310 then if h4 : i.val < 1307 then if h5 : i.val < 1306 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨1305, of_decide_eq_true rfl⟩).symm (satisfies1305 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨1306, of_decide_eq_true rfl⟩).symm (satisfies1306 X) else if h5 : i.val < 1308 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1307, of_decide_eq_true rfl⟩).symm (satisfies1307 X) else if h6 : i.val < 1309 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1308, of_decide_eq_true rfl⟩).symm (satisfies1308 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1309, of_decide_eq_true rfl⟩).symm (satisfies1309 X) else if h4 : i.val < 1313 then if h5 : i.val < 1311 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1310, of_decide_eq_true rfl⟩).symm (satisfies1310 X) else if h6 : i.val < 1312 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1311, of_decide_eq_true rfl⟩).symm (satisfies1311 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1312, of_decide_eq_true rfl⟩).symm (satisfies1312 X) else if h5 : i.val < 1314 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1313, of_decide_eq_true rfl⟩).symm (satisfies1313 X) else if h6 : i.val < 1315 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1314, of_decide_eq_true rfl⟩).symm (satisfies1314 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1315, of_decide_eq_true rfl⟩).symm (satisfies1315 X) else if h2 : i.val < 1327 then if h3 : i.val < 1321 then if h4 : i.val < 1318 then if h5 : i.val < 1317 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨1316, of_decide_eq_true rfl⟩).symm (satisfies1316 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨1317, of_decide_eq_true rfl⟩).symm (satisfies1317 X) else if h5 : i.val < 1319 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1318, of_decide_eq_true rfl⟩).symm (satisfies1318 X) else if h6 : i.val < 1320 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1319, of_decide_eq_true rfl⟩).symm (satisfies1319 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1320, of_decide_eq_true rfl⟩).symm (satisfies1320 X) else if h4 : i.val < 1324 then if h5 : i.val < 1322 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1321, of_decide_eq_true rfl⟩).symm (satisfies1321 X) else if h6 : i.val < 1323 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1322, of_decide_eq_true rfl⟩).symm (satisfies1322 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1323, of_decide_eq_true rfl⟩).symm (satisfies1323 X) else if h5 : i.val < 1325 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1324, of_decide_eq_true rfl⟩).symm (satisfies1324 X) else if h6 : i.val < 1326 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1325, of_decide_eq_true rfl⟩).symm (satisfies1325 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1326, of_decide_eq_true rfl⟩).symm (satisfies1326 X) else if h3 : i.val < 1333 then if h4 : i.val < 1330 then if h5 : i.val < 1328 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨1327, of_decide_eq_true rfl⟩).symm (satisfies1327 X) else if h6 : i.val < 1329 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1328, of_decide_eq_true rfl⟩).symm (satisfies1328 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1329, of_decide_eq_true rfl⟩).symm (satisfies1329 X) else if h5 : i.val < 1331 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1330, of_decide_eq_true rfl⟩).symm (satisfies1330 X) else if h6 : i.val < 1332 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1331, of_decide_eq_true rfl⟩).symm (satisfies1331 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1332, of_decide_eq_true rfl⟩).symm (satisfies1332 X) else if h4 : i.val < 1336 then if h5 : i.val < 1334 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1333, of_decide_eq_true rfl⟩).symm (satisfies1333 X) else if h6 : i.val < 1335 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1334, of_decide_eq_true rfl⟩).symm (satisfies1334 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1335, of_decide_eq_true rfl⟩).symm (satisfies1335 X) else if h5 : i.val < 1337 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1336, of_decide_eq_true rfl⟩).symm (satisfies1336 X) else if h6 : i.val < 1338 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1337, of_decide_eq_true rfl⟩).symm (satisfies1337 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨1338, of_decide_eq_true rfl⟩).symm (satisfies1338 X) else if h1 : i.val < 1361 then if h2 : i.val < 1350 then if h3 : i.val < 1344 then if h4 : i.val < 1341 then if h5 : i.val < 1340 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h0)) : i = ⟨1339, of_decide_eq_true rfl⟩).symm (satisfies1339 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨1340, of_decide_eq_true rfl⟩).symm (satisfies1340 X) else if h5 : i.val < 1342 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1341, of_decide_eq_true rfl⟩).symm (satisfies1341 X) else if h6 : i.val < 1343 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1342, of_decide_eq_true rfl⟩).symm (satisfies1342 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1343, of_decide_eq_true rfl⟩).symm (satisfies1343 X) else if h4 : i.val < 1347 then if h5 : i.val < 1345 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1344, of_decide_eq_true rfl⟩).symm (satisfies1344 X) else if h6 : i.val < 1346 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1345, of_decide_eq_true rfl⟩).symm (satisfies1345 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1346, of_decide_eq_true rfl⟩).symm (satisfies1346 X) else if h5 : i.val < 1348 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1347, of_decide_eq_true rfl⟩).symm (satisfies1347 X) else if h6 : i.val < 1349 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1348, of_decide_eq_true rfl⟩).symm (satisfies1348 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1349, of_decide_eq_true rfl⟩).symm (satisfies1349 X) else if h3 : i.val < 1355 then if h4 : i.val < 1352 then if h5 : i.val < 1351 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨1350, of_decide_eq_true rfl⟩).symm (satisfies1350 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨1351, of_decide_eq_true rfl⟩).symm (satisfies1351 X) else if h5 : i.val < 1353 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1352, of_decide_eq_true rfl⟩).symm (satisfies1352 X) else if h6 : i.val < 1354 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1353, of_decide_eq_true rfl⟩).symm (satisfies1353 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1354, of_decide_eq_true rfl⟩).symm (satisfies1354 X) else if h4 : i.val < 1358 then if h5 : i.val < 1356 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1355, of_decide_eq_true rfl⟩).symm (satisfies1355 X) else if h6 : i.val < 1357 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1356, of_decide_eq_true rfl⟩).symm (satisfies1356 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1357, of_decide_eq_true rfl⟩).symm (satisfies1357 X) else if h5 : i.val < 1359 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1358, of_decide_eq_true rfl⟩).symm (satisfies1358 X) else if h6 : i.val < 1360 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1359, of_decide_eq_true rfl⟩).symm (satisfies1359 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1360, of_decide_eq_true rfl⟩).symm (satisfies1360 X) else if h2 : i.val < 1372 then if h3 : i.val < 1366 then if h4 : i.val < 1363 then if h5 : i.val < 1362 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨1361, of_decide_eq_true rfl⟩).symm (satisfies1361 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨1362, of_decide_eq_true rfl⟩).symm (satisfies1362 X) else if h5 : i.val < 1364 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1363, of_decide_eq_true rfl⟩).symm (satisfies1363 X) else if h6 : i.val < 1365 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1364, of_decide_eq_true rfl⟩).symm (satisfies1364 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1365, of_decide_eq_true rfl⟩).symm (satisfies1365 X) else if h4 : i.val < 1369 then if h5 : i.val < 1367 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1366, of_decide_eq_true rfl⟩).symm (satisfies1366 X) else if h6 : i.val < 1368 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1367, of_decide_eq_true rfl⟩).symm (satisfies1367 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1368, of_decide_eq_true rfl⟩).symm (satisfies1368 X) else if h5 : i.val < 1370 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1369, of_decide_eq_true rfl⟩).symm (satisfies1369 X) else if h6 : i.val < 1371 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1370, of_decide_eq_true rfl⟩).symm (satisfies1370 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1371, of_decide_eq_true rfl⟩).symm (satisfies1371 X) else if h3 : i.val < 1378 then if h4 : i.val < 1375 then if h5 : i.val < 1373 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨1372, of_decide_eq_true rfl⟩).symm (satisfies1372 X) else if h6 : i.val < 1374 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1373, of_decide_eq_true rfl⟩).symm (satisfies1373 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1374, of_decide_eq_true rfl⟩).symm (satisfies1374 X) else if h5 : i.val < 1376 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1375, of_decide_eq_true rfl⟩).symm (satisfies1375 X) else if h6 : i.val < 1377 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1376, of_decide_eq_true rfl⟩).symm (satisfies1376 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1377, of_decide_eq_true rfl⟩).symm (satisfies1377 X) else if h4 : i.val < 1381 then if h5 : i.val < 1379 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1378, of_decide_eq_true rfl⟩).symm (satisfies1378 X) else if h6 : i.val < 1380 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1379, of_decide_eq_true rfl⟩).symm (satisfies1379 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1380, of_decide_eq_true rfl⟩).symm (satisfies1380 X) else if h5 : i.val < 1382 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1381, of_decide_eq_true rfl⟩).symm (satisfies1381 X) else if h6 : i.val < 1383 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1382, of_decide_eq_true rfl⟩).symm (satisfies1382 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨1383, of_decide_eq_true rfl⟩).symm (satisfies1383 X)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Clause satisfaction for canonical clauses in `[1038, 1384)`. -/
theorem satisfies_shard (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 1038 ≤ i.val) (hhi : i.val < 1384) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 1166 then chunk0 X i hlo h0 else if h1 : i.val < 1294 then chunk1 X i (Nat.not_lt.mp h0) h1 else chunk2 X i (Nat.not_lt.mp h1) hhi
end TopologyByExample.Generated.StudyTheory.Shard03
