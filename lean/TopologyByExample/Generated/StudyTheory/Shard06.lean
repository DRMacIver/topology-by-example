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
import TopologyByExample.ForbiddenTriples.Cardinals
import TopologyByExample.ForbiddenTriples.GamesCompact
import TopologyByExample.ForbiddenTriples.GamesMenger
import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
import TopologyByExample.ForbiddenTriples.LocalCharts
import TopologyByExample.ForbiddenTriples.LocalPaths
import TopologyByExample.ForbiddenTriples.Separation
import TopologyByExample.ForbiddenTriples.SeparationRadial
import TopologyByExample.ForbiddenTriples.SeparationTransitive
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CardinalityBounds
import TopologyByExample.Theorems.CdhOrbits
import TopologyByExample.Theorems.ClopenHSpace
import TopologyByExample.Theorems.ClopenLocalHomogeneity
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.CoherentBaire
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactBiconnectedObstructions
import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import TopologyByExample.Theorems.CompactInterior
import TopologyByExample.Theorems.CompactScatteredAndT1Biconnected
import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CountableDimensionObstructions
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CuratedHundredResolutions
import TopologyByExample.Theorems.CuratedPruningPass2
import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DispersionCriteria
import TopologyByExample.Theorems.DispersionHomeoFixed
import TopologyByExample.Theorems.DispersionLocallyConnectedObstructions
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.ExtensionHSpace
import TopologyByExample.Theorems.FewerThanContinuum
import TopologyByExample.Theorems.FullNormalSeparable
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.GeneralTopologyDefinitions
import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HarvestedImplications
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HemicompactKOmega
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
import TopologyByExample.Theorems.LiphamObstructionsWave2
import TopologyByExample.Theorems.LiphamObstructionsWave3
import TopologyByExample.Theorems.LocalBaseBounds
import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.OpenProblemTheorems
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PathClasses
import TopologyByExample.Theorems.PathlessDegreeZero
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PropertyCombinations
import TopologyByExample.Theorems.PunctiformActions
import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SampleTrivialResolutions
import TopologyByExample.Theorems.SemimetrizableProperties
import TopologyByExample.Theorems.SeparableCompression
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Theorems.SequentiallyDiscretePSpace
import TopologyByExample.Theorems.SigmaCompactMetacompact
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SizeThreeGapResolutions
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SmallPropertySets
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.StrategicSelectionGames
import TopologyByExample.Theorems.StronglyConnectedCovering
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.T1BiconnectedTPD
import TopologyByExample.Theorems.TargetSpaceClosures
import TopologyByExample.Theorems.TightP
import TopologyByExample.Theorems.TightnessNetworkBounds
import TopologyByExample.Theorems.TorsionLocalOrbits
import TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy
import TopologyByExample.Theorems.TriageBatch5Theorems
import TopologyByExample.Theorems.TriageBatch6Theorems
import TopologyByExample.Theorems.TriageBatch9Theorems
import TopologyByExample.Theorems.TripleSpheres
import TopologyByExample.Theorems.UltranormalAndRealcompact
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WeakConvergence
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Shared study theory proof shard 06 (clauses 2076..2421)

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
namespace TopologyByExample.Generated.StudyTheory.Shard06
universe u
open Set Filter Topology Cardinal
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2076 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TotallySeparatedSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T421 _ _ hn h1 inferInstance)
private theorem clause2076 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.PseudonormalSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule2076 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2076 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2076 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2077 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TotallySeparatedSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T395 _ _ h1 hn inferInstance)
private theorem clause2077 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.StronglyChoquetSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule2077 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2077 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2077 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2078 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.UltrametrizableSpace X] :
    TopologyByExample.ScottTopologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T288 _ _ hn h1 inferInstance)
private theorem clause2078 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∨ ¬(TopologyByExample.UltrametrizableSpace X) ∨ (TopologyByExample.ScottTopologySpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.SemiContractible (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltrametrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule2078 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2078 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨227, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2078 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2079 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] [TopologyByExample.Develop.Semi X] :
    ParacompactSpace X :=
    TopologyByExample.SatD.semi_collectionwiseNormal_paracompact
private theorem clause2079 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CollectionwiseNormalSpace X) ∨ ¬(TopologyByExample.Develop.Semi X) ∨ (ParacompactSpace X) :=
  (Classical.em (TopologyByExample.CollectionwiseNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Semi X)).elim (fun h1 ↦ Or.inr (@rule2079 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2079 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨40, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2079 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2080 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    FirstCountableTopology X :=
    TopologyByExample.Develop.semi_first
private theorem clause2080 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Develop.Semi X) ∨ (FirstCountableTopology X) :=
  (Classical.em (TopologyByExample.Develop.Semi X)).elim (fun h0 ↦ Or.inr (@rule2080 X t h0)) Or.inl
private theorem satisfies2080 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨229, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2080 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2081 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.SatD.semi_gdeltaSpace
private theorem clause2081 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Develop.Semi X) ∨ (TopologyByExample.GDeltaSpace X) :=
  (Classical.em (TopologyByExample.Develop.Semi X)).elim (fun h0 ↦ Or.inr (@rule2081 X t h0)) Or.inl
private theorem satisfies2081 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨229, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2081 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2082 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    TopologyByExample.SubparacompactSpace X :=
    TopologyByExample.SatV2.subparacompact_of_semi
private theorem clause2082 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Develop.Semi X) ∨ (TopologyByExample.SubparacompactSpace X) :=
  (Classical.em (TopologyByExample.Develop.Semi X)).elim (fun h0 ↦ Or.inr (@rule2082 X t h0)) Or.inl
private theorem satisfies2082 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨229, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2082 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2083 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    TopologyByExample.Develop.Symmetrizable X :=
    TopologyByExample.Develop.symm
private theorem clause2083 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Develop.Semi X) ∨ (TopologyByExample.Develop.Symmetrizable X) :=
  (Classical.em (TopologyByExample.Develop.Semi X)).elim (fun h0 ↦ Or.inr (@rule2083 X t h0)) Or.inl
private theorem satisfies2083 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨229, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2083 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2084 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.Develop.Semi X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.SatD.semi_normal_perfectlyNormal
private theorem clause2084 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(TopologyByExample.Develop.Semi X) ∨ (PerfectlyNormalSpace X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Semi X)).elim (fun h1 ↦ Or.inr (@rule2084 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2084 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2084 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2085 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] [SpectralSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T494 _ _ hn inferInstance inferInstance)
private theorem clause2085 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Develop.Semi X) ∨ ¬(SpectralSpace X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.Develop.Semi X)).elim (fun h0 ↦ Or.inr ((Classical.em (SpectralSpace X)).elim (fun h1 ↦ Or.inr (@rule2085 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2085 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨229, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2085 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2086 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T588 _ _ hn inferInstance inferInstance)
private theorem clause2086 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Develop.Semi X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (TopologyByExample.Develop.Semi X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2086 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2086 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨229, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2086 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2087 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.SoberSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T393 _ _ inferInstance hn inferInstance)
private theorem clause2087 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Develop.Semi X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (TopologyByExample.Develop.Semi X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2087 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2087 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨229, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2087 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2088 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Countable X :=
    TopologyByExample.HomeoGroups.separable_cdh_abelian_countable
private theorem clause2088 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ (Countable X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h2 ↦ Or.inr (@rule2088 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2088 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2088 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2089 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Countable X :=
    TopologyByExample.HomeoGroups.separable_cdh_countableHomeo_countable
private theorem clause2089 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ (Countable X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h2 ↦ Or.inr (@rule2089 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2089 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2089 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2090 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    T0Space X :=
    TopologyByExample.separable_cdh_t0Space
private theorem clause2090 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ (T0Space X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule2090 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2090 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2090 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2091 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.separable_cdh_uniquelyHomogeneous_discrete
private theorem clause2091 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h2 ↦ Or.inr (@rule2091 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2091 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2091 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2092 (X : Type u) [TopologicalSpace X] [TopologyByExample.SeparableCompression X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.SeparableCompression.cardinality
private theorem clause2092 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SeparableCompression X) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.SeparableCompression X)).elim (fun h0 ↦ Or.inr (@rule2092 X t h0)) Or.inl
private theorem satisfies2092 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨231, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2092 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2093 (X : Type u) [TopologicalSpace X] [TopologyByExample.SeparableCompression X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.SeparableCompression.submetrizable
private theorem clause2093 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SeparableCompression X) ∨ (TopologyByExample.SubmetrizableSpace X) :=
  (Classical.em (TopologyByExample.SeparableCompression X)).elim (fun h0 ↦ Or.inr (@rule2093 X t h0)) Or.inl
private theorem satisfies2093 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨231, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2093 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2094 (X : Type u) [TopologicalSpace X] [TopologyByExample.SeparableCompression X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T484 _ _ hn inferInstance h2)
private theorem clause2094 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SeparableCompression X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em (TopologyByExample.SeparableCompression X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2094 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2094 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨231, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2094 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2095 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountablePiCharacter X] :
    TopologyByExample.CountablePiWeight X :=
    TopologyByExample.Cardinals.countablePiWeight_of_separable
private theorem clause2095 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(TopologyByExample.CountablePiCharacter X) ∨ (TopologyByExample.CountablePiWeight X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountablePiCharacter X)).elim (fun h1 ↦ Or.inr (@rule2095 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2095 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2095 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2096 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
private theorem clause2096 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(TopologyByExample.FullyT4Space X) ∨ (LindelofSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FullyT4Space X)).elim (fun h1 ↦ Or.inr (@rule2096 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2096 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2096 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2097 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.homogeneousSpace_of_separable_preirreducible_cdh
private theorem clause2097 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ (TopologyByExample.HomogeneousSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h2 ↦ Or.inr (@rule2097 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2097 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2097 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2098 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
private theorem clause2098 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr (@rule2098 X t h0)) Or.inl
private theorem satisfies2098 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2098 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2099 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum :=
    TopologyByExample.SmallDensity.of_separable
private theorem clause2099 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr (@rule2099 X t h0)) Or.inl
private theorem satisfies2099 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2099 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2100 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [LocallyConnectedSpace X] [LindelofSpace X] [TopologyByExample.HomogeneousSpace X] [T1Space X] [Nontrivial X] [TopologyByExample.BiconnectedSpace X] :
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) :=
    TopologyByExample.not_cdh_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
private theorem clause2100 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(LocallyConnectedSpace X) ∨ ¬(LindelofSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(T1Space X) ∨ ¬(Nontrivial X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h4 ↦ Or.inr ((Classical.em (Nontrivial X)).elim (fun h5 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h6 ↦ Or.inr (@rule2100 X t h0 h1 h2 h3 h4 h5 h6)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2100 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) h)) (clause2100 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2101 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [LocallyConnectedSpace X] [LindelofSpace X] [TopologyByExample.HomogeneousSpace X] [T1Space X] [Nontrivial X] [TopologyByExample.BiconnectedSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
private theorem clause2101 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(LocallyConnectedSpace X) ∨ ¬(LindelofSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(T1Space X) ∨ ¬(Nontrivial X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h4 ↦ Or.inr ((Classical.em (Nontrivial X)).elim (fun h5 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h6 ↦ Or.inr (@rule2101 X t h0 h1 h2 h3 h4 h5 h6)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2101 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) h)) (clause2101 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2102 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [LocallyConnectedSpace X] [LindelofSpace X] [T1Space X] [Nontrivial X] [TopologyByExample.BiconnectedSpace X] :
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) :=
    TopologyByExample.not_cdh_of_separable_locallyConnected_lindelof_t1_biconnected
private theorem clause2102 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(LocallyConnectedSpace X) ∨ ¬(LindelofSpace X) ∨ ¬(T1Space X) ∨ ¬(Nontrivial X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (Nontrivial X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h5 ↦ Or.inr (@rule2102 X t h0 h1 h2 h3 h4 h5)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2102 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause2102 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2103 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [LocallyConnectedSpace X] [T1Space X] [Nontrivial X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.homogeneousSpace_of_separable_locallyConnected_t1_biconnected_cdh
private theorem clause2103 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(LocallyConnectedSpace X) ∨ ¬(T1Space X) ∨ ¬(Nontrivial X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ (TopologyByExample.HomogeneousSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (Nontrivial X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h5 ↦ Or.inr (@rule2103 X t h0 h1 h2 h3 h4 h5)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2103 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2103 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2104 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [LocallyConnectedSpace X] [T1Space X] [Nontrivial X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    TopologyByExample.hasCountableDispersionSet_of_separable_locallyConnected_t1_biconnected
private theorem clause2104 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(LocallyConnectedSpace X) ∨ ¬(T1Space X) ∨ ¬(Nontrivial X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (Nontrivial X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h4 ↦ Or.inr (@rule2104 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2104 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2104 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2105 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [LocallyConnectedSpace X] [T1Space X] [Nontrivial X] [TopologyByExample.BiconnectedSpace X] :
    ¬(BaireSpace X) :=
    TopologyByExample.not_baireSpace_of_separable_locallyConnected_t1_biconnected
private theorem clause2105 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(LocallyConnectedSpace X) ∨ ¬(T1Space X) ∨ ¬(Nontrivial X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ ¬(BaireSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (Nontrivial X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h4 ↦ Or.inr (@rule2105 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2105 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause2105 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2106 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.MetacompactSpace X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_metacompactSpace
private theorem clause2106 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(TopologyByExample.MetacompactSpace X) ∨ (LindelofSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.MetacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2106 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2106 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2106 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2107 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
    letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; UniformSpace.secondCountable_of_separable X
private theorem clause2107 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ (SecondCountableTopology X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr (@rule2107 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2107 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2107 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2108 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_separableSpace_of_omegaBounded h2
private theorem clause2108 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∀ s : Set X, s.Countable → IsCompact (closure s)) ∨ (CompactSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ s : Set X, s.Countable → IsCompact (closure s))).elim (fun h1 ↦ Or.inr (@rule2108 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2108 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2108 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2109 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [RegularSpace X] :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.separable_regular_weightAtMostContinuum
private theorem clause2109 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(RegularSpace X) ∨ (TopologyByExample.WeightAtMostContinuum X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr (@rule2109 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2109 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2109 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2110 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [T1Space X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.separable_t1_cdh_torsion_discrete
private theorem clause2110 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule2110 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2110 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2110 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2111 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [T2Space X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_of_separable_t2
private theorem clause2111 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(T2Space X) ∨ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule2111 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2111 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2111 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2112 (X : Type u) [TopologicalSpace X] [SequentialSpace X] [CountablyCompactSpace X] :
    SeqCompactSpace X :=
    inferInstance
private theorem clause2112 (X : Type u) [t : TopologicalSpace X] : ¬(SequentialSpace X) ∨ ¬(CountablyCompactSpace X) ∨ (SeqCompactSpace X) :=
  (Classical.em (SequentialSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CountablyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2112 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2112 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨233, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2112 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2113 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.sequential_countablyTight
private theorem clause2113 (X : Type u) [t : TopologicalSpace X] : ¬(SequentialSpace X) ∨ (TopologyByExample.CountablyTightSpace X) :=
  (Classical.em (SequentialSpace X)).elim (fun h0 ↦ Or.inr (@rule2113 X t h0)) Or.inl
private theorem satisfies2113 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨233, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2113 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2114 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    CompactlyGeneratedSpace X :=
    TopologyByExample.compactlyGenerated_of_sequential
private theorem clause2114 (X : Type u) [t : TopologicalSpace X] : ¬(SequentialSpace X) ∨ (CompactlyGeneratedSpace X) :=
  (Classical.em (SequentialSpace X)).elim (fun h0 ↦ Or.inr (@rule2114 X t h0)) Or.inl
private theorem satisfies2114 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨233, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2114 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2115 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.RadialMore.Pseudo X :=
    TopologyByExample.RadialMore.pseudo_seq
private theorem clause2115 (X : Type u) [t : TopologicalSpace X] : ¬(SequentialSpace X) ∨ (TopologyByExample.RadialMore.Pseudo X) :=
  (Classical.em (SequentialSpace X)).elim (fun h0 ↦ Or.inr (@rule2115 X t h0)) Or.inl
private theorem satisfies2115 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨233, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2115 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2116 (X : Type u) [TopologicalSpace X] [SequentialSpace X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_sequentialSpace_of_not_hasNontrivialConvergentSequence h2
private theorem clause2116 (X : Type u) [t : TopologicalSpace X] : ¬(SequentialSpace X) ∨ (TopologyByExample.HasNontrivialConvergentSequence X) ∨ (AlexandrovDiscrete X) :=
  (Classical.em (SequentialSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasNontrivialConvergentSequence X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2116 X t h0 h1)))) Or.inl
private theorem satisfies2116 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨233, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨7, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2116 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2117 (X : Type u) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace
private theorem clause2117 (X : Type u) [t : TopologicalSpace X] : ¬(SequentialSpace X) ∨ ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (SequentialSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule2117 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2117 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨233, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2117 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2118 (X : Type u) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.ClosedRetracts X :=
    TopologyByExample.sequential_us_closedRetracts
private theorem clause2118 (X : Type u) [t : TopologicalSpace X] : ¬(SequentialSpace X) ∨ ¬(TopologyByExample.UniqueSequentialLimitsSpace X) ∨ (TopologyByExample.ClosedRetracts X) :=
  (Classical.em (SequentialSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniqueSequentialLimitsSpace X)).elim (fun h1 ↦ Or.inr (@rule2118 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2118 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨233, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2118 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2119 (X : Type u) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kcSpace_of_sequentialSpace_uniqueSequentialLimitsSpace
private theorem clause2119 (X : Type u) [t : TopologicalSpace X] : ¬(SequentialSpace X) ∨ ¬(TopologyByExample.UniqueSequentialLimitsSpace X) ∨ (TopologyByExample.KCSpace X) :=
  (Classical.em (SequentialSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniqueSequentialLimitsSpace X)).elim (fun h1 ↦ Or.inr (@rule2119 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2119 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨233, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2119 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2120 (X : Type u) [TopologicalSpace X] [SeqCompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
private theorem clause2120 (X : Type u) [t : TopologicalSpace X] : ¬(SeqCompactSpace X) ∨ (CountablyCompactSpace X) :=
  (Classical.em (SeqCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule2120 X t h0)) Or.inl
private theorem satisfies2120 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨234, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2120 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2121 (X : Type u) [TopologicalSpace X] [SeqCompactSpace X] (h2 : ¬(Finite X)) :
    TopologyByExample.HasNontrivialConvergentSequence X :=
    TopologyByExample.CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence h2
private theorem clause2121 (X : Type u) [t : TopologicalSpace X] : ¬(SeqCompactSpace X) ∨ (Finite X) ∨ (TopologyByExample.HasNontrivialConvergentSequence X) :=
  (Classical.em (SeqCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Finite X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2121 X t h0 h1)))) Or.inl
private theorem satisfies2121 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨125, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2121 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2122 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
private theorem clause2122 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(FrechetUrysohnSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (FrechetUrysohnSpace X)).elim (fun h1 ↦ Or.inr (@rule2122 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2122 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2122 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2123 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [TopologyByExample.GDeltaSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_gdeltaSpace
private theorem clause2123 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.GDeltaSpace X) ∨ (TopologyByExample.AnticompactSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.GDeltaSpace X)).elim (fun h1 ↦ Or.inr (@rule2123 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2123 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2123 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2124 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [HereditarilyLindelofSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace
private theorem clause2124 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(HereditarilyLindelofSpace X) ∨ (TopologyByExample.AnticompactSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (HereditarilyLindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule2124 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2124 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2124 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2125 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
private theorem clause2125 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr (@rule2125 X t h0)) Or.inl
private theorem satisfies2125 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause2125 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2126 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace
private theorem clause2126 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr (@rule2126 X t h0)) Or.inl
private theorem satisfies2126 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2126 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2127 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace
private theorem clause2127 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ (TopologyByExample.UniqueSequentialLimitsSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr (@rule2127 X t h0)) Or.inl
private theorem satisfies2127 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2127 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2128 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.PSpace X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.SequentiallyDiscreteSpace.pSpace_of_orderTopology
private theorem clause2128 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.PSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr (@rule2128 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2128 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2128 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2129 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [TopologyByExample.RadialSpace X] :
    TopologyByExample.PSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.pSpace_of_radialSpace
private theorem clause2129 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.RadialSpace X) ∨ (TopologyByExample.PSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RadialSpace X)).elim (fun h1 ↦ Or.inr (@rule2129 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2129 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2129 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2130 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace
private theorem clause2130 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.AnticompactSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule2130 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2130 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2130 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2131 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [SeqCompactSpace X] :
    Finite X :=
    TopologyByExample.SequentiallyDiscreteSpace.finite
private theorem clause2131 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(SeqCompactSpace X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SeqCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2131 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2131 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2131 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2132 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_submetrizableSpace
private theorem clause2132 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.SubmetrizableSpace X) ∨ (TopologyByExample.AnticompactSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SubmetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule2132 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2132 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2132 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2133 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T845 _ _ hn inferInstance h2)
private theorem clause2133 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2133 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2133 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2133 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2134 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CoreCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T401 _ _ hn inferInstance h2)
private theorem clause2134 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.CoreCompactSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2134 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2134 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2134 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2135 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T593 _ _ hn inferInstance h2)
private theorem clause2135 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2135 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2135 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2135 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2136 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T187 _ _ hn inferInstance h2)
private theorem clause2136 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2136 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2136 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2136 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2137 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CountablyMetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T571 _ _ hn inferInstance h2)
private theorem clause2137 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.CountablyMetacompactSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2137 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2137 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2137 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2138 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.DoorSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T453 _ _ hn inferInstance h2)
private theorem clause2138 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.DoorSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2138 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2138 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2138 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2139 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    CompactlyGeneratedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T529 _ _ hn inferInstance h2)
private theorem clause2139 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (CompactlyGeneratedSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2139 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2139 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2139 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2140 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    LocallyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T233 _ _ hn inferInstance h2)
private theorem clause2140 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2140 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2140 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2140 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2141 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(TopologyByExample.ContainsBetaNat X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T194 _ _ hn inferInstance h2)
private theorem clause2141 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(TopologyByExample.ContainsBetaNat X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2141 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2141 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2141 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2142 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ParaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T374 _ _ hn inferInstance h2)
private theorem clause2142 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.ParaLindelofSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2142 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2142 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2142 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2143 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.RigidSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T111 _ _ hn inferInstance h2)
private theorem clause2143 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.RigidSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2143 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2143 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2143 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2144 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T614 _ _ inferInstance hn h2)
private theorem clause2144 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.SigmaLocallyFiniteKNetwork X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2144 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2144 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2144 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2145 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.SubparacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T364 _ _ inferInstance hn h2)
private theorem clause2145 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.SubparacompactSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2145 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2145 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2145 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2146 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.WellFilteredSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T071 _ _ inferInstance h2 hn)
private theorem clause2146 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.WellFilteredSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2146 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2146 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2146 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2147 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T281 _ _ hn inferInstance h2)
private theorem clause2147 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (TopologyByExample.Develop.Developable X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h1 ↦ Or.inr (@rule2147 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2147 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2147 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2148 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.BihomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T273 _ _ hn inferInstance h2)
private theorem clause2148 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ∨ (TopologyByExample.BihomogeneousSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalSimple (X))).elim (fun h1 ↦ Or.inr (@rule2148 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2148 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2148 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2149 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.CoreCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T239 _ _ hn inferInstance h2)
private theorem clause2149 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ∨ (TopologyByExample.CoreCompactSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalSimple (X))).elim (fun h1 ↦ Or.inr (@rule2149 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2149 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2149 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2150 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T493 _ _ hn inferInstance h2)
private theorem clause2150 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ∨ (TopologyByExample.LocallyRelativelyCompactSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalSimple (X))).elim (fun h1 ↦ Or.inr (@rule2150 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2150 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2150 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2151 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    ParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T466 _ _ hn inferInstance h2)
private theorem clause2151 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ∨ (ParacompactSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalSimple (X))).elim (fun h1 ↦ Or.inr (@rule2151 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2151 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2151 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2152 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T278 _ _ inferInstance hn h2)
private theorem clause2152 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ∨ (TopologyByExample.StronglyLocallyHomogeneousSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalSimple (X))).elim (fun h1 ↦ Or.inr (@rule2152 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2152 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2152 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2153 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.WellFilteredSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T195 _ _ inferInstance h2 hn)
private theorem clause2153 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SequentiallyDiscreteSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ∨ (TopologyByExample.WellFilteredSpace X) :=
  (Classical.em (TopologyByExample.SequentiallyDiscreteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalSimple (X))).elim (fun h1 ↦ Or.inr (@rule2153 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2153 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨235, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2153 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2154 (X : Type u) [TopologicalSpace X] [TopologyByExample.ShrinkingSpace X] :
    NormalSpace X :=
    TopologyByExample.normal_of_shrinking
private theorem clause2154 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ShrinkingSpace X) ∨ (NormalSpace X) :=
  (Classical.em (TopologyByExample.ShrinkingSpace X)).elim (fun h0 ↦ Or.inr (@rule2154 X t h0)) Or.inl
private theorem satisfies2154 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨236, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2154 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2155 (X : Type u) [TopologicalSpace X] [TopologyByExample.ShrinkingSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    CompactSpace X :=
    TopologyByExample.SatM.compactSpace_of_shrinking_stronglyConnected
private theorem clause2155 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ShrinkingSpace X) ∨ ¬(TopologyByExample.StronglyConnectedSpace X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.ShrinkingSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2155 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2155 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨236, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2155 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2156 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] [T2Space X] [SecondCountableTopology X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.baire_punctiform_abelian_finite
private theorem clause2156 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(T2Space X) ∨ ¬(SecondCountableTopology X) ∨ ¬(BaireSpace X) ∨ ¬(SigmaCompactSpace X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (SigmaCompactSpace X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h5 ↦ Or.inr (@rule2156 X t h0 h1 h2 h3 h4 h5)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2156 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2156 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2157 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] [T2Space X] [SecondCountableTopology X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.baire_punctiform_countableHomeo_finite
private theorem clause2157 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(T2Space X) ∨ ¬(SecondCountableTopology X) ∨ ¬(BaireSpace X) ∨ ¬(SigmaCompactSpace X) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (SigmaCompactSpace X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h5 ↦ Or.inr (@rule2157 X t h0 h1 h2 h3 h4 h5)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2157 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2157 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2158 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] [T2Space X] [SecondCountableTopology X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.baire_punctiform_torsion_finite
private theorem clause2158 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PunctiformSpace X) ∨ ¬(T2Space X) ∨ ¬(SecondCountableTopology X) ∨ ¬(BaireSpace X) ∨ ¬(SigmaCompactSpace X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (SigmaCompactSpace X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionHomeomorphismGroup X)).elim (fun h5 ↦ Or.inr (@rule2158 X t h0 h1 h2 h3 h4 h5)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2158 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause2158 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2159 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance
private theorem clause2159 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ (LindelofSpace X) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule2159 X t h0)) Or.inl
private theorem satisfies2159 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2159 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2160 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    TopologyByExample.TargetSpaceClosures.omegaMenger_of_sigmaCompact
private theorem clause2160 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule2160 X t h0)) Or.inl
private theorem satisfies2160 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2160 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2161 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CoverGames.SigmaRelative X :=
    TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact
private theorem clause2161 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ (TopologyByExample.CoverGames.SigmaRelative X) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule2161 X t h0)) Or.inl
private theorem satisfies2161 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2161 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2162 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.SizeThreeGapResolutions.metacompactSpace_of_sigmaCompact_kc
private theorem clause2162 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ ¬(TopologyByExample.KCSpace X) ∨ (TopologyByExample.MetacompactSpace X) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSpace X)).elim (fun h1 ↦ Or.inr (@rule2162 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2162 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2162 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2163 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.KCSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(¬ IsMeagre (Set.univ : Set X)) :=
    not_not_intro TopologyByExample.meagre_of_sigmaCompact_kc_nowhere
private theorem clause2163 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ ¬(TopologyByExample.KCSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ ¬(¬ IsMeagre (Set.univ : Set X)) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h2 ↦ Or.inr (@rule2163 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2163 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) (clause2163 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2164 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [TopologicalSpace.MetrizableSpace X] (h3 : ¬(Countable X)) :
    ¬(Cardinal.mk X < Cardinal.continuum) :=
    TopologyByExample.SmallPropertySets.not_card_lt_continuum_of_sigmaCompact_metrizable_not_countable h3
private theorem clause2164 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ (Countable X) ∨ ¬(Cardinal.mk X < Cardinal.continuum) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (Countable X)).elim Or.inl (fun h2 ↦ Or.inr (@rule2164 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies2164 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) (clause2164 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2165 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [RegularSpace X] [T1Space X] [TopologyByExample.HasCountableDispersionSet X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne
private theorem clause2165 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ ¬(RegularSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.HasCountableDispersionSet X) ∨ (TopologyByExample.DimAtMostOneSpace X) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasCountableDispersionSet X)).elim (fun h3 ↦ Or.inr (@rule2165 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2165 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2165 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2166 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [RegularSpace X] [T1Space X] [TopologyByExample.PunctiformSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.sigmaCompact_regular_t1_punctiform_zeroDimensional
private theorem clause2166 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ ¬(RegularSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.PunctiformSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h3 ↦ Or.inr (@rule2166 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2166 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2166 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2167 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [SecondCountableTopology X] [T2Space X] [BaireSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.sigmaCompact_secondCountable_t2_baire_cdh_locallyCompact
private theorem clause2167 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(BaireSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h4 ↦ Or.inr (@rule2167 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2167 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause2167 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2168 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.OpenProblemTheorems.locallyCompactSpace_of_sigmaCompact_secondCountable_t2_cdh
private theorem clause2168 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h3 ↦ Or.inr (@rule2168 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2168 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2168 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2169 (X : Type u) [TopologicalSpace X] [T2Space X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(ContractibleSpace X) :=
    TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_not_contractible
private theorem clause2169 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(BaireSpace X) ∨ ¬(SigmaCompactSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ ¬(ContractibleSpace X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SigmaCompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h3 ↦ Or.inr (@rule2169 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2169 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause2169 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2170 (X : Type u) [TopologicalSpace X] [T2Space X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(TopologyByExample.FixedPointProperty X) :=
    TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_not_fixedPointProperty
private theorem clause2170 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(BaireSpace X) ∨ ¬(SigmaCompactSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ ¬(TopologyByExample.FixedPointProperty X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SigmaCompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h3 ↦ Or.inr (@rule2170 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2170 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause2170 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2171 (X : Type u) [TopologicalSpace X] [T2Space X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) :=
    TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_not_admitsTopologicalGroupStructure
private theorem clause2171 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(BaireSpace X) ∨ ¬(SigmaCompactSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SigmaCompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h3 ↦ Or.inr (@rule2171 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2171 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause2171 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2172 (X : Type u) [TopologicalSpace X] [T2Space X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(TopologyByExample.HasDispersionPoint X) :=
    TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_not_hasDispersionPoint
private theorem clause2172 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(BaireSpace X) ∨ ¬(SigmaCompactSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ ¬(TopologyByExample.HasDispersionPoint X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SigmaCompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h3 ↦ Or.inr (@rule2172 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2172 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause2172 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2173 (X : Type u) [TopologicalSpace X] [T2Space X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_subsingleton
private theorem clause2173 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(BaireSpace X) ∨ ¬(SigmaCompactSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ (Subsingleton X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SigmaCompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h3 ↦ Or.inr (@rule2173 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2173 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2173 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2174 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [T2Space X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.metacompactSpace_of_sigmaCompactSpace_of_t2Space
private theorem clause2174 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ ¬(T2Space X) ∨ (TopologyByExample.MetacompactSpace X) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule2174 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2174 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2174 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2175 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [T2Space X] [NormalSpace X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_sigmaCompactSpace_of_t2Space_of_normalSpace_of_biconnectedSpace
private theorem clause2175 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ ¬(T2Space X) ∨ ¬(NormalSpace X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (Subsingleton X) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (NormalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h3 ↦ Or.inr (@rule2175 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2175 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2175 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2176 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace
private theorem clause2176 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :=
  (Classical.em (SigmaCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2176 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2176 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨237, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2176 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2177 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.SigmaConnected X] :
    PreconnectedSpace X :=
    TopologyByExample.RadialMore.connected
private theorem clause2177 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RadialMore.SigmaConnected X) ∨ (PreconnectedSpace X) :=
  (Classical.em (TopologyByExample.RadialMore.SigmaConnected X)).elim (fun h0 ↦ Or.inr (@rule2177 X t h0)) Or.inl
private theorem satisfies2177 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨238, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2177 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2178 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.SigmaConnected X] [ZeroDimensionalSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T094 _ _ hn inferInstance inferInstance)
private theorem clause2178 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.RadialMore.SigmaConnected X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (TopologyByExample.RadialMore.SigmaConnected X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule2178 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2178 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨238, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2178 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2179 (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_sigmaLocallyCompact h1
private theorem clause2179 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule2179 X t h0)) Or.inl
private theorem satisfies2179 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨239, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2179 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2180 (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_sigmaLocallyCompact h1
private theorem clause2180 (X : Type u) [t : TopologicalSpace X] : ¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∨ (WeaklyLocallyCompactSpace X) :=
  (Classical.em (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule2180 X t h0)) Or.inl
private theorem satisfies2180 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨239, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2180 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2181 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    FirstCountableTopology X :=
    inferInstance
private theorem clause2181 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SigmaLocallyFiniteBase X) ∨ (FirstCountableTopology X) :=
  (Classical.em (TopologyByExample.SigmaLocallyFiniteBase X)).elim (fun h0 ↦ Or.inr (@rule2181 X t h0)) Or.inl
private theorem satisfies2181 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨240, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2181 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2182 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis
private theorem clause2182 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SigmaLocallyFiniteBase X) ∨ (TopologyByExample.SigmaLocallyFiniteKNetwork X) :=
  (Classical.em (TopologyByExample.SigmaLocallyFiniteBase X)).elim (fun h0 ↦ Or.inr (@rule2182 X t h0)) Or.inl
private theorem satisfies2182 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨240, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2182 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2183 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] [TopologyByExample.UltraconnectedSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.LocalBaseBounds.secondCountable
private theorem clause2183 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SigmaLocallyFiniteBase X) ∨ ¬(TopologyByExample.UltraconnectedSpace X) ∨ (SecondCountableTopology X) :=
  (Classical.em (TopologyByExample.SigmaLocallyFiniteBase X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2183 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2183 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨240, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2183 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2184 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteKNetwork X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.network
private theorem clause2184 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork X) ∨ (TopologyByExample.SigmaLocallyFiniteNetwork X) :=
  (Classical.em (TopologyByExample.SigmaLocallyFiniteKNetwork X)).elim (fun h0 ↦ Or.inr (@rule2184 X t h0)) Or.inl
private theorem satisfies2184 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨241, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2184 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2185 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteKNetwork X] [LindelofSpace X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.countable_of_lindelof
private theorem clause2185 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork X) ∨ ¬(LindelofSpace X) ∨ (TopologyByExample.CountableKNetwork X) :=
  (Classical.em (TopologyByExample.SigmaLocallyFiniteKNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule2185 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2185 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨241, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2185 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2186 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] [LindelofSpace X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_lindelof
private theorem clause2186 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ ¬(LindelofSpace X) ∨ (TopologyByExample.CountableNetwork X) :=
  (Classical.em (TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule2186 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2186 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨242, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2186 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2187 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SatN.anticompactSpace_of_sigmaLocallyFiniteNetwork h1
private theorem clause2187 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.HasNontrivialConvergentSequence X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ (TopologyByExample.AnticompactSpace X) :=
  (Classical.em (TopologyByExample.HasNontrivialConvergentSequence X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h1 ↦ Or.inr (@rule2187 X t h0 h1)) Or.inl))
private theorem satisfies2187 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨125, of_decide_eq_true rfl⟩, true), (⟨242, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2187 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2188 (X : Type u) [TopologicalSpace X] [TopologyByExample.CoverGames.SigmaRelative X] :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    TopologyByExample.CoverGames.markov_of_sigmaRelative
private theorem clause2188 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.SigmaRelative X) ∨ (TopologyByExample.CoverGames.Wins .point .fin .current X) :=
  (Classical.em (TopologyByExample.CoverGames.SigmaRelative X)).elim (fun h0 ↦ Or.inr (@rule2188 X t h0)) Or.inl
private theorem satisfies2188 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨243, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2188 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2189 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Sigma.regularHausdorff h1
private theorem clause2189 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ (RegularSpace X ∧ T2Space X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h0 ↦ Or.inr (@rule2189 X t h0)) Or.inl
private theorem satisfies2189 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨244, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2189 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2190 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.Networks.Sigma.network h1
private theorem clause2190 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ (TopologyByExample.SigmaLocallyFiniteNetwork X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h0 ↦ Or.inr (@rule2190 X t h0)) Or.inl
private theorem satisfies2190 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨244, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2190 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2191 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) [SpectralSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T023 _ _ hn h1 inferInstance)
private theorem clause2191 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ ¬(SpectralSpace X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (SpectralSpace X)).elim (fun h1 ↦ Or.inr (@rule2191 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2191 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨244, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2191 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2192 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) (h2 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T291 _ _ hn h1 h2)
private theorem clause2192 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .fin .history X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .fin .history X)).elim (fun h1 ↦ Or.inr (@rule2192 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2192 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨244, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2192 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2193 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] [TopologyByExample.AsphericalSpace X] :
    TopologyByExample.LocalHomotopy.WeakContractible (X) :=
    TopologyByExample.ForbiddenTriples.weakContractible_of_simplyConnected_aspherical
private theorem clause2193 (X : Type u) [t : TopologicalSpace X] : ¬(SimplyConnectedSpace X) ∨ ¬(TopologyByExample.AsphericalSpace X) ∨ (TopologyByExample.LocalHomotopy.WeakContractible (X)) :=
  (Classical.em (SimplyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AsphericalSpace X)).elim (fun h1 ↦ Or.inr (@rule2193 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2193 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨245, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2193 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2194 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_abelianFundamentalGroup
private theorem clause2194 (X : Type u) [t : TopologicalSpace X] : ¬(SimplyConnectedSpace X) ∨ (TopologyByExample.AbelianFundamentalGroupSpace X) :=
  (Classical.em (SimplyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2194 X t h0)) Or.inl
private theorem satisfies2194 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨245, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2194 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2195 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_connected
private theorem clause2195 (X : Type u) [t : TopologicalSpace X] : ¬(SimplyConnectedSpace X) ∨ (PreconnectedSpace X) :=
  (Classical.em (SimplyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2195 X t h0)) Or.inl
private theorem satisfies2195 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨245, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2195 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2196 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_finiteFundamentalGroup
private theorem clause2196 (X : Type u) [t : TopologicalSpace X] : ¬(SimplyConnectedSpace X) ∨ (TopologyByExample.FiniteFundamentalGroupSpace X) :=
  (Classical.em (SimplyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2196 X t h0)) Or.inl
private theorem satisfies2196 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨245, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2196 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2197 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_finitelyGeneratedFundamentalGroup
private theorem clause2197 (X : Type u) [t : TopologicalSpace X] : ¬(SimplyConnectedSpace X) ∨ (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X) :=
  (Classical.em (SimplyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2197 X t h0)) Or.inl
private theorem satisfies2197 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨245, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2197 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2198 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    ¬(IsEmpty X) :=
    TopologyByExample.not_isEmpty_of_simplyConnectedSpace
private theorem clause2198 (X : Type u) [t : TopologicalSpace X] : ¬(SimplyConnectedSpace X) ∨ ¬(IsEmpty X) :=
  (Classical.em (SimplyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2198 X t h0)) Or.inl
private theorem satisfies2198 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨245, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause2198 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2199 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_pathPreconnected
private theorem clause2199 (X : Type u) [t : TopologicalSpace X] : ¬(SimplyConnectedSpace X) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (SimplyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2199 X t h0)) Or.inl
private theorem satisfies2199 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨245, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2199 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2200 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_torsionFreeFundamentalGroup
private theorem clause2200 (X : Type u) [t : TopologicalSpace X] : ¬(SimplyConnectedSpace X) ∨ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) :=
  (Classical.em (SimplyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2200 X t h0)) Or.inl
private theorem satisfies2200 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨245, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2200 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2201 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.simplyConnected_trivialFirstHomology
private theorem clause2201 (X : Type u) [t : TopologicalSpace X] : ¬(SimplyConnectedSpace X) ∨ (TopologyByExample.TrivialFirstHomologySpace X) :=
  (Classical.em (SimplyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2201 X t h0)) Or.inl
private theorem satisfies2201 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨245, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2201 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2202 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    TopologyByExample.uniquePathClass_of_simplyConnectedSpace
private theorem clause2202 (X : Type u) [t : TopologicalSpace X] : ¬(SimplyConnectedSpace X) ∨ (IsEmpty X ∨ SimplyConnectedSpace X) :=
  (Classical.em (SimplyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2202 X t h0)) Or.inl
private theorem satisfies2202 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨245, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2202 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2203 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X) :=
    TopologyByExample.LocalHomotopy.weak_of_simple
private theorem clause2203 (X : Type u) [t : TopologicalSpace X] : ¬(SimplyConnectedSpace X) ∨ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :=
  (Classical.em (SimplyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2203 X t h0)) Or.inl
private theorem satisfies2203 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨245, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2203 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2204 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [T0Space X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.slh_abelian_t0_discrete
private theorem clause2204 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ ¬(T0Space X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.StronglyLocallyHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h1 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h2 ↦ Or.inr (@rule2204 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2204 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨259, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2204 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2205 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
    TopologyByExample.HomeoGroups.slh_openOrbits
private theorem clause2205 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∨ (TopologyByExample.OpenOrbitsSpace X) :=
  (Classical.em (TopologyByExample.StronglyLocallyHomogeneousSpace X)).elim (fun h0 ↦ Or.inr (@rule2205 X t h0)) Or.inl
private theorem satisfies2205 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨259, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2205 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2206 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [T1Space X] [PreconnectedSpace X] (h4 : ¬(TopologyByExample.TotallyPathDisconnectedSpace X)) :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.HomeoGroups.slh_t1_connected_not_totallyPathDisconnected_pathPreconnected h4
private theorem clause2206 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∨ ¬(T1Space X) ∨ ¬(PreconnectedSpace X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (TopologyByExample.StronglyLocallyHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim Or.inl (fun h3 ↦ Or.inr (@rule2206 X t h0 h1 h2 h3)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2206 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨259, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2206 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2207 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] [T0Space X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.slh_uniquelyHomogeneous_t0_discrete
private theorem clause2207 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∨ ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ ¬(T0Space X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.StronglyLocallyHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h2 ↦ Or.inr (@rule2207 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2207 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨259, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2207 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2208 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [TopologyByExample.CoreCompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_sober_of_coreCompact
private theorem clause2208 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SoberSpace X) ∨ ¬(TopologyByExample.CoreCompactSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.SoberSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoreCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2208 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2208 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨246, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2208 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2209 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [PreirreducibleSpace X] :
    BaireSpace X :=
    TopologyByExample.SpecializationContractions.sober_hyperconnected_baire
private theorem clause2209 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SoberSpace X) ∨ ¬(PreirreducibleSpace X) ∨ (BaireSpace X) :=
  (Classical.em (TopologyByExample.SoberSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr (@rule2209 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2209 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2209 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2210 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [PreirreducibleSpace X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.SpecializationContractions.sober_hyperconnected_contractible
private theorem clause2210 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SoberSpace X) ∨ ¬(PreirreducibleSpace X) ∨ (ContractibleSpace X) ∨ ¬(Nonempty X) :=
  (Classical.em (TopologyByExample.SoberSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (ContractibleSpace X)).elim Or.inl (fun h2 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h3 ↦ False.elim (h2 (@rule2210 X t h0 h1 h3))) id)))) Or.inl)) Or.inl
private theorem satisfies2210 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) (clause2210 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2211 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [PreirreducibleSpace X] [Nonempty X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.sober_preirreducible_admitsHSpace
private theorem clause2211 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SoberSpace X) ∨ ¬(PreirreducibleSpace X) ∨ (TopologyByExample.AdmitsHSpaceStructure X) ∨ ¬(Nonempty X) :=
  (Classical.em (TopologyByExample.SoberSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsHSpaceStructure X)).elim Or.inl (fun h2 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h3 ↦ False.elim (h2 (@rule2211 X t h0 h1 h3))) id)))) Or.inl)) Or.inl
private theorem satisfies2211 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) (clause2211 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2212 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    QuasiSober X :=
    inferInstance
private theorem clause2212 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SoberSpace X) ∨ (QuasiSober X) :=
  (Classical.em (TopologyByExample.SoberSpace X)).elim (fun h0 ↦ Or.inr (@rule2212 X t h0)) Or.inl
private theorem satisfies2212 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨246, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2212 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2213 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    T0Space X :=
    inferInstance
private theorem clause2213 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SoberSpace X) ∨ (T0Space X) :=
  (Classical.em (TopologyByExample.SoberSpace X)).elim (fun h0 ↦ Or.inr (@rule2213 X t h0)) Or.inl
private theorem satisfies2213 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨246, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2213 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2214 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.wellFilteredSpace_of_soberSpace
private theorem clause2214 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SoberSpace X) ∨ (TopologyByExample.WellFilteredSpace X) :=
  (Classical.em (TopologyByExample.SoberSpace X)).elim (fun h0 ↦ Or.inr (@rule2214 X t h0)) Or.inl
private theorem satisfies2214 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨246, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2214 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2215 (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.Spectral.coherent
private theorem clause2215 (X : Type u) [t : TopologicalSpace X] : ¬(SpectralSpace X) ∨ (TopologyByExample.CoherentSpace X) :=
  (Classical.em (SpectralSpace X)).elim (fun h0 ↦ Or.inr (@rule2215 X t h0)) Or.inl
private theorem satisfies2215 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨247, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2215 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2216 (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    PrespectralSpace X :=
    TopologyByExample.Spectral.prespectral
private theorem clause2216 (X : Type u) [t : TopologicalSpace X] : ¬(SpectralSpace X) ∨ (PrespectralSpace X) :=
  (Classical.em (SpectralSpace X)).elim (fun h0 ↦ Or.inr (@rule2216 X t h0)) Or.inl
private theorem satisfies2216 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨247, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2216 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2217 (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    CompactSpace X :=
    TopologyByExample.Spectral.compact
private theorem clause2217 (X : Type u) [t : TopologicalSpace X] : ¬(SpectralSpace X) ∨ (CompactSpace X) :=
  (Classical.em (SpectralSpace X)).elim (fun h0 ↦ Or.inr (@rule2217 X t h0)) Or.inl
private theorem satisfies2217 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨247, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2217 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2218 (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.Spectral.sober
private theorem clause2218 (X : Type u) [t : TopologicalSpace X] : ¬(SpectralSpace X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (SpectralSpace X)).elim (fun h0 ↦ Or.inr (@rule2218 X t h0)) Or.inl
private theorem satisfies2218 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨247, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2218 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2219 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    CompactSpace X :=
    TopologyByExample.PropertyCombinations.StoneSpace.toCompact h1
private theorem clause2219 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∨ (CompactSpace X) :=
  (Classical.em (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2219 X t h0)) Or.inl
private theorem satisfies2219 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨248, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2219 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2220 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    SpectralSpace X :=
    TopologyByExample.Spectral.of_stone h1
private theorem clause2220 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∨ (SpectralSpace X) :=
  (Classical.em (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2220 X t h0)) Or.inl
private theorem satisfies2220 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨248, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2220 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2221 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.StoneSpace.toT2 h1
private theorem clause2221 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∨ (T2Space X) :=
  (Classical.em (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2221 X t h0)) Or.inl
private theorem satisfies2221 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨248, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2221 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2222 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TotallyDisconnectedSpace X :=
    TopologyByExample.PropertyCombinations.StoneSpace.toTotallyDisconnected h1
private theorem clause2222 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∨ (TotallyDisconnectedSpace X) :=
  (Classical.em (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2222 X t h0)) Or.inl
private theorem satisfies2222 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨248, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2222 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2223 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    CompactSpace X :=
    TopologyByExample.PropertyCombinations.Stonean.toCompact h1
private theorem clause2223 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) ∨ (CompactSpace X) :=
  (Classical.em (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X)).elim (fun h0 ↦ Or.inr (@rule2223 X t h0)) Or.inl
private theorem satisfies2223 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨249, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2223 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2224 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    ExtremallyDisconnected X :=
    TopologyByExample.PropertyCombinations.Stonean.toExtremallyDisconnected h1
private theorem clause2224 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) ∨ (ExtremallyDisconnected X) :=
  (Classical.em (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X)).elim (fun h0 ↦ Or.inr (@rule2224 X t h0)) Or.inl
private theorem satisfies2224 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨249, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2224 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2225 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.Stonean.toT2 h1
private theorem clause2225 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) ∨ (T2Space X) :=
  (Classical.em (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X)).elim (fun h0 ↦ Or.inr (@rule2225 X t h0)) Or.inl
private theorem satisfies2225 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨249, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2225 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2226 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    Finite X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T001 _ _ hn h1 h2)
private theorem clause2226 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ∨ (Finite X) :=
  (Classical.em (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalSimple (X))).elim (fun h1 ↦ Or.inr (@rule2226 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2226 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨249, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2226 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2227 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .history X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1
private theorem clause2227 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .fin .history X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .history X)).elim (fun h0 ↦ Or.inr (@rule2227 X t h0)) Or.inl
private theorem satisfies2227 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨250, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2227 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2228 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1
private theorem clause2228 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .one .history X) ∨ (TopologyByExample.CoverGames.Wins .compact .one .sequence X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .one .history X)).elim (fun h0 ↦ Or.inr (@rule2228 X t h0)) Or.inl
private theorem satisfies2228 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨251, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2228 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2229 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    TopologyByExample.CoverGames.Wins.finite h1
private theorem clause2229 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .one .history X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .history X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .one .history X)).elim (fun h0 ↦ Or.inr (@rule2229 X t h0)) Or.inl
private theorem satisfies2229 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨251, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2229 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2230 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1
private theorem clause2230 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .fin .history X) ∨ (TopologyByExample.CoverGames.Wins .point .fin .sequence X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .fin .history X)).elim (fun h0 ↦ Or.inr (@rule2230 X t h0)) Or.inl
private theorem satisfies2230 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨252, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2230 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2231 (X : Type u) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    Countable X :=
    TopologyByExample.SatE.countable_of_strategicallyRothberger_gdeltaPoints h1 h2
private theorem clause2231 (X : Type u) [t : TopologicalSpace X] : ¬(∀ x : X, IsGδ ({x} : Set X)) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .history X) ∨ (Countable X) :=
  (Classical.em (∀ x : X, IsGδ ({x} : Set X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .history X)).elim (fun h1 ↦ Or.inr (@rule2231 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2231 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨113, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2231 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2232 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.CoverGames.Wins .point .one .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1
private theorem clause2232 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .one .history X) ∨ (TopologyByExample.CoverGames.Wins .point .one .sequence X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .one .history X)).elim (fun h0 ↦ Or.inr (@rule2232 X t h0)) Or.inl
private theorem satisfies2232 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨253, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2232 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2233 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.CoverGames.Wins .point .fin .history X :=
    TopologyByExample.CoverGames.Wins.finite h1
private theorem clause2233 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .one .history X) ∨ (TopologyByExample.CoverGames.Wins .point .fin .history X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .one .history X)).elim (fun h0 ↦ Or.inr (@rule2233 X t h0)) Or.inl
private theorem satisfies2233 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨253, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2233 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2234 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [T0Space X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_abelian_t0_discrete
private theorem clause2234 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ ¬(T0Space X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.StronglyTwoHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h1 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h2 ↦ Or.inr (@rule2234 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2234 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨254, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2234 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2235 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
private theorem clause2235 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∨ (TopologyByExample.BihomogeneousSpace X) :=
  (Classical.em (TopologyByExample.StronglyTwoHomogeneousSpace X)).elim (fun h0 ↦ Or.inr (@rule2235 X t h0)) Or.inl
private theorem satisfies2235 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨254, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2235 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2236 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(PreconnectedSpace X)) :
    TotallySeparatedSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_not_connected_totallySeparated h2
private theorem clause2236 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∨ (PreconnectedSpace X) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (TopologyByExample.StronglyTwoHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2236 X t h0 h1)))) Or.inl
private theorem satisfies2236 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨254, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2236 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2237 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(TopologyByExample.PathPreconnectedSpace X)) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_not_pathPreconnected_totallyPathDisconnected h2
private theorem clause2237 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∨ (TopologyByExample.PathPreconnectedSpace X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.StronglyTwoHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2237 X t h0 h1)))) Or.inl
private theorem satisfies2237 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨254, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2237 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2238 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(TopologyByExample.TDSpace X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T088 _ _ hn inferInstance h2)
private theorem clause2238 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∨ (TopologyByExample.TDSpace X) ∨ (TopologyByExample.LocalHomotopy.LCOne (X)) :=
  (Classical.em (TopologyByExample.StronglyTwoHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TDSpace X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2238 X t h0 h1)))) Or.inl
private theorem satisfies2238 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨254, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2238 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2239 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(TopologyByExample.TDSpace X)) :
    TopologyByExample.CoverGames.Wins .compact .fin .current X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T218 _ _ hn inferInstance h2)
private theorem clause2239 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∨ (TopologyByExample.TDSpace X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .current X) :=
  (Classical.em (TopologyByExample.StronglyTwoHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TDSpace X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2239 X t h0 h1)))) Or.inl
private theorem satisfies2239 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨254, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true), (⟨174, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2239 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2240 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(T1Space X)) :
    IndiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s1_2 _ _ inferInstance h2 hn)
private theorem clause2240 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∨ (T1Space X) ∨ (IndiscreteTopology X) :=
  (Classical.em (TopologyByExample.StronglyTwoHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2240 X t h0 h1)))) Or.inl
private theorem satisfies2240 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨254, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true), (⟨136, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2240 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2241 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(T1Space X)) :
    ¬(TopologyByExample.HasClosedPoint X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T719 _ _ hn inferInstance h2)
private theorem clause2241 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∨ (T1Space X) ∨ ¬(TopologyByExample.HasClosedPoint X) :=
  (Classical.em (TopologyByExample.StronglyTwoHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2241 X t h0 h1)))) Or.inl
private theorem satisfies2241 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨254, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2241 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2242 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(T1Space X)) :
    TopologyByExample.SemiregularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T690 _ _ hn inferInstance h2)
private theorem clause2242 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∨ (T1Space X) ∨ (TopologyByExample.SemiregularSpace X) :=
  (Classical.em (TopologyByExample.StronglyTwoHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2242 X t h0 h1)))) Or.inl
private theorem satisfies2242 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨254, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true), (⟨230, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2242 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2243 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(T2Space X)) :
    PreirreducibleSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s1_1 _ _ inferInstance h2 hn)
private theorem clause2243 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∨ (T2Space X) ∨ (PreirreducibleSpace X) :=
  (Classical.em (TopologyByExample.StronglyTwoHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2243 X t h0 h1)))) Or.inl
private theorem satisfies2243 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨254, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2243 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2244 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    Finite X :=
    TopologyByExample.SampleTrivialResolutions.finite_of_stronglyTwoHomogeneous_uniquelyHomogeneous
private theorem clause2244 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∨ ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.StronglyTwoHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule2244 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2244 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨254, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2244 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2245 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] [T0Space X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_uniquelyHomogeneous_t0_discrete
private theorem clause2245 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∨ ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ ¬(T0Space X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.StronglyTwoHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h2 ↦ Or.inr (@rule2245 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2245 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨254, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2245 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2246 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    T1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T724 _ _ inferInstance hn h2)
private theorem clause2246 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∨ ¬(TopologyByExample.VanDouwenDSpace (X)) ∨ (T1Space X) :=
  (Classical.em (TopologyByExample.StronglyTwoHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.VanDouwenDSpace (X))).elim (fun h1 ↦ Or.inr (@rule2246 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2246 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨254, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2246 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2247 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyChoquetSpace X] :
    BaireSpace X :=
    TopologyByExample.StronglyChoquetSpace.baire
private theorem clause2247 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyChoquetSpace X) ∨ (BaireSpace X) :=
  (Classical.em (TopologyByExample.StronglyChoquetSpace X)).elim (fun h0 ↦ Or.inr (@rule2247 X t h0)) Or.inl
private theorem satisfies2247 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨255, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2247 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2248 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyCollectionwiseNormalSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    TopologyByExample.collectionwise_of_strongCollectionwise
private theorem clause2248 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyCollectionwiseNormalSpace X) ∨ (TopologyByExample.CollectionwiseNormalSpace X) :=
  (Classical.em (TopologyByExample.StronglyCollectionwiseNormalSpace X)).elim (fun h0 ↦ Or.inr (@rule2248 X t h0)) Or.inl
private theorem satisfies2248 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨256, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2248 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2249 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [CompletelyRegularSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_stronglyConnectedSpace_of_completelyRegularSpace
private theorem clause2249 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyConnectedSpace X) ∨ ¬(CompletelyRegularSpace X) ∨ (IndiscreteTopology X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompletelyRegularSpace X)).elim (fun h1 ↦ Or.inr (@rule2249 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2249 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2249 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2250 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace
private theorem clause2250 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyConnectedSpace X) ∨ ¬(TopologyByExample.FunctionallyHausdorffSpace X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FunctionallyHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule2250 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2250 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2250 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2251 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.stronglyConnected_basicallyDisconnected
private theorem clause2251 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyConnectedSpace X) ∨ (TopologyByExample.BasicallyDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2251 X t h0)) Or.inl
private theorem satisfies2251 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2251 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2252 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance
private theorem clause2252 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyConnectedSpace X) ∨ (PreconnectedSpace X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2252 X t h0)) Or.inl
private theorem satisfies2252 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2252 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2253 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.FSpace X :=
    TopologyByExample.stronglyConnected_fSpace
private theorem clause2253 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyConnectedSpace X) ∨ (TopologyByExample.FSpace X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2253 X t h0)) Or.inl
private theorem satisfies2253 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2253 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2254 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.PseudocompactSpace X :=
    inferInstance
private theorem clause2254 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyConnectedSpace X) ∨ (TopologyByExample.PseudocompactSpace X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2254 X t h0)) Or.inl
private theorem satisfies2254 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2254 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2255 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.PunctiformSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T825 _ _ hn inferInstance h2)
private theorem clause2255 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyConnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Manifold false X) ∨ (TopologyByExample.PunctiformSpace X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold false X)).elim (fun h1 ↦ Or.inr (@rule2255 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2255 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2255 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2256 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    Subsingleton X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T362 _ _ inferInstance hn h2)
private theorem clause2256 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyConnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Manifold false X) ∨ (Subsingleton X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold false X)).elim (fun h1 ↦ Or.inr (@rule2256 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2256 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2256 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2257 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T828 _ _ hn inferInstance h2)
private theorem clause2257 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyConnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (Countable X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule2257 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2257 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2257 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2258 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    ¬(3 ≤ Cardinal.mk X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T376 _ _ hn inferInstance h2)
private theorem clause2258 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyConnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ ¬(3 ≤ Cardinal.mk X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule2258 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2258 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2258 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2259 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T130 _ _ hn inferInstance inferInstance)
private theorem clause2259 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyConnectedSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.FinitelyGeneratedHomologySpace X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2259 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2259 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2259 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2260 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    CompactlyCoherentSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T372 _ _ hn inferInstance inferInstance)
private theorem clause2260 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyConnectedSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (CompactlyCoherentSpace X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2260 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2260 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2260 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2261 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T063 _ _ hn inferInstance inferInstance)
private theorem clause2261 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyConnectedSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2261 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2261 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2261 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2262 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T294 _ _ inferInstance inferInstance hn)
private theorem clause2262 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyConnectedSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (IsEmpty X ∨ SimplyConnectedSpace X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2262 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2262 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2262 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2263 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T616 _ _ inferInstance inferInstance hn)
private theorem clause2263 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyConnectedSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (WeaklyLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2263 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2263 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨257, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2263 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2264 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyKCSpace X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kc_of_stronglyKC
private theorem clause2264 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyKCSpace X) ∨ (TopologyByExample.KCSpace X) :=
  (Classical.em (TopologyByExample.StronglyKCSpace X)).elim (fun h0 ↦ Or.inr (@rule2264 X t h0)) Or.inl
private theorem satisfies2264 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨258, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2264 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2265 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TotallySeparatedSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.HomeoGroups.slh_totallySeparated_zeroDimensional
private theorem clause2265 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∨ ¬(TotallySeparatedSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (TopologyByExample.StronglyLocallyHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule2265 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2265 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨259, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2265 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2266 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    Finite X :=
    TopologyByExample.SampleTrivialResolutions.finite_of_stronglyLocallyHomogeneous_uniquelyHomogeneous
private theorem clause2266 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∨ ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.StronglyLocallyHomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule2266 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2266 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨259, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2266 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2267 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompact_of_strong
private theorem clause2267 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.StronglyParacompactSpace X) ∨ (ParacompactSpace X) :=
  (Classical.em (TopologyByExample.StronglyParacompactSpace X)).elim (fun h0 ↦ Or.inr (@rule2267 X t h0)) Or.inl
private theorem satisfies2267 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨260, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2267 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2268 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [CompletelyRegularSpace X] (h3 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :
    TopologyByExample.HereditarilyRealcompactSpace X :=
    TopologyByExample.SatV3.hereditarilyRealcompactSpace_of_submetrizable h3
private theorem clause2268 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SubmetrizableSpace X) ∨ ¬(CompletelyRegularSpace X) ∨ ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∨ (TopologyByExample.HereditarilyRealcompactSpace X) :=
  (Classical.em (TopologyByExample.SubmetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompletelyRegularSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (Cardinal.mk X ≤ 2 ^ Cardinal.continuum)).elim (fun h2 ↦ Or.inr (@rule2268 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2268 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨263, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2268 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2269 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [CompletelyRegularSpace X] (h3 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum h3
private theorem clause2269 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SubmetrizableSpace X) ∨ ¬(CompletelyRegularSpace X) ∨ ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∨ (TopologyByExample.RealcompactSpace X) :=
  (Classical.em (TopologyByExample.SubmetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompletelyRegularSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (Cardinal.mk X ≤ 2 ^ Cardinal.continuum)).elim (fun h2 ↦ Or.inr (@rule2269 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2269 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨263, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2269 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2270 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [CountablyCompactSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace
private theorem clause2270 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SubmetrizableSpace X) ∨ ¬(CountablyCompactSpace X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologyByExample.SubmetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CountablyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2270 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2270 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨263, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2270 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2271 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
private theorem clause2271 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SubmetrizableSpace X) ∨ (TopologyByExample.FunctionallyHausdorffSpace X) :=
  (Classical.em (TopologyByExample.SubmetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule2271 X t h0)) Or.inl
private theorem satisfies2271 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨263, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2271 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2272 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    IsGδ (Set.diagonal X) :=
    TopologyByExample.gdeltaDiagonal_of_submetrizable
private theorem clause2272 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SubmetrizableSpace X) ∨ (IsGδ (Set.diagonal X)) :=
  (Classical.em (TopologyByExample.SubmetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule2272 X t h0)) Or.inl
private theorem satisfies2272 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨263, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2272 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2273 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_submetrizable
private theorem clause2273 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SubmetrizableSpace X) ∨ (TopologyByExample.StronglyKCSpace X) :=
  (Classical.em (TopologyByExample.SubmetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule2273 X t h0)) Or.inl
private theorem satisfies2273 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨263, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2273 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2274 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [LindelofSpace X] :
    TopologyByExample.SeparableCompression X :=
    TopologyByExample.SeparableCompression.of_lindelof
private theorem clause2274 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SubmetrizableSpace X) ∨ ¬(LindelofSpace X) ∨ (TopologyByExample.SeparableCompression X) :=
  (Classical.em (TopologyByExample.SubmetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule2274 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2274 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨263, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2274 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2275 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.SeparableCompression X :=
    TopologyByExample.SeparableCompression.of_separable
private theorem clause2275 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SubmetrizableSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ (TopologyByExample.SeparableCompression X) :=
  (Classical.em (TopologyByExample.SubmetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr (@rule2275 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2275 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨263, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2275 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2276 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubparacompactSpace X] :
    TopologyByExample.SubmetacompactSpace X :=
    TopologyByExample.submeta_of_subpara
private theorem clause2276 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.SubparacompactSpace X) ∨ (TopologyByExample.SubmetacompactSpace X) :=
  (Classical.em (TopologyByExample.SubparacompactSpace X)).elim (fun h0 ↦ Or.inr (@rule2276 X t h0)) Or.inl
private theorem satisfies2276 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨264, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2276 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2277 (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.AcyclicSpace X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.subsingleton_acyclic_contractible
private theorem clause2277 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ ¬(TopologyByExample.AcyclicSpace X) ∨ (ContractibleSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AcyclicSpace X)).elim (fun h1 ↦ Or.inr (@rule2277 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2277 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2277 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2278 (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.HomeoGroups.subsingleton_admitsGroup_hfpp
private theorem clause2278 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h1 ↦ Or.inr (@rule2278 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2278 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2278 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2279 (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.AdmitsHSpaceStructure X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.subsingleton_admitsHSpaceStructure_contractible
private theorem clause2279 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ ¬(TopologyByExample.AdmitsHSpaceStructure X) ∨ (ContractibleSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsHSpaceStructure X)).elim (fun h1 ↦ Or.inr (@rule2279 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2279 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2279 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2280 (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.HomeoGroups.subsingleton_hfpp_admitsGroup
private theorem clause2280 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)).elim (fun h1 ↦ Or.inr (@rule2280 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2280 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2280 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2281 (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.subsingleton_hfpp_contractible
private theorem clause2281 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∨ (ContractibleSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)).elim (fun h1 ↦ Or.inr (@rule2281 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2281 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2281 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2282 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.subsingleton_abelianFundamentalGroup
private theorem clause2282 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.AbelianFundamentalGroupSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2282 X t h0)) Or.inl
private theorem satisfies2282 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2282 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2283 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_abelianHomeomorphismGroup
private theorem clause2283 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2283 X t h0)) Or.inl
private theorem satisfies2283 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2283 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2284 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ArcConnectedSpace X :=
    inferInstance
private theorem clause2284 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2284 X t h0)) Or.inl
private theorem satisfies2284 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2284 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2285 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.CWComplexes.subsingleton_aspherical
private theorem clause2285 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.AsphericalSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2285 X t h0)) Or.inl
private theorem satisfies2285 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2285 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2286 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance
private theorem clause2286 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.BiconnectedSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2286 X t h0)) Or.inl
private theorem satisfies2286 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2286 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2287 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_compactOpenHomeoGroup
private theorem clause2287 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2287 X t h0)) Or.inl
private theorem satisfies2287 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2287 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2288 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_countableHomeomorphismGroup
private theorem clause2288 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.CountableHomeomorphismGroup X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2288 X t h0)) Or.inl
private theorem satisfies2288 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2288 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2289 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    DiscreteTopology X :=
    inferInstance
private theorem clause2289 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (DiscreteTopology X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2289 X t h0)) Or.inl
private theorem satisfies2289 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2289 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2290 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.subsingleton_finiteFundamentalGroup
private theorem clause2290 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.FiniteFundamentalGroupSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2290 X t h0)) Or.inl
private theorem satisfies2290 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2290 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2291 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_finiteHomeomorphismGroup
private theorem clause2291 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.FiniteHomeomorphismGroup X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2291 X t h0)) Or.inl
private theorem satisfies2291 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2291 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2292 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Finite X :=
    inferInstance
private theorem clause2292 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (Finite X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2292 X t h0)) Or.inl
private theorem satisfies2292 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2292 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2293 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    TopologyByExample.CWComplexes.subsingleton_finitelyGeneratedHomology
private theorem clause2293 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.FinitelyGeneratedHomologySpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2293 X t h0)) Or.inl
private theorem satisfies2293 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2293 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2294 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.subsingleton_finitelyManyOrbitsSpace
private theorem clause2294 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2294 X t h0)) Or.inl
private theorem satisfies2294 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2294 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2295 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    IndiscreteTopology X :=
    inferInstance
private theorem clause2295 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (IndiscreteTopology X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2295 X t h0)) Or.inl
private theorem satisfies2295 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2295 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2296 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.OpenOrbitsSpace X :=
    TopologyByExample.HomeoGroups.subsingleton_openOrbitsSpace
private theorem clause2296 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.OpenOrbitsSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2296 X t h0)) Or.inl
private theorem satisfies2296 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2296 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2297 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RigidSpace X :=
    TopologyByExample.subsingleton_rigidSpace
private theorem clause2297 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.RigidSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2297 X t h0)) Or.inl
private theorem satisfies2297 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2297 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2298 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.subsingleton_stronglyTwoHomogeneousSpace
private theorem clause2298 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.StronglyTwoHomogeneousSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2298 X t h0)) Or.inl
private theorem satisfies2298 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2298 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2299 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.subsingleton_stronglyLocallyHomogeneousSpace
private theorem clause2299 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.StronglyLocallyHomogeneousSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2299 X t h0)) Or.inl
private theorem satisfies2299 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2299 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2300 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.subsingleton_torsionFreeFundamentalGroup
private theorem clause2300 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2300 X t h0)) Or.inl
private theorem satisfies2300 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2300 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2301 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.CWComplexes.subsingleton_torsionFreeHomology
private theorem clause2301 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.TorsionFreeHomologySpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2301 X t h0)) Or.inl
private theorem satisfies2301 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2301 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2302 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_torsionHomeomorphismGroup
private theorem clause2302 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.TorsionHomeomorphismGroup X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2302 X t h0)) Or.inl
private theorem satisfies2302 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2302 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2303 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.CWComplexes.subsingleton_trivialFirstHomology
private theorem clause2303 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.TrivialFirstHomologySpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2303 X t h0)) Or.inl
private theorem satisfies2303 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2303 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2304 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.UniquelyHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.subsingleton_uniquelyHomogeneousSpace
private theorem clause2304 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.UniquelyHomogeneousSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr (@rule2304 X t h0)) Or.inl
private theorem satisfies2304 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2304 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2305 (X : Type u) [TopologicalSpace X] [Subsingleton X] (h2 : ¬(IsEmpty X)) :
    TopologyByExample.RealVectorTopologySpace X :=
    TopologyByExample.SmallPropertySets.realVectorTopologySpace_of_subsingleton_nonempty h2
private theorem clause2305 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (IsEmpty X) ∨ (TopologyByExample.RealVectorTopologySpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2305 X t h0 h1)))) Or.inl
private theorem satisfies2305 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨216, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2305 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2306 (X : Type u) [TopologicalSpace X] [Subsingleton X] (h2 : ¬(ContractibleSpace X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
    TopologyByExample.CWComplexes.subsingleton_not_contractible_eulerCharacteristicZero h2
private theorem clause2306 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (ContractibleSpace X) ∨ (TopologyByExample.EulerCharacteristicZeroSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr ((Classical.em (ContractibleSpace X)).elim Or.inl (fun h1 ↦ Or.inr (@rule2306 X t h0 h1)))) Or.inl
private theorem satisfies2306 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2306 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2307 (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.RationallyAcyclicSpace X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.subsingleton_rationallyAcyclic_contractible
private theorem clause2307 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ ¬(TopologyByExample.RationallyAcyclicSpace X) ∨ (ContractibleSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RationallyAcyclicSpace X)).elim (fun h1 ↦ Or.inr (@rule2307 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2307 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2307 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2308 (X : Type u) [TopologicalSpace X] [Subsingleton X] [SimplyConnectedSpace X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.subsingleton_simplyConnected_contractible
private theorem clause2308 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ ¬(SimplyConnectedSpace X) ∨ (ContractibleSpace X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr ((Classical.em (SimplyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2308 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2308 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2308 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2309 (X : Type u) [TopologicalSpace X] [Subsingleton X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T072 _ _ hn inferInstance h2)
private theorem clause2309 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (¬ IsMeagre (Set.univ : Set X)) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2309 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2309 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2309 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2310 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    T1Space X :=
    TopologyByExample.Develop.t1
private theorem clause2310 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Develop.Symmetrizable X) ∨ (T1Space X) :=
  (Classical.em (TopologyByExample.Develop.Symmetrizable X)).elim (fun h0 ↦ Or.inr (@rule2310 X t h0)) Or.inl
private theorem satisfies2310 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨266, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2310 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2311 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.RadialMore.Weak X :=
    TopologyByExample.RadialMore.weak_symm
private theorem clause2311 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Develop.Symmetrizable X) ∨ (TopologyByExample.RadialMore.Weak X) :=
  (Classical.em (TopologyByExample.Develop.Symmetrizable X)).elim (fun h0 ↦ Or.inr (@rule2311 X t h0)) Or.inl
private theorem satisfies2311 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨266, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2311 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2312 (X : Type u) [TopologicalSpace X] [TopologyByExample.TDSpace X] [TopologyByExample.CSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_tdSpace_of_cSpace
private theorem clause2312 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TDSpace X) ∨ ¬(TopologyByExample.CSpace X) ∨ (AlexandrovDiscrete X) :=
  (Classical.em (TopologyByExample.TDSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CSpace X)).elim (fun h1 ↦ Or.inr (@rule2312 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2312 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨267, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2312 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2313 (X : Type u) [TopologicalSpace X] [TopologyByExample.TDSpace X] :
    T0Space X :=
    TopologyByExample.t0Space_of_tdSpace
private theorem clause2313 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TDSpace X) ∨ (T0Space X) :=
  (Classical.em (TopologyByExample.TDSpace X)).elim (fun h0 ↦ Or.inr (@rule2313 X t h0)) Or.inl
private theorem satisfies2313 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨267, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2313 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2314 (X : Type u) [TopologicalSpace X] [TopologyByExample.TDSpace X] [TopologyByExample.ScottTopologySpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_tdSpace_of_scott
private theorem clause2314 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TDSpace X) ∨ ¬(TopologyByExample.ScottTopologySpace X) ∨ (AlexandrovDiscrete X) :=
  (Classical.em (TopologyByExample.TDSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScottTopologySpace X)).elim (fun h1 ↦ Or.inr (@rule2314 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2314 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨267, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2314 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2315 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    T2Space X :=
    TopologyByExample.HomeoGroups.t0_admitsGroup_t2
private theorem clause2315 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ (T2Space X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h1 ↦ Or.inr (@rule2315 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2315 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2315 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2316 (X : Type u) [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X] [SecondCountableTopology X] :
    Countable X :=
    TopologyByExample.countable_of_alexandrovDiscrete_of_secondCountableTopology
private theorem clause2316 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(AlexandrovDiscrete X) ∨ ¬(SecondCountableTopology X) ∨ (Countable X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (AlexandrovDiscrete X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr (@rule2316 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2316 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2316 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2317 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.BihomogeneousSpace X] :
    T1Space X :=
    TopologyByExample.t0_bihomogeneous_t1
private theorem clause2317 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(TopologyByExample.BihomogeneousSpace X) ∨ (T1Space X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BihomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule2317 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2317 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2317 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2318 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.CountableDimensionalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    Countable X :=
    TopologyByExample.countable_of_countableDimensional_hereditarilyConnected
private theorem clause2318 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(TopologyByExample.CountableDimensionalSpace X) ∨ ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ (Countable X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDimensionalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h2 ↦ Or.inr (@rule2318 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2318 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2318 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2319 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.CountableDimensionalSpace X] [TopologicalSpace.NoetherianSpace X] :
    Countable X :=
    TopologyByExample.countable_of_countableDimensional_noetherian
private theorem clause2319 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(TopologyByExample.CountableDimensionalSpace X) ∨ ¬(TopologicalSpace.NoetherianSpace X) ∨ (Countable X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDimensionalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h2 ↦ Or.inr (@rule2319 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2319 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2319 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2320 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.SampleTrivialResolutions.hasClosedPoint_of_t0_hasDispersionPoint
private theorem clause2320 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(TopologyByExample.HasDispersionPoint X) ∨ (TopologyByExample.HasClosedPoint X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h1 ↦ Or.inr (@rule2320 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2320 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2320 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2321 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.t0_hasDispersionPoint_soberSpace
private theorem clause2321 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(TopologyByExample.HasDispersionPoint X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h1 ↦ Or.inr (@rule2321 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2321 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2321 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2322 (X : Type u) [TopologicalSpace X] [T0Space X] [NormalSpace X] [TopologyByExample.HasDispersionPoint X] [LocallyConnectedSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_t0_normal_hasDispersionPoint_locallyConnected
private theorem clause2322 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(NormalSpace X) ∨ ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(LocallyConnectedSpace X) ∨ (CompletelyNormalSpace X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (NormalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h2 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h3 ↦ Or.inr (@rule2322 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2322 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2322 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2323 (X : Type u) [TopologicalSpace X] [T0Space X] [NormalSpace X] [TopologyByExample.HasDispersionPoint X] [LocallyConnectedSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    TopologyByExample.countablyMetacompactSpace_of_t0_normal_hasDispersionPoint_locallyConnected
private theorem clause2323 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(NormalSpace X) ∨ ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(LocallyConnectedSpace X) ∨ (TopologyByExample.CountablyMetacompactSpace X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (NormalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h2 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h3 ↦ Or.inr (@rule2323 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2323 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2323 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2324 (X : Type u) [TopologicalSpace X] [T0Space X] [NormalSpace X] [TopologyByExample.HasDispersionPoint X] [LocallyConnectedSpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.scatteredSpace_of_t0_normal_hasDispersionPoint_locallyConnected
private theorem clause2324 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(NormalSpace X) ∨ ¬(TopologyByExample.HasDispersionPoint X) ∨ ¬(LocallyConnectedSpace X) ∨ (TopologyByExample.ScatteredSpace X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (NormalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h2 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h3 ↦ Or.inr (@rule2324 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2324 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2324 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2325 (X : Type u) [TopologicalSpace X] [T0Space X] [RegularSpace X] :
    T25Space X :=
    TopologyByExample.t25Space_of_t0Space_of_regularSpace
private theorem clause2325 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(RegularSpace X) ∨ (T25Space X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr (@rule2325 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2325 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2325 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2326 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_t1Space_of_biconnectedSpace
private theorem clause2326 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2326 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2326 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2326 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2327 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.CountablyTightSpace X] :
    DiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f14_1 _ _ inferInstance inferInstance inferInstance hn)
private theorem clause2327 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.CountablyTightSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountablyTightSpace X)).elim (fun h2 ↦ Or.inr (@rule2327 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2327 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2327 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2328 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.hasDispersionPoint_hfpp
private theorem clause2328 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.HasDispersionPoint X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h1 ↦ Or.inr (@rule2328 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2328 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2328 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2329 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_t1Space_of_hasDispersionPoint
private theorem clause2329 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.HasDispersionPoint X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim (fun h1 ↦ Or.inr (@rule2329 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2329 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2329 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2330 (X : Type u) [TopologicalSpace X] [T1Space X] [FirstCountableTopology X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_almostDiscreteSpace
private theorem clause2330 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(FirstCountableTopology X) ∨ ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ (TopologicalSpace.IsCompletelyMetrizableSpace X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h2 ↦ Or.inr (@rule2330 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2330 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2330 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2331 (X : Type u) [TopologicalSpace X] [T1Space X] [FirstCountableTopology X] [TopologyByExample.CoherentSpace X] [BaireSpace X] :
    T2Space X :=
    TopologyByExample.t2Space_of_t1_firstCountable_coherent_baire
private theorem clause2331 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(FirstCountableTopology X) ∨ ¬(TopologyByExample.CoherentSpace X) ∨ ¬(BaireSpace X) ∨ (T2Space X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CoherentSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h3 ↦ Or.inr (@rule2331 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2331 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2331 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2332 (X : Type u) [TopologicalSpace X] [T1Space X] :
    TopologyByExample.DSpace X :=
    TopologyByExample.dSpace_of_t1Space
private theorem clause2332 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ (TopologyByExample.DSpace X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr (@rule2332 X t h0)) Or.inl
private theorem satisfies2332 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2332 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2333 (X : Type u) [TopologicalSpace X] [T1Space X] :
    R0Space X :=
    TopologyByExample.r0Space_of_t1Space
private theorem clause2333 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ (R0Space X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr (@rule2333 X t h0)) Or.inl
private theorem satisfies2333 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2333 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2334 (X : Type u) [TopologicalSpace X] [T1Space X] :
    TopologyByExample.TDSpace X :=
    TopologyByExample.tdSpace_of_t1Space
private theorem clause2334 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ (TopologyByExample.TDSpace X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr (@rule2334 X t h0)) Or.inl
private theorem satisfies2334 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2334 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2335 (X : Type u) [TopologicalSpace X] [T1Space X] :
    T0Space X :=
    inferInstance
private theorem clause2335 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ (T0Space X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr (@rule2335 X t h0)) Or.inl
private theorem satisfies2335 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2335 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2336 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.admitsHSpace_of_t1_isolated
private theorem clause2336 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.AdmitsHSpaceStructure X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h1 ↦ Or.inr (@rule2336 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2336 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2336 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2337 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_limitPointCompact h2
private theorem clause2337 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∨ (CountablyCompactSpace X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))).elim (fun h1 ↦ Or.inr (@rule2337 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2337 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2337 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2338 (X : Type u) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X] [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
private theorem clause2338 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (PreirreducibleSpace X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h2 ↦ Or.inr (@rule2338 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2338 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2338 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2339 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k10_1 _ _ inferInstance h2 hn)
private theorem clause2339 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (Countable X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule2339 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2339 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2339 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2340 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k6_1 _ _ inferInstance h2 hn)
private theorem clause2340 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence X) ∨ (TopologyByExample.VanDouwenDSpace (X)) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .fin .sequence X)).elim (fun h1 ↦ Or.inr (@rule2340 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2340 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2340 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2341 (X : Type u) [TopologicalSpace X] [T1Space X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.hasClosedPoint_of_t1Space
private theorem clause2341 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ (TopologyByExample.HasClosedPoint X) ∨ ¬(Nonempty X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasClosedPoint X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h2 ↦ False.elim (h1 (@rule2341 X t h0 h2))) id)))) Or.inl
private theorem satisfies2341 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2341 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2342 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.PSpace X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PSpace.countableDenseHomogeneousSpace_of_t1Space
private theorem clause2342 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.PSpace X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PSpace X)).elim (fun h1 ↦ Or.inr (@rule2342 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2342 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2342 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2343 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.PSpace X] :
    TopologyByExample.CountableSetsClosed X :=
    TopologyByExample.countableSetsClosed_of_t1_pSpace
private theorem clause2343 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.PSpace X) ∨ (TopologyByExample.CountableSetsClosed X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PSpace X)).elim (fun h1 ↦ Or.inr (@rule2343 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2343 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2343 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2344 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.PSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HarvestedImplications.compactOpenHomeoGroup_of_t1_pSpace_scattered
private theorem clause2344 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.PSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h2 ↦ Or.inr (@rule2344 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2344 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2344 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2345 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
private theorem clause2345 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.PseudonormalSpace X) ∨ (RegularSpace X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PseudonormalSpace X)).elim (fun h1 ↦ Or.inr (@rule2345 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2345 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2345 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2346 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.HarvestedImplications.sober_of_t1_scattered
private theorem clause2346 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule2346 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2346 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2346 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2347 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.SemiregularSpace X] :
    TopologyByExample.SemiHausdorffSpace X :=
    TopologyByExample.SemiHausdorffSpace.of_semiregular
private theorem clause2347 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.SemiregularSpace X) ∨ (TopologyByExample.SemiHausdorffSpace X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SemiregularSpace X)).elim (fun h1 ↦ Or.inr (@rule2347 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2347 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2347 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2348 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.finitelyManyOrbits_of_slh_torsion
private theorem clause2348 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyLocallyHomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionHomeomorphismGroup X)).elim (fun h2 ↦ Or.inr (@rule2348 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2348 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2348 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2349 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.RadialMore.Weak X] [FrechetUrysohnSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    FirstCountableTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r3_1 _ _ inferInstance inferInstance inferInstance inferInstance hn)
private theorem clause2349 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.RadialMore.Weak X) ∨ ¬(FrechetUrysohnSpace X) ∨ ¬(TopologyByExample.UniqueSequentialLimitsSpace X) ∨ (FirstCountableTopology X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RadialMore.Weak X)).elim (fun h1 ↦ Or.inr ((Classical.em (FrechetUrysohnSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.UniqueSequentialLimitsSpace X)).elim (fun h3 ↦ Or.inr (@rule2349 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2349 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2349 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2350 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoherentSpace X] [FirstCountableTopology X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.HarvestedImplications.kc_of_t1_wellFiltered_coherent_firstCountable
private theorem clause2350 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.WellFilteredSpace X) ∨ ¬(TopologyByExample.CoherentSpace X) ∨ ¬(FirstCountableTopology X) ∨ (TopologyByExample.KCSpace X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WellFilteredSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CoherentSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h3 ↦ Or.inr (@rule2350 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2350 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2350 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2351 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoherentSpace X] [LocallyCompactSpace X] :
    T2Space X :=
    TopologyByExample.t2Space_of_t1_of_wellFiltered_of_coherent_of_locallyCompact
private theorem clause2351 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.WellFilteredSpace X) ∨ ¬(TopologyByExample.CoherentSpace X) ∨ ¬(LocallyCompactSpace X) ∨ (T2Space X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WellFilteredSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CoherentSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h3 ↦ Or.inr (@rule2351 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2351 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause2351 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2352 (X : Type u) [TopologicalSpace X] [T2Space X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_mk_lt_continuum h2
private theorem clause2352 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(Cardinal.mk X < Cardinal.continuum) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (Cardinal.mk X < Cardinal.continuum)).elim (fun h1 ↦ Or.inr (@rule2352 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2352 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2352 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2353 (X : Type u) [TopologicalSpace X] [T2Space X] [FirstCountableTopology X] (h3 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c13_1 _ _ inferInstance inferInstance h3 hn)
private theorem clause2353 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(FirstCountableTopology X) ∨ ¬(TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum)).elim (fun h2 ↦ Or.inr (@rule2353 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2353 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2353 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2354 (X : Type u) [TopologicalSpace X] [T2Space X] [HereditarilyLindelofSpace X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.Cardinals.gdelta_points_of_hereditarilyLindelof
private theorem clause2354 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(HereditarilyLindelofSpace X) ∨ (∀ x : X, IsGδ ({x} : Set X)) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (HereditarilyLindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule2354 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2354 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2354 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2355 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.ClosedRetracts X :=
    TopologyByExample.closedRetracts_of_t2
private theorem clause2355 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ (TopologyByExample.ClosedRetracts X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr (@rule2355 X t h0)) Or.inl
private theorem satisfies2355 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2355 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2356 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    TopologyByExample.CompactTests.t2_k1h
private theorem clause2356 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ (TopologyByExample.CompactTests.KOneHausdorff X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr (@rule2356 X t h0)) Or.inl
private theorem satisfies2356 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2356 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2357 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.KCSquare X :=
    TopologyByExample.kcSquare_of_t2Space
private theorem clause2357 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ (TopologyByExample.KCSquare X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr (@rule2357 X t h0)) Or.inl
private theorem satisfies2357 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2357 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2358 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kcSpace_of_t2Space
private theorem clause2358 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ (TopologyByExample.KCSpace X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr (@rule2358 X t h0)) Or.inl
private theorem satisfies2358 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2358 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2359 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyHausdorffSpace.of_t2
private theorem clause2359 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ (TopologyByExample.LocallyHausdorffSpace X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr (@rule2359 X t h0)) Or.inl
private theorem satisfies2359 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2359 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2360 (X : Type u) [TopologicalSpace X] [T2Space X] :
    R1Space X :=
    inferInstance
private theorem clause2360 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ (R1Space X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr (@rule2360 X t h0)) Or.inl
private theorem satisfies2360 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2360 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2361 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.SemiHausdorffSpace X :=
    TopologyByExample.SemiHausdorffSpace.of_t2
private theorem clause2361 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ (TopologyByExample.SemiHausdorffSpace X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr (@rule2361 X t h0)) Or.inl
private theorem satisfies2361 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2361 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2362 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_t2Space
private theorem clause2362 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr (@rule2362 X t h0)) Or.inl
private theorem satisfies2362 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2362 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2363 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
private theorem clause2363 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ (T1Space X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr (@rule2363 X t h0)) Or.inl
private theorem satisfies2363 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2363 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2364 (X : Type u) [TopologicalSpace X] [T2Space X] [TopologyByExample.LocallyCountableSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a6_1 _ _ inferInstance inferInstance hn)
private theorem clause2364 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(TopologyByExample.LocallyCountableSpace X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyCountableSpace X)).elim (fun h1 ↦ Or.inr (@rule2364 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2364 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2364 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2365 (X : Type u) [TopologicalSpace X] [T2Space X] [TopologyByExample.RadialSpace X] [TopologicalSpace.SeparableSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.t2_radial_separable_cardAtMostContinuum
private theorem clause2365 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(TopologyByExample.RadialSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RadialSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h2 ↦ Or.inr (@rule2365 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2365 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2365 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2366 (X : Type u) [TopologicalSpace X] [T2Space X] (h2 : TopologyByExample.CoverGames.Wins .point .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a6_2 _ _ inferInstance h2 hn)
private theorem clause2366 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule2366 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2366 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2366 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2367 (X : Type u) [TopologicalSpace X] [T2Space X] [SequentialSpace X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.SatA.t2_sequential_stronglyKC
private theorem clause2367 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(SequentialSpace X) ∨ (TopologyByExample.StronglyKCSpace X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (SequentialSpace X)).elim (fun h1 ↦ Or.inr (@rule2367 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2367 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2367 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2368 (X : Type u) [TopologicalSpace X] [T2Space X] [SequentialSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.t2_sequential_weightAtMostContinuum_cardAtMostContinuum
private theorem clause2368 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(SequentialSpace X) ∨ ¬(TopologyByExample.WeightAtMostContinuum X) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (SequentialSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.WeightAtMostContinuum X)).elim (fun h2 ↦ Or.inr (@rule2368 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2368 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2368 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2369 (X : Type u) [TopologicalSpace X] [T2Space X] [TotallyDisconnectedSpace X] [WeaklyLocallyCompactSpace X] :
    ZeroDimensionalSpace X :=
    inferInstance
private theorem clause2369 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(TotallyDisconnectedSpace X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h2 ↦ Or.inr (@rule2369 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies2369 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause2369 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2370 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
private theorem clause2370 (X : Type u) [t : TopologicalSpace X] : ¬(T2Space X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (RegularSpace X) :=
  (Classical.em (T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2370 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2370 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨270, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2370 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2371 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.dimension h1
private theorem clause2371 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Manifold false X) ∨ (TopologyByExample.LocalModels.Fixed false X) :=
  (Classical.em (TopologyByExample.LocalModels.Manifold false X)).elim (fun h0 ↦ Or.inr (@rule2371 X t h0)) Or.inl
private theorem satisfies2371 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨272, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2371 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2372 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) :
    SecondCountableTopology X :=
    TopologyByExample.LocalModels.countable_base h1
private theorem clause2372 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Manifold false X) ∨ (SecondCountableTopology X) :=
  (Classical.em (TopologyByExample.LocalModels.Manifold false X)).elim (fun h0 ↦ Or.inr (@rule2372 X t h0)) Or.inl
private theorem satisfies2372 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨272, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2372 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2373 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) :
    T2Space X :=
    TopologyByExample.LocalModels.hausdorff h1
private theorem clause2373 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Manifold false X) ∨ (T2Space X) :=
  (Classical.em (TopologyByExample.LocalModels.Manifold false X)).elim (fun h0 ↦ Or.inr (@rule2373 X t h0)) Or.inl
private theorem satisfies2373 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨272, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2373 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2374 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) [TopologyByExample.UltrametrizableSpace X] :
    TopologyByExample.ScottTopologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T452 _ _ hn h1 inferInstance)
private theorem clause2374 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Manifold false X) ∨ ¬(TopologyByExample.UltrametrizableSpace X) ∨ (TopologyByExample.ScottTopologySpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Manifold false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltrametrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule2374 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2374 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨272, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2374 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2375 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.EmbeddableInRealLine X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T655 _ _ hn h1 inferInstance)
private theorem clause2375 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Manifold false X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.EmbeddableInRealLine X) :=
  (Classical.em (TopologyByExample.LocalModels.Manifold false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule2375 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2375 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨272, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2375 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2376 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.dimension h1
private theorem clause2376 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (TopologyByExample.LocalModels.Fixed true X) :=
  (Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h0 ↦ Or.inr (@rule2376 X t h0)) Or.inl
private theorem satisfies2376 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨271, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2376 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2377 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    SecondCountableTopology X :=
    TopologyByExample.LocalModels.countable_base h1
private theorem clause2377 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (SecondCountableTopology X) :=
  (Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h0 ↦ Or.inr (@rule2377 X t h0)) Or.inl
private theorem satisfies2377 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨271, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2377 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2378 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    T2Space X :=
    TopologyByExample.LocalModels.hausdorff h1
private theorem clause2378 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (T2Space X) :=
  (Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h0 ↦ Or.inr (@rule2378 X t h0)) Or.inl
private theorem satisfies2378 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨271, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2378 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2379 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) [TotallyDisconnectedSpace X] :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.m1_1 _ _ h1 inferInstance hn)
private theorem clause2379 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Manifold true X) ∨ ¬(TotallyDisconnectedSpace X) ∨ (Countable X) :=
  (Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2379 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2379 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨271, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2379 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2380 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.m1_2 _ _ h1 inferInstance hn)
private theorem clause2380 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Manifold true X) ∨ ¬(TotallyDisconnectedSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule2380 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2380 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨271, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2380 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2381 (X : Type u) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    Finite X :=
    TopologyByExample.TorontoSpace.finite_of_almostDiscrete
private theorem clause2381 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TorontoSpace X) ∨ ¬(TopologyByExample.AlmostDiscreteSpace X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.TorontoSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AlmostDiscreteSpace X)).elim (fun h1 ↦ Or.inr (@rule2381 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2381 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨273, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2381 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2382 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] [TopologyByExample.ConnectedQuasicomponents X] :
    TotallySeparatedSpace X :=
    TopologyByExample.ConnectedQuasicomponents.totallySeparated
private theorem clause2382 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.ConnectedQuasicomponents X) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ConnectedQuasicomponents X)).elim (fun h1 ↦ Or.inr (@rule2382 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2382 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2382 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2383 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    inferInstance
private theorem clause2383 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2383 X t h0)) Or.inl
private theorem satisfies2383 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2383 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2384 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    TopologyByExample.PolishSpaces.totallyDisconnected_hasCountableDispersionSet
private theorem clause2384 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2384 X t h0)) Or.inl
private theorem satisfies2384 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2384 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2385 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.PolishSpaces.totallyDisconnected_punctiform
private theorem clause2385 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ (TopologyByExample.PunctiformSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2385 X t h0)) Or.inl
private theorem satisfies2385 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2385 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2386 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.SizeTwoGapResolutions.soberSpace_of_totallyDisconnected
private theorem clause2386 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2386 X t h0)) Or.inl
private theorem satisfies2386 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2386 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2387 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    T1Space X :=
    inferInstance
private theorem clause2387 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ (T1Space X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2387 X t h0)) Or.inl
private theorem satisfies2387 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2387 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2388 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    inferInstance
private theorem clause2388 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2388 X t h0)) Or.inl
private theorem satisfies2388 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2388 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2389 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T858 _ _ hn inferInstance inferInstance)
private theorem clause2389 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .history X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule2389 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2389 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2389 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2390 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.Alpha.Space .one X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T191 _ _ hn inferInstance h2)
private theorem clause2390 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.Alpha.Space .one X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2390 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2390 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2390 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2391 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T772 _ _ hn inferInstance h2)
private theorem clause2391 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2391 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2391 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2391 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2392 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    BaireSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T396 _ _ hn inferInstance h2)
private theorem clause2392 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (BaireSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2392 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2392 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2392 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2393 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T577 _ _ hn inferInstance h2)
private theorem clause2393 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2393 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2393 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2393 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2394 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T277 _ _ hn inferInstance h2)
private theorem clause2394 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.CollectionwiseNormalSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2394 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2394 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2394 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2395 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CountablyTightSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T243 _ _ hn inferInstance h2)
private theorem clause2395 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.CountablyTightSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2395 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2395 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2395 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2396 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CountablyMetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T412 _ _ hn inferInstance h2)
private theorem clause2396 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.CountablyMetacompactSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2396 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2396 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2396 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2397 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.GeneralizedOrderedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T432 _ _ hn inferInstance h2)
private theorem clause2397 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.GeneralizedOrderedSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2397 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2397 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2397 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2398 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    CompactlyGeneratedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T366 _ _ hn inferInstance h2)
private theorem clause2398 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (CompactlyGeneratedSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2398 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2398 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2398 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2399 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.MetaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T209 _ _ hn inferInstance h2)
private theorem clause2399 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.MetaLindelofSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2399 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2399 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2399 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2400 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T353 _ _ hn inferInstance h2)
private theorem clause2400 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2400 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2400 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause2400 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2401 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.RealcompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T626 _ _ hn inferInstance h2)
private theorem clause2401 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.RealcompactSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2401 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2401 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2401 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2402 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.RigidSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T245 _ _ hn inferInstance h2)
private theorem clause2402 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.RigidSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2402 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2402 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2402 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2403 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T734 _ _ hn inferInstance h2)
private theorem clause2403 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (¬ IsMeagre (Set.univ : Set X)) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2403 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2403 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2403 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2404 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T859 _ _ hn inferInstance h2)
private theorem clause2404 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .history X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2404 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2404 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2404 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2405 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.StronglyKCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T589 _ _ hn inferInstance h2)
private theorem clause2405 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.StronglyKCSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2405 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2405 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2405 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2406 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.SubmetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T207 _ _ hn inferInstance h2)
private theorem clause2406 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.SubmetacompactSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2406 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2406 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2406 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2407 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.WeaklyLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T380 _ _ inferInstance h2 hn)
private theorem clause2407 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.WeaklyLindelofSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule2407 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2407 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2407 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2408 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.Alpha.Space .one X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T067 _ _ hn inferInstance h2)
private theorem clause2408 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (TopologyByExample.Alpha.Space .one X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h1 ↦ Or.inr (@rule2408 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2408 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2408 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2409 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.CountablyTightSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T109 _ _ hn inferInstance h2)
private theorem clause2409 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (TopologyByExample.CountablyTightSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h1 ↦ Or.inr (@rule2409 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2409 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2409 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2410 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.GeneralizedOrderedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T267 _ _ hn inferInstance h2)
private theorem clause2410 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (TopologyByExample.GeneralizedOrderedSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h1 ↦ Or.inr (@rule2410 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2410 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2410 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2411 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.MetaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T081 _ _ hn inferInstance h2)
private theorem clause2411 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (TopologyByExample.MetaLindelofSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h1 ↦ Or.inr (@rule2411 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2411 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2411 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2412 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.RadialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T217 _ _ hn inferInstance h2)
private theorem clause2412 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (TopologyByExample.RadialSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h1 ↦ Or.inr (@rule2412 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2412 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2412 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2413 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.StronglyKCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T125 _ _ hn inferInstance h2)
private theorem clause2413 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (TopologyByExample.StronglyKCSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h1 ↦ Or.inr (@rule2413 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2413 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2413 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2414 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.SubmetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T079 _ _ hn inferInstance h2)
private theorem clause2414 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (TopologyByExample.SubmetacompactSpace X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h1 ↦ Or.inr (@rule2414 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2414 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2414 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2415 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    CompletelyRegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T171 _ _ inferInstance hn h2)
private theorem clause2415 (X : Type u) [t : TopologicalSpace X] : ¬(TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ∨ (CompletelyRegularSpace X ∧ T2Space X) :=
  (Classical.em (TotallyDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakLocalContractible (X))).elim (fun h1 ↦ Or.inr (@rule2415 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2415 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨277, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2415 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2416 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.FinitelyGeneratedHomologySpace X] :
    Finite X :=
    TopologyByExample.TotallyPathDisconnectedSpace.finite_of_finitelyGeneratedHomology
private theorem clause2416 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ ¬(TopologyByExample.FinitelyGeneratedHomologySpace X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FinitelyGeneratedHomologySpace X)).elim (fun h1 ↦ Or.inr (@rule2416 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies2416 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause2416 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2417 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.abelianFundamentalGroupSpace
private theorem clause2417 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.AbelianFundamentalGroupSpace X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2417 X t h0)) Or.inl
private theorem satisfies2417 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2417 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2418 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.asphericalSpace
private theorem clause2418 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.AsphericalSpace X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2418 X t h0)) Or.inl
private theorem satisfies2418 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2418 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2419 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace
private theorem clause2419 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.FiniteFundamentalGroupSpace X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2419 X t h0)) Or.inl
private theorem satisfies2419 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2419 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2420 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_disconnected
private theorem clause2420 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.LocalHomotopy.SemiSimple (X)) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2420 X t h0)) Or.inl
private theorem satisfies2420 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2420 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule2421 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    T1Space X :=
    inferInstance
private theorem clause2421 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (T1Space X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule2421 X t h0)) Or.inl
private theorem satisfies2421 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause2421 X))
private theorem chunk0 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 2076 ≤ i.val) (hhi : i.val < 2204) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 2140 then if h1 : i.val < 2108 then if h2 : i.val < 2092 then if h3 : i.val < 2084 then if h4 : i.val < 2080 then if h5 : i.val < 2078 then if h6 : i.val < 2077 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨2076, of_decide_eq_true rfl⟩).symm (satisfies2076 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2077, of_decide_eq_true rfl⟩).symm (satisfies2077 X) else if h6 : i.val < 2079 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2078, of_decide_eq_true rfl⟩).symm (satisfies2078 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2079, of_decide_eq_true rfl⟩).symm (satisfies2079 X) else if h5 : i.val < 2082 then if h6 : i.val < 2081 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2080, of_decide_eq_true rfl⟩).symm (satisfies2080 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2081, of_decide_eq_true rfl⟩).symm (satisfies2081 X) else if h6 : i.val < 2083 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2082, of_decide_eq_true rfl⟩).symm (satisfies2082 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2083, of_decide_eq_true rfl⟩).symm (satisfies2083 X) else if h4 : i.val < 2088 then if h5 : i.val < 2086 then if h6 : i.val < 2085 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2084, of_decide_eq_true rfl⟩).symm (satisfies2084 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2085, of_decide_eq_true rfl⟩).symm (satisfies2085 X) else if h6 : i.val < 2087 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2086, of_decide_eq_true rfl⟩).symm (satisfies2086 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2087, of_decide_eq_true rfl⟩).symm (satisfies2087 X) else if h5 : i.val < 2090 then if h6 : i.val < 2089 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2088, of_decide_eq_true rfl⟩).symm (satisfies2088 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2089, of_decide_eq_true rfl⟩).symm (satisfies2089 X) else if h6 : i.val < 2091 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2090, of_decide_eq_true rfl⟩).symm (satisfies2090 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2091, of_decide_eq_true rfl⟩).symm (satisfies2091 X) else if h3 : i.val < 2100 then if h4 : i.val < 2096 then if h5 : i.val < 2094 then if h6 : i.val < 2093 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨2092, of_decide_eq_true rfl⟩).symm (satisfies2092 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2093, of_decide_eq_true rfl⟩).symm (satisfies2093 X) else if h6 : i.val < 2095 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2094, of_decide_eq_true rfl⟩).symm (satisfies2094 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2095, of_decide_eq_true rfl⟩).symm (satisfies2095 X) else if h5 : i.val < 2098 then if h6 : i.val < 2097 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2096, of_decide_eq_true rfl⟩).symm (satisfies2096 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2097, of_decide_eq_true rfl⟩).symm (satisfies2097 X) else if h6 : i.val < 2099 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2098, of_decide_eq_true rfl⟩).symm (satisfies2098 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2099, of_decide_eq_true rfl⟩).symm (satisfies2099 X) else if h4 : i.val < 2104 then if h5 : i.val < 2102 then if h6 : i.val < 2101 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2100, of_decide_eq_true rfl⟩).symm (satisfies2100 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2101, of_decide_eq_true rfl⟩).symm (satisfies2101 X) else if h6 : i.val < 2103 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2102, of_decide_eq_true rfl⟩).symm (satisfies2102 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2103, of_decide_eq_true rfl⟩).symm (satisfies2103 X) else if h5 : i.val < 2106 then if h6 : i.val < 2105 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2104, of_decide_eq_true rfl⟩).symm (satisfies2104 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2105, of_decide_eq_true rfl⟩).symm (satisfies2105 X) else if h6 : i.val < 2107 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2106, of_decide_eq_true rfl⟩).symm (satisfies2106 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨2107, of_decide_eq_true rfl⟩).symm (satisfies2107 X) else if h2 : i.val < 2124 then if h3 : i.val < 2116 then if h4 : i.val < 2112 then if h5 : i.val < 2110 then if h6 : i.val < 2109 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨2108, of_decide_eq_true rfl⟩).symm (satisfies2108 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2109, of_decide_eq_true rfl⟩).symm (satisfies2109 X) else if h6 : i.val < 2111 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2110, of_decide_eq_true rfl⟩).symm (satisfies2110 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2111, of_decide_eq_true rfl⟩).symm (satisfies2111 X) else if h5 : i.val < 2114 then if h6 : i.val < 2113 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2112, of_decide_eq_true rfl⟩).symm (satisfies2112 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2113, of_decide_eq_true rfl⟩).symm (satisfies2113 X) else if h6 : i.val < 2115 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2114, of_decide_eq_true rfl⟩).symm (satisfies2114 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2115, of_decide_eq_true rfl⟩).symm (satisfies2115 X) else if h4 : i.val < 2120 then if h5 : i.val < 2118 then if h6 : i.val < 2117 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2116, of_decide_eq_true rfl⟩).symm (satisfies2116 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2117, of_decide_eq_true rfl⟩).symm (satisfies2117 X) else if h6 : i.val < 2119 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2118, of_decide_eq_true rfl⟩).symm (satisfies2118 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2119, of_decide_eq_true rfl⟩).symm (satisfies2119 X) else if h5 : i.val < 2122 then if h6 : i.val < 2121 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2120, of_decide_eq_true rfl⟩).symm (satisfies2120 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2121, of_decide_eq_true rfl⟩).symm (satisfies2121 X) else if h6 : i.val < 2123 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2122, of_decide_eq_true rfl⟩).symm (satisfies2122 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2123, of_decide_eq_true rfl⟩).symm (satisfies2123 X) else if h3 : i.val < 2132 then if h4 : i.val < 2128 then if h5 : i.val < 2126 then if h6 : i.val < 2125 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨2124, of_decide_eq_true rfl⟩).symm (satisfies2124 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2125, of_decide_eq_true rfl⟩).symm (satisfies2125 X) else if h6 : i.val < 2127 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2126, of_decide_eq_true rfl⟩).symm (satisfies2126 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2127, of_decide_eq_true rfl⟩).symm (satisfies2127 X) else if h5 : i.val < 2130 then if h6 : i.val < 2129 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2128, of_decide_eq_true rfl⟩).symm (satisfies2128 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2129, of_decide_eq_true rfl⟩).symm (satisfies2129 X) else if h6 : i.val < 2131 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2130, of_decide_eq_true rfl⟩).symm (satisfies2130 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2131, of_decide_eq_true rfl⟩).symm (satisfies2131 X) else if h4 : i.val < 2136 then if h5 : i.val < 2134 then if h6 : i.val < 2133 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2132, of_decide_eq_true rfl⟩).symm (satisfies2132 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2133, of_decide_eq_true rfl⟩).symm (satisfies2133 X) else if h6 : i.val < 2135 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2134, of_decide_eq_true rfl⟩).symm (satisfies2134 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2135, of_decide_eq_true rfl⟩).symm (satisfies2135 X) else if h5 : i.val < 2138 then if h6 : i.val < 2137 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2136, of_decide_eq_true rfl⟩).symm (satisfies2136 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2137, of_decide_eq_true rfl⟩).symm (satisfies2137 X) else if h6 : i.val < 2139 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2138, of_decide_eq_true rfl⟩).symm (satisfies2138 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨2139, of_decide_eq_true rfl⟩).symm (satisfies2139 X) else if h1 : i.val < 2172 then if h2 : i.val < 2156 then if h3 : i.val < 2148 then if h4 : i.val < 2144 then if h5 : i.val < 2142 then if h6 : i.val < 2141 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨2140, of_decide_eq_true rfl⟩).symm (satisfies2140 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2141, of_decide_eq_true rfl⟩).symm (satisfies2141 X) else if h6 : i.val < 2143 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2142, of_decide_eq_true rfl⟩).symm (satisfies2142 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2143, of_decide_eq_true rfl⟩).symm (satisfies2143 X) else if h5 : i.val < 2146 then if h6 : i.val < 2145 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2144, of_decide_eq_true rfl⟩).symm (satisfies2144 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2145, of_decide_eq_true rfl⟩).symm (satisfies2145 X) else if h6 : i.val < 2147 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2146, of_decide_eq_true rfl⟩).symm (satisfies2146 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2147, of_decide_eq_true rfl⟩).symm (satisfies2147 X) else if h4 : i.val < 2152 then if h5 : i.val < 2150 then if h6 : i.val < 2149 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2148, of_decide_eq_true rfl⟩).symm (satisfies2148 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2149, of_decide_eq_true rfl⟩).symm (satisfies2149 X) else if h6 : i.val < 2151 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2150, of_decide_eq_true rfl⟩).symm (satisfies2150 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2151, of_decide_eq_true rfl⟩).symm (satisfies2151 X) else if h5 : i.val < 2154 then if h6 : i.val < 2153 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2152, of_decide_eq_true rfl⟩).symm (satisfies2152 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2153, of_decide_eq_true rfl⟩).symm (satisfies2153 X) else if h6 : i.val < 2155 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2154, of_decide_eq_true rfl⟩).symm (satisfies2154 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2155, of_decide_eq_true rfl⟩).symm (satisfies2155 X) else if h3 : i.val < 2164 then if h4 : i.val < 2160 then if h5 : i.val < 2158 then if h6 : i.val < 2157 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨2156, of_decide_eq_true rfl⟩).symm (satisfies2156 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2157, of_decide_eq_true rfl⟩).symm (satisfies2157 X) else if h6 : i.val < 2159 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2158, of_decide_eq_true rfl⟩).symm (satisfies2158 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2159, of_decide_eq_true rfl⟩).symm (satisfies2159 X) else if h5 : i.val < 2162 then if h6 : i.val < 2161 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2160, of_decide_eq_true rfl⟩).symm (satisfies2160 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2161, of_decide_eq_true rfl⟩).symm (satisfies2161 X) else if h6 : i.val < 2163 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2162, of_decide_eq_true rfl⟩).symm (satisfies2162 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2163, of_decide_eq_true rfl⟩).symm (satisfies2163 X) else if h4 : i.val < 2168 then if h5 : i.val < 2166 then if h6 : i.val < 2165 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2164, of_decide_eq_true rfl⟩).symm (satisfies2164 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2165, of_decide_eq_true rfl⟩).symm (satisfies2165 X) else if h6 : i.val < 2167 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2166, of_decide_eq_true rfl⟩).symm (satisfies2166 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2167, of_decide_eq_true rfl⟩).symm (satisfies2167 X) else if h5 : i.val < 2170 then if h6 : i.val < 2169 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2168, of_decide_eq_true rfl⟩).symm (satisfies2168 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2169, of_decide_eq_true rfl⟩).symm (satisfies2169 X) else if h6 : i.val < 2171 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2170, of_decide_eq_true rfl⟩).symm (satisfies2170 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨2171, of_decide_eq_true rfl⟩).symm (satisfies2171 X) else if h2 : i.val < 2188 then if h3 : i.val < 2180 then if h4 : i.val < 2176 then if h5 : i.val < 2174 then if h6 : i.val < 2173 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨2172, of_decide_eq_true rfl⟩).symm (satisfies2172 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2173, of_decide_eq_true rfl⟩).symm (satisfies2173 X) else if h6 : i.val < 2175 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2174, of_decide_eq_true rfl⟩).symm (satisfies2174 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2175, of_decide_eq_true rfl⟩).symm (satisfies2175 X) else if h5 : i.val < 2178 then if h6 : i.val < 2177 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2176, of_decide_eq_true rfl⟩).symm (satisfies2176 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2177, of_decide_eq_true rfl⟩).symm (satisfies2177 X) else if h6 : i.val < 2179 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2178, of_decide_eq_true rfl⟩).symm (satisfies2178 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2179, of_decide_eq_true rfl⟩).symm (satisfies2179 X) else if h4 : i.val < 2184 then if h5 : i.val < 2182 then if h6 : i.val < 2181 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2180, of_decide_eq_true rfl⟩).symm (satisfies2180 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2181, of_decide_eq_true rfl⟩).symm (satisfies2181 X) else if h6 : i.val < 2183 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2182, of_decide_eq_true rfl⟩).symm (satisfies2182 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2183, of_decide_eq_true rfl⟩).symm (satisfies2183 X) else if h5 : i.val < 2186 then if h6 : i.val < 2185 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2184, of_decide_eq_true rfl⟩).symm (satisfies2184 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2185, of_decide_eq_true rfl⟩).symm (satisfies2185 X) else if h6 : i.val < 2187 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2186, of_decide_eq_true rfl⟩).symm (satisfies2186 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2187, of_decide_eq_true rfl⟩).symm (satisfies2187 X) else if h3 : i.val < 2196 then if h4 : i.val < 2192 then if h5 : i.val < 2190 then if h6 : i.val < 2189 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨2188, of_decide_eq_true rfl⟩).symm (satisfies2188 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2189, of_decide_eq_true rfl⟩).symm (satisfies2189 X) else if h6 : i.val < 2191 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2190, of_decide_eq_true rfl⟩).symm (satisfies2190 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2191, of_decide_eq_true rfl⟩).symm (satisfies2191 X) else if h5 : i.val < 2194 then if h6 : i.val < 2193 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2192, of_decide_eq_true rfl⟩).symm (satisfies2192 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2193, of_decide_eq_true rfl⟩).symm (satisfies2193 X) else if h6 : i.val < 2195 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2194, of_decide_eq_true rfl⟩).symm (satisfies2194 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2195, of_decide_eq_true rfl⟩).symm (satisfies2195 X) else if h4 : i.val < 2200 then if h5 : i.val < 2198 then if h6 : i.val < 2197 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2196, of_decide_eq_true rfl⟩).symm (satisfies2196 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2197, of_decide_eq_true rfl⟩).symm (satisfies2197 X) else if h6 : i.val < 2199 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2198, of_decide_eq_true rfl⟩).symm (satisfies2198 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2199, of_decide_eq_true rfl⟩).symm (satisfies2199 X) else if h5 : i.val < 2202 then if h6 : i.val < 2201 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2200, of_decide_eq_true rfl⟩).symm (satisfies2200 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2201, of_decide_eq_true rfl⟩).symm (satisfies2201 X) else if h6 : i.val < 2203 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2202, of_decide_eq_true rfl⟩).symm (satisfies2202 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨2203, of_decide_eq_true rfl⟩).symm (satisfies2203 X)
private theorem chunk1 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 2204 ≤ i.val) (hhi : i.val < 2332) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 2268 then if h1 : i.val < 2236 then if h2 : i.val < 2220 then if h3 : i.val < 2212 then if h4 : i.val < 2208 then if h5 : i.val < 2206 then if h6 : i.val < 2205 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨2204, of_decide_eq_true rfl⟩).symm (satisfies2204 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2205, of_decide_eq_true rfl⟩).symm (satisfies2205 X) else if h6 : i.val < 2207 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2206, of_decide_eq_true rfl⟩).symm (satisfies2206 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2207, of_decide_eq_true rfl⟩).symm (satisfies2207 X) else if h5 : i.val < 2210 then if h6 : i.val < 2209 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2208, of_decide_eq_true rfl⟩).symm (satisfies2208 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2209, of_decide_eq_true rfl⟩).symm (satisfies2209 X) else if h6 : i.val < 2211 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2210, of_decide_eq_true rfl⟩).symm (satisfies2210 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2211, of_decide_eq_true rfl⟩).symm (satisfies2211 X) else if h4 : i.val < 2216 then if h5 : i.val < 2214 then if h6 : i.val < 2213 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2212, of_decide_eq_true rfl⟩).symm (satisfies2212 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2213, of_decide_eq_true rfl⟩).symm (satisfies2213 X) else if h6 : i.val < 2215 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2214, of_decide_eq_true rfl⟩).symm (satisfies2214 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2215, of_decide_eq_true rfl⟩).symm (satisfies2215 X) else if h5 : i.val < 2218 then if h6 : i.val < 2217 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2216, of_decide_eq_true rfl⟩).symm (satisfies2216 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2217, of_decide_eq_true rfl⟩).symm (satisfies2217 X) else if h6 : i.val < 2219 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2218, of_decide_eq_true rfl⟩).symm (satisfies2218 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2219, of_decide_eq_true rfl⟩).symm (satisfies2219 X) else if h3 : i.val < 2228 then if h4 : i.val < 2224 then if h5 : i.val < 2222 then if h6 : i.val < 2221 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨2220, of_decide_eq_true rfl⟩).symm (satisfies2220 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2221, of_decide_eq_true rfl⟩).symm (satisfies2221 X) else if h6 : i.val < 2223 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2222, of_decide_eq_true rfl⟩).symm (satisfies2222 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2223, of_decide_eq_true rfl⟩).symm (satisfies2223 X) else if h5 : i.val < 2226 then if h6 : i.val < 2225 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2224, of_decide_eq_true rfl⟩).symm (satisfies2224 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2225, of_decide_eq_true rfl⟩).symm (satisfies2225 X) else if h6 : i.val < 2227 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2226, of_decide_eq_true rfl⟩).symm (satisfies2226 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2227, of_decide_eq_true rfl⟩).symm (satisfies2227 X) else if h4 : i.val < 2232 then if h5 : i.val < 2230 then if h6 : i.val < 2229 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2228, of_decide_eq_true rfl⟩).symm (satisfies2228 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2229, of_decide_eq_true rfl⟩).symm (satisfies2229 X) else if h6 : i.val < 2231 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2230, of_decide_eq_true rfl⟩).symm (satisfies2230 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2231, of_decide_eq_true rfl⟩).symm (satisfies2231 X) else if h5 : i.val < 2234 then if h6 : i.val < 2233 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2232, of_decide_eq_true rfl⟩).symm (satisfies2232 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2233, of_decide_eq_true rfl⟩).symm (satisfies2233 X) else if h6 : i.val < 2235 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2234, of_decide_eq_true rfl⟩).symm (satisfies2234 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨2235, of_decide_eq_true rfl⟩).symm (satisfies2235 X) else if h2 : i.val < 2252 then if h3 : i.val < 2244 then if h4 : i.val < 2240 then if h5 : i.val < 2238 then if h6 : i.val < 2237 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨2236, of_decide_eq_true rfl⟩).symm (satisfies2236 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2237, of_decide_eq_true rfl⟩).symm (satisfies2237 X) else if h6 : i.val < 2239 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2238, of_decide_eq_true rfl⟩).symm (satisfies2238 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2239, of_decide_eq_true rfl⟩).symm (satisfies2239 X) else if h5 : i.val < 2242 then if h6 : i.val < 2241 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2240, of_decide_eq_true rfl⟩).symm (satisfies2240 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2241, of_decide_eq_true rfl⟩).symm (satisfies2241 X) else if h6 : i.val < 2243 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2242, of_decide_eq_true rfl⟩).symm (satisfies2242 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2243, of_decide_eq_true rfl⟩).symm (satisfies2243 X) else if h4 : i.val < 2248 then if h5 : i.val < 2246 then if h6 : i.val < 2245 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2244, of_decide_eq_true rfl⟩).symm (satisfies2244 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2245, of_decide_eq_true rfl⟩).symm (satisfies2245 X) else if h6 : i.val < 2247 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2246, of_decide_eq_true rfl⟩).symm (satisfies2246 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2247, of_decide_eq_true rfl⟩).symm (satisfies2247 X) else if h5 : i.val < 2250 then if h6 : i.val < 2249 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2248, of_decide_eq_true rfl⟩).symm (satisfies2248 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2249, of_decide_eq_true rfl⟩).symm (satisfies2249 X) else if h6 : i.val < 2251 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2250, of_decide_eq_true rfl⟩).symm (satisfies2250 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2251, of_decide_eq_true rfl⟩).symm (satisfies2251 X) else if h3 : i.val < 2260 then if h4 : i.val < 2256 then if h5 : i.val < 2254 then if h6 : i.val < 2253 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨2252, of_decide_eq_true rfl⟩).symm (satisfies2252 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2253, of_decide_eq_true rfl⟩).symm (satisfies2253 X) else if h6 : i.val < 2255 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2254, of_decide_eq_true rfl⟩).symm (satisfies2254 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2255, of_decide_eq_true rfl⟩).symm (satisfies2255 X) else if h5 : i.val < 2258 then if h6 : i.val < 2257 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2256, of_decide_eq_true rfl⟩).symm (satisfies2256 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2257, of_decide_eq_true rfl⟩).symm (satisfies2257 X) else if h6 : i.val < 2259 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2258, of_decide_eq_true rfl⟩).symm (satisfies2258 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2259, of_decide_eq_true rfl⟩).symm (satisfies2259 X) else if h4 : i.val < 2264 then if h5 : i.val < 2262 then if h6 : i.val < 2261 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2260, of_decide_eq_true rfl⟩).symm (satisfies2260 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2261, of_decide_eq_true rfl⟩).symm (satisfies2261 X) else if h6 : i.val < 2263 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2262, of_decide_eq_true rfl⟩).symm (satisfies2262 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2263, of_decide_eq_true rfl⟩).symm (satisfies2263 X) else if h5 : i.val < 2266 then if h6 : i.val < 2265 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2264, of_decide_eq_true rfl⟩).symm (satisfies2264 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2265, of_decide_eq_true rfl⟩).symm (satisfies2265 X) else if h6 : i.val < 2267 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2266, of_decide_eq_true rfl⟩).symm (satisfies2266 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨2267, of_decide_eq_true rfl⟩).symm (satisfies2267 X) else if h1 : i.val < 2300 then if h2 : i.val < 2284 then if h3 : i.val < 2276 then if h4 : i.val < 2272 then if h5 : i.val < 2270 then if h6 : i.val < 2269 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨2268, of_decide_eq_true rfl⟩).symm (satisfies2268 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2269, of_decide_eq_true rfl⟩).symm (satisfies2269 X) else if h6 : i.val < 2271 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2270, of_decide_eq_true rfl⟩).symm (satisfies2270 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2271, of_decide_eq_true rfl⟩).symm (satisfies2271 X) else if h5 : i.val < 2274 then if h6 : i.val < 2273 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2272, of_decide_eq_true rfl⟩).symm (satisfies2272 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2273, of_decide_eq_true rfl⟩).symm (satisfies2273 X) else if h6 : i.val < 2275 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2274, of_decide_eq_true rfl⟩).symm (satisfies2274 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2275, of_decide_eq_true rfl⟩).symm (satisfies2275 X) else if h4 : i.val < 2280 then if h5 : i.val < 2278 then if h6 : i.val < 2277 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2276, of_decide_eq_true rfl⟩).symm (satisfies2276 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2277, of_decide_eq_true rfl⟩).symm (satisfies2277 X) else if h6 : i.val < 2279 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2278, of_decide_eq_true rfl⟩).symm (satisfies2278 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2279, of_decide_eq_true rfl⟩).symm (satisfies2279 X) else if h5 : i.val < 2282 then if h6 : i.val < 2281 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2280, of_decide_eq_true rfl⟩).symm (satisfies2280 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2281, of_decide_eq_true rfl⟩).symm (satisfies2281 X) else if h6 : i.val < 2283 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2282, of_decide_eq_true rfl⟩).symm (satisfies2282 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2283, of_decide_eq_true rfl⟩).symm (satisfies2283 X) else if h3 : i.val < 2292 then if h4 : i.val < 2288 then if h5 : i.val < 2286 then if h6 : i.val < 2285 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨2284, of_decide_eq_true rfl⟩).symm (satisfies2284 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2285, of_decide_eq_true rfl⟩).symm (satisfies2285 X) else if h6 : i.val < 2287 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2286, of_decide_eq_true rfl⟩).symm (satisfies2286 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2287, of_decide_eq_true rfl⟩).symm (satisfies2287 X) else if h5 : i.val < 2290 then if h6 : i.val < 2289 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2288, of_decide_eq_true rfl⟩).symm (satisfies2288 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2289, of_decide_eq_true rfl⟩).symm (satisfies2289 X) else if h6 : i.val < 2291 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2290, of_decide_eq_true rfl⟩).symm (satisfies2290 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2291, of_decide_eq_true rfl⟩).symm (satisfies2291 X) else if h4 : i.val < 2296 then if h5 : i.val < 2294 then if h6 : i.val < 2293 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2292, of_decide_eq_true rfl⟩).symm (satisfies2292 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2293, of_decide_eq_true rfl⟩).symm (satisfies2293 X) else if h6 : i.val < 2295 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2294, of_decide_eq_true rfl⟩).symm (satisfies2294 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2295, of_decide_eq_true rfl⟩).symm (satisfies2295 X) else if h5 : i.val < 2298 then if h6 : i.val < 2297 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2296, of_decide_eq_true rfl⟩).symm (satisfies2296 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2297, of_decide_eq_true rfl⟩).symm (satisfies2297 X) else if h6 : i.val < 2299 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2298, of_decide_eq_true rfl⟩).symm (satisfies2298 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨2299, of_decide_eq_true rfl⟩).symm (satisfies2299 X) else if h2 : i.val < 2316 then if h3 : i.val < 2308 then if h4 : i.val < 2304 then if h5 : i.val < 2302 then if h6 : i.val < 2301 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨2300, of_decide_eq_true rfl⟩).symm (satisfies2300 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2301, of_decide_eq_true rfl⟩).symm (satisfies2301 X) else if h6 : i.val < 2303 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2302, of_decide_eq_true rfl⟩).symm (satisfies2302 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2303, of_decide_eq_true rfl⟩).symm (satisfies2303 X) else if h5 : i.val < 2306 then if h6 : i.val < 2305 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2304, of_decide_eq_true rfl⟩).symm (satisfies2304 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2305, of_decide_eq_true rfl⟩).symm (satisfies2305 X) else if h6 : i.val < 2307 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2306, of_decide_eq_true rfl⟩).symm (satisfies2306 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2307, of_decide_eq_true rfl⟩).symm (satisfies2307 X) else if h4 : i.val < 2312 then if h5 : i.val < 2310 then if h6 : i.val < 2309 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2308, of_decide_eq_true rfl⟩).symm (satisfies2308 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2309, of_decide_eq_true rfl⟩).symm (satisfies2309 X) else if h6 : i.val < 2311 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2310, of_decide_eq_true rfl⟩).symm (satisfies2310 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2311, of_decide_eq_true rfl⟩).symm (satisfies2311 X) else if h5 : i.val < 2314 then if h6 : i.val < 2313 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2312, of_decide_eq_true rfl⟩).symm (satisfies2312 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2313, of_decide_eq_true rfl⟩).symm (satisfies2313 X) else if h6 : i.val < 2315 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2314, of_decide_eq_true rfl⟩).symm (satisfies2314 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2315, of_decide_eq_true rfl⟩).symm (satisfies2315 X) else if h3 : i.val < 2324 then if h4 : i.val < 2320 then if h5 : i.val < 2318 then if h6 : i.val < 2317 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨2316, of_decide_eq_true rfl⟩).symm (satisfies2316 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2317, of_decide_eq_true rfl⟩).symm (satisfies2317 X) else if h6 : i.val < 2319 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2318, of_decide_eq_true rfl⟩).symm (satisfies2318 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2319, of_decide_eq_true rfl⟩).symm (satisfies2319 X) else if h5 : i.val < 2322 then if h6 : i.val < 2321 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2320, of_decide_eq_true rfl⟩).symm (satisfies2320 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2321, of_decide_eq_true rfl⟩).symm (satisfies2321 X) else if h6 : i.val < 2323 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2322, of_decide_eq_true rfl⟩).symm (satisfies2322 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2323, of_decide_eq_true rfl⟩).symm (satisfies2323 X) else if h4 : i.val < 2328 then if h5 : i.val < 2326 then if h6 : i.val < 2325 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨2324, of_decide_eq_true rfl⟩).symm (satisfies2324 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2325, of_decide_eq_true rfl⟩).symm (satisfies2325 X) else if h6 : i.val < 2327 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2326, of_decide_eq_true rfl⟩).symm (satisfies2326 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2327, of_decide_eq_true rfl⟩).symm (satisfies2327 X) else if h5 : i.val < 2330 then if h6 : i.val < 2329 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨2328, of_decide_eq_true rfl⟩).symm (satisfies2328 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨2329, of_decide_eq_true rfl⟩).symm (satisfies2329 X) else if h6 : i.val < 2331 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2330, of_decide_eq_true rfl⟩).symm (satisfies2330 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨2331, of_decide_eq_true rfl⟩).symm (satisfies2331 X)
private theorem chunk2 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 2332 ≤ i.val) (hhi : i.val < 2422) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 2377 then if h1 : i.val < 2354 then if h2 : i.val < 2343 then if h3 : i.val < 2337 then if h4 : i.val < 2334 then if h5 : i.val < 2333 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) hlo) : i = ⟨2332, of_decide_eq_true rfl⟩).symm (satisfies2332 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2333, of_decide_eq_true rfl⟩).symm (satisfies2333 X) else if h5 : i.val < 2335 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2334, of_decide_eq_true rfl⟩).symm (satisfies2334 X) else if h6 : i.val < 2336 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2335, of_decide_eq_true rfl⟩).symm (satisfies2335 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2336, of_decide_eq_true rfl⟩).symm (satisfies2336 X) else if h4 : i.val < 2340 then if h5 : i.val < 2338 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2337, of_decide_eq_true rfl⟩).symm (satisfies2337 X) else if h6 : i.val < 2339 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2338, of_decide_eq_true rfl⟩).symm (satisfies2338 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2339, of_decide_eq_true rfl⟩).symm (satisfies2339 X) else if h5 : i.val < 2341 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2340, of_decide_eq_true rfl⟩).symm (satisfies2340 X) else if h6 : i.val < 2342 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2341, of_decide_eq_true rfl⟩).symm (satisfies2341 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2342, of_decide_eq_true rfl⟩).symm (satisfies2342 X) else if h3 : i.val < 2348 then if h4 : i.val < 2345 then if h5 : i.val < 2344 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨2343, of_decide_eq_true rfl⟩).symm (satisfies2343 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2344, of_decide_eq_true rfl⟩).symm (satisfies2344 X) else if h5 : i.val < 2346 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2345, of_decide_eq_true rfl⟩).symm (satisfies2345 X) else if h6 : i.val < 2347 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2346, of_decide_eq_true rfl⟩).symm (satisfies2346 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2347, of_decide_eq_true rfl⟩).symm (satisfies2347 X) else if h4 : i.val < 2351 then if h5 : i.val < 2349 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2348, of_decide_eq_true rfl⟩).symm (satisfies2348 X) else if h6 : i.val < 2350 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2349, of_decide_eq_true rfl⟩).symm (satisfies2349 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2350, of_decide_eq_true rfl⟩).symm (satisfies2350 X) else if h5 : i.val < 2352 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2351, of_decide_eq_true rfl⟩).symm (satisfies2351 X) else if h6 : i.val < 2353 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2352, of_decide_eq_true rfl⟩).symm (satisfies2352 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨2353, of_decide_eq_true rfl⟩).symm (satisfies2353 X) else if h2 : i.val < 2365 then if h3 : i.val < 2359 then if h4 : i.val < 2356 then if h5 : i.val < 2355 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨2354, of_decide_eq_true rfl⟩).symm (satisfies2354 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2355, of_decide_eq_true rfl⟩).symm (satisfies2355 X) else if h5 : i.val < 2357 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2356, of_decide_eq_true rfl⟩).symm (satisfies2356 X) else if h6 : i.val < 2358 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2357, of_decide_eq_true rfl⟩).symm (satisfies2357 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2358, of_decide_eq_true rfl⟩).symm (satisfies2358 X) else if h4 : i.val < 2362 then if h5 : i.val < 2360 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2359, of_decide_eq_true rfl⟩).symm (satisfies2359 X) else if h6 : i.val < 2361 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2360, of_decide_eq_true rfl⟩).symm (satisfies2360 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2361, of_decide_eq_true rfl⟩).symm (satisfies2361 X) else if h5 : i.val < 2363 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2362, of_decide_eq_true rfl⟩).symm (satisfies2362 X) else if h6 : i.val < 2364 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2363, of_decide_eq_true rfl⟩).symm (satisfies2363 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2364, of_decide_eq_true rfl⟩).symm (satisfies2364 X) else if h3 : i.val < 2371 then if h4 : i.val < 2368 then if h5 : i.val < 2366 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨2365, of_decide_eq_true rfl⟩).symm (satisfies2365 X) else if h6 : i.val < 2367 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2366, of_decide_eq_true rfl⟩).symm (satisfies2366 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2367, of_decide_eq_true rfl⟩).symm (satisfies2367 X) else if h5 : i.val < 2369 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2368, of_decide_eq_true rfl⟩).symm (satisfies2368 X) else if h6 : i.val < 2370 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2369, of_decide_eq_true rfl⟩).symm (satisfies2369 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2370, of_decide_eq_true rfl⟩).symm (satisfies2370 X) else if h4 : i.val < 2374 then if h5 : i.val < 2372 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2371, of_decide_eq_true rfl⟩).symm (satisfies2371 X) else if h6 : i.val < 2373 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2372, of_decide_eq_true rfl⟩).symm (satisfies2372 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2373, of_decide_eq_true rfl⟩).symm (satisfies2373 X) else if h5 : i.val < 2375 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2374, of_decide_eq_true rfl⟩).symm (satisfies2374 X) else if h6 : i.val < 2376 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2375, of_decide_eq_true rfl⟩).symm (satisfies2375 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨2376, of_decide_eq_true rfl⟩).symm (satisfies2376 X) else if h1 : i.val < 2399 then if h2 : i.val < 2388 then if h3 : i.val < 2382 then if h4 : i.val < 2379 then if h5 : i.val < 2378 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h0)) : i = ⟨2377, of_decide_eq_true rfl⟩).symm (satisfies2377 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2378, of_decide_eq_true rfl⟩).symm (satisfies2378 X) else if h5 : i.val < 2380 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2379, of_decide_eq_true rfl⟩).symm (satisfies2379 X) else if h6 : i.val < 2381 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2380, of_decide_eq_true rfl⟩).symm (satisfies2380 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2381, of_decide_eq_true rfl⟩).symm (satisfies2381 X) else if h4 : i.val < 2385 then if h5 : i.val < 2383 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2382, of_decide_eq_true rfl⟩).symm (satisfies2382 X) else if h6 : i.val < 2384 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2383, of_decide_eq_true rfl⟩).symm (satisfies2383 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2384, of_decide_eq_true rfl⟩).symm (satisfies2384 X) else if h5 : i.val < 2386 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2385, of_decide_eq_true rfl⟩).symm (satisfies2385 X) else if h6 : i.val < 2387 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2386, of_decide_eq_true rfl⟩).symm (satisfies2386 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2387, of_decide_eq_true rfl⟩).symm (satisfies2387 X) else if h3 : i.val < 2393 then if h4 : i.val < 2390 then if h5 : i.val < 2389 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨2388, of_decide_eq_true rfl⟩).symm (satisfies2388 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2389, of_decide_eq_true rfl⟩).symm (satisfies2389 X) else if h5 : i.val < 2391 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2390, of_decide_eq_true rfl⟩).symm (satisfies2390 X) else if h6 : i.val < 2392 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2391, of_decide_eq_true rfl⟩).symm (satisfies2391 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2392, of_decide_eq_true rfl⟩).symm (satisfies2392 X) else if h4 : i.val < 2396 then if h5 : i.val < 2394 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2393, of_decide_eq_true rfl⟩).symm (satisfies2393 X) else if h6 : i.val < 2395 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2394, of_decide_eq_true rfl⟩).symm (satisfies2394 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2395, of_decide_eq_true rfl⟩).symm (satisfies2395 X) else if h5 : i.val < 2397 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2396, of_decide_eq_true rfl⟩).symm (satisfies2396 X) else if h6 : i.val < 2398 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2397, of_decide_eq_true rfl⟩).symm (satisfies2397 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨2398, of_decide_eq_true rfl⟩).symm (satisfies2398 X) else if h2 : i.val < 2410 then if h3 : i.val < 2404 then if h4 : i.val < 2401 then if h5 : i.val < 2400 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨2399, of_decide_eq_true rfl⟩).symm (satisfies2399 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨2400, of_decide_eq_true rfl⟩).symm (satisfies2400 X) else if h5 : i.val < 2402 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2401, of_decide_eq_true rfl⟩).symm (satisfies2401 X) else if h6 : i.val < 2403 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2402, of_decide_eq_true rfl⟩).symm (satisfies2402 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2403, of_decide_eq_true rfl⟩).symm (satisfies2403 X) else if h4 : i.val < 2407 then if h5 : i.val < 2405 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2404, of_decide_eq_true rfl⟩).symm (satisfies2404 X) else if h6 : i.val < 2406 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2405, of_decide_eq_true rfl⟩).symm (satisfies2405 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2406, of_decide_eq_true rfl⟩).symm (satisfies2406 X) else if h5 : i.val < 2408 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2407, of_decide_eq_true rfl⟩).symm (satisfies2407 X) else if h6 : i.val < 2409 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2408, of_decide_eq_true rfl⟩).symm (satisfies2408 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨2409, of_decide_eq_true rfl⟩).symm (satisfies2409 X) else if h3 : i.val < 2416 then if h4 : i.val < 2413 then if h5 : i.val < 2411 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨2410, of_decide_eq_true rfl⟩).symm (satisfies2410 X) else if h6 : i.val < 2412 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2411, of_decide_eq_true rfl⟩).symm (satisfies2411 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2412, of_decide_eq_true rfl⟩).symm (satisfies2412 X) else if h5 : i.val < 2414 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2413, of_decide_eq_true rfl⟩).symm (satisfies2413 X) else if h6 : i.val < 2415 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2414, of_decide_eq_true rfl⟩).symm (satisfies2414 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨2415, of_decide_eq_true rfl⟩).symm (satisfies2415 X) else if h4 : i.val < 2419 then if h5 : i.val < 2417 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨2416, of_decide_eq_true rfl⟩).symm (satisfies2416 X) else if h6 : i.val < 2418 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2417, of_decide_eq_true rfl⟩).symm (satisfies2417 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨2418, of_decide_eq_true rfl⟩).symm (satisfies2418 X) else if h5 : i.val < 2420 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨2419, of_decide_eq_true rfl⟩).symm (satisfies2419 X) else if h6 : i.val < 2421 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨2420, of_decide_eq_true rfl⟩).symm (satisfies2420 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨2421, of_decide_eq_true rfl⟩).symm (satisfies2421 X)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Clause satisfaction for canonical clauses in `[2076, 2422)`. -/
theorem satisfies_shard (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 2076 ≤ i.val) (hhi : i.val < 2422) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 2204 then chunk0 X i hlo h0 else if h1 : i.val < 2332 then chunk1 X i (Nat.not_lt.mp h0) h1 else chunk2 X i (Nat.not_lt.mp h1) hhi
end TopologyByExample.Generated.StudyTheory.Shard06
